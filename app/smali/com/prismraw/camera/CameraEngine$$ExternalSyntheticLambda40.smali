.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda40;->f$0:Lcom/prismraw/camera/CameraEngine;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda40;->f$0:Lcom/prismraw/camera/CameraEngine;

    check-cast p1, Lcom/prismraw/camera/CameraCatalog$Stream;

    invoke-virtual {v0, p1}, Lcom/prismraw/camera/CameraEngine;->lambda$openWorker$5$com-prismraw-camera-CameraEngine(Lcom/prismraw/camera/CameraCatalog$Stream;)Z

    move-result p1

    return p1
.end method
