.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda68;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:J

.field public final synthetic f$2:Z

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;JZZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda68;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput-wide p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda68;->f$1:J

    iput-boolean p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda68;->f$2:Z

    iput-boolean p5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda68;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda68;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget-wide v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda68;->f$1:J

    iget-boolean v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda68;->f$2:Z

    iget-boolean v4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda68;->f$3:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/prismraw/camera/CameraEngine;->lambda$captureJsrSf$49$com-prismraw-camera-CameraEngine(JZZ)V

    return-void
.end method
