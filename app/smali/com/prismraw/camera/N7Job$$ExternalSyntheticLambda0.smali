.class public final synthetic Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/N7Job;

.field public final synthetic f$1:Lcom/prismraw/camera/N7Htp$Job;

.field public final synthetic f$10:Lcom/prismraw/camera/JsrSfBurst;

.field public final synthetic f$11:Landroid/graphics/Bitmap;

.field public final synthetic f$12:Landroid/content/Context;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Ljava/io/File;

.field public final synthetic f$4:I

.field public final synthetic f$5:I

.field public final synthetic f$6:I

.field public final synthetic f$7:[I

.field public final synthetic f$8:[F

.field public final synthetic f$9:[D


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/N7Job;Lcom/prismraw/camera/N7Htp$Job;Ljava/io/File;Ljava/io/File;III[I[F[DLcom/prismraw/camera/JsrSfBurst;Landroid/graphics/Bitmap;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$0:Lcom/prismraw/camera/N7Job;

    iput-object p2, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$1:Lcom/prismraw/camera/N7Htp$Job;

    iput-object p3, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$2:Ljava/io/File;

    iput-object p4, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$3:Ljava/io/File;

    iput p5, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$4:I

    iput p6, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$5:I

    iput p7, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$6:I

    iput-object p8, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$7:[I

    iput-object p9, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$8:[F

    iput-object p10, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$9:[D

    iput-object p11, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$10:Lcom/prismraw/camera/JsrSfBurst;

    iput-object p12, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$11:Landroid/graphics/Bitmap;

    iput-object p13, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$12:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 13

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$0:Lcom/prismraw/camera/N7Job;

    iget-object v1, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$1:Lcom/prismraw/camera/N7Htp$Job;

    iget-object v2, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$2:Ljava/io/File;

    iget-object v3, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$3:Ljava/io/File;

    iget v4, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$4:I

    iget v5, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$5:I

    iget v6, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$6:I

    iget-object v7, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$7:[I

    iget-object v8, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$8:[F

    iget-object v9, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$9:[D

    iget-object v10, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$10:Lcom/prismraw/camera/JsrSfBurst;

    iget-object v11, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$11:Landroid/graphics/Bitmap;

    iget-object v12, p0, Lcom/prismraw/camera/N7Job$$ExternalSyntheticLambda0;->f$12:Landroid/content/Context;

    invoke-static/range {v0 .. v12}, Lcom/prismraw/camera/N7Job;->lambda$merge$1(Lcom/prismraw/camera/N7Job;Lcom/prismraw/camera/N7Htp$Job;Ljava/io/File;Ljava/io/File;III[I[F[DLcom/prismraw/camera/JsrSfBurst;Landroid/graphics/Bitmap;Landroid/content/Context;)[D

    move-result-object v0

    return-object v0
.end method
