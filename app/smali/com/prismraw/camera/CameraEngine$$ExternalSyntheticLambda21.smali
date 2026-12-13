.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:J

.field public final synthetic f$2:Z

.field public final synthetic f$3:I

.field public final synthetic f$4:D


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;JZID)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda21;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput-wide p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda21;->f$1:J

    iput-boolean p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda21;->f$2:Z

    iput p5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda21;->f$3:I

    iput-wide p6, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda21;->f$4:D

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda21;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget-wide v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda21;->f$1:J

    iget-boolean v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda21;->f$2:Z

    iget v4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda21;->f$3:I

    iget-wide v5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda21;->f$4:D

    invoke-virtual/range {v0 .. v6}, Lcom/prismraw/camera/CameraEngine;->lambda$finishN7Metering$57$com-prismraw-camera-CameraEngine(JZID)V

    return-void
.end method
