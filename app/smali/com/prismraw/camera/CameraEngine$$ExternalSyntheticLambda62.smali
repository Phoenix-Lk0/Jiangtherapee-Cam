.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/PixelCopy$OnPixelCopyFinishedListener;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:Ljava/lang/Runnable;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/graphics/Bitmap;

.field public final synthetic f$4:Landroid/hardware/camera2/CameraCaptureSession;

.field public final synthetic f$5:J

.field public final synthetic f$6:Z

.field public final synthetic f$7:I


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;Ljava/lang/Runnable;ILandroid/graphics/Bitmap;Landroid/hardware/camera2/CameraCaptureSession;JZI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$1:Ljava/lang/Runnable;

    iput p3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$2:I

    iput-object p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$3:Landroid/graphics/Bitmap;

    iput-object p5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$4:Landroid/hardware/camera2/CameraCaptureSession;

    iput-wide p6, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$5:J

    iput-boolean p8, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$6:Z

    iput p9, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$7:I

    return-void
.end method


# virtual methods
.method public final onPixelCopyFinished(I)V
    .locals 10

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$1:Ljava/lang/Runnable;

    iget v2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$2:I

    iget-object v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$3:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$4:Landroid/hardware/camera2/CameraCaptureSession;

    iget-wide v5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$5:J

    iget-boolean v7, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$6:Z

    iget v8, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda62;->f$7:I

    move v9, p1

    invoke-virtual/range {v0 .. v9}, Lcom/prismraw/camera/CameraEngine;->lambda$meterN7Highlights$54$com-prismraw-camera-CameraEngine(Ljava/lang/Runnable;ILandroid/graphics/Bitmap;Landroid/hardware/camera2/CameraCaptureSession;JZII)V

    return-void
.end method
