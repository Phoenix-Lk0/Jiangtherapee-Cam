.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda30;->f$0:Lcom/prismraw/camera/CameraEngine;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda30;->f$0:Lcom/prismraw/camera/CameraEngine;

    check-cast p1, Lcom/prismraw/camera/N7Htp$Fallback;

    invoke-virtual {v0, p1}, Lcom/prismraw/camera/CameraEngine;->lambda$writeN7Burst$66$com-prismraw-camera-CameraEngine(Lcom/prismraw/camera/N7Htp$Fallback;)V

    return-void
.end method
