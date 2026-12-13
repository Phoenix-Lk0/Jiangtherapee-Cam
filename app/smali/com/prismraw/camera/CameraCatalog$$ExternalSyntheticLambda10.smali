.class public final synthetic Lcom/prismraw/camera/CameraCatalog$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToDoubleFunction;


# instance fields
.field public final synthetic f$0:F


# direct methods
.method public synthetic constructor <init>(F)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/prismraw/camera/CameraCatalog$$ExternalSyntheticLambda10;->f$0:F

    return-void
.end method


# virtual methods
.method public final applyAsDouble(Ljava/lang/Object;)D
    .locals 2

    .line 0
    iget v0, p0, Lcom/prismraw/camera/CameraCatalog$$ExternalSyntheticLambda10;->f$0:F

    check-cast p1, Lcom/prismraw/camera/CameraEngine$Lens;

    invoke-static {v0, p1}, Lcom/prismraw/camera/CameraCatalog;->lambda$initialCamera$19(FLcom/prismraw/camera/CameraEngine$Lens;)D

    move-result-wide v0

    return-wide v0
.end method
