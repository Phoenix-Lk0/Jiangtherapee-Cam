.class Lcom/prismraw/camera/CameraEngine$7;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "CameraEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/prismraw/camera/CameraEngine;->submitVivoHdrRequests(Landroid/hardware/camera2/CaptureRequest$Builder;[I[Lcom/prismraw/camera/VivoHdrSchedule$CameraExposure;ZZJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/prismraw/camera/CameraEngine;

.field final synthetic val$batch:Lcom/prismraw/camera/VivoHdrBurst;

.field final synthetic val$modeName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/VivoHdrBurst;Ljava/lang/String;)V
    .locals 0

    .line 1757
    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$7;->val$batch:Lcom/prismraw/camera/VivoHdrBurst;

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$7;->val$modeName:Ljava/lang/String;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureBufferLost(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/view/Surface;J)V
    .locals 0

    .line 1779
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p2

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$7000(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/VivoHdrBurst;

    move-result-object p1

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$7;->val$batch:Lcom/prismraw/camera/VivoHdrBurst;

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/prismraw/camera/CameraEngine$7;->val$modeName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u7f3a\u5c11 RAW \u5e27"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    .line 1780
    :cond_0
    return-void
.end method

.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 1

    .line 1762
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object v0

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$7000(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/VivoHdrBurst;

    move-result-object p1

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$7;->val$batch:Lcom/prismraw/camera/VivoHdrBurst;

    if-eq p1, v0, :cond_0

    goto :goto_1

    .line 1763
    :cond_0
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1, p3}, Lcom/prismraw/camera/CameraEngine;->access$3900(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/TotalCaptureResult;)Landroid/hardware/camera2/CaptureResult;

    move-result-object p1

    .line 1764
    if-nez p1, :cond_1

    .line 1765
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/prismraw/camera/CameraEngine$7;->val$modeName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u7f3a\u5c11\u7269\u7406\u4f20\u611f\u5668\u7ed3\u679c"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    .line 1766
    return-void

    .line 1769
    :cond_1
    :try_start_0
    iget-object p3, p0, Lcom/prismraw/camera/CameraEngine$7;->val$batch:Lcom/prismraw/camera/VivoHdrBurst;

    invoke-virtual {p2}, Landroid/hardware/camera2/CaptureRequest;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p3, p2, p1}, Lcom/prismraw/camera/VivoHdrBurst;->result(ILandroid/hardware/camera2/CaptureResult;)V

    .line 1770
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$7100(Lcom/prismraw/camera/CameraEngine;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1773
    goto :goto_0

    .line 1771
    :catch_0
    move-exception p1

    .line 1772
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$7;->val$modeName:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " \u8fde\u62cd\u5931\u8d25\uff1a"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    .line 1774
    :goto_0
    return-void

    .line 1762
    :cond_2
    :goto_1
    return-void
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 0

    .line 1776
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p2

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$7000(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/VivoHdrBurst;

    move-result-object p1

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$7;->val$batch:Lcom/prismraw/camera/VivoHdrBurst;

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/prismraw/camera/CameraEngine$7;->val$modeName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u8fde\u62cd\u4e2d\u65ad"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    .line 1777
    :cond_0
    return-void
.end method

.method public onCaptureSequenceAborted(Landroid/hardware/camera2/CameraCaptureSession;I)V
    .locals 1

    .line 1782
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p2

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$7000(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/VivoHdrBurst;

    move-result-object p1

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$7;->val$batch:Lcom/prismraw/camera/VivoHdrBurst;

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$7;->val$modeName:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u8fde\u62cd\u5df2\u4e2d\u6b62"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$1300(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    .line 1783
    :cond_0
    return-void
.end method

.method public onCaptureStarted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;JJ)V
    .locals 0

    .line 1759
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$2600(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p2

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$7;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2}, Lcom/prismraw/camera/CameraEngine;->access$6800(Lcom/prismraw/camera/CameraEngine;)J

    move-result-wide p5

    invoke-static {p5, p6, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    invoke-static {p1, p2, p3}, Lcom/prismraw/camera/CameraEngine;->access$6802(Lcom/prismraw/camera/CameraEngine;J)J

    .line 1760
    :cond_0
    return-void
.end method
