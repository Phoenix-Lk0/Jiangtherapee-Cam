.class final Lcom/prismraw/camera/NdkCaptureSession$Frame;
.super Ljava/lang/Object;
.source "NdkCaptureSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/NdkCaptureSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Frame"
.end annotation


# instance fields
.field final activeSensor:Ljava/lang/String;

.field final blackLevels:[F

.field final crop:[I

.field final durationNs:J

.field final exposureNs:J

.field final focalLength:F

.field final geometry:Lcom/prismraw/camera/NdkCaptureSession$Geometry;

.field final iso:I

.field final neutral:[I

.field final physicalResult:Z

.field final rawCrop:[I

.field final rollingShutterNs:J

.field final shadingHeight:I

.field final shadingMap:[F

.field final shadingWidth:I

.field final timestamp:J

.field final whiteLevel:I


# direct methods
.method constructor <init>(JJJJIIFLjava/lang/String;Z[F[I[FII[I[ILcom/prismraw/camera/NdkCaptureSession$Geometry;)V
    .locals 3

    .line 24
    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    move-wide v1, p1

    iput-wide v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->timestamp:J

    .line 26
    move-wide v1, p3

    iput-wide v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->exposureNs:J

    .line 27
    move-wide v1, p5

    iput-wide v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->durationNs:J

    .line 28
    move-wide v1, p7

    iput-wide v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->rollingShutterNs:J

    .line 29
    move v1, p9

    iput v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->iso:I

    .line 30
    move v1, p10

    iput v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->whiteLevel:I

    .line 31
    move v1, p11

    iput v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->focalLength:F

    .line 32
    move-object v1, p12

    iput-object v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->activeSensor:Ljava/lang/String;

    .line 33
    move/from16 v1, p13

    iput-boolean v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->physicalResult:Z

    .line 34
    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->blackLevels:[F

    .line 35
    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->neutral:[I

    .line 36
    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->shadingMap:[F

    .line 37
    move/from16 v1, p17

    iput v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->shadingWidth:I

    .line 38
    move/from16 v1, p18

    iput v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->shadingHeight:I

    .line 39
    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->crop:[I

    .line 40
    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->rawCrop:[I

    .line 41
    move-object/from16 v1, p21

    iput-object v1, v0, Lcom/prismraw/camera/NdkCaptureSession$Frame;->geometry:Lcom/prismraw/camera/NdkCaptureSession$Geometry;

    .line 42
    return-void
.end method
