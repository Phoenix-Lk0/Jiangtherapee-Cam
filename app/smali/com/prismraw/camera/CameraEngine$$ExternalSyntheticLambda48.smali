.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda48;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lcom/prismraw/camera/RawStore$Saved;

.field public final synthetic f$3:Lcom/prismraw/camera/CaptureStyles$Shot;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:D


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;ZLcom/prismraw/camera/RawStore$Saved;Lcom/prismraw/camera/CaptureStyles$Shot;Ljava/lang/String;D)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda48;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput-boolean p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda48;->f$1:Z

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda48;->f$2:Lcom/prismraw/camera/RawStore$Saved;

    iput-object p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda48;->f$3:Lcom/prismraw/camera/CaptureStyles$Shot;

    iput-object p5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda48;->f$4:Ljava/lang/String;

    iput-wide p6, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda48;->f$5:D

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda48;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget-boolean v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda48;->f$1:Z

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda48;->f$2:Lcom/prismraw/camera/RawStore$Saved;

    iget-object v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda48;->f$3:Lcom/prismraw/camera/CaptureStyles$Shot;

    iget-object v4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda48;->f$4:Ljava/lang/String;

    iget-wide v5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda48;->f$5:D

    invoke-virtual/range {v0 .. v6}, Lcom/prismraw/camera/CameraEngine;->lambda$tryWrite$70$com-prismraw-camera-CameraEngine(ZLcom/prismraw/camera/RawStore$Saved;Lcom/prismraw/camera/CaptureStyles$Shot;Ljava/lang/String;D)V

    return-void
.end method
