.class Lcom/prismraw/camera/CameraEngine$2;
.super Ljava/lang/Object;
.source "CameraEngine.java"

# interfaces
.implements Lcom/prismraw/camera/NdkCaptureSession$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/prismraw/camera/CameraEngine;->openNdkStream(ILandroid/graphics/SurfaceTexture;Lcom/prismraw/camera/CameraCatalog$Stream;Z)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/prismraw/camera/CameraEngine;

.field final synthetic val$attempt:Landroid/media/ImageReader;

.field final synthetic val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;

.field final synthetic val$texture:Landroid/graphics/SurfaceTexture;

.field final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/prismraw/camera/CameraEngine;ILandroid/media/ImageReader;Landroid/graphics/SurfaceTexture;Lcom/prismraw/camera/CameraCatalog$Stream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 404
    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    iput p2, p0, Lcom/prismraw/camera/CameraEngine$2;->val$token:I

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$2;->val$attempt:Landroid/media/ImageReader;

    iput-object p4, p0, Lcom/prismraw/camera/CameraEngine$2;->val$texture:Landroid/graphics/SurfaceTexture;

    iput-object p5, p0, Lcom/prismraw/camera/CameraEngine$2;->val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(IJ)V
    .locals 2

    .line 411
    iget v0, p0, Lcom/prismraw/camera/CameraEngine$2;->val$token:I

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$100(Lcom/prismraw/camera/CameraEngine;)I

    move-result v1

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$2;->val$attempt:Landroid/media/ImageReader;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$800(Lcom/prismraw/camera/CameraEngine;)Landroid/media/ImageReader;

    move-result-object v1

    if-eq v0, v1, :cond_0

    goto :goto_1

    .line 412
    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-eqz v0, :cond_1

    .line 413
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$900(Lcom/prismraw/camera/CameraEngine;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$1000(Lcom/prismraw/camera/CameraEngine;)J

    move-result-wide v0

    cmp-long p2, p2, v0

    if-nez p2, :cond_2

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "RAW \u91c7\u96c6\u5931\u8d25\uff08"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\uff09"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    goto :goto_0

    .line 415
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "NDK device error "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " for "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$1400(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/CameraEngine$Lens;

    move-result-object p2

    invoke-virtual {p2}, Lcom/prismraw/camera/CameraEngine$Lens;->routeId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "JCamCamera"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget p2, p0, Lcom/prismraw/camera/CameraEngine$2;->val$token:I

    iget-object p3, p0, Lcom/prismraw/camera/CameraEngine$2;->val$texture:Landroid/graphics/SurfaceTexture;

    invoke-static {p1, p2, p3}, Lcom/prismraw/camera/CameraEngine;->access$1500(Lcom/prismraw/camera/CameraEngine;ILandroid/graphics/SurfaceTexture;)V

    .line 418
    :cond_2
    :goto_0
    return-void

    .line 411
    :cond_3
    :goto_1
    return-void
.end method

.method public onFrame(JLcom/prismraw/camera/NdkCaptureSession$Frame;)V
    .locals 2

    .line 406
    iget v0, p0, Lcom/prismraw/camera/CameraEngine$2;->val$token:I

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$100(Lcom/prismraw/camera/CameraEngine;)I

    move-result v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$2;->val$attempt:Landroid/media/ImageReader;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$800(Lcom/prismraw/camera/CameraEngine;)Landroid/media/ImageReader;

    move-result-object v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$900(Lcom/prismraw/camera/CameraEngine;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$1000(Lcom/prismraw/camera/CameraEngine;)J

    move-result-wide v0

    cmp-long p1, p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    .line 407
    :cond_0
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1, p3}, Lcom/prismraw/camera/CameraEngine;->access$1102(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/NdkCaptureSession$Frame;)Lcom/prismraw/camera/NdkCaptureSession$Frame;

    .line 408
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$1200(Lcom/prismraw/camera/CameraEngine;)V

    .line 409
    return-void

    .line 406
    :cond_1
    :goto_0
    return-void
.end method

.method public onPreview(JJJIFIIII[I[F[F)V
    .locals 20

    .line 422
    move-object/from16 v0, p0

    iget v1, v0, Lcom/prismraw/camera/CameraEngine$2;->val$token:I

    iget-object v2, v0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v2}, Lcom/prismraw/camera/CameraEngine;->access$100(Lcom/prismraw/camera/CameraEngine;)I

    move-result v2

    if-ne v1, v2, :cond_3

    iget-object v1, v0, Lcom/prismraw/camera/CameraEngine$2;->val$attempt:Landroid/media/ImageReader;

    iget-object v2, v0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v2}, Lcom/prismraw/camera/CameraEngine;->access$800(Lcom/prismraw/camera/CameraEngine;)Landroid/media/ImageReader;

    move-result-object v2

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 423
    :cond_0
    iget-object v1, v0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$1600(Lcom/prismraw/camera/CameraEngine;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 424
    iget-object v1, v0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$200(Lcom/prismraw/camera/CameraEngine;)V

    .line 425
    iget-object v1, v0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$1700(Lcom/prismraw/camera/CameraEngine;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "NDK logical outputs verified for physical camera "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v2}, Lcom/prismraw/camera/CameraEngine;->access$1400(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/CameraEngine$Lens;

    move-result-object v2

    iget-object v2, v2, Lcom/prismraw/camera/CameraEngine$Lens;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "JCamCamera"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    :cond_1
    iget-object v1, v0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v2, v0, Lcom/prismraw/camera/CameraEngine$2;->val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;

    iget-object v3, v0, Lcom/prismraw/camera/CameraEngine$2;->val$stream:Lcom/prismraw/camera/CameraCatalog$Stream;

    iget-object v3, v3, Lcom/prismraw/camera/CameraCatalog$Stream;->raw:Landroid/util/Size;

    invoke-static {v1, v2, v3}, Lcom/prismraw/camera/CameraEngine;->access$1800(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/CameraCatalog$Stream;Landroid/util/Size;)V

    .line 428
    :cond_2
    iget-object v4, v0, Lcom/prismraw/camera/CameraEngine$2;->this$0:Lcom/prismraw/camera/CameraEngine;

    move-wide/from16 v5, p1

    move-wide/from16 v7, p3

    move-wide/from16 v9, p5

    move/from16 v11, p7

    move/from16 v12, p8

    move/from16 v13, p9

    move/from16 v14, p10

    move/from16 v15, p11

    move/from16 v16, p12

    move-object/from16 v17, p13

    move-object/from16 v18, p14

    move-object/from16 v19, p15

    invoke-static/range {v4 .. v19}, Lcom/prismraw/camera/CameraEngine;->access$1900(Lcom/prismraw/camera/CameraEngine;JJJIFIIII[I[F[F)V

    .line 430
    return-void

    .line 422
    :cond_3
    :goto_0
    return-void
.end method
