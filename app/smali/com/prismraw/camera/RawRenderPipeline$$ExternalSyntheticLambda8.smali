.class public final synthetic Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/RawRenderPipeline;

.field public final synthetic f$1:Lcom/prismraw/camera/RenderPipeline$Callback;

.field public final synthetic f$2:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/RawRenderPipeline;Lcom/prismraw/camera/RenderPipeline$Callback;Landroid/net/Uri;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda8;->f$0:Lcom/prismraw/camera/RawRenderPipeline;

    iput-object p2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda8;->f$1:Lcom/prismraw/camera/RenderPipeline$Callback;

    iput-object p3, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda8;->f$2:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda8;->f$0:Lcom/prismraw/camera/RawRenderPipeline;

    iget-object v1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda8;->f$1:Lcom/prismraw/camera/RenderPipeline$Callback;

    iget-object v2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda8;->f$2:Landroid/net/Uri;

    invoke-virtual {v0, v1, v2}, Lcom/prismraw/camera/RawRenderPipeline;->lambda$writeJpeg$8$com-prismraw-camera-RawRenderPipeline(Lcom/prismraw/camera/RenderPipeline$Callback;Landroid/net/Uri;)V

    return-void
.end method
