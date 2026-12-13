.class Lcom/prismraw/camera/CameraEngine$3;
.super Landroid/hardware/camera2/CameraManager$AvailabilityCallback;
.source "CameraEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/prismraw/camera/CameraEngine;->retryOpen(Landroid/graphics/SurfaceTexture;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/prismraw/camera/CameraEngine;

.field final synthetic val$reopen:Ljava/lang/Runnable;

.field final synthetic val$selected:Lcom/prismraw/camera/CameraEngine$Lens;

.field final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/prismraw/camera/CameraEngine;ILcom/prismraw/camera/CameraEngine$Lens;Ljava/lang/Runnable;)V
    .locals 0

    .line 540
    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$3;->this$0:Lcom/prismraw/camera/CameraEngine;

    iput p2, p0, Lcom/prismraw/camera/CameraEngine$3;->val$token:I

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$3;->val$selected:Lcom/prismraw/camera/CameraEngine$Lens;

    iput-object p4, p0, Lcom/prismraw/camera/CameraEngine$3;->val$reopen:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraManager$AvailabilityCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCameraAvailable(Ljava/lang/String;)V
    .locals 2

    .line 542
    iget v0, p0, Lcom/prismraw/camera/CameraEngine$3;->val$token:I

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$3;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$100(Lcom/prismraw/camera/CameraEngine;)I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$3;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$2000(Lcom/prismraw/camera/CameraEngine;)Landroid/hardware/camera2/CameraManager$AvailabilityCallback;

    move-result-object v0

    if-ne p0, v0, :cond_0

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$3;->val$selected:Lcom/prismraw/camera/CameraEngine$Lens;

    iget-object v0, v0, Lcom/prismraw/camera/CameraEngine$Lens;->openId:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$3;->val$reopen:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 543
    :cond_0
    return-void
.end method
