.class Lcom/prismraw/camera/CameraEngine$6;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "CameraEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/prismraw/camera/CameraEngine;->beginVivoHdrMetering(Landroid/hardware/camera2/CaptureRequest$Builder;Lcom/prismraw/camera/VivoHdrSchedule$Sensor;IJIJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/prismraw/camera/CameraEngine;

.field final synthetic val$metering:Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;


# direct methods
.method constructor <init>(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;)V
    .locals 0

    .line 1602
    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$6;->val$metering:Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureBufferLost(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/view/Surface;J)V
    .locals 0

    .line 1625
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p2

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$6700(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;

    move-result-object p1

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$6;->val$metering:Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    const-string p2, "AIHDR \u7f3a\u5c11\u6d4b\u5149 RAW"

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    .line 1626
    :cond_0
    return-void
.end method

.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    .line 1611
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p2

    if-ne p1, p2, :cond_2

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$6700(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;

    move-result-object p1

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$6;->val$metering:Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 1612
    :cond_0
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->val$metering:Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2, p3}, Lcom/prismraw/camera/CameraEngine;->access$3900(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/TotalCaptureResult;)Landroid/hardware/camera2/CaptureResult;

    move-result-object p2

    iput-object p2, p1, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->result:Landroid/hardware/camera2/CaptureResult;

    .line 1613
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->val$metering:Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;

    iget-object p1, p1, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->result:Landroid/hardware/camera2/CaptureResult;

    if-nez p1, :cond_1

    .line 1614
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    const-string p2, "AIHDR \u7f3a\u5c11\u6d4b\u5149 RAW \u7684\u4f20\u611f\u5668\u6570\u636e"

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    .line 1615
    return-void

    .line 1617
    :cond_1
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$6900(Lcom/prismraw/camera/CameraEngine;)V

    .line 1618
    return-void

    .line 1611
    :cond_2
    :goto_0
    return-void
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 0

    .line 1621
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p2

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$6700(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;

    move-result-object p1

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$6;->val$metering:Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    const-string p2, "AIHDR \u6d4b\u5149\u4e2d\u65ad"

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    .line 1622
    :cond_0
    return-void
.end method

.method public onCaptureSequenceAborted(Landroid/hardware/camera2/CameraCaptureSession;I)V
    .locals 0

    .line 1629
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p2

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$6700(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;

    move-result-object p1

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$6;->val$metering:Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    const-string p2, "AIHDR \u6d4b\u5149\u5df2\u4e2d\u6b62"

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    .line 1630
    :cond_0
    return-void
.end method

.method public onCaptureStarted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;JJ)V
    .locals 0

    .line 1604
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p2

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$6700(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;

    move-result-object p1

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$6;->val$metering:Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;

    if-ne p1, p2, :cond_0

    .line 1605
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->val$metering:Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;

    iput-wide p3, p1, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->timestamp:J

    .line 1606
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$6;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$6800(Lcom/prismraw/camera/CameraEngine;)J

    move-result-wide p5

    invoke-static {p5, p6, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    invoke-static {p1, p2, p3}, Lcom/prismraw/camera/CameraEngine;->access$6802(Lcom/prismraw/camera/CameraEngine;J)J

    .line 1608
    :cond_0
    return-void
.end method
