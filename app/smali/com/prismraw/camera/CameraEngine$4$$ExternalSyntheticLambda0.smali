.class public final synthetic Lcom/prismraw/camera/CameraEngine$4$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine$4;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/graphics/SurfaceTexture;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine$4;ILandroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$4$$ExternalSyntheticLambda0;->f$0:Lcom/prismraw/camera/CameraEngine$4;

    iput p2, p0, Lcom/prismraw/camera/CameraEngine$4$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$4$$ExternalSyntheticLambda0;->f$2:Landroid/graphics/SurfaceTexture;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$4$$ExternalSyntheticLambda0;->f$0:Lcom/prismraw/camera/CameraEngine$4;

    iget v1, p0, Lcom/prismraw/camera/CameraEngine$4$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$4$$ExternalSyntheticLambda0;->f$2:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, v1, v2}, Lcom/prismraw/camera/CameraEngine$4;->lambda$onConfigured$0$com-prismraw-camera-CameraEngine$4(ILandroid/graphics/SurfaceTexture;)V

    return-void
.end method
