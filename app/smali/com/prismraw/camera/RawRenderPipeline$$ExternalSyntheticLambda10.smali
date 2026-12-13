.class public final synthetic Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/RawStore$Saved;

.field public final synthetic f$1:Lcom/prismraw/camera/EditRecipe;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:D

.field public final synthetic f$4:Lcom/prismraw/camera/RenderPipeline$Callback;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/RawStore$Saved;Lcom/prismraw/camera/EditRecipe;Ljava/lang/String;DLcom/prismraw/camera/RenderPipeline$Callback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda10;->f$0:Lcom/prismraw/camera/RawStore$Saved;

    iput-object p2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda10;->f$1:Lcom/prismraw/camera/EditRecipe;

    iput-object p3, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda10;->f$2:Ljava/lang/String;

    iput-wide p4, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda10;->f$3:D

    iput-object p6, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda10;->f$4:Lcom/prismraw/camera/RenderPipeline$Callback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda10;->f$0:Lcom/prismraw/camera/RawStore$Saved;

    iget-object v1, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda10;->f$1:Lcom/prismraw/camera/EditRecipe;

    iget-object v2, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda10;->f$2:Ljava/lang/String;

    iget-wide v3, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda10;->f$3:D

    iget-object v5, p0, Lcom/prismraw/camera/RawRenderPipeline$$ExternalSyntheticLambda10;->f$4:Lcom/prismraw/camera/RenderPipeline$Callback;

    invoke-static/range {v0 .. v5}, Lcom/prismraw/camera/RawRenderPipeline;->lambda$exportCaptureJpeg$6(Lcom/prismraw/camera/RawStore$Saved;Lcom/prismraw/camera/EditRecipe;Ljava/lang/String;DLcom/prismraw/camera/RenderPipeline$Callback;)V

    return-void
.end method
