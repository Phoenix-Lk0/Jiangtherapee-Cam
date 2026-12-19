.class final Lcom/prismraw/camera/CaptureStyles$Shot;
.super Ljava/lang/Object;
.source "CaptureStyles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/CaptureStyles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Shot"
.end annotation


# instance fields
.field final jtlProfile:Ljava/lang/String;

.field final stock:I

.field final style:I


# direct methods
.method constructor <init>(IILjava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput p1, p0, Lcom/prismraw/camera/CaptureStyles$Shot;->style:I

    .line 36
    iput p2, p0, Lcom/prismraw/camera/CaptureStyles$Shot;->stock:I

    .line 37
    iput-object p3, p0, Lcom/prismraw/camera/CaptureStyles$Shot;->jtlProfile:Ljava/lang/String;

    .line 38
    return-void
.end method


# virtual methods
.method jpegRecipe()Lcom/prismraw/camera/EditRecipe;
    .locals 3

    .line 41
    new-instance v0, Lcom/prismraw/camera/EditRecipe;

    invoke-direct {v0}, Lcom/prismraw/camera/EditRecipe;-><init>()V

    .line 42
    iget v1, p0, Lcom/prismraw/camera/CaptureStyles$Shot;->style:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 43
    const/4 v1, 0x3

    iput v1, v0, Lcom/prismraw/camera/EditRecipe;->mode:I

    .line 44
    iget v1, p0, Lcom/prismraw/camera/CaptureStyles$Shot;->stock:I

    iput v1, v0, Lcom/prismraw/camera/EditRecipe;->filmStock:I

    goto :goto_0

    .line 45
    :cond_0
    iget v1, p0, Lcom/prismraw/camera/CaptureStyles$Shot;->style:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 46
    iput v2, v0, Lcom/prismraw/camera/EditRecipe;->mode:I

    .line 48
    :cond_1
    :goto_0
    return-object v0
.end method
