.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:Lcom/prismraw/camera/CameraEngine$Lens;

.field public final synthetic f$2:Ljava/util/function/Consumer;

.field public final synthetic f$3:F

.field public final synthetic f$4:F

.field public final synthetic f$5:F


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/CameraEngine$Lens;Ljava/util/function/Consumer;FFF)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda20;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda20;->f$1:Lcom/prismraw/camera/CameraEngine$Lens;

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda20;->f$2:Ljava/util/function/Consumer;

    iput p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda20;->f$3:F

    iput p5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda20;->f$4:F

    iput p6, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda20;->f$5:F

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda20;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda20;->f$1:Lcom/prismraw/camera/CameraEngine$Lens;

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda20;->f$2:Ljava/util/function/Consumer;

    iget v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda20;->f$3:F

    iget v4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda20;->f$4:F

    iget v5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda20;->f$5:F

    invoke-virtual/range {v0 .. v5}, Lcom/prismraw/camera/CameraEngine;->lambda$focusAt$28$com-prismraw-camera-CameraEngine(Lcom/prismraw/camera/CameraEngine$Lens;Ljava/util/function/Consumer;FFF)V

    return-void
.end method
