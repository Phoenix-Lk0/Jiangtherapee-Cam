.class public final synthetic Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/RawRenderPipeline;

.field public final synthetic f$1:Landroid/graphics/Bitmap;

.field public final synthetic f$2:Lcom/prismraw/camera/RawRenderPipeline$Prepared;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/RawRenderPipeline;Landroid/graphics/Bitmap;Lcom/prismraw/camera/RawRenderPipeline$Prepared;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda2;->f$0:Lcom/prismraw/camera/RawRenderPipeline;

    iput-object p2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda2;->f$1:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda2;->f$2:Lcom/prismraw/camera/RawRenderPipeline$Prepared;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda2;->f$0:Lcom/prismraw/camera/RawRenderPipeline;

    iget-object v1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda2;->f$1:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda2;->f$2:Lcom/prismraw/camera/RawRenderPipeline$Prepared;

    invoke-virtual {v0, v1, v2}, Lcom/prismraw/camera/RawRenderPipeline;->lambda$prepareGpu$0$com-prismraw-camera-RawRenderPipeline(Landroid/graphics/Bitmap;Lcom/prismraw/camera/RawRenderPipeline$Prepared;)V

    return-void
.end method
