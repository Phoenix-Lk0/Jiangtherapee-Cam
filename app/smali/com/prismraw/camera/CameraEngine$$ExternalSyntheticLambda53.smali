.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda53;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:Lcom/prismraw/camera/RawStore$Saved;

.field public final synthetic f$2:Lcom/prismraw/camera/CaptureStyles$Shot;

.field public final synthetic f$3:D


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/RawStore$Saved;Lcom/prismraw/camera/CaptureStyles$Shot;D)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda53;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda53;->f$1:Lcom/prismraw/camera/RawStore$Saved;

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda53;->f$2:Lcom/prismraw/camera/CaptureStyles$Shot;

    iput-wide p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda53;->f$3:D

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda53;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda53;->f$1:Lcom/prismraw/camera/RawStore$Saved;

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda53;->f$2:Lcom/prismraw/camera/CaptureStyles$Shot;

    iget-wide v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda53;->f$3:D

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/prismraw/camera/CameraEngine;->lambda$writeNdkIfReady$37$com-prismraw-camera-CameraEngine(Lcom/prismraw/camera/RawStore$Saved;Lcom/prismraw/camera/CaptureStyles$Shot;D)V

    return-void
.end method
