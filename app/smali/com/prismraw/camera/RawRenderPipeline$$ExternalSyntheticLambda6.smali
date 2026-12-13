.class public final synthetic Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/RawRenderPipeline;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:Lcom/prismraw/camera/RenderPipeline$PreviewCallback;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:D


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/RawRenderPipeline;ILandroid/graphics/Bitmap;Lcom/prismraw/camera/RenderPipeline$PreviewCallback;Ljava/lang/String;D)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda6;->f$0:Lcom/prismraw/camera/RawRenderPipeline;

    iput p2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda6;->f$1:I

    iput-object p3, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda6;->f$2:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda6;->f$3:Lcom/prismraw/camera/RenderPipeline$PreviewCallback;

    iput-object p5, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda6;->f$4:Ljava/lang/String;

    iput-wide p6, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda6;->f$5:D

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda6;->f$0:Lcom/prismraw/camera/RawRenderPipeline;

    iget v1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda6;->f$1:I

    iget-object v2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda6;->f$2:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda6;->f$3:Lcom/prismraw/camera/RenderPipeline$PreviewCallback;

    iget-object v4, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda6;->f$4:Ljava/lang/String;

    iget-wide v5, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda6;->f$5:D

    invoke-virtual/range {v0 .. v6}, Lcom/prismraw/camera/RawRenderPipeline;->lambda$preview$3$com-prismraw-camera-RawRenderPipeline(ILandroid/graphics/Bitmap;Lcom/prismraw/camera/RenderPipeline$PreviewCallback;Ljava/lang/String;D)V

    return-void
.end method
