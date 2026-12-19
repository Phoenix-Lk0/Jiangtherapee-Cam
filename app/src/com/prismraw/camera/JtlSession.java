package com.prismraw.camera;

import android.graphics.Bitmap;
import android.net.Uri;
import android.util.Log;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import org.json.JSONObject;

/** One private job. Keep the last unacknowledged command across a single native crash. */
final class JtlSession {
    private static final String TAG = "JCamJTL";

    private static boolean acceleratedDevice() {
        if (android.os.Build.VERSION.SDK_INT < 31) return false;
        String device = android.os.Build.DEVICE;
        String soc = android.os.Build.SOC_MODEL;
        return ("houji".equals(device) && "SM8650".equals(soc))
                || ("nezha".equals(device) && "SM8850".equals(soc));
    }

    static void run(JtlWorker w, ProcessBuilder pb) throws Exception {
        String phase = "初始化";
        boolean deliveredSource = false;
        boolean fallbackShown = false;
        String search=pb.environment().get("LD_LIBRARY_PATH");
        pb.environment().put("PYTHONFAULTHANDLER","1");
        // Use only our signed base APK and app-private compiled cache.
        if (acceleratedDevice() && w.app!=null && w.app.getPackageCodePath()!=null) {
            pb.environment().put("JTL_APK",w.app.getPackageCodePath());
            // The exec'd runner has its own linker namespace. Keep bundled
            // libraries ahead of the device's OpenCL ICD and its dependencies.
            // On Android 16 nezha, the vendor libprocessgroup lacks the
            // get_cpuset_policy symbol required by system libandroid_runtime.
            String system="nezha".equals(android.os.Build.DEVICE) ? ":/system/lib64" : "";
            if (search!=null) pb.environment().put("LD_LIBRARY_PATH",search+system+":/vendor/lib64:/vendor/lib64/egl");
            pb.environment().put("JTL_NPU_CACHE",new File(w.app.getCacheDir(),"jtl-htp-v1").getAbsolutePath());
        }
        for (int attempt=0; attempt<2; ++attempt) {
            if (attempt!=0) {
                pb.environment().put("JTL_SAFE","1");
                pb.environment().put("JTL_CPU_ONLY","1");
                pb.environment().put("JTL_DISABLE_FAST","1");
                pb.environment().remove("JTL_PREVIEW_CACHE");
                pb.environment().remove("JTL_APK");
                pb.environment().remove("JTL_NPU_CACHE");
                if (search!=null) pb.environment().put("LD_LIBRARY_PATH",search);
                phase = "初始化";
                if (!fallbackShown) {
                    w.emit(JtlWorker.json("event","fallback"),null,null);
                    fallbackShown=true;
                }
            }
            Process child;
            synchronized (w) {
                if (w.closed) return;
                child = w.process = pb.start();
                w.writer = new BufferedWriter(new OutputStreamWriter(child.getOutputStream(), StandardCharsets.UTF_8));
                w.ready = false;
            }
            Log.i(TAG,"JTL start attempt="+(attempt+1)+" legacy="+(attempt!=0));
            boolean reported = false;
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(child.getInputStream(), StandardCharsets.UTF_8))) {
                String line;
                while (!w.closed && (line=reader.readLine())!=null) {
                    JSONObject e = new JSONObject(line);
                    String type = e.optString("event");
                    // One notice per opened photo, even if the accelerated
                    // worker first switches to CPU and subsequently exits.
                    if ("fallback".equals(type)) {
                        if (!fallbackShown) w.emit(e,null,null);
                        fallbackShown=true;
                        continue;
                    }
                    if ("backend".equals(type)) {
                        Log.i(TAG,"JTL export "+e);
                        continue;
                    }
                    if ("stage".equals(type)) phase=e.optString("phase",phase);
                    if ("source".equals(type)) phase="预览";
                    if ("meter".equals(type)) {
                        phase="显影";
                        rememberExposure(w,e);
                    }
                    if ("analysis".equals(type)) phase="预览渲染";
                    if ("progress".equals(type)) phase="导出";
                    if ("view".equals(type)) phase="预览就绪";
                    if ("error".equals(type)) {
                        reported=e.optBoolean("fatal") || e.optInt("id")==0;
                        String detail=e.optString("text");
                        Log.w(TAG,phase+" · "+detail);
                        if (reported) {
                            e.put("fatal",true);
                            e.put("text",explain((attempt==0?"":"旧版 JTL ")+phase,detail));
                        }
                    }
                    boolean source="source".equals(type);
                    boolean suppress=source && deliveredSource;
                    Bitmap frame=suppress?null:w.decode(e,"file");
                    Bitmap original=suppress?null:w.decode(e,"source");
                    if ("exported".equals(type)) {
                        // The worker has completed the file. Never retry a MediaStore publication.
                        synchronized (w) { w.inFlight=null; }
                        try {
                            Uri uri=w.publish(e);
                            Log.i(TAG,"JTL published id="+e.optInt("id"));
                            e.put("uri",uri.toString());
                        } catch (Exception problem) {
                            e=JtlWorker.json("event","error","id",e.optInt("id"),"text","保存失败 · "+problem.getMessage());
                        }
                    }
                    if (!suppress) w.emit(e,frame,original);
                    synchronized (w) {
                        if (source) {
                            deliveredSource=true;
                            w.ready=true;
                        }
                        switch (type) {
                            case "view": case "layer": case "motion": case "exported":
                            case "error": case "cancelled":
                                w.inFlight=null;
                                w.busy=false;
                        }
                        if (!reported) w.advance();
                    }
                    if (reported) return; // The specific decoder error has already reached the UI.
                }
            }
            if (w.closed) return;
            int rc=child.waitFor();
            synchronized (w) {
                if (w.closed) return;
                w.ready=false;
                w.writer=null;
                w.busy=false;
                if (w.waiting==null && w.inFlight!=null && !new File(w.job,"cancel").exists())
                    w.waiting=new JSONObject(w.inFlight);
                w.inFlight=null;
            }
            String tail=logTail(w.job);
            if (attempt!=0) phase="旧版 JTL "+phase;
            Log.w(TAG,phase+" · exit="+rc+" · "+tail);
            if (attempt!=0 || tail.contains("CANNOT LINK EXECUTABLE") || tail.contains("No space left on device"))
                throw new IOException(explain(phase,"进程退出 "+rc+" · "+tail));
        }
    }

    // The UI has already received this exposure. Reuse it only for the same
    // pending request. A newer slider change in waiting always takes priority.
    private static void rememberExposure(JtlWorker w, JSONObject meter) throws Exception {
        synchronized (w) {
            if (w.inFlight==null) return;
            JSONObject cmd=new JSONObject(w.inFlight);
            if (cmd.optInt("id",-1)!=meter.optInt("id",-2)) return;
            JSONObject g=cmd.optJSONObject("grade");
            if (g==null) cmd.put("grade",g=new JSONObject());
            if (!g.optBoolean("_auto",true) || g.optBoolean("_manual",g.has("ev")) || g.has("_base")) return;
            int ev=meter.optInt("ev",301);
            if (meter.optBoolean("failed") || ev < -300 || ev > 300) g.put("_failed",true);
            else g.put("_base",ev);
            w.inFlight=cmd.toString();
        }
    }

    static String explain(String phase,String detail) {
        String t=detail.toLowerCase(Locale.ROOT);
        if (t.contains("no space left") || t.contains("enospc")) return "显影空间不足，请清理手机存储";
        if (t.contains("cannot link executable") || t.contains("dlopen failed")) return "显影库加载失败，请检查安装包和系统兼容性";
        if (t.contains("unsupported file format") || t.contains("cannot identify image")) return "无法识别原片格式，请检查文件或转为 PNG";
        if (t.contains("input/output error") || t.contains("truncated") || t.contains("broken data"))
            return "原片读取失败，请确认已完整下载";
        if (t.contains("memoryerror") || t.contains("cannot allocate memory")) return phase+"时内存不足，请关闭其他应用再试";
        if (t.startsWith("进程退出")) return phase+"失败 · "+detail.split(" · ",2)[0];
        return phase+"失败 · "+detail;
    }

    private static String logTail(File job) {
        try (RandomAccessFile f=new RandomAccessFile(new File(job,"engine.log"),"r")) {
            int n=(int)Math.min(1600L,f.length());
            f.seek(f.length()-n);
            byte[] data=new byte[n]; f.readFully(data);
            return new String(data,StandardCharsets.UTF_8).trim();
        } catch (IOException ignored) { return ""; }
    }
}
