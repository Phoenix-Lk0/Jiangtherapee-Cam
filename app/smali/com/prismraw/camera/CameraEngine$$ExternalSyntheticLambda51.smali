.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:Landroid/view/Surface;

.field public final synthetic f$2:Ljava/lang/Runnable;

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/hardware/camera2/CameraCaptureSession;

.field public final synthetic f$5:J

.field public final synthetic f$6:Z

.field public final synthetic f$7:I


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;Landroid/view/Surface;Ljava/lang/Runnable;ILandroid/hardware/camera2/CameraCaptureSession;JZI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$1:Landroid/view/Surface;

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$2:Ljava/lang/Runnable;

    iput p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$3:I

    iput-object p5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$4:Landroid/hardware/camera2/CameraCaptureSession;

    iput-wide p6, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$5:J

    iput-boolean p8, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$6:Z

    iput p9, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$7:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$1:Landroid/view/Surface;

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$2:Ljava/lang/Runnable;

    iget v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$3:I

    iget-object v4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$4:Landroid/hardware/camera2/CameraCaptureSession;

    iget-wide v5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$5:J

    iget-boolean v7, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$6:Z

    iget v8, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda51;->f$7:I

    invoke-virtual/range {v0 .. v8}, Lcom/prismraw/camera/CameraEngine;->lambda$meterN7Highlights$56$com-prismraw-camera-CameraEngine(Landroid/view/Surface;Ljava/lang/Runnable;ILandroid/hardware/camera2/CameraCaptureSession;JZI)V

    return-void
.end method
