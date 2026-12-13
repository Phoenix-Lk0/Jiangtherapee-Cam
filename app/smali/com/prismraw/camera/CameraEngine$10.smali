.class Lcom/prismraw/camera/CameraEngine$10;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "CameraEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/prismraw/camera/CameraEngine;->submitRemosaic(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/prismraw/camera/CameraEngine;

.field final synthetic val$shot:J

.field final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/prismraw/camera/CameraEngine;IJ)V
    .locals 0

    .line 2326
    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$10;->this$0:Lcom/prismraw/camera/CameraEngine;

    iput p2, p0, Lcom/prismraw/camera/CameraEngine$10;->val$token:I

    iput-wide p3, p0, Lcom/prismraw/camera/CameraEngine$10;->val$shot:J

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 4

    .line 2328
    iget p2, p0, Lcom/prismraw/camera/CameraEngine$10;->val$token:I

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$10;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$100(Lcom/prismraw/camera/CameraEngine;)I

    move-result v0

    if-ne p2, v0, :cond_3

    iget-wide v0, p0, Lcom/prismraw/camera/CameraEngine$10;->val$shot:J

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$10;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$1000(Lcom/prismraw/camera/CameraEngine;)J

    move-result-wide v2

    cmp-long p2, v0, v2

    if-nez p2, :cond_3

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$10;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p2

    if-ne p1, p2, :cond_3

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$10;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$900(Lcom/prismraw/camera/CameraEngine;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 2329
    :cond_0
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$10;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$7900(Lcom/prismraw/camera/CameraEngine;)Ljava/lang/Long;

    move-result-object p1

    sget-object p2, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Landroid/hardware/camera2/CaptureResult;->SENSOR_PIXEL_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 2330
    invoke-virtual {p3, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object p2, Landroid/hardware/camera2/CaptureResult;->SENSOR_RAW_BINNING_FACTOR_USED:Landroid/hardware/camera2/CaptureResult$Key;

    .line 2331
    invoke-virtual {p3, p2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 2334
    :cond_1
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$10;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1, p3}, Lcom/prismraw/camera/CameraEngine;->access$7602(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/CaptureResult;)Landroid/hardware/camera2/CaptureResult;

    .line 2335
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$10;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$7800(Lcom/prismraw/camera/CameraEngine;)V

    .line 2336
    return-void

    .line 2332
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$10;->this$0:Lcom/prismraw/camera/CameraEngine;

    const-string p2, "\u786c\u4ef6\u91cd\u6392\u7ed3\u679c\u65e0\u6548\uff0c\u672a\u4fdd\u5b58 DNG"

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    return-void

    .line 2328
    :cond_3
    :goto_1
    return-void
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 2

    .line 2338
    iget p2, p0, Lcom/prismraw/camera/CameraEngine$10;->val$token:I

    iget-object p3, p0, Lcom/prismraw/camera/CameraEngine$10;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p3}, Lcom/prismraw/camera/CameraEngine;->access$100(Lcom/prismraw/camera/CameraEngine;)I

    move-result p3

    if-ne p2, p3, :cond_0

    iget-wide p2, p0, Lcom/prismraw/camera/CameraEngine$10;->val$shot:J

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$10;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$1000(Lcom/prismraw/camera/CameraEngine;)J

    move-result-wide v0

    cmp-long p2, p2, v0

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$10;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p2

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$10;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$900(Lcom/prismraw/camera/CameraEngine;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$10;->this$0:Lcom/prismraw/camera/CameraEngine;

    const-string p2, "\u786c\u4ef6\u91cd\u6392\u5931\u8d25"

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    .line 2339
    :cond_0
    return-void
.end method
