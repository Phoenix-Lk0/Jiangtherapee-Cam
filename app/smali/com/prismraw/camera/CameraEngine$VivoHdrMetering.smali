.class final Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;
.super Ljava/lang/Object;
.source "CameraEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/CameraEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VivoHdrMetering"
.end annotation


# instance fields
.field final discardThrough:J

.field image:Landroid/media/Image;

.field final request:Landroid/hardware/camera2/CaptureRequest$Builder;

.field result:Landroid/hardware/camera2/CaptureResult;

.field final sensor:Lcom/prismraw/camera/VivoHdrSchedule$Sensor;

.field final sensorRole:I

.field final shutterAt:J

.field timestamp:J


# direct methods
.method constructor <init>(Landroid/hardware/camera2/CaptureRequest$Builder;Lcom/prismraw/camera/VivoHdrSchedule$Sensor;JIJ)V
    .locals 0

    .line 1480
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1481
    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->request:Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 1482
    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->sensor:Lcom/prismraw/camera/VivoHdrSchedule$Sensor;

    .line 1483
    iput-wide p3, p0, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->discardThrough:J

    .line 1484
    iput p5, p0, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->sensorRole:I

    .line 1485
    iput-wide p6, p0, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->shutterAt:J

    .line 1486
    return-void
.end method


# virtual methods
.method accept(Landroid/media/Image;)V
    .locals 6

    .line 1489
    invoke-virtual {p1}, Landroid/media/Image;->getTimestamp()J

    move-result-wide v0

    .line 1490
    iget-wide v2, p0, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->discardThrough:J

    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    iget-wide v2, p0, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->timestamp:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_0

    iget-wide v2, p0, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->timestamp:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1494
    :cond_0
    invoke-virtual {p0}, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->closeImage()V

    .line 1495
    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->image:Landroid/media/Image;

    .line 1496
    return-void

    .line 1491
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroid/media/Image;->close()V

    .line 1492
    return-void
.end method

.method closeImage()V
    .locals 1

    .line 1499
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->image:Landroid/media/Image;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->image:Landroid/media/Image;

    invoke-virtual {v0}, Landroid/media/Image;->close()V

    .line 1500
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/prismraw/camera/CameraEngine$VivoHdrMetering;->image:Landroid/media/Image;

    .line 1501
    return-void
.end method
