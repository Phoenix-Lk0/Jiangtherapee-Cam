package com.prismraw.camera;
import android.os.*;
import android.content.*;
import android.graphics.Bitmap;
import android.system.Os;
import java.io.*;
import java.lang.reflect.*;
import java.nio.*;
import java.nio.file.*;
import java.util.*;
import java.util.function.Consumer;
import org.json.JSONObject;
import org.json.JSONArray;
import java.util.concurrent.*;
public class Packed {
 static boolean independent;
 static long ms(){return SystemClock.elapsedRealtime();}
 static void out(String s){ System.out.println(ms()+" "+s); }
 static Class<?> cls(String s)throws Exception{return Class.forName("com.prismraw.camera.N7"+s);}
 static Method method(Class<?> c,String s)throws Exception{for(Method m:c.getDeclaredMethods())if(m.getName().equals(s)){m.setAccessible(true);return m;}throw new NoSuchMethodException(s);}
 static Field field(Class<?> c,String s)throws Exception{Field f=c.getDeclaredField(s);f.setAccessible(true);return f;}
 static String digest(File file)throws Exception{
   java.security.MessageDigest s=java.security.MessageDigest.getInstance("SHA-256");
   byte[] b=new byte[1048576];try(InputStream in=new FileInputStream(file)){int len;while((len=in.read(b))>0)s.update(b,0,len);}
   StringBuilder str=new StringBuilder(); for(byte v:s.digest())str.append(String.format("%02x",v&255));return str.toString();
 }

