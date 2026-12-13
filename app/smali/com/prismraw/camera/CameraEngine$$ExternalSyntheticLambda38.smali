.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda38;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:Lcom/prismraw/camera/CameraEngine$Lens;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/CameraEngine$Lens;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda38;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda38;->f$1:Lcom/prismraw/camera/CameraEngine$Lens;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda38;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda38;->f$1:Lcom/prismraw/camera/CameraEngine$Lens;

    check-cast p1, Lcom/prismraw/camera/CameraCatalog$Stream;

    invoke-virtual {v0, v1, p1}, Lcom/prismraw/camera/CameraEngine;->lambda$directAlternative$13$com-prismraw-camera-CameraEngine(Lcom/prismraw/camera/CameraEngine$Lens;Lcom/prismraw/camera/CameraCatalog$Stream;)Z

    move-result p1

    return p1
.end method
