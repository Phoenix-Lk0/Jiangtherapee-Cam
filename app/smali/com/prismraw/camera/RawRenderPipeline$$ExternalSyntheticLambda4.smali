.class public final synthetic Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/RawRenderPipeline;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lcom/prismraw/camera/RawRenderPipeline$Prepared;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/RawRenderPipeline;Landroid/net/Uri;ILcom/prismraw/camera/RawRenderPipeline$Prepared;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda4;->f$0:Lcom/prismraw/camera/RawRenderPipeline;

    iput-object p2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda4;->f$1:Landroid/net/Uri;

    iput p3, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda4;->f$2:I

    iput-object p4, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda4;->f$3:Lcom/prismraw/camera/RawRenderPipeline$Prepared;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda4;->f$0:Lcom/prismraw/camera/RawRenderPipeline;

    iget-object v1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda4;->f$1:Landroid/net/Uri;

    iget v2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda4;->f$2:I

    iget-object v3, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda4;->f$3:Lcom/prismraw/camera/RawRenderPipeline$Prepared;

    invoke-virtual {v0, v1, v2, v3}, Lcom/prismraw/camera/RawRenderPipeline;->lambda$prepareGpu$2$com-prismraw-camera-RawRenderPipeline(Landroid/net/Uri;ILcom/prismraw/camera/RawRenderPipeline$Prepared;)V

    return-void
.end method
