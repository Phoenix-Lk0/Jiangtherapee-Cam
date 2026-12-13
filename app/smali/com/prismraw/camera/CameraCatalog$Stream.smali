.class final Lcom/prismraw/camera/CameraCatalog$Stream;
.super Ljava/lang/Object;
.source "CameraCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/CameraCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Stream"
.end annotation


# instance fields
.field final format:I

.field final maximumResolution:Z

.field final motionCamPreview:Z

.field final preferredPreview:Z

.field final preview:Landroid/util/Size;

.field final previewInMaximumMode:Z

.field final raw:Landroid/util/Size;

.field final remosaic:Z


# direct methods
.method constructor <init>(ILandroid/util/Size;Landroid/util/Size;ZZZZ)V
    .locals 9

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    const/4 v7, 0x0

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/prismraw/camera/CameraCatalog$Stream;-><init>(ILandroid/util/Size;Landroid/util/Size;ZZZZZ)V

    return-void
.end method

.method constructor <init>(ILandroid/util/Size;Landroid/util/Size;ZZZZZ)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-boolean p8, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->remosaic:Z

    .line 23
    iput p1, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->format:I

    .line 24
    iput-object p2, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->raw:Landroid/util/Size;

    .line 25
    iput-object p3, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->preview:Landroid/util/Size;

    .line 26
    iput-boolean p4, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->maximumResolution:Z

    .line 27
    iput-boolean p5, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->previewInMaximumMode:Z

    .line 28
    iput-boolean p6, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->preferredPreview:Z

    .line 29
    iput-boolean p7, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->motionCamPreview:Z

    .line 30
    return-void
.end method


# virtual methods
.method exactId()Ljava/lang/String;
    .locals 3

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "stream:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->format:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->raw:Landroid/util/Size;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->maximumResolution:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method highResolution()Z
    .locals 4

    .line 32
    iget-boolean v0, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->maximumResolution:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->raw:Landroid/util/Size;

    invoke-static {v0}, Lcom/prismraw/camera/CameraCatalog;->access$000(Landroid/util/Size;)J

    move-result-wide v0

    const-wide/32 v2, 0x1e84800

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method outputId()Ljava/lang/String;
    .locals 2

    .line 33
    invoke-virtual {p0}, Lcom/prismraw/camera/CameraCatalog$Stream;->highResolution()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "raw:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->raw:Landroid/util/Size;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/prismraw/camera/CameraCatalog$Output;->DEFAULT:Lcom/prismraw/camera/CameraCatalog$Output;

    iget-object v0, v0, Lcom/prismraw/camera/CameraCatalog$Output;->id:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method rawViewfinder()Z
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/prismraw/camera/CameraCatalog$Stream;->preview:Landroid/util/Size;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
