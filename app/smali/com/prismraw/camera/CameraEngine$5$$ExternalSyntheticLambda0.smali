.class public final synthetic Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine$5;

.field public final synthetic f$1:J

.field public final synthetic f$2:Z

.field public final synthetic f$3:Z

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine$5;JZZI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda0;->f$0:Lcom/prismraw/camera/CameraEngine$5;

    iput-wide p2, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda0;->f$1:J

    iput-boolean p4, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda0;->f$2:Z

    iput-boolean p5, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda0;->f$3:Z

    iput p6, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda0;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda0;->f$0:Lcom/prismraw/camera/CameraEngine$5;

    iget-wide v1, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda0;->f$1:J

    iget-boolean v3, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda0;->f$2:Z

    iget-boolean v4, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda0;->f$3:Z

    iget v5, p0, Lcom/prismraw/camera/CameraEngine$5$$ExternalSyntheticLambda0;->f$4:I

    invoke-virtual/range {v0 .. v5}, Lcom/prismraw/camera/CameraEngine$5;->lambda$onCaptureCompleted$0$com-prismraw-camera-CameraEngine$5(JZZI)V

    return-void
.end method
