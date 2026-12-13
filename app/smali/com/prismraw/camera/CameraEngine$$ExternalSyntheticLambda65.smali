.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:I

.field public final synthetic f$10:Ljava/lang/Boolean;

.field public final synthetic f$11:I

.field public final synthetic f$2:Landroid/media/ImageReader;

.field public final synthetic f$3:Landroid/util/Range;

.field public final synthetic f$4:Landroid/graphics/SurfaceTexture;

.field public final synthetic f$5:I

.field public final synthetic f$6:Z

.field public final synthetic f$7:Z

.field public final synthetic f$8:Lcom/prismraw/camera/CameraCatalog$Stream;

.field public final synthetic f$9:Z


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;ILandroid/media/ImageReader;Landroid/util/Range;Landroid/graphics/SurfaceTexture;IZZLcom/prismraw/camera/CameraCatalog$Stream;ZLjava/lang/Boolean;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$1:I

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$2:Landroid/media/ImageReader;

    iput-object p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$3:Landroid/util/Range;

    iput-object p5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$4:Landroid/graphics/SurfaceTexture;

    iput p6, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$5:I

    iput-boolean p7, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$6:Z

    iput-boolean p8, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$7:Z

    iput-object p9, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$8:Lcom/prismraw/camera/CameraCatalog$Stream;

    iput-boolean p10, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$9:Z

    iput-object p11, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$10:Ljava/lang/Boolean;

    iput p12, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$11:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$1:I

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$2:Landroid/media/ImageReader;

    iget-object v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$3:Landroid/util/Range;

    iget-object v4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$4:Landroid/graphics/SurfaceTexture;

    iget v5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$5:I

    iget-boolean v6, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$6:Z

    iget-boolean v7, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$7:Z

    iget-object v8, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$8:Lcom/prismraw/camera/CameraCatalog$Stream;

    iget-boolean v9, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$9:Z

    iget-object v10, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$10:Ljava/lang/Boolean;

    iget v11, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda65;->f$11:I

    invoke-virtual/range {v0 .. v11}, Lcom/prismraw/camera/CameraEngine;->lambda$configure$18$com-prismraw-camera-CameraEngine(ILandroid/media/ImageReader;Landroid/util/Range;Landroid/graphics/SurfaceTexture;IZZLcom/prismraw/camera/CameraCatalog$Stream;ZLjava/lang/Boolean;I)V

    return-void
.end method
