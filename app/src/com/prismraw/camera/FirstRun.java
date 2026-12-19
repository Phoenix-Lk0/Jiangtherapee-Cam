package com.prismraw.camera;

import android.app.Activity;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.*;
import android.util.Log;
import android.view.*;
import android.widget.*;
import java.io.File;
import java.lang.ref.WeakReference;


// One process-wide sequence. The marker only changes UI latency, never authorizes a cache hit.
final class FirstRun {
    static final String TAG="JCamSetup";
    private static volatile boolean started, finished, nanoReady, nightReady, cached, cpu;
    private static volatile int step;
    private static volatile long since, end;
    private static volatile String error;
    private static WeakReference<Panel> current=new WeakReference<>(null);

    static synchronized void start(Context context) {
        if(started)return;
        Context app=context.getApplicationContext();
        since=SystemClock.elapsedRealtime();
        started=true;
        new Thread(()->prepare(app),"jcam-setup").start();
    }
    static void frame() {
        if(started&&!nanoReady&&!finished&&step==0){
            step=1;
            Log.i(TAG,"1/3 Nano "+elapsed());
        }
    }
    private static long elapsed(){return SystemClock.elapsedRealtime()-since;}
    static void prepare(Context app) {
        try {
            File dir=app.getCodeCacheDir();
            File seen=new File(dir,"setup-113-601750-"+Build.FINGERPRINT.hashCode());
            cached=seen.isFile();
            Log.i(TAG,"0/3 start cached="+cached);
            try {
                String backend=N7Htp.prepareLaunch(app);
                nanoReady=true;
                cpu=backend.contains("CPU");
                Log.i(TAG,"2/3 Nano and FrameCheck "+backend+" "+elapsed());
            } catch(Exception|LinkageError|OutOfMemoryError failure){
                error="Nano";
                Log.e(TAG,"Nano setup",failure);
            }
            step=2;
            try {
                boolean qnn=NightNet.isQnn();
                if(qnn){
                    NightNet.warm(app);
                    qnn=NightNet.awaitWarm();
                    if(!qnn)cpu=true;
                }
                if(!qnn){
                    cpu=true;
                    try(NightNet check=new NightNet(app,false)){}
                }
                nightReady=true;
                Log.i(TAG,"3/3 Night "+(qnn?"HTP":"CPU")+" "+elapsed());
            }catch(Exception|LinkageError|OutOfMemoryError failure){
                error=error==null?"Night":"Nano 和 Night";
                Log.e(TAG,"Night setup",failure);
            }
            if(nanoReady&&nightReady&&!seen.exists())try{seen.createNewFile();}
            catch(Exception e){Log.w(TAG,"setup marker",e);}
        }catch(Exception|LinkageError|OutOfMemoryError e){
            error="多帧模式";
            Log.e(TAG,"setup",e);
        }finally{
            step=3;
            end=SystemClock.elapsedRealtime();
            finished=true;
            Log.i(TAG,"finished ms="+elapsed()+" nano="+nanoReady+" night="+nightReady+" cpu="+cpu);
        }
    }
    static boolean waiting(int mode) {
        return !finished&&((mode==10&&!nanoReady)||(mode==11&&!nightReady));
    }
    static boolean hold(Activity activity,int mode){
        if(!waiting(mode))return false;
        attach(activity);
        Panel p=current.get();
        if(p!=null)p.force=true;
        return true;
    }
    static void attach(Activity activity){
        start(activity);
        Panel old=current.get();
        if(old!=null&&old.getContext()==activity)return;
        if(old!=null)old.remove();
        if(finished&&SystemClock.elapsedRealtime()>end+displayTime())return;
        Panel panel=new Panel(activity);
        current=new WeakReference<>(panel);
        panel.run();
    }
    static void detach(Activity activity){
        Panel old=current.get();
        if(old!=null&&old.getContext()==activity){
            old.remove();
            current.clear();
        }
    }
    private static long displayTime(){return error!=null||cpu?4500:950;}
    static final class Panel extends LinearLayout implements Runnable {
        final TextView title,detail;
        final ProgressBar bar;
        final Handler handler=new Handler(Looper.getMainLooper());
        boolean force;
        Panel(Context a){
            super(a);
            setOrientation(VERTICAL);
            setPadding(dp(18),dp(13),dp(18),dp(13));
            GradientDrawable bg=new GradientDrawable();
            bg.setCornerRadius(dp(18));bg.setColor(0xee191c22);
            setBackground(bg);setElevation(dp(5));
            title=new TextView(a);
            title.setTextSize(16);title.setTextColor(0xffffffff);
            title.setTypeface(Typeface.DEFAULT_BOLD);addView(title);
            bar=new ProgressBar(a,null,android.R.attr.progressBarStyleHorizontal);
            bar.setMax(3);
            bar.setProgressTintList(ColorStateList.valueOf(0xff81b7ff));
            bar.setProgressBackgroundTintList(ColorStateList.valueOf(0xff414b59));
            addView(bar,new LinearLayout.LayoutParams(-1,dp(21)));
            detail=new TextView(a);detail.setTextColor(0xffd2dae5);detail.setTextSize(13);addView(detail);
        }
        int dp(int n){return Math.round(n*getResources().getDisplayMetrics().density);}
        void remove(){
            handler.removeCallbacks(this);
            if(getParent() instanceof ViewGroup)((ViewGroup)getParent()).removeView(this);
        }
        public void run(){
            Activity a=(Activity)getContext();
            boolean done=finished;
            long now=SystemClock.elapsedRealtime();
            if(current.get()!=this||a.isDestroyed()||a.isFinishing()||(done&&now-end>=displayTime())){
                remove();return;
            }
            if(getParent()==null){
                if(done&&error==null&&!force&&cached)return;
                if(!force&&!done&&elapsed()<(cached?2400:160)){handler.postDelayed(this,100);return;}
                FrameLayout root=a.findViewById(android.R.id.content);
                if(root==null){handler.postDelayed(this,100);return;}
                int width=root.getWidth()>0?root.getWidth():getResources().getDisplayMetrics().widthPixels;
                FrameLayout.LayoutParams params=new FrameLayout.LayoutParams(Math.min(dp(346),Math.max(dp(160),width-dp(36))),-2,Gravity.TOP|Gravity.CENTER_HORIZONTAL);
                params.topMargin=Math.max(dp(72),root.getHeight()/6);
                root.addView(this,params);
            }
            render(done);
            handler.postDelayed(this,180);
        }
        void render(boolean done){
            int n=done?3:Math.min(step,2);
            bar.setProgress(n,true);
            if(done){
                title.setText(error!=null?error+" 准备失败":cpu?"已就绪 · 部分使用 CPU":"Nano 和 Night 已就绪");
                detail.setText(error!=null?"仍可使用单帧，拍摄时会重试":cpu?"多帧合成可能较慢":"现在可以拍摄");
                if(error!=null)bar.setVisibility(GONE);
            }else{
                String stage=n==0?"Nano 重建":n==1?"Nano 帧检查":"Night 夜景";
                title.setText((cached?"正在加载 ":"正在准备 ")+stage+"   "+(n+1)+" / 3");
                detail.setText((nanoReady?"可使用单帧和 Nano":"可使用单帧")+"   ·   已用 "+elapsed()/1000+" 秒");
            }
        }
    }
}