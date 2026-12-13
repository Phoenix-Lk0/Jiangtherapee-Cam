.class Lcom/prismraw/camera/CameraEngine$4;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "CameraEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/prismraw/camera/CameraEngine;->configure(ILandroid/graphics/SurfaceTexture;IZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/prismraw/camera/CameraEngine;

.field final synthetic val$actualSize:Landroid/util/Size;

.field final synthetic val$attempt:Landroid/media/ImageReader;

.field final synthetic val$retry:Ljava/lang/Runnable;

.field final synthetic val$sessionRejected:Ljava/util/function/Consumer;

.field final synthetic val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;

.field final synthetic val$texture:Landroid/graphics/SurfaceTexture;

.field final synthetic val$token:I

.field final synthetic val$useLogicalOutputs:Z


# direct methods
.method constructor <init>(Lcom/prismraw/camera/CameraEngine;ILandroid/media/ImageReader;ZLcom/prismraw/camera/CameraCatalog$Stream;Landroid/graphics/SurfaceTexture;Landroid/util/Size;Ljava/lang/Runnable;Ljava/util/function/Consumer;)V
    .locals 0

    .line 723
    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    iput p2, p0, Lcom/prismraw/camera/CameraEngine$4;->val$token:I

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$4;->val$attempt:Landroid/media/ImageReader;

    iput-boolean p4, p0, Lcom/prismraw/camera/CameraEngine$4;->val$useLogicalOutputs:Z

    iput-object p5, p0, Lcom/prismraw/camera/CameraEngine$4;->val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;

    iput-object p6, p0, Lcom/prismraw/camera/CameraEngine$4;->val$texture:Landroid/graphics/SurfaceTexture;

    iput-object p7, p0, Lcom/prismraw/camera/CameraEngine$4;->val$actualSize:Landroid/util/Size;

    iput-object p8, p0, Lcom/prismraw/camera/CameraEngine$4;->val$retry:Ljava/lang/Runnable;

    iput-object p9, p0, Lcom/prismraw/camera/CameraEngine$4;->val$sessionRejected:Ljava/util/function/Consumer;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onConfigured$0$com-prismraw-camera-CameraEngine$4(ILandroid/graphics/SurfaceTexture;)V
    .locals 3

    .line 749
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$3700(Lcom/prismraw/camera/CameraEngine;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v0, p1, p2, v1, v2}, Lcom/prismraw/camera/CameraEngine;->access$400(Lcom/prismraw/camera/CameraEngine;ILandroid/graphics/SurfaceTexture;IZ)V

    return-void
.end method

.method public onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 1

    .line 757
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    .line 758
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$4;->val$sessionRejected:Ljava/util/function/Consumer;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 759
    return-void
.end method

