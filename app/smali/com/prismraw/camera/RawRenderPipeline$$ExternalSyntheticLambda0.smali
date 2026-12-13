.class public final synthetic Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/RawRenderPipeline;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Lcom/prismraw/camera/EditRecipe;

.field public final synthetic f$3:Lcom/prismraw/camera/RenderPipeline$Callback;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/RawRenderPipeline;Landroid/net/Uri;Lcom/prismraw/camera/EditRecipe;Lcom/prismraw/camera/RenderPipeline$Callback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda0;->f$0:Lcom/prismraw/camera/RawRenderPipeline;

    iput-object p2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda0;->f$2:Lcom/prismraw/camera/EditRecipe;

    iput-object p4, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda0;->f$3:Lcom/prismraw/camera/RenderPipeline$Callback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda0;->f$0:Lcom/prismraw/camera/RawRenderPipeline;

    iget-object v1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda0;->f$2:Lcom/prismraw/camera/EditRecipe;

    iget-object v3, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda0;->f$3:Lcom/prismraw/camera/RenderPipeline$Callback;

    invoke-virtual {v0, v1, v2, v3}, Lcom/prismraw/camera/RawRenderPipeline;->lambda$exportJpeg$7$com-prismraw-camera-RawRenderPipeline(Landroid/net/Uri;Lcom/prismraw/camera/EditRecipe;Lcom/prismraw/camera/RenderPipeline$Callback;)V

    return-void
.end method
