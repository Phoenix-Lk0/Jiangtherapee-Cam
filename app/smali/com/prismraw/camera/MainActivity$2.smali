.class Lcom/prismraw/camera/MainActivity$2;
.super Landroid/view/OrientationEventListener;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/prismraw/camera/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/prismraw/camera/MainActivity;


# direct methods
.method constructor <init>(Lcom/prismraw/camera/MainActivity;Landroid/content/Context;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/prismraw/camera/MainActivity$2;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-direct {p0, p2}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onOrientationChanged(I)V
    .locals 1

    .line 105
    if-gez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/prismraw/camera/MainActivity$2;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {v0}, Lcom/prismraw/camera/MainActivity;->access$200(Lcom/prismraw/camera/MainActivity;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/prismraw/camera/DngGuard;->stableRotation(II)I

    move-result p1

    iget-object v0, p0, Lcom/prismraw/camera/MainActivity$2;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {v0, p1}, Lcom/prismraw/camera/MainActivity;->access$202(Lcom/prismraw/camera/MainActivity;I)I

    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$2;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1}, Lcom/prismraw/camera/MainActivity;->access$300(Lcom/prismraw/camera/MainActivity;)Lcom/prismraw/camera/CameraEngine;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$2;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1}, Lcom/prismraw/camera/MainActivity;->access$300(Lcom/prismraw/camera/MainActivity;)Lcom/prismraw/camera/CameraEngine;

    move-result-object p1

    iget-object v0, p0, Lcom/prismraw/camera/MainActivity$2;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {v0}, Lcom/prismraw/camera/MainActivity;->access$200(Lcom/prismraw/camera/MainActivity;)I

    move-result v0

    iput v0, p1, Lcom/prismraw/camera/CameraEngine;->deviceDegrees:I

    :cond_1
    return-void
.end method
