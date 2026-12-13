.class Lcom/prismraw/camera/CameraEngine$9;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "CameraEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/prismraw/camera/CameraEngine;->captureOne(Lcom/prismraw/camera/CaptureStyles$Shot;)V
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

    .line 2289
    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    iput p2, p0, Lcom/prismraw/camera/CameraEngine$9;->val$token:I

    iput-wide p3, p0, Lcom/prismraw/camera/CameraEngine$9;->val$shot:J

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 2

    .line 2292
    iget p1, p0, Lcom/prismraw/camera/CameraEngine$9;->val$token:I

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$100(Lcom/prismraw/camera/CameraEngine;)I

    move-result p2

    if-ne p1, p2, :cond_6

    iget-wide p1, p0, Lcom/prismraw/camera/CameraEngine$9;->val$shot:J

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$1000(Lcom/prismraw/camera/CameraEngine;)J

    move-result-wide v0

    cmp-long p1, p1, v0

    if-nez p1, :cond_6

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$900(Lcom/prismraw/camera/CameraEngine;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 2293
    :cond_0
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2, p3}, Lcom/prismraw/camera/CameraEngine;->access$3900(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/TotalCaptureResult;)Landroid/hardware/camera2/CaptureResult;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$7602(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/CaptureResult;)Landroid/hardware/camera2/CaptureResult;

    .line 2294
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$7600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CaptureResult;

    move-result-object p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    const-string p2, "\u6b64\u955c\u5934\u672a\u8fd4\u56de\u5339\u914d\u7684\u7269\u7406\u4f20\u611f\u5668\u4fe1\u606f\uff0c\u8bf7\u5207\u6362\u5176\u4ed6\u955c\u5934"

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    return-void

    .line 2295
    :cond_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1f

    if-lt p1, p2, :cond_5

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$2700(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/CameraCatalog$Stream;

    move-result-object p1

    iget-boolean p1, p1, Lcom/prismraw/camera/CameraCatalog$Stream;->maximumResolution:Z

    if-eqz p1, :cond_5

    .line 2296
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$7600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CaptureResult;

    move-result-object p1

    sget-object p2, Landroid/hardware/camera2/CaptureResult;->SENSOR_PIXEL_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, p2}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 2297
    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 2298
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    const-string p2, "HAL \u672a\u8fd4\u56de\u53ef\u5199\u5165 DNG \u7684\u6700\u5927\u5206\u8fa8\u7387\u4f20\u611f\u5668\u4fe1\u606f"

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    return-void

    .line 2300
    :cond_2
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$7600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CaptureResult;

    move-result-object p1

    sget-object p2, Landroid/hardware/camera2/CaptureResult;->SENSOR_RAW_BINNING_FACTOR_USED:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, p2}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    .line 2301
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$2700(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/CameraCatalog$Stream;

    move-result-object p2

    iget-boolean p2, p2, Lcom/prismraw/camera/CameraCatalog$Stream;->remosaic:Z

    if-eqz p2, :cond_3

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p2, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 2302
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1, p3}, Lcom/prismraw/camera/CameraEngine;->access$7702(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/TotalCaptureResult;)Landroid/hardware/camera2/TotalCaptureResult;

    goto :goto_0

    .line 2303
    :cond_3
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object p2, Landroid/hardware/camera2/CaptureResult;->SENSOR_RAW_BINNING_FACTOR_USED:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 2304
    :cond_4
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    const-string p2, "\u6b64\u8f93\u51fa\u4ecd\u662f\u4f20\u611f\u5668\u5206\u7ec4 CFA\uff0c\u4e0d\u80fd\u4fdd\u5b58\u4e3a\u6807\u51c6 Bayer DNG"

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    return-void

    .line 2307
    :cond_5
    :goto_0
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$7800(Lcom/prismraw/camera/CameraEngine;)V

    .line 2308
    return-void

    .line 2292
    :cond_6
    :goto_1
    return-void
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 2

    .line 2309
    iget p1, p0, Lcom/prismraw/camera/CameraEngine$9;->val$token:I

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$100(Lcom/prismraw/camera/CameraEngine;)I

    move-result p2

    if-ne p1, p2, :cond_0

    iget-wide p1, p0, Lcom/prismraw/camera/CameraEngine$9;->val$shot:J

    iget-object p3, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p3}, Lcom/prismraw/camera/CameraEngine;->access$1000(Lcom/prismraw/camera/CameraEngine;)J

    move-result-wide v0

    cmp-long p1, p1, v0

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$900(Lcom/prismraw/camera/CameraEngine;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    const-string p2, "\u62cd\u6444\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5"

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onCaptureStarted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;JJ)V
    .locals 0

    .line 2290
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p2

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$9;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$6800(Lcom/prismraw/camera/CameraEngine;)J

    move-result-wide p5

    invoke-static {p5, p6, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    invoke-static {p1, p2, p3}, Lcom/prismraw/camera/CameraEngine;->access$6802(Lcom/prismraw/camera/CameraEngine;J)J

    :cond_0
    return-void
.end method
