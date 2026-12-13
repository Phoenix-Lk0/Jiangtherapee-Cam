.class public final synthetic Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine$5;

.field public final synthetic f$1:I

.field public final synthetic f$2:J

.field public final synthetic f$3:F


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine$5;IJF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda1;->f$0:Lcom/prismraw/camera/CameraEngine$5;

    iput p2, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda1;->f$1:I

    iput-wide p3, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda1;->f$2:J

    iput p5, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda1;->f$3:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda1;->f$0:Lcom/prismraw/camera/CameraEngine$5;

    iget v1, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda1;->f$1:I

    iget-wide v2, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda1;->f$2:J

    iget v4, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda1;->f$3:F

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/prismraw/camera/CameraEngine$5;->lambda$onCaptureCompleted$1$com-prismraw-camera-CameraEngine$5(IJF)V

    return-void
.end method
