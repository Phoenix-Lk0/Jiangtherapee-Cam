.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda75;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:Lcom/prismraw/camera/RawStore$Saved;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/RawStore$Saved;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda75;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda75;->f$1:Lcom/prismraw/camera/RawStore$Saved;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda75;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda75;->f$1:Lcom/prismraw/camera/RawStore$Saved;

    invoke-virtual {v0, v1}, Lcom/prismraw/camera/CameraEngine;->lambda$finishVivoHdrIfReady$45$com-prismraw-camera-CameraEngine(Lcom/prismraw/camera/RawStore$Saved;)V

    return-void
.end method
