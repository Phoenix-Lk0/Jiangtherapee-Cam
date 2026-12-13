.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/prismraw/camera/CameraCatalog$Output;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Lcom/prismraw/camera/CameraEngine$Lens;

.field public final synthetic f$5:Landroid/graphics/SurfaceTexture;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;ILcom/prismraw/camera/CameraCatalog$Output;ZLcom/prismraw/camera/CameraEngine$Lens;Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda28;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda28;->f$1:I

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda28;->f$2:Lcom/prismraw/camera/CameraCatalog$Output;

    iput-boolean p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda28;->f$3:Z

    iput-object p5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda28;->f$4:Lcom/prismraw/camera/CameraEngine$Lens;

    iput-object p6, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda28;->f$5:Landroid/graphics/SurfaceTexture;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda28;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda28;->f$1:I

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda28;->f$2:Lcom/prismraw/camera/CameraCatalog$Output;

    iget-boolean v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda28;->f$3:Z

    iget-object v4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda28;->f$4:Lcom/prismraw/camera/CameraEngine$Lens;

    iget-object v5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda28;->f$5:Landroid/graphics/SurfaceTexture;

    invoke-virtual/range {v0 .. v5}, Lcom/prismraw/camera/CameraEngine;->lambda$open$4$com-prismraw-camera-CameraEngine(ILcom/prismraw/camera/CameraCatalog$Output;ZLcom/prismraw/camera/CameraEngine$Lens;Landroid/graphics/SurfaceTexture;)V

    return-void
.end method
