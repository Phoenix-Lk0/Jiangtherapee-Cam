package com.prismraw.camera;

import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.net.LocalSocket;
import android.net.LocalSocketAddress;
import android.os.Build;
import android.os.Parcel;
import android.os.ParcelFileDescriptor;
import android.os.SharedMemory;

import java.io.*;
import java.nio.ByteBuffer;
import java.util.UUID;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;

// One persistent LiteRT process per model. No frame data in process arguments,
// files or pipes. Publish results only after the whole inference succeeds.
final class N7Worker implements AutoCloseable {
    private static final ScheduledThreadPoolExecutor timer =
            new ScheduledThreadPoolExecutor(1, r -> {
                Thread t = new Thread(r, "n7-watchdog");
                t.setDaemon(true);
                return t;
            });
    static { timer.setRemoveOnCancelPolicy(true); }

    private final boolean prior;
    private final int[] sizes;
    private final Process process;
    private final InputStream replies;
    private final OutputStream requests;
    private final ByteArrayOutputStream diagnostic = new ByteArrayOutputStream(2048);
    private final Thread stderr;
    private ByteBuffer mapped;
    private boolean first = true;

    N7Worker(Context app, String name, boolean apu) throws Exception {
        prior = name.equals("prior");
        if (!prior && !name.equals("frame")) throw new IllegalArgumentException(name);
        sizes = prior ? new int[]{1280*1280*18*4,320*320*24*4,1280*1280*3*4}
                      : new int[]{328*328*17*4,328*328*4,328*328*8};
        String libs = app.getApplicationInfo().nativeLibraryDir;
        String model = prior ? "prior-compatible" : "frame";
        String socketName = "jcam.n7." + UUID.randomUUID();
        String key = "n7-lrt241-" + (prior ? "8eb6570ea875" : "f258c11f33a3")
                + "-" + Integer.toHexString(Build.FINGERPRINT.hashCode());
        File cache = new File(app.getCodeCacheDir(), key);
        String path = apu && (cache.isDirectory() || cache.mkdirs()) ? cache.getPath() : "";
        try (AssetFileDescriptor asset = app.getAssets().openFd("n7v5/" + model + ".tflite")) {
            ProcessBuilder pb = new ProcessBuilder(libs + "/libJCamN7Worker.so",
                    libs, app.getApplicationInfo().sourceDir, Long.toString(asset.getStartOffset()),
                    Long.toString(asset.getLength()), name, apu ? "npu" : "gpu", path, socketName);
            // The app also ships vendor libbase.so and libc++.so. Exposing them to
            // the dynamic linker at exec time can break libandroid.so before main().
            // The worker loads the signed LiteRT runtime by its absolute path instead.
            pb.environment().remove("LD_LIBRARY_PATH");
            process = pb.start();
        }
        replies = process.getInputStream();
        requests = process.getOutputStream();
        stderr = new Thread(this::drainErrors, "n7-stderr-" + name);
        stderr.setDaemon(true);
        boolean ready = false;
        try (SharedMemory memory = SharedMemory.create("n7-" + name, sizes[0]+sizes[1]+sizes[2])) {
            stderr.start();
            mapped = memory.mapReadWrite();
            exchange('S', 3000);
            try (LocalSocket socket = new LocalSocket()) {
                socket.connect(new LocalSocketAddress(socketName, LocalSocketAddress.Namespace.ABSTRACT));
                if (socket.getPeerCredentials().getUid() != android.os.Process.myUid())
                    throw new IOException("Unexpected N7 peer");
                Parcel parcel = Parcel.obtain();
                try {
                    memory.writeToParcel(parcel, 0);
                    parcel.setDataPosition(0);
                    try (ParcelFileDescriptor fd = parcel.readFileDescriptor()) {
                        socket.setFileDescriptorsForSend(new FileDescriptor[]{fd.getFileDescriptor()});
                        socket.getOutputStream().write(1);
                    }
                } finally { parcel.recycle(); }
            }
            exchange('R', apu ? 15000 : 12000);
            ready = true;
        } finally {
            if (!ready) close();
        }
    }

