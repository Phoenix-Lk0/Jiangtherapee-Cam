package com.prismraw.camera;
import java.lang.reflect.*;
import java.io.*;
import java.nio.file.*;
import java.util.*;
import org.json.JSONObject;
import android.graphics.Bitmap;
import android.media.ExifInterface;
import static com.prismraw.camera.Packed.*;

public final class ColorProbe {
    public static void main(String[] args)throws Exception {
        try { runTests(Paths.get(args[0]));System.exit(0); }
        catch(Throwable t){t.printStackTrace();System.exit(1);}
    }
    static Class<?> camera(String c)throws Exception{return Class.forName("com.prismraw.camera."+c);}
    static void require(boolean b,String msg){if(!b)throw new AssertionError(msg);}
    static void runTests(Path root)throws Exception{
        android.os.Looper.prepareMainLooper();
        Class.forName("android.app.ActivityThread").getMethod("systemMain").invoke(null);
        for(String name:new String[]{"RawRenderPipeline","RawStore","NdkBayerDng","VivoHdrBurst","MainActivity","MainActivity$2","N7Job","JtlWorker","DngColor","DngGuard"})
            Class.forName("com.prismraw.camera."+name,false,ColorProbe.class.getClassLoader()).getDeclaredMethods();
        Class<?> guard=camera("DngGuard");
        Class<?> prefix=camera("DngGuard$Prefix");
        Constructor<?> init=prefix.getDeclaredConstructor(OutputStream.class);
        init.setAccessible(true);
        for(String k:new String[]{"bad","bigend","removed","valid","display","strong"}){
            byte[] data=Files.readAllBytes(root.resolve(k+".dng"));
            byte[] image=data.clone();
            method(guard,"cleanHeader").invoke(null,image);
            ByteArrayOutputStream bytes=new ByteArrayOutputStream();
            OutputStream p=(OutputStream)init.newInstance(bytes);
            p.write(data[0]);p.write(data,1,7);
            for(int pos=8;pos<data.length;pos+=4051)p.write(data,pos,Math.min(4051,data.length-pos));
            method(prefix,"finish").invoke(p);
            require(Arrays.equals(image,bytes.toByteArray()),"stream "+k);
            boolean needs=k.equals("bad")||k.equals("bigend")||k.equals("strong");
            require(!Arrays.equals(data,image)==needs,"tag "+k);
            Files.write(root.resolve(k+"-fixed.dng"),image);
            out("IFD "+k+" stripped="+needs);
        }
        Class<?> color=camera("DngColor");
        Constructor<?> c=camera("EditRecipe").getDeclaredConstructor();c.setAccessible(true);
        double[] ref=null;
        for(String name:new String[]{"removed","bad","valid","mixed"}){
            JSONObject meta=new JSONObject(new String(Files.readAllBytes(root.resolve(name+".json")),"UTF-8"));
            double[] m=(double[])method(color,"cameraToSrgb").invoke(null,meta,c.newInstance());
            if(ref==null)ref=m;
            else require(Arrays.equals(m,ref)==name.equals("bad"),"direct "+name);
            out("CCM "+name+" "+Arrays.toString(m));
        }
        Method stable=method(guard,"stableRotation");
        int r=0;
        for(int[] pair:new int[][]{{270,270},{312,270},{319,270},{328,0},{0,0},{49,0},{60,90},{141,90},{156,180},{230,180},{244,270}}){
            r=(int)stable.invoke(null,pair[0],r);
            require(r==pair[1],"orientation "+pair[0]);
        }
        Bitmap img=Bitmap.createBitmap(480,320,Bitmap.Config.ARGB_8888);
        File jpeg=root.resolve("test.jpg").toFile();
        try(FileOutputStream dest=new FileOutputStream(jpeg)){img.compress(Bitmap.CompressFormat.JPEG,95,dest);}
        // Emulate a reference file with the same EXIF sub-IFD as a capture.
        File referenceFile=root.resolve("reference.jpg").toFile();
        Files.copy(jpeg.toPath(),referenceFile.toPath(),StandardCopyOption.REPLACE_EXISTING);
        ExifInterface input=new ExifInterface(referenceFile.getPath());
        input.setAttribute("ExposureTime","0.0125");
        input.setAttribute("ISOSpeedRatings","320");
        input.setAttribute("FNumber","1.8");
        input.setAttribute("FocalLength","88/10");
        input.setAttribute("Orientation","6");
        input.saveAttributes();
        method(camera("N7Job"),"addExif").invoke(null,jpeg,referenceFile,null);
        File icc=root.resolve("test-icc.jpg").toFile();
        try(InputStream src=new FileInputStream(jpeg);OutputStream dst=new FileOutputStream(icc)){
            method(camera("JpegProfile"),"replace").invoke(null,src,dst,Files.readAllBytes(root.resolve("../assets/srgb.icc")));
        }
        jpeg=icc;
        ExifInterface exif=new ExifInterface(jpeg.getPath());
        out("EXIF "+exif.getAttribute("Model")+" "+exif.getAttribute("Software")+" "+exif.getAttribute("Orientation"));
        require(exif.getAttributeInt("Orientation",0)==1 && ("JCam 11.3 JSR-Nano".equals(exif.getAttribute("Software")) || exif.getAttribute("Software").startsWith("JCam N7")),"EXIF");
        out("EXIF ISO "+exif.getAttribute("ISOSpeedRatings")+" exposure "+exif.getAttribute("ExposureTime")
            +" aperture "+exif.getAttribute("FNumber")+" focal "+exif.getAttribute("FocalLength"));
        require(exif.getAttributeInt("ISOSpeedRatings",0)==320 && exif.getAttributeDouble("ExposureTime",0)>0,"ISO + exposure");
        out("PASS Java");
    }
}
