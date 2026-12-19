.class public final synthetic Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/JsrSfBurst;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Lcom/prismraw/camera/NanoArchive;

.field public final synthetic f$4:[I


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/JsrSfBurst;ILjava/io/File;Lcom/prismraw/camera/NanoArchive;[I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda2;->f$0:Lcom/prismraw/camera/JsrSfBurst;

    iput p2, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda2;->f$1:I

    iput-object p3, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda2;->f$2:Ljava/io/File;

    iput-object p4, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda2;->f$3:Lcom/prismraw/camera/NanoArchive;

    iput-object p5, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda2;->f$4:[I

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda2;->f$0:Lcom/prismraw/camera/JsrSfBurst;

    iget v1, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda2;->f$1:I

    iget-object v2, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda2;->f$2:Ljava/io/File;

    iget-object v3, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda2;->f$3:Lcom/prismraw/camera/NanoArchive;

    iget-object v4, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda2;->f$4:[I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/prismraw/camera/N7Job;->lambda$decodeBurst$2(Lcom/prismraw/camera/JsrSfBurst;ILjava/io/File;Lcom/prismraw/camera/NanoArchive;[I)Lcom/prismraw/camera/N7Job$Decoded;

    move-result-object v0

    return-object v0
.end method
