.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda50;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:Landroid/hardware/camera2/CameraCaptureSession;

.field public final synthetic f$2:J

.field public final synthetic f$3:Z

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/CameraCaptureSession;JZI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda50;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda50;->f$1:Landroid/hardware/camera2/CameraCaptureSession;

    iput-wide p3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda50;->f$2:J

    iput-boolean p5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda50;->f$3:Z

    iput p6, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda50;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda50;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda50;->f$1:Landroid/hardware/camera2/CameraCaptureSession;

    iget-wide v2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda50;->f$2:J

    iget-boolean v4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda50;->f$3:Z

    iget v5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda50;->f$4:I

    invoke-virtual/range {v0 .. v5}, Lcom/prismraw/camera/CameraEngine;->lambda$meterN7Highlights$53$com-prismraw-camera-CameraEngine(Landroid/hardware/camera2/CameraCaptureSession;JZI)V

    return-void
.end method
