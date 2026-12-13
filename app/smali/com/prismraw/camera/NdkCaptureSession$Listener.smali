.class interface abstract Lcom/prismraw/camera/NdkCaptureSession$Listener;
.super Ljava/lang/Object;
.source "NdkCaptureSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/NdkCaptureSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Listener"
.end annotation


# virtual methods
.method public abstract onError(IJ)V
.end method

.method public abstract onFrame(JLcom/prismraw/camera/NdkCaptureSession$Frame;)V
.end method

.method public onPreview(JJJIFIIII[I[F[F)V
    .locals 0

    .line 79
    return-void
.end method
