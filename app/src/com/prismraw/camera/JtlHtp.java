package com.prismraw.camera;
import com.qualcomm.qti.QnnDelegate;
import org.tensorflow.lite.Interpreter;
import java.nio.*;
import java.nio.channels.FileChannel;
import java.io.*;
import java.security.MessageDigest;
import java.util.Arrays;

/** Isolated DSP runner for Vivid or GRBG. Only one tile is mapped at a time. */
public final class JtlHtp {
    private static final int SIDE=320, PIX=SIDE*SIDE;
    private final Interpreter net;
    private final QnnDelegate delegate;
    private final ByteBuffer input, output;
    private static ByteBuffer span(ByteBuffer mem, int begin, int size) {
        ByteBuffer part=mem.duplicate();
        part.position(begin);
        part.limit(begin+size);
        return part.slice().order(ByteOrder.nativeOrder());
    }
    private JtlHtp(String lib, File models, File cache, ByteBuffer mem, int start, int ic, int oc) throws Exception {
        ByteBuffer m;
        try(FileInputStream stream=new FileInputStream(new File(models,"vivid"+start+".tflite"))){
            FileChannel f=stream.getChannel();
            m=f.map(FileChannel.MapMode.READ_ONLY,0,f.size());
        }
        MessageDigest hash=MessageDigest.getInstance("SHA-256");
        hash.update(m.duplicate());
        StringBuilder token=new StringBuilder("jtl1");
        for(byte b:hash.digest())token.append(String.format("%02x",b&255));
        QnnDelegate.Options opts=new QnnDelegate.Options();
        opts.setBackendType(QnnDelegate.Options.BackendType.HTP_BACKEND);
        opts.setLibraryPath(lib+"/libQnnHtp.so");
        opts.setSkelLibraryDir(lib);
        opts.setHtpPrecision(QnnDelegate.Options.HtpPrecision.HTP_PRECISION_FP16);
        opts.setHtpPerformanceMode(QnnDelegate.Options.HtpPerformanceMode.HTP_PERFORMANCE_BURST);
        opts.setHtpUseConvHmx(QnnDelegate.Options.HtpUseConvHmx.HTP_CONV_HMX_ON);
        opts.setLogLevel(QnnDelegate.Options.LogLevel.LOG_LEVEL_ERROR);
        opts.setModelToken(token.toString());
        opts.setCacheDir(cache.getAbsolutePath());
        delegate=new QnnDelegate(opts);
        net=new Interpreter(m,new Interpreter.Options().setUseXNNPACK(false).setNumThreads(2).addDelegate(delegate));
        final int side=start==9?512:SIDE;
        if(!Arrays.equals(net.getInputTensor(0).shape(), new int[]{1,side,side,ic}) ||
           !Arrays.equals(net.getOutputTensor(0).shape(),new int[]{1,side,side,oc}))throw new IOException("Unexpected JTL model");
        input=span(mem,0,side*side*ic*4);
        output=span(mem,PIX*13*4,side*side*oc*4);
    }
    private void run(){
        input.rewind();output.rewind();
        net.run(input,output);
    }
    public static void main(String[] args) {
        try {
            serve(args);
        } catch(Exception | LinkageError e) {
            // EOF signals the renderer to restart this export on CPU.
            System.err.println(e);
            android.util.Log.w("JCamJTL","HTP worker unavailable",e);
        }
    }
    private static void serve(String[] args) throws Exception {
        final String lib=args[0];
        File models=new File(args[1]),cache=new File(args[2]);
        ByteBuffer mem;
        try(RandomAccessFile raf=new RandomAccessFile(args[3],"rw")){
            if(raf.length()!=PIX*26*4)throw new IOException("Invalid scratch size");
            mem=raf.getChannel().map(FileChannel.MapMode.READ_WRITE,0,raf.length());
        }
        long t=System.nanoTime();
        OutputStream out=new FileOutputStream(FileDescriptor.out);
        InputStream in=new FileInputStream(FileDescriptor.in);
        if (args.length>4 && args[4].equals("bayer")) {
            JtlHtp bayer=new JtlHtp(lib,models,cache,mem,9,3,3);
            android.util.Log.i("JCamJTL","GRBG HTP ready in "+(System.nanoTime()-t)/1000000+" ms");
            int count=0;
            try {
                out.write(82);
                while(in.read()==9){bayer.run();count++;out.write(9);}
            } finally {
                android.util.Log.i("JCamJTL","GRBG HTP tiles="+count+" elapsed="+(System.nanoTime()-t)/1000000+" ms");
                bayer.net.close();bayer.delegate.close();
            }
            return;
        }
        JtlHtp guide=new JtlHtp(lib,models,cache,mem,0,13,13);
        JtlHtp first=new JtlHtp(lib,models,cache,mem,3,3,4);
        JtlHtp second=new JtlHtp(lib,models,cache,mem,7,8,9);
        android.util.Log.i("JCamJTL","HTP FP16 ready in "+(System.nanoTime()-t)/1000000+" ms");
        out.write(82);
        try {
            for(int op;(op=in.read())>=0;){
                if(op==1)guide.run();
                else if(op==3)first.run();
                else if(op==7)second.run();
                else break;
                out.write(op);
            }
        } finally {
            second.net.close();first.net.close();
            second.delegate.close();first.delegate.close();
            guide.net.close();guide.delegate.close();
        }
    }
}
