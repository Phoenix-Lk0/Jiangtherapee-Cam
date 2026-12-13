.class Lcom/prismraw/camera/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/prismraw/camera/MainActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/prismraw/camera/MainActivity;


# direct methods
.method constructor <init>(Lcom/prismraw/camera/MainActivity;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 156
    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1}, Lcom/prismraw/camera/MainActivity;->access$400(Lcom/prismraw/camera/MainActivity;)V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 1

    .line 156
    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/prismraw/camera/MainActivity;->access$602(Lcom/prismraw/camera/MainActivity;Z)Z

    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1}, Lcom/prismraw/camera/MainActivity;->access$300(Lcom/prismraw/camera/MainActivity;)Lcom/prismraw/camera/CameraEngine;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1}, Lcom/prismraw/camera/MainActivity;->access$300(Lcom/prismraw/camera/MainActivity;)Lcom/prismraw/camera/CameraEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/prismraw/camera/CameraEngine;->close()V

    :cond_0
    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1, v0}, Lcom/prismraw/camera/MainActivity;->access$702(Lcom/prismraw/camera/MainActivity;Z)Z

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 156
    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1}, Lcom/prismraw/camera/MainActivity;->access$500(Lcom/prismraw/camera/MainActivity;)V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 7

    .line 156
    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1}, Lcom/prismraw/camera/MainActivity;->access$800(Lcom/prismraw/camera/MainActivity;)Lcom/prismraw/camera/InstantPerformance;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/prismraw/camera/InstantPerformance;->frame(Z)V

    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1}, Lcom/prismraw/camera/MainActivity;->access$900(Lcom/prismraw/camera/MainActivity;)Lcom/prismraw/camera/InstantPreview$Stats;

    move-result-object p1

    invoke-virtual {p1}, Lcom/prismraw/camera/InstantPreview$Stats;->frame()V

    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1}, Lcom/prismraw/camera/MainActivity;->access$1000(Lcom/prismraw/camera/MainActivity;)[D

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1}, Lcom/prismraw/camera/MainActivity;->access$1100(Lcom/prismraw/camera/MainActivity;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1}, Lcom/prismraw/camera/MainActivity;->access$1200(Lcom/prismraw/camera/MainActivity;)I

    move-result p1

    iget-object v2, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {v2}, Lcom/prismraw/camera/MainActivity;->access$1000(Lcom/prismraw/camera/MainActivity;)[D

    move-result-object v2

    array-length v2, v2

    if-ge p1, v2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1}, Lcom/prismraw/camera/MainActivity;->access$1000(Lcom/prismraw/camera/MainActivity;)[D

    move-result-object p1

    iget-object v2, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {v2}, Lcom/prismraw/camera/MainActivity;->access$1208(Lcom/prismraw/camera/MainActivity;)I

    move-result v2

    iget-object v3, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {v3}, Lcom/prismraw/camera/MainActivity;->access$1100(Lcom/prismraw/camera/MainActivity;)J

    move-result-wide v3

    sub-long v3, v0, v3

    long-to-double v3, v3

    const-wide v5, 0x412e848000000000L    # 1000000.0

    div-double/2addr v3, v5

    aput-wide v3, p1, v2

    :cond_0
    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$3;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1, v0, v1}, Lcom/prismraw/camera/MainActivity;->access$1102(Lcom/prismraw/camera/MainActivity;J)J

    :cond_1
    return-void
.end method
