.class Lcom/prismraw/camera/CameraEngine$1Verification;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "CameraEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/prismraw/camera/CameraEngine;->startVerifiedLogicalPreview(Landroid/hardware/camera2/CameraCaptureSession;Landroid/media/ImageReader;Lcom/prismraw/camera/CameraCatalog$Stream;Landroid/util/Size;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Verification"
.end annotation


# instance fields
.field private activeId:Ljava/lang/String;

.field final synthetic this$0:Lcom/prismraw/camera/CameraEngine;

.field final synthetic val$attempt:Landroid/media/ImageReader;

.field final synthetic val$candidate:Landroid/hardware/camera2/CameraCaptureSession;

.field final synthetic val$expected:Ljava/lang/String;

.field final synthetic val$nextRoute:Ljava/lang/Runnable;

.field final synthetic val$raw:Landroid/util/Size;

.field final synthetic val$retry:Ljava/lang/Runnable;

.field final synthetic val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;


# direct methods
.method constructor <init>(Lcom/prismraw/camera/CameraEngine;Landroid/media/ImageReader;Ljava/lang/String;Lcom/prismraw/camera/CameraCatalog$Stream;Landroid/util/Size;Ljava/lang/Runnable;Landroid/hardware/camera2/CameraCaptureSession;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 865
    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->this$0:Lcom/prismraw/camera/CameraEngine;

    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$attempt:Landroid/media/ImageReader;

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$expected:Ljava/lang/String;

    iput-object p4, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;

    iput-object p5, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$raw:Landroid/util/Size;

    iput-object p6, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$retry:Ljava/lang/Runnable;

    iput-object p7, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$candidate:Landroid/hardware/camera2/CameraCaptureSession;

    iput-object p8, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$nextRoute:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 4

    .line 870
    const-string v0, "JCamCamera"

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object v1

    if-ne p1, v1, :cond_4

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$800(Lcom/prismraw/camera/CameraEngine;)Landroid/media/ImageReader;

    move-result-object v1

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$attempt:Landroid/media/ImageReader;

    if-eq v1, v2, :cond_0

    goto :goto_1

    .line 871
    :cond_0
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->LOGICAL_MULTI_CAMERA_ACTIVE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, v1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 872
    if-eqz v1, :cond_1

    iput-object v1, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->activeId:Ljava/lang/String;

    .line 873
    :cond_1
    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v2}, Lcom/prismraw/camera/CameraEngine;->access$1600(Lcom/prismraw/camera/CameraEngine;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$expected:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 875
    :try_start_0
    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;

    iget-object v3, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$raw:Landroid/util/Size;

    invoke-static {v1, v2, v3}, Lcom/prismraw/camera/CameraEngine;->access$1800(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/CameraCatalog$Stream;Landroid/util/Size;)V

    .line 876
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Logical outputs verified for physical camera "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$expected:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 882
    goto :goto_0

    .line 877
    :catch_0
    move-exception v1

    .line 878
    const-string v2, "Cannot start verified logical preview"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 879
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->this$0:Lcom/prismraw/camera/CameraEngine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/prismraw/camera/CameraEngine;->access$2602(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;

    .line 880
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    .line 881
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$retry:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 884
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$1600(Lcom/prismraw/camera/CameraEngine;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$3500(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;->onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 885
    :cond_3
    return-void

    .line 870
    :cond_4
    :goto_1
    return-void
.end method

.method timedOut()V
    .locals 2

    .line 888
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object v0

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$candidate:Landroid/hardware/camera2/CameraCaptureSession;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$800(Lcom/prismraw/camera/CameraEngine;)Landroid/media/ImageReader;

    move-result-object v0

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$attempt:Landroid/media/ImageReader;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$1600(Lcom/prismraw/camera/CameraEngine;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 889
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Logical outputs for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$expected:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " reported physical camera "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->activeId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JCamCamera"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 890
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->this$0:Lcom/prismraw/camera/CameraEngine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/prismraw/camera/CameraEngine;->access$2602(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;

    .line 891
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$candidate:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    .line 892
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->activeId:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$nextRoute:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 893
    :cond_1
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1Verification;->val$retry:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 894
    :goto_0
    return-void

    .line 888
    :cond_2
    :goto_1
    return-void
.end method