 static Context app;
 static java.lang.Process python(File root,File dir,String name,boolean fast)throws Exception{
  File log=new File(dir,name.equals("align")?"alignment.log":"pack.log");
  ProcessBuilder pb=(ProcessBuilder)method(Class.forName("com.prismraw.camera.JsrSfProcessor"),"engine").invoke(null,app,dir,"n7_"+name+".py",log);
  return pb.start();
 }
 static Object[] decode(File root,File dir,int i,boolean fast)throws Exception{
  File in=new File(dir,i+".dng");
  Files.copy(new File(root,(independent?"ind"+i:"sample"+(i%4))+".dng").toPath(),in.toPath());
  String prefix=new File(dir,""+i).getPath();
  try{
   if(fast && i>0){
    String s=(String)method(cls("Job"),"compactRaw").invoke(null,in.getPath(),prefix);
    if(s!=null){JSONObject m=new JSONObject(s);return new Object[]{m,null,m.getJSONArray("classic")};}
   }
   Class<?> c=Class.forName("com.prismraw.camera.NativeRaw");
   try(ParcelFileDescriptor fd=ParcelFileDescriptor.open(in,ParcelFileDescriptor.MODE_READ_ONLY)){
    Object h=method(c,"open").invoke(null,fd.getFd());
    try{
     JSONObject m=new JSONObject((String)method(c,"metadata").invoke(null,h));
     int[] phase=(int[])method(c,"n7Mosaic").invoke(null,h,prefix+".f32",prefix+".u8",prefix+".u16");
     return new Object[]{m,phase,new JSONArray((String)method(c,"classicSpec").invoke(null,h))};
    }finally{method(c,"close").invoke(null,h);}
   }
  }finally{if(i>0)in.delete();}
 }
 static void run(String[] a)throws Exception{
  File root=new File(a[0]);final File dir;
  Looper.prepareMainLooper();
  Class<?> thread=Class.forName("android.app.ActivityThread");
  Object osThread=thread.getMethod("systemMain").invoke(null);
  Context system=(Context)thread.getMethod("getSystemContext").invoke(osThread);
  Context installed=system;
  try { installed=system.createPackageContext("com.jcam.camera.beta",0); }
  catch(android.content.pm.PackageManager.NameNotFoundException e){
    if(a[1].equals("base"))throw e;
  }
  File packRoot=new File(root,"packaged");
  boolean fast=!a[1].equals("base");
  File APK=fast?new File(packRoot,"fast.apk"):new File(installed.getApplicationInfo().sourceDir);
  android.content.res.AssetManager assets=android.content.res.AssetManager.class.getConstructor().newInstance();
  Object cookie=assets.getClass().getMethod("addAssetPath",String.class).invoke(assets,APK.getPath());
  out("APK "+cookie+" "+digest(APK)+" "+Build.FINGERPRINT);
  android.content.pm.ApplicationInfo ii=new android.content.pm.ApplicationInfo(installed.getApplicationInfo());
  ii.sourceDir=APK.getPath();
  if(fast)ii.nativeLibraryDir=new File(packRoot,"lib/arm64-v8a").getPath();
  File cacheHome=new File(packRoot,a[1]);cacheHome.mkdirs();
  Context context=new ContextWrapper(installed){
   public android.content.res.AssetManager getAssets(){return assets;}
   public android.content.pm.ApplicationInfo getApplicationInfo(){return ii;}
   public File getNoBackupFilesDir(){return new File(packRoot,"cache");}
   public Context getApplicationContext(){return this;}
   public File getCodeCacheDir(){return cacheHome;}
   public File getCacheDir(){return getCodeCacheDir();}
  };
  app=context;out("DEVICE "+Build.MODEL+" "+(Build.VERSION.SDK_INT>=31?Build.SOC_MODEL:Build.HARDWARE)+" "+context.getApplicationInfo().nativeLibraryDir);

  if(a[1].startsWith("compile")){
    Class<?> h=cls("Htp");
    field(h,"rejectSeed").setBoolean(null,true);
    Object session=method(h,"openJob").invoke(null,context,(Consumer<Object>)x->out("FALLBACK "+x));
    String backend=(String)method(session.getClass(),"backend").invoke(session);
    out("COMPILE "+backend);
    if(!backend.equals("Qualcomm HTP"))throw new IOException("Cannot compile HTP");
    field(h,"flushOnIdle").setBoolean(field(h,"active").get(null),true);
    method(session.getClass(),"releaseAfterFusion").invoke(session);
    ((ExecutorService)field(h,"inference").get(null)).submit(()->{}).get();
    return;
  }
  if ("probe".equals(a[1])) {
    MtkProbe.exercise(context,a[2],Arrays.asList(a).contains("stall"));
    return;
  }
  independent=Arrays.asList(a).contains("ind");
  dir=Files.createTempDirectory(packRoot.toPath(),"run-").toFile();out("JOB "+dir);
  System.loadLibrary("JCamN7");
  Class<?> htp=cls("Htp"),job=cls("Job");
  if(Arrays.asList(a).contains("fresh"))field(htp,"rejectSeed").setBoolean(null,true);
  Method nativeRun=method(job,"runNative");
  File kernel=new File(dir,"kernels.cl");
  try(InputStream in=assets.open("n7v5/kernels.cl")){Files.copy(in,kernel.toPath());}
  out("SOURCES "+digest(kernel)+" "+digest(new File(ii.nativeLibraryDir,"libJCamN7.so"))+" "+(fast?digest(new File(ii.nativeLibraryDir,"libJCamN7Raw.so")):"original"));
  int w=4096,h=3072,n=Integer.parseInt(a[2]);
  Class<?> progress=cls("Job$Progress");
  Object cb=Proxy.newProxyInstance(job.getClassLoader(),new Class<?>[]{progress},(proxy,m,args)->{return null;});
  Constructor<?> ctor=job.getDeclaredConstructors()[0];ctor.setAccessible(true);
  String[] stages=(String[])field(job,"STAGES").get(null);out("STAGES "+Arrays.toString(stages));
   Constructor<?> diag=cls("CaptureDiagnostics").getDeclaredConstructor(Context.class,String.class,android.net.Uri.class);diag.setAccessible(true);Object diagnostics=diag.newInstance(context,"test",null);Object[] cArgs=new Object[ctor.getParameterCount()]; int ci=0;for(Class<?> t:ctor.getParameterTypes())cArgs[ci++]= t==cls("CaptureDiagnostics")?diagnostics:t==progress?cb:t==Context.class?context:t==File.class?dir:t==boolean.class?(Object)false:t==int.class?(Object)n:null; Object worker=ctor.newInstance(cArgs);
  if(!fast && Arrays.asList(a).contains("gpu")){
   ((ExecutorService)field(htp,"inference").get(null)).submit((Callable<Void>)()->{
    MtkProbe.originalGpu(context);return null;
   }).get();
  }
  long begin=ms();
  Future<Void> forced=null;
  if(fast){
   method(job,"warm").invoke(null,kernel);
   if(Arrays.asList(a).contains("mtk")) {
    forced=((ExecutorService)field(htp,"inference").get(null)).submit((Callable<Void>)()->{
        MtkProbe.prepare(context);return null;
    });
   } else method(htp,"prewarm").invoke(null,context,(Consumer<Object>)x->out("FALLBACK "+x));
   field(job,"matcher").set(worker,python(root,dir,"align",true));
  }
  ExecutorService pool=Executors.newFixedThreadPool(Integer.parseInt(a[3]));
  ArrayList<Future<Object[]>> work=new ArrayList<>();
  for(int i=0;i<n;i++){final int k=i;work.add(pool.submit(()->decode(root,dir,k,fast)));}
  pool.shutdown();
  JSONArray frames=new JSONArray();
  for(Future<Object[]> f:work)frames.put(f.get()[2]);
  Object[] first=work.get(0).get();int[] phase=(int[])first[1];
  long decoded=ms(),bytes=0;int compact=0;
  for(File f:dir.listFiles())if(!f.getName().endsWith(".dng")){bytes+=f.length();if(f.getName().endsWith(".levels"))compact++;}
  out("INPUT "+(decoded-begin)+" bytes="+bytes+" compact="+compact+" "+frames.get(0)+" "+frames.opt(1));
  JSONObject spec=new JSONObject().put("width",w).put("height",h).put("iso",100).put("cfa",new JSONArray(phase)).put("frames",frames).put("renderExposureScale",1.0).put("measureNoise",true);
  double[] color={1,0,0,0,1,0,0,0,1};
  if(independent){
   Constructor<?> c=Class.forName("com.prismraw.camera.EditRecipe").getDeclaredConstructor();c.setAccessible(true);
   color=(double[])method(Class.forName("com.prismraw.camera.DngColor"),"cameraToSrgb").invoke(null,first[0],c.newInstance());
   spec.put("cameraToSrgb",new JSONArray(color)).put("autoEv",0.0);
  }
  File request=new File(dir,"n7-classic.tmp");
  Files.write(request.toPath(),spec.toString().getBytes());
  Os.rename(request.getPath(),new File(dir,"n7-classic.json").getPath());
  Constructor<?> dc=cls("Job$Decoded").getDeclaredConstructors()[0];dc.setAccessible(true);Object ref=dc.newInstance(first);
  if(!fast)field(job,"matcher").set(worker,python(root,dir,"align",false));
  float[] noise=new float[n*8];for(int i=0;i<noise.length;i++)noise[i]=i%8<4?.00002f:.0000001f;
  if(Arrays.asList(a).contains("iso"))for(int i=0;i<n;i++)method(job,"writeNoise").invoke(null,noise,8*i,100);
  Bitmap bitmap=Bitmap.createBitmap(w*2,h*2,Bitmap.Config.ARGB_8888);
  long start=ms();
  if(forced!=null)forced.get();
  Object model=method(htp,"openJob").invoke(null,context,(Consumer<Object>)x->out("FALLBACK "+x));
  Method backend=method(model.getClass(),"backend");
  out("OPEN "+(ms()-start)+" "+backend.invoke(model));
  java.lang.Process pack=null;
  if(fast){
   field(job,"noiseReference").set(worker,ref);field(job,"shotProfile").set(worker,noise);field(job,"noiseFrames").setInt(worker,n);field(job,"measureEnabled").setBoolean(worker,true);
   new File(dir,"n7-stream").createNewFile();pack=python(root,dir,"dng",true);
  }else method(job,"temporalNoise").invoke(worker,dir,ref,n,noise,true);
  Object[] argsRun={model,kernel.getPath(),dir.getPath(),w,h,0,phase,noise,color,1f,bitmap,320,Arrays.asList(a).contains("ghost"),context.getAssets()};
  long nat=ms();
  double[] vals=fast?(double[])method(model.getClass(),"fuse").invoke(model,(Callable<double[]>)()->(double[])nativeRun.invoke(worker,argsRun)):(double[])nativeRun.invoke(worker,argsRun);
  long fused=ms();
  if(fast)out("TEMPORAL "+((JSONObject)field(job,"measurements").get(worker)).optDouble("ms"));
  if(fast)out("TRACE "+method(model.getClass(),"diagnostics").invoke(model));
  if(fast)method(model.getClass(),"releaseAfterFusion").invoke(model);
  method(job,"writeDngPreview").invoke(null,dir,bitmap,0);
  JSONObject dng=new JSONObject().put("width",2*w).put("height",2*h).put("offset",16384).put("black",8192).put("scale",57343).put("white",65535).put("orientation",1).put("exposureNs",12500000).put("iso",100).put("aperture",1.8).put("renderExposureScale",1.0);
  if(independent)dng.put("renderExposureScale",vals[21]).put("darktableAuto",vals[24]>0);
  File tmp=new File(dir,"n7-dng.tmp");Files.write(tmp.toPath(),dng.toString().getBytes());if(!tmp.renameTo(new File(dir,"n7-dng.json")))throw new IOException();
  if(!fast)pack=python(root,dir,"dng",false);
  long preview=ms();
  method(job,"encodeJpeg").invoke(null,bitmap,new File(dir,"out.jpg"),95);
  if(independent)try(InputStream input=new FileInputStream(new File(dir,"out.jpg"));OutputStream dest=new BufferedOutputStream(new FileOutputStream(new File(dir,"result.jpg")))){
   byte[] profile=(byte[])method(Class.forName("com.prismraw.camera.FilmEngine"),"asset").invoke(null,context,"srgb.icc");
   method(Class.forName("com.prismraw.camera.JpegProfile"),"replace").invoke(null,input,dest,profile);
  }
  long jpeg=ms();int rc=pack.waitFor();long end=ms();
  for(String log:new String[]{"alignment.log","pack.log"})for(String line:Files.readAllLines(new File(dir,log).toPath()))System.out.println(line);
  File cache=new File(cacheHome,"n7v5-nezha-312-241-frame-f258c11f33a3");out("CONTEXTS "+(cache.isDirectory()?cache.listFiles().length:0));
  JSONObject j=new JSONObject().put("mode",a[1]).put("frames",n).put("backend",backend.invoke(model)).put("decode",decoded-begin).put("pre",nat-decoded).put("native",fused-nat).put("preview",preview-fused).put("jpeg",jpeg-preview).put("wait",end-jpeg).put("wall",end-begin).put("packStatus",rc);
  for(int i=0;i<vals.length;i++)j.put(i<stages.length?stages[i]:"extra"+i,vals[i]);
  out("RESULT "+j); out("NOISE "+Arrays.toString(Arrays.copyOf(noise,8)));
  for(String name:new String[]{"n7-classic.bin","n7-render.bin","n7-neif.json","out.jpg","result.jpg","result.dng"}){
   File f=new File(dir,name);if(f.isFile())out("HASH "+name+" "+f.length()+" "+digest(f));
  }
  if(rc!=0)throw new IOException("pack failed");
 }
 public static void main(String[] a){try{run(a);System.exit(0);}catch(Throwable t){t.printStackTrace();System.exit(1);}}
}
