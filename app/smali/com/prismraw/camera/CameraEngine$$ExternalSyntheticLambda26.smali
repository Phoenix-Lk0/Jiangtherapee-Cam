.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/prismraw/camera/CameraEngine$Lens;

.field public final synthetic f$3:Landroid/graphics/SurfaceTexture;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;ILcom/prismraw/camera/CameraEngine$Lens;Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda26;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda26;->f$1:I

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda26;->f$2:Lcom/prismraw/camera/CameraEngine$Lens;

    iput-object p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda26;->f$3:Landroid/graphics/SurfaceTexture;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda26;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda26;->f$1:I

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda26;->f$2:Lcom/prismraw/camera/CameraEngine$Lens;

    iget-object v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda26;->f$3:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, v1, v2, v3}, Lcom/prismraw/camera/CameraEngine;->lambda$retryOpen$11$com-prismraw-camera-CameraEngine(ILcom/prismraw/camera/CameraEngine$Lens;Landroid/graphics/SurfaceTexture;)V

    return-void
.end method
