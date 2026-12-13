package com.prismraw.camera;

import android.app.*;
import android.content.*;
import android.database.Cursor;
import android.graphics.*;
import android.net.Uri;
import android.os.*;
import android.provider.OpenableColumns;
import android.view.*;
import android.widget.*;
import java.util.Locale;
import java.util.concurrent.*;

/** Original photo preview and JTL development. */
public final class FilterLibraryActivity extends Activity {
 private Uri source;
 private boolean raw, jpeg;
 private String mode, name = "";
 private int decodeEpoch;
 private ImageView preview;
 private TextView status, filename;
 private LinearLayout modes, choices;
 private final Handler main = new Handler(Looper.getMainLooper());
 private final ExecutorService decoder = Executors.newSingleThreadExecutor();

 private int dp(float n){return Ui.dp(this,n);}
 private TextView text(String s,int n,int color){return Ui.text(this,s,n,color);}

 @Override public void onCreate(Bundle state) {
  super.onCreate(state);
  mode = getIntent().getStringExtra("mode");
  source = getIntent().getParcelableExtra("source");
  if (state != null) {
   mode = state.getString("mode", mode);
   String savedSource = state.getString("source", "");
   if (!savedSource.isEmpty()) source = Uri.parse(savedSource);
  }
  if (source != null) describe();
  if (!"jtl".equals(mode) && !"none".equals(mode)) mode = source == null || raw || jpeg ? "jtl" : "none";
  build();
  if (source != null) show(source, raw);
  renderModes();
 }

 @Override protected void onSaveInstanceState(Bundle state) {
  super.onSaveInstanceState(state);
  state.putString("mode", mode);
  state.putString("source", source == null ? "" : source.toString());
 }

 private void build(){Ui.window(this,true);LinearLayout root=Ui.column(this);root.setBackgroundColor(0xff111111);Ui.insets(this,root,16);LinearLayout top=Ui.row(this);top.addView(Ui.iconButton(this,"back","返回照片",true,v->finish()),new LinearLayout.LayoutParams(dp(44),dp(52)));TextView title=text("滤镜库",24,Ui.FOREGROUND);top.addView(title,new LinearLayout.LayoutParams(0,dp(56),1));root.addView(top);Button none=Ui.button(this,"无滤镜",false,true,v->{mode="none";renderModes();});none.setContentDescription("无滤镜");root.addView(none,new LinearLayout.LayoutParams(-1,dp(44)));modes=Ui.row(this);modes.setPadding(0,dp(6),0,dp(12));root.addView(modes);
  preview=new ImageView(this);preview.setScaleType(ImageView.ScaleType.FIT_CENTER);preview.setBackground(Ui.shape(this,0xff1b1b1b,14));root.addView(preview,new LinearLayout.LayoutParams(-1,0,1));filename=text("选择照片",12,Ui.DIM);filename.setSingleLine();filename.setEllipsize(android.text.TextUtils.TruncateAt.MIDDLE);filename.setPadding(0,dp(12),0,dp(6));root.addView(filename);status=text("",14,Ui.FOREGROUND);status.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);root.addView(status,new LinearLayout.LayoutParams(-1,dp(56)));choices=Ui.column(this);root.addView(choices);
  Button pick=Ui.button(this,"选择照片",false,true,v->{Intent i=new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("image/*");startActivityForResult(i,821);});root.addView(pick,new LinearLayout.LayoutParams(-1,dp(48)));setContentView(root);}
 private void describe(){
  raw=false; jpeg=false; name="";
  String mime=null;
  try { mime=getContentResolver().getType(source); }
  catch(SecurityException ignored) {}
  try(Cursor cursor=getContentResolver().query(source,new String[]{OpenableColumns.DISPLAY_NAME},null,null,null)){
   if(cursor!=null&&cursor.moveToFirst()&&!cursor.isNull(0))name=cursor.getString(0);
  }catch(SecurityException|UnsupportedOperationException ignored) {}
  raw="image/x-adobe-dng".equals(mime)||name.toLowerCase(Locale.ROOT).endsWith(".dng");
  jpeg=JtlWorker.isJpeg(mime,name);
 }
 private void renderModes() {
  modes.removeAllViews();
  boolean jtl = "jtl".equals(mode);
  Button jtlMode = Ui.button(this, "JTL", jtl, true, v -> {
   mode = "jtl";
   renderModes();
  });
  jtlMode.setTag("filter_mode_jtl");
  jtlMode.setSelected(jtl);
  modes.addView(jtlMode, new LinearLayout.LayoutParams(-1, dp(46)));
  filename.setText(source == null ? "尚未选择照片" : name.isEmpty() ? "已选择照片" : name);
  choices.removeAllViews();
  if (!jtl) {
   status.setText("无滤镜 · 原图");
   return;
  }
  status.setText(jpeg ? "JPEG · 本地显影"
    : raw ? "原始 DNG · 本地显影" : "请选择 RAW 或 JPEG 照片");
  choices.addView(text("JTL 本地显影", 17, Ui.FOREGROUND));
  TextView detail = text("选择生动或经典，继续调整并保存成片", 12, Ui.DIM);
  detail.setPadding(0, dp(5), 0, dp(10));
  choices.addView(detail);
  LinearLayout row = Ui.row(this);
  for (String profile : new String[]{"vivid", "classic"}) {
   boolean vivid = "vivid".equals(profile);
   Button key = Ui.button(this, vivid ? "生动" : "经典", false, true, v ->
       startActivity(new Intent(this, ColorActivity.class).putExtra("source", source).putExtra("profile", profile)));
   key.setTag("jtl_" + profile);
   key.setEnabled(source != null && (raw || jpeg));
   LinearLayout.LayoutParams size = new LinearLayout.LayoutParams(0, dp(54), 1);
   if (!vivid) size.leftMargin = dp(8);
   row.addView(key, size);
  }
  choices.addView(row);
  Ui.gap(choices, 8);
 }

 private void show(Uri uri,boolean isRaw){final int token=++decodeEpoch;decoder.execute(()->{Bitmap b=null;try{b=GalleryThumbnails.decode(this,uri,isRaw,false,1200,new CancellationSignal());}catch(Exception|LinkageError ignored){}final Bitmap value=b;main.post(()->{if(!isDestroyed()&&token==decodeEpoch&&value!=null)preview.setImageBitmap(value);});});}
 @Override protected void onActivityResult(int request,int result,Intent data){super.onActivityResult(request,result,data);if(request==821&&result==RESULT_OK&&data!=null&&data.getData()!=null){source=data.getData();try{getContentResolver().takePersistableUriPermission(source,Intent.FLAG_GRANT_READ_URI_PERMISSION);}catch(SecurityException ignored){}describe();mode=raw||jpeg?"jtl":"none";show(source,raw);renderModes();}}
 @Override protected void onDestroy(){decodeEpoch++;decoder.shutdownNow();super.onDestroy();}
}
