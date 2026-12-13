.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda43;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/graphics/SurfaceTexture;

.field public final synthetic f$3:I

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;ILandroid/graphics/SurfaceTexture;IZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda43;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda43;->f$1:I

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda43;->f$2:Landroid/graphics/SurfaceTexture;

    iput p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda43;->f$3:I

    iput-boolean p5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda43;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda43;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda43;->f$1:I

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda43;->f$2:Landroid/graphics/SurfaceTexture;

    iget v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda43;->f$3:I

    iget-boolean v4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda43;->f$4:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/prismraw/camera/CameraEngine;->lambda$configure$15$com-prismraw-camera-CameraEngine(ILandroid/graphics/SurfaceTexture;IZ)V

    return-void
.end method
