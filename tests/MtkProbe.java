package com.prismraw.camera;

import android.content.Context;
import java.lang.reflect.*;
import java.util.*;
import java.util.function.Consumer;
import java.nio.*;
import static com.prismraw.camera.Packed.*;

public final class MtkProbe {
    static Object get(Object o,String key)throws Exception {return field(o.getClass(),key).get(o);}
    static Object create(Context app,String id)throws Exception {
        Constructor<?> c=cls("Htp").getDeclaredConstructor(Context.class,String.class);
        c.setAccessible(true);
        return c.newInstance(app,id);
    }
    static void policy(Context app,String expected,String... devices)throws Exception {
        for(String id:devices){
            String route=Arrays.toString((Object[])get(create(app,id),"backends"));
            if(!route.equals(expected))throw new AssertionError(id+" "+route);
            out("ROUTE "+id+" "+route);
        }
    }
    static ByteBuffer buffer(int count){
        return ByteBuffer.allocateDirect(count*4).order(ByteOrder.nativeOrder());
    }
    static void fill(ByteBuffer buf){
        FloatBuffer p=buf.asFloatBuffer();
        for(int i=0;i<p.capacity();++i)p.put(i,0.07f+(i%1003)*0.0001f);
    }
    static String hash(ByteBuffer b)throws Exception {
        java.security.MessageDigest d=java.security.MessageDigest.getInstance("SHA-256");
        d.update((ByteBuffer)b.duplicate().clear());
        return String.format("%064x",new java.math.BigInteger(1,d.digest()));
    }
    static String results(ByteBuffer[] data,boolean prior)throws Exception{
        StringBuilder text=new StringBuilder();
        for(int t=prior?2:1;t<=2;t++){
            ByteBuffer b=(ByteBuffer)data[t].duplicate().order(ByteOrder.nativeOrder()).clear();
            FloatBuffer f=b.asFloatBuffer();
            double sum=0;
            while(f.hasRemaining())sum+=Math.abs(f.get());
            if (!Double.isFinite(sum) || sum==0) throw new AssertionError("Bad tensor "+t);
            text.append(" ").append(hash(b)).append(" mean=").append(sum/f.capacity());
        }
        return text.toString();
    }
    static void originalGpu(Context app)throws Exception {
        Class<?> h=cls("Htp");
        Constructor<?> c=h.getDeclaredConstructor(Context.class);
        c.setAccessible(true);
        Object engine=c.newInstance(app);
        int gpu=Arrays.asList((Object[])get(engine,"backends")).toString().startsWith("[GPU")?0:1;
        for(String name:new String[]{"prior","frame"}){
            Object session=method(h,"open").invoke(engine,name,gpu,new StringBuilder(),name);
            if(!get(session,"backend").toString().equals("GPU"))throw new AssertionError("GPU unavailable");
            field(h,name).set(engine,session);
        }
        field(h,"active").set(null,engine);
    }
    static void prepare(Context app)throws Exception {
        Class<?> h=cls("Htp");
        Object engine=create(app,"MediaTek mt6993");
        Method open=method(h,"open");
        for(String k:new String[]{"prior","frame"}){
            Object s=open.invoke(engine,k,0,new StringBuilder(),k);
            field(h,k).set(engine,s);
        }
        out("HISTORY "+get(engine,"history"));
        field(h,"active").set(null,engine);
    }
    static void exercise(Context app,String name,boolean stall)throws Exception{
        policy(app,"[NPU, GPU, CPU]","MT6993","mt6897Z","vivo_mT6989","MediaTek","MTK","Dimensity 9500","mt6765");
        policy(app,"[HTP, GPU, CPU]","SM8850","qcom","Qualcomm","qti");
        policy(app,"[GPU, CPU]","notmt6789","other");
        boolean prior=name.equals("prior");
        Class<?> h=cls("Htp");
        Object engine=create(app,"MediaTek mt6993");
        Method open=method(h,"open");
        long start=ms();
        Object session=open.invoke(engine,name,0,new StringBuilder(),name);
        out("SELECT "+get(engine,"history")+" after "+(ms()-start));
        for(String k:new String[]{"frame","prior"}) field(h,k).set(engine,session);
        field(h,"active").set(null,engine);
        Object job=method(h,"openJob").invoke(null,app,(Consumer<Object>)e->out("FALLBACK "+e));
        Method infer=method(job.getClass(),name);
        ByteBuffer[] data=prior?new ByteBuffer[]{buffer(1280*1280*18),buffer(320*320*24),buffer(1280*1280*3)}
                :new ByteBuffer[]{buffer(328*328*17),buffer(328*328),buffer(328*328*2)};
        fill(data[0]);if(prior)fill(data[1]);
        String inputs=hash(data[0])+(prior?hash(data[1]):"");
        Object reference=open.invoke(engine,name,2,new StringBuilder(),name);
        Object[] in=prior?new Object[]{data[0],data[1]}:new Object[]{data[0]};
        Map<Integer,Object> outputs=new HashMap<>();
        outputs.put(0,prior?data[2]:data[1]);if(!prior)outputs.put(1,data[2]);
        method(reference.getClass(),"run").invoke(reference,in,outputs);
        String cpu=results(data,prior);
        out("CPU"+cpu);
        method(reference.getClass(),"close").invoke(reference);
        for(int i=0;i<3;i++) {
            for(ByteBuffer b:data)b.clear();
            for(int t=prior?2:1;t<3;t++)data[t].putFloat(0,Float.NaN);
            Object selected=get(engine,name);
            if(i==2) {
                Object worker=get(selected,"isolated");
                if(worker!=null){
                    java.lang.Process process=(java.lang.Process)get(worker,"process");
                    if (stall) {
                        Field pid=process.getClass().getDeclaredField("pid");
                        pid.setAccessible(true);
                        android.system.Os.kill(pid.getInt(process), android.system.OsConstants.SIGSTOP);
                        out("FORCED_STOP "+name);
                    } else {
                        process.destroyForcibly().waitFor();
                        out("FORCED_EXIT "+name);
                    }
                }
            }
            start=ms();
            infer.invoke(job,(Object[])data);
            long dt=ms()-start;
            Object current=get(engine,name);
            String backend=get(current,"backend").toString();
            String got=results(data,prior);
            out("RUN "+name+" "+i+" "+backend+" "+dt+"ms"+got);
            if (backend.equals("CPU") && !cpu.equals(got))throw new AssertionError("CPU mismatch");
            if (!inputs.equals(hash(data[0])+(prior?hash(data[1]):""))) throw new AssertionError("Input mutated");
        }
        out("HISTORY "+get(engine,"history"));
        if(stall && !get(engine,"history").toString().contains("timeout")) throw new AssertionError("No timeout");
        method(session.getClass(),"close").invoke(get(engine,name));
        out("PASS "+name);
    }
    public static void main(String[] a){ Packed.main(a); }
}
