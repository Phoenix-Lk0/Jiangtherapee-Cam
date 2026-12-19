package com.prismraw.camera;
import android.content.Context;
import android.graphics.Bitmap;
import android.util.Log;
import android.content.res.AssetFileDescriptor;
import com.qualcomm.qti.QnnDelegate;
import org.tensorflow.lite.Interpreter;
import java.io.*;
import java.nio.*;
import java.nio.channels.FileChannel;
import java.util.*;
import java.util.concurrent.*;
final class NightNet implements AutoCloseable {
 static final String MODEL="night601750";
 static final String TOKEN="ntc5b0a6150e3d44497b5101828b241233e2f1445a1bab2283b78c0ef264579b6d";
 private static volatile FutureTask<Boolean> warming;
 static boolean isQnn(){return android.os.Build.HARDWARE.startsWith("qcom")||android.os.Build.BOARD.startsWith("kalama")||android.os.Build.VERSION.SDK_INT>=31&&android.os.Build.SOC_MODEL.startsWith("SM");}
 static synchronized void warm(Context c){
   if(warming!=null||!isQnn())return;
   Context app=c.getApplicationContext();
   warming=new FutureTask<>(()->{
     try(NightNet net=new NightNet(app,true)){return true;}
     catch(Exception|LinkageError|OutOfMemoryError e){Log.w("Night20","HTP prepare",e);return false;}
   });
   new Thread(warming,"night-prepare").start();
 }
 static boolean awaitWarm()throws Exception{
     FutureTask<Boolean> f=warming;
     return f!=null&&f.get();
 }
 static boolean isNight(int mode){return mode==11;}
 static long limit(long safe,boolean night){return night&&safe>0&&safe<Long.MAX_VALUE/2?safe*2:safe;}
 static int[] order(int count){
   if(count!=20)throw new IllegalArgumentException("Night requires 20 RAWs");
   int[] ids=new int[count];for(int i=0;i<count;i++)ids[i]=i;
   ids[0]=9;ids[9]=0;return ids;
 }
 private QnnDelegate delegate;
 private Interpreter it;
 private ByteBuffer[] inputs;
 private ByteBuffer result;
 private N7Job.Progress progress;
 private int side;
 static ByteBuffer buffer(int len){return ByteBuffer.allocateDirect(len).order(ByteOrder.nativeOrder());}
 NightNet(Context app,boolean htp)throws Exception{
    File libs=new File(app.getApplicationInfo().nativeLibraryDir);
    File cache=new File(app.getCodeCacheDir(),"night-601750-"+android.os.Build.FINGERPRINT.hashCode());
    ByteBuffer model;
    try(AssetFileDescriptor afd=app.getAssets().openFd("n7v5/"+MODEL+".tflite");FileInputStream f=new FileInputStream(afd.getFileDescriptor())){
       model=f.getChannel().map(FileChannel.MapMode.READ_ONLY,afd.getStartOffset(),afd.getLength());
    }
    long start=android.os.SystemClock.elapsedRealtime();
    File seed=htp?JCamSeed.select(app,TOKEN):null;
    try {open(model,libs,seed==null?cache:seed,htp);}
    catch(RuntimeException|LinkageError failure) {
      if(seed==null)throw failure;
      JCamSeed.rejectNight();
      Log.w("Night20","retry local compile",failure);
      it=null;delegate=null;model.rewind();
      open(model,libs,cache,true);
    }
    Log.i("Night20",backend()+" ready ms="+(android.os.SystemClock.elapsedRealtime()-start));
 }
 NightNet(ByteBuffer model,File libs,File cache)throws Exception{open(model,libs,cache,true);}
 void open(ByteBuffer model,File libs,File cache,boolean htp)throws Exception{
    Interpreter.Options opts=new Interpreter.Options().setUseXNNPACK(!htp).setNumThreads(htp?3:5);
    try {
     if(htp){
       QnnDelegate.Options op=new QnnDelegate.Options();
       op.setBackendType(QnnDelegate.Options.BackendType.HTP_BACKEND);
       op.setLibraryPath(new File(libs,"libQnnHtp.so").getPath());op.setSkelLibraryDir(libs.getPath());
       op.setHtpPrecision(QnnDelegate.Options.HtpPrecision.HTP_PRECISION_FP16);
       op.setHtpPerformanceMode(QnnDelegate.Options.HtpPerformanceMode.HTP_PERFORMANCE_BURST);
       op.setHtpUseConvHmx(QnnDelegate.Options.HtpUseConvHmx.HTP_CONV_HMX_ON);
       op.setLogLevel(QnnDelegate.Options.LogLevel.LOG_LEVEL_ERROR);
       if(cache.isDirectory()||cache.mkdirs()){op.setModelToken(TOKEN);op.setCacheDir(cache.getPath());}
       delegate=new QnnDelegate(op);opts.addDelegate(delegate);
     }
     it=new Interpreter(model,opts);
     side=it.getInputTensor(0).shape()[1];
     if(side!=328||!Arrays.equals(it.getInputTensor(0).shape(),new int[]{20,side,side,12})||!Arrays.equals(it.getOutputTensor(0).shape(),new int[]{1,side,side,12}))throw new IOException("Night tensor shape");
    }catch(Exception|LinkageError e){close();throw e;}
 }
 public void close(){if(it!=null)it.close();if(delegate!=null)delegate.close();}
 private void invoke(int i,int n){
    ByteBuffer a=inputs[i&1];a.rewind();result.rewind();it.run(a,result);
    if(progress!=null)progress.update(i+1,n);
 }
 private native double[] process(String root,int width,int height,int flip,int[] phase,float[] noise,double[] color,float scale,Bitmap bitmap,ByteBuffer a,ByteBuffer b,ByteBuffer out,int side)throws IOException;
 double[] run(File root,int w,int h,int flip,int[] cfa,float[] noise,double[] color,float scale,Bitmap bitmap,N7Job.Progress callback)throws Exception{
    System.loadLibrary("JCamNight");
    progress=callback;
    int size=it.getInputTensor(0).numBytes();
    inputs=new ByteBuffer[]{buffer(size),buffer(size)};
    result=buffer(it.getOutputTensor(0).numBytes());
    return process(root.getPath(),w,h,flip,cfa,noise,color,scale,bitmap,inputs[0],inputs[1],result,side);
 }
 static NightNet load(Context c,N7CaptureDiagnostics diag)throws Exception{
    if(isQnn())try{
       FutureTask<Boolean> task=warming;
       if(task==null||task.get())return new NightNet(c,true);
    }catch(Exception|LinkageError error){Log.w("Night20","HTP unavailable",error);}
    diag.stage("Night · CPU");
    return new NightNet(c,false);
 }
 String backend(){return delegate==null?"XNNPACK CPU":"Qualcomm HTP";}
}