    // Always drain stderr to avoid blocking native drivers. Only keep a bounded
    // prefix in RAM. On successful start no driver text goes into the UI.
    private void drainErrors() {
        try (InputStream in = process.getErrorStream()) {
            byte[] block = new byte[1024];
            for (int n; (n = in.read(block)) != -1;) {
                synchronized (diagnostic) {
                    int left = 2048 - diagnostic.size();
                    if (left > 0) diagnostic.write(block, 0, Math.min(n, left));
                }
            }
        } catch (IOException ignored) {}
    }

    private IOException stopped(int expected, IOException source) {
        String exit = "unknown";
        try {
            if (process.waitFor(180, TimeUnit.MILLISECONDS)) {
                exit = Integer.toString(process.exitValue());
                stderr.join(100);
            }
        } catch (InterruptedException e) { Thread.currentThread().interrupt(); }
        String phase = expected == 'S' ? "启动" : expected == 'R' ? "编译" : "执行";
        String text;
        synchronized (diagnostic) {
            text = new String(diagnostic.toByteArray(), java.nio.charset.StandardCharsets.UTF_8);
        }
        text = text.replace('\n',' ').replace('\r',' ').trim();
        if (text.isEmpty()) text = source.toString();
        return new IOException("Worker " + phase + "中断 exit=" + exit + " · "
                + text.substring(0, Math.min(280, text.length())), source);
    }

    private void exchange(int expected, int timeout) throws IOException {
        AtomicBoolean pending = new AtomicBoolean(true);
        boolean reported = false;
        ScheduledFuture<?> alarm = timer.schedule(() -> {
            if (pending.compareAndSet(true, false)) process.destroyForcibly();
        }, timeout, TimeUnit.MILLISECONDS);
        try {
            if (expected == 'D') {
                requests.write('I');
                requests.flush();
            }
            int code = replies.read();
            if (code == 'E') {
                DataInputStream data = new DataInputStream(replies);
                byte[] error = new byte[data.readUnsignedByte()];
                data.readFully(error);
                reported = true;
                throw new IOException(new String(error, java.nio.charset.StandardCharsets.UTF_8));
            }
            if (code < 0) throw new EOFException("closed reply pipe");
            if (code != expected) throw new IOException("unexpected reply " + code);
            if (!pending.getAndSet(false)) throw new IOException("late reply");
        } catch (IOException e) {
            if (!pending.getAndSet(false)) throw new IOException("Worker timeout " + timeout + " ms", e);
            if (reported) throw e;
            throw stopped(expected, e);
        } finally {
            pending.set(false);
            alarm.cancel(false);
        }
    }

    private void copy(ByteBuffer value, int i, boolean input) {
        if (value.capacity() != sizes[i]) throw new IllegalArgumentException("Invalid tensor " + i);
        ByteBuffer buf = value.duplicate();
        buf.clear();
        mapped.limit(mapped.position() + sizes[i]);
        if (input) mapped.put(buf);
        else buf.put(mapped);
    }

    void run(ByteBuffer a, ByteBuffer b, ByteBuffer c) {
        mapped.clear();
        copy(a, 0, true);
        if (prior) copy(b, 1, true);
        try {
            exchange('D', first ? 5000 : 3000);
            first = false;
        } catch (IOException e) {
            throw new IllegalStateException(e.getMessage(), e);
        }
        if (!prior) copy(b, 1, false);
        copy(c, 2, false);
    }

    @Override public void close() {
        try { requests.close(); } catch (IOException ignored) {}
        try {
            if (!process.waitFor(150, TimeUnit.MILLISECONDS)) process.destroyForcibly();
        } catch (InterruptedException e) {
            process.destroyForcibly();
            Thread.currentThread().interrupt();
        }
        try { replies.close(); } catch (IOException ignored) {}
        if (mapped != null) {
            SharedMemory.unmap(mapped);
            mapped = null;
        }
    }
}
