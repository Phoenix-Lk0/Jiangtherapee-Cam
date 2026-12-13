.class public final synthetic Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/RawRenderPipeline;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/net/Uri;

.field public final synthetic f$3:Lcom/prismraw/camera/EditRecipe;

.field public final synthetic f$4:Lcom/prismraw/camera/NativeRaw$Cancellation;

.field public final synthetic f$5:Lcom/prismraw/camera/RenderPipeline$PreviewCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/RawRenderPipeline;ILandroid/net/Uri;Lcom/prismraw/camera/EditRecipe;Lcom/prismraw/camera/NativeRaw$Cancellation;Lcom/prismraw/camera/RenderPipeline$PreviewCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda5;->f$0:Lcom/prismraw/camera/RawRenderPipeline;

    iput p2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda5;->f$1:I

    iput-object p3, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda5;->f$2:Landroid/net/Uri;

    iput-object p4, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda5;->f$3:Lcom/prismraw/camera/EditRecipe;

    iput-object p5, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda5;->f$4:Lcom/prismraw/camera/NativeRaw$Cancellation;

    iput-object p6, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda5;->f$5:Lcom/prismraw/camera/RenderPipeline$PreviewCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda5;->f$0:Lcom/prismraw/camera/RawRenderPipeline;

    iget v1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda5;->f$1:I

    iget-object v2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda5;->f$2:Landroid/net/Uri;

    iget-object v3, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda5;->f$3:Lcom/prismraw/camera/EditRecipe;

    iget-object v4, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda5;->f$4:Lcom/prismraw/camera/NativeRaw$Cancellation;

    iget-object v5, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda5;->f$5:Lcom/prismraw/camera/RenderPipeline$PreviewCallback;

    invoke-virtual/range {v0 .. v5}, Lcom/prismraw/camera/RawRenderPipeline;->lambda$preview$5$com-prismraw-camera-RawRenderPipeline(ILandroid/net/Uri;Lcom/prismraw/camera/EditRecipe;Lcom/prismraw/camera/NativeRaw$Cancellation;Lcom/prismraw/camera/RenderPipeline$PreviewCallback;)V

    return-void
.end method
