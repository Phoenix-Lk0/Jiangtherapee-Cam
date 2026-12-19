.class public final synthetic Lcom/prismraw/camera/NanoArchive$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/NanoArchive;

.field public final synthetic f$1:Lcom/prismraw/camera/JsrSfBurst;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/NanoArchive;Lcom/prismraw/camera/JsrSfBurst;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/NanoArchive$$ExternalSyntheticLambda0;->f$0:Lcom/prismraw/camera/NanoArchive;

    iput-object p2, p0, Lcom/prismraw/camera/NanoArchive$$ExternalSyntheticLambda0;->f$1:Lcom/prismraw/camera/JsrSfBurst;

    iput p3, p0, Lcom/prismraw/camera/NanoArchive$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/NanoArchive$$ExternalSyntheticLambda0;->f$0:Lcom/prismraw/camera/NanoArchive;

    iget-object v1, p0, Lcom/prismraw/camera/NanoArchive$$ExternalSyntheticLambda0;->f$1:Lcom/prismraw/camera/JsrSfBurst;

    iget v2, p0, Lcom/prismraw/camera/NanoArchive$$ExternalSyntheticLambda0;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/prismraw/camera/NanoArchive;->lambda$capture$0$com-prismraw-camera-NanoArchive(Lcom/prismraw/camera/JsrSfBurst;I)V

    return-void
.end method
