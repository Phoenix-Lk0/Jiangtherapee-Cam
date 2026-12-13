.class public final synthetic Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/RawRenderPipeline;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/prismraw/camera/RenderPipeline$PreviewCallback;

.field public final synthetic f$3:Ljava/lang/Throwable;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/RawRenderPipeline;ILcom/prismraw/camera/RenderPipeline$PreviewCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda7;->f$0:Lcom/prismraw/camera/RawRenderPipeline;

    iput p2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda7;->f$1:I

    iput-object p3, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda7;->f$2:Lcom/prismraw/camera/RenderPipeline$PreviewCallback;

    iput-object p4, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda7;->f$3:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda7;->f$0:Lcom/prismraw/camera/RawRenderPipeline;

    iget v1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda7;->f$1:I

    iget-object v2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda7;->f$2:Lcom/prismraw/camera/RenderPipeline$PreviewCallback;

    iget-object v3, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda7;->f$3:Ljava/lang/Throwable;

    invoke-virtual {v0, v1, v2, v3}, Lcom/prismraw/camera/RawRenderPipeline;->lambda$preview$4$com-prismraw-camera-RawRenderPipeline(ILcom/prismraw/camera/RenderPipeline$PreviewCallback;Ljava/lang/Throwable;)V

    return-void
.end method
