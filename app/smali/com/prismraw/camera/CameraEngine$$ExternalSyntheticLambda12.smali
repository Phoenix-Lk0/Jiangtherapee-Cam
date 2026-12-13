.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Executor;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda12;->f$0:Lcom/prismraw/camera/CameraEngine;

    return-void
.end method


# virtual methods
.method public final execute(Ljava/lang/Runnable;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda12;->f$0:Lcom/prismraw/camera/CameraEngine;

    invoke-virtual {v0, p1}, Lcom/prismraw/camera/CameraEngine;->lambda$configure$22$com-prismraw-camera-CameraEngine(Ljava/lang/Runnable;)V

    return-void
.end method
