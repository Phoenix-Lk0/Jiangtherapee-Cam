.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:Lcom/prismraw/camera/RawStore$Saved;

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/RawStore$Saved;ILjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda22;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda22;->f$1:Lcom/prismraw/camera/RawStore$Saved;

    iput p3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda22;->f$2:I

    iput-object p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda22;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda22;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda22;->f$1:Lcom/prismraw/camera/RawStore$Saved;

    iget v2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda22;->f$2:I

    iget-object v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda22;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/prismraw/camera/CameraEngine;->lambda$finishVivoHdrIfReady$46$com-prismraw-camera-CameraEngine(Lcom/prismraw/camera/RawStore$Saved;ILjava/lang/String;)V

    return-void
.end method
