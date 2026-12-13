.class public final synthetic Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/NdkCaptureSession;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lcom/prismraw/camera/NdkCaptureSession$Frame;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/NdkCaptureSession;JLcom/prismraw/camera/NdkCaptureSession$Frame;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda0;->f$0:Lcom/prismraw/camera/NdkCaptureSession;

    iput-wide p2, p0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda0;->f$1:J

    iput-object p4, p0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda0;->f$2:Lcom/prismraw/camera/NdkCaptureSession$Frame;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda0;->f$0:Lcom/prismraw/camera/NdkCaptureSession;

    iget-wide v1, p0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda0;->f$1:J

    iget-object v3, p0, Lcom/prismraw/camera/NdkCaptureSession$$ExternalSyntheticLambda0;->f$2:Lcom/prismraw/camera/NdkCaptureSession$Frame;

    invoke-virtual {v0, v1, v2, v3}, Lcom/prismraw/camera/NdkCaptureSession;->lambda$onFrame$0$com-prismraw-camera-NdkCaptureSession(JLcom/prismraw/camera/NdkCaptureSession$Frame;)V

    return-void
.end method
