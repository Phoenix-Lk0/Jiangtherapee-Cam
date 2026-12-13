.class final Lcom/prismraw/camera/NdkCaptureSession$Geometry;
.super Ljava/lang/Object;
.source "NdkCaptureSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/NdkCaptureSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Geometry"
.end annotation


# instance fields
.field final aeState:I

.field final afState:I

.field final awbMode:I

.field final awbState:I

.field final distortion:[F

.field final distortionMode:I

.field final focus:F

.field final intrinsics:[F

.field final lensState:I

.field final oisMode:I

.field final oisTimestamps:[J

.field final oisX:[F

.field final oisY:[F

.field final pixelMode:I

.field final sceneFlickerHz:I

.field final videoStabilizationMode:I

.field final zoom:F


# direct methods
.method constructor <init>([IFF[F[F[J[F[F)V
    .locals 5

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    const/4 v0, 0x0

    aget v1, p1, v0

    iput v1, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->oisMode:I

    .line 55
    const/4 v1, 0x1

    aget v2, p1, v1

    iput v2, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->videoStabilizationMode:I

    .line 56
    const/4 v2, 0x2

    aget v3, p1, v2

    iput v3, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->pixelMode:I

    .line 57
    const/4 v3, 0x3

    aget v3, p1, v3

    iput v3, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->distortionMode:I

    .line 58
    const/4 v3, 0x4

    aget v4, p1, v3

    if-ne v4, v1, :cond_0

    const/16 v0, 0x32

    goto :goto_0

    :cond_0
    aget v1, p1, v3

    if-ne v1, v2, :cond_1

    const/16 v0, 0x3c

    goto :goto_0

    :cond_1
    aget v1, p1, v3

    if-ltz v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    :goto_0
    iput v0, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->sceneFlickerHz:I

    .line 59
    const/4 v0, 0x5

    aget v0, p1, v0

    iput v0, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->lensState:I

    .line 60
    const/4 v0, 0x6

    aget v0, p1, v0

    iput v0, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->afState:I

    .line 61
    const/4 v0, 0x7

    aget v0, p1, v0

    iput v0, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->aeState:I

    .line 62
    const/16 v0, 0x8

    aget v0, p1, v0

    iput v0, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->awbState:I

    .line 63
    const/16 v0, 0x9

    aget p1, p1, v0

    iput p1, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->awbMode:I

    .line 64
    iput p2, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->zoom:F

    .line 65
    iput p3, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->focus:F

    .line 66
    iput-object p4, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->distortion:[F

    .line 67
    iput-object p5, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->intrinsics:[F

    .line 68
    iput-object p6, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->oisTimestamps:[J

    .line 69
    iput-object p7, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->oisX:[F

    .line 70
    iput-object p8, p0, Lcom/prismraw/camera/NdkCaptureSession$Geometry;->oisY:[F

    .line 71
    return-void
.end method
