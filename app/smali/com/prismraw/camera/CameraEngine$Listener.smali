.class interface abstract Lcom/prismraw/camera/CameraEngine$Listener;
.super Ljava/lang/Object;
.source "CameraEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/CameraEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Listener"
.end annotation


# virtual methods
.method public abstract burstSaved(Landroid/net/Uri;)V
.end method

.method public abstract cameraOpenFailed(Ljava/lang/String;)V
.end method

.method public abstract n7CaptureProgress(I)V
.end method

.method public abstract n7Fallback(Lcom/prismraw/camera/N7Htp$Fallback;)V
.end method

.method public abstract n7Finished(Ljava/lang/String;Landroid/net/Uri;)V
.end method

.method public abstract n7Progress(II)V
.end method

.method public abstract observed(IJF)V
.end method

.method public abstract opened(Lcom/prismraw/camera/CameraEngine$Lens;Landroid/util/Size;Landroid/util/Size;)V
.end method

.method public abstract rawPreview(Landroid/graphics/Bitmap;)V
.end method

.method public abstract saved(Lcom/prismraw/camera/RawStore$Saved;)V
.end method

.method public abstract singleJpegFinished(Ljava/lang/String;)V
.end method

.method public abstract state(Ljava/lang/String;Z)V
.end method