.method public onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 8

    .line 725
    iget v0, p0, Lcom/prismraw/camera/CameraEngine$4;->val$token:I

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$100(Lcom/prismraw/camera/CameraEngine;)I

    move-result v1

    if-ne v0, v1, :cond_7

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$800(Lcom/prismraw/camera/CameraEngine;)Landroid/media/ImageReader;

    move-result-object v0

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->val$attempt:Landroid/media/ImageReader;

    if-ne v0, v1, :cond_7

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$2100(Lcom/prismraw/camera/CameraEngine;)I

    move-result v0

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$2200(Lcom/prismraw/camera/CameraEngine;)I

    move-result v1

    if-eq v0, v1, :cond_0

    goto/16 :goto_4

    .line 726
    :cond_0
    iget-boolean v0, p0, Lcom/prismraw/camera/CameraEngine$4;->val$useLogicalOutputs:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$2300(Lcom/prismraw/camera/CameraEngine;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 728
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$1400(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/CameraEngine$Lens;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/prismraw/camera/CameraEngine;->access$2400(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/CameraEngine$Lens;)Lcom/prismraw/camera/CameraEngine$Lens;

    move-result-object v0

    .line 729
    if-eqz v0, :cond_1

    .line 730
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    .line 731
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->val$texture:Landroid/graphics/SurfaceTexture;

    invoke-static {p1, v0, v1}, Lcom/prismraw/camera/CameraEngine;->access$2500(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/CameraEngine$Lens;Landroid/graphics/SurfaceTexture;)V

    .line 732
    return-void

    .line 735
    :cond_1
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0, p1}, Lcom/prismraw/camera/CameraEngine;->access$2602(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;

    .line 737
    :try_start_0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;

    invoke-static {v0, v1}, Lcom/prismraw/camera/CameraEngine;->access$2702(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/CameraCatalog$Stream;)Lcom/prismraw/camera/CameraCatalog$Stream;

    .line 738
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-boolean v1, p0, Lcom/prismraw/camera/CameraEngine$4;->val$useLogicalOutputs:Z

    invoke-static {v0, v1}, Lcom/prismraw/camera/CameraEngine;->access$1702(Lcom/prismraw/camera/CameraEngine;Z)Z

    .line 739
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;

    iget-boolean v0, v0, Lcom/prismraw/camera/CameraCatalog$Stream;->remosaic:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 740
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->isReprocessable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 741
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->getInputSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/media/ImageWriter;->newInstance(Landroid/view/Surface;I)Landroid/media/ImageWriter;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/prismraw/camera/CameraEngine;->access$2802(Lcom/prismraw/camera/CameraEngine;Landroid/media/ImageWriter;)Landroid/media/ImageWriter;

    goto :goto_0

    .line 740
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "\u786c\u4ef6\u91cd\u6392\u4f1a\u8bdd\u4e0d\u53ef\u7528"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 743
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v2, v1}, Lcom/prismraw/camera/CameraEngine;->access$3000(Lcom/prismraw/camera/CameraEngine;I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/prismraw/camera/CameraEngine;->access$2902(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/CaptureRequest$Builder;)Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 744
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$2900(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;

    invoke-virtual {v1}, Lcom/prismraw/camera/CameraCatalog$Stream;->rawViewfinder()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->val$attempt:Landroid/media/ImageReader;

    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v1

    goto :goto_1

    :cond_4
    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$3100(Lcom/prismraw/camera/CameraEngine;)Landroid/view/Surface;

    move-result-object v1

    :goto_1
    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 745
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$3200(Lcom/prismraw/camera/CameraEngine;)Landroid/media/ImageReader;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$2900(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$3200(Lcom/prismraw/camera/CameraEngine;)Landroid/media/ImageReader;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 746
    :cond_5
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$2900(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/prismraw/camera/CameraEngine;->access$3300(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/CaptureRequest$Builder;)V

    .line 747
    iget-boolean v0, p0, Lcom/prismraw/camera/CameraEngine$4;->val$useLogicalOutputs:Z

    if-eqz v0, :cond_6

    .line 748
    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v3, p0, Lcom/prismraw/camera/CameraEngine$4;->val$attempt:Landroid/media/ImageReader;

    iget-object v4, p0, Lcom/prismraw/camera/CameraEngine$4;->val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;

    iget-object v5, p0, Lcom/prismraw/camera/CameraEngine$4;->val$actualSize:Landroid/util/Size;

    iget-object v6, p0, Lcom/prismraw/camera/CameraEngine$4;->val$retry:Ljava/lang/Runnable;

    iget v0, p0, Lcom/prismraw/camera/CameraEngine$4;->val$token:I

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$4;->val$texture:Landroid/graphics/SurfaceTexture;

    new-instance v7, Lcom/prismraw/camera/CameraEngine$4$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0, v0, v2}, Lcom/prismraw/camera/CameraEngine$4$$ExternalSyntheticLambda0;-><init>(Lcom/prismraw/camera/CameraEngine$4;ILandroid/graphics/SurfaceTexture;)V

    move-object v2, p1

    invoke-static/range {v1 .. v7}, Lcom/prismraw/camera/CameraEngine;->access$3400(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/CameraCaptureSession;Landroid/media/ImageReader;Lcom/prismraw/camera/CameraCatalog$Stream;Landroid/util/Size;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    goto :goto_2

    .line 751
    :cond_6
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object v0

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$2900(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v1

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v2}, Lcom/prismraw/camera/CameraEngine;->access$3500(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object v2

    iget-object v3, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v3}, Lcom/prismraw/camera/CameraEngine;->access$3600(Lcom/prismraw/camera/CameraEngine;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I

    .line 752
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$4;->val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$4;->val$actualSize:Landroid/util/Size;

    invoke-static {v0, v1, v2}, Lcom/prismraw/camera/CameraEngine;->access$1800(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/CameraCatalog$Stream;Landroid/util/Size;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 754
    :goto_2
    goto :goto_3

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4;->this$0:Lcom/prismraw/camera/CameraEngine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/prismraw/camera/CameraEngine;->access$2602(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$4;->val$sessionRejected:Ljava/util/function/Consumer;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 755
    :goto_3
    return-void

    .line 725
    :cond_7
    :goto_4
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    return-void
.end method
