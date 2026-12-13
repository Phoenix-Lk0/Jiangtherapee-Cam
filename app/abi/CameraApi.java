// Compile-only signatures for references from Java into app/smali.
// These declarations are excluded before D8. No implementation is packaged from app/abi.
package com.prismraw.camera;

import android.app.*;
import android.content.Context;
import android.graphics.Bitmap;
import android.hardware.camera2.*;
import android.net.Uri;
import android.view.View;
import java.io.*;
import java.nio.ByteBuffer;
import org.json.JSONObject;

class MainActivity extends Activity {}
class WorkspaceActivity extends Activity {
    native void showPage(String next, boolean rootNavigation);
}
class SupportPanel {
    Activity owner;
    Dialog dialog;
    boolean closing;
    SupportPanel(Activity a, Runnable after) {}
    static native void content(Activity a, View page, boolean dark);
    native void show();
    native void update(String title, String url);
}
class RawStore {
    static class Saved {}
    static native void writeBurstFrame(JsrSfBurst burst, int index, OutputStream out) throws IOException;
    static native Saved publishFiles(Context ctx, File[] files, String[] names, JSONObject metadata) throws Exception;
    static native void audit(Context ctx, String name, JSONObject data);
    static native ByteBuffer unpackPacked(ByteBuffer src, int width, int height, int stride, int bits) throws IOException;
}
class JsrSfBurst {
    static final int SUPER_NIGHT_FRAME_COUNT = 100;
    static class Frame { int width, height; }
    Frame[] frames;
    CaptureResult[] results;
    boolean artifact;
    int orientation;
    float n7PreviewExposureScale;
    Double n7AutoEv;
    native JsrSfBurst select(int[] indices);
    native void close();
}
class JsrSfProcessor {
    static native ProcessBuilder engine(Context ctx, File job, String script, File log) throws Exception;
    static native void deleteJob(File job);
    static native void renderPreviews(File job, File request, boolean dual, Process engine, long deadline) throws Exception;
}
class RawRenderPipeline implements RenderPipeline {
    interface Prepared { void ready(Bitmap camera, JSONObject metadata, FilmEngine film); void failed(String reason); }
    RawRenderPipeline(Context c) {}
    native int exportProgress();
    native void prepareGpu(Uri source, int method, Prepared callback);
    native void cancelPreview();
    public native boolean isAvailable();
    public native void renderPreview(Uri source, EditRecipe recipe, Callback callback);
    public native void exportJpeg(Uri source, EditRecipe recipe, Callback callback);
}
