.class Lcom/prismraw/camera/CameraEngine$1;
.super Landroid/hardware/camera2/CameraDevice$StateCallback;
.source "CameraEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/prismraw/camera/CameraEngine;->openJava(Lcom/prismraw/camera/CameraEngine$Lens;Landroid/graphics/SurfaceTexture;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/prismraw/camera/CameraEngine;

.field final synthetic val$selected:Lcom/prismraw/camera/CameraEngine$Lens;

.field final synthetic val$texture:Landroid/graphics/SurfaceTexture;

.field final synthetic val$token:I


# direct methods
.method constructor <init>(Lcom/prismraw/camera/CameraEngine;ILandroid/graphics/SurfaceTexture;Lcom/prismraw/camera/CameraEngine$Lens;)V
    .locals 0

    .line 303
    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$1;->this$0:Lcom/prismraw/camera/CameraEngine;

    iput p2, p0, Lcom/prismraw/camera/CameraEngine$1;->val$token:I

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$1;->val$texture:Landroid/graphics/SurfaceTexture;

    iput-object p4, p0, Lcom/prismraw/camera/CameraEngine$1;->val$selected:Lcom/prismraw/camera/CameraEngine$Lens;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraDevice$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisconnected(Landroid/hardware/camera2/CameraDevice;)V
    .locals 3

    .line 311
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 312
    iget p1, p0, Lcom/prismraw/camera/CameraEngine$1;->val$token:I

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$100(Lcom/prismraw/camera/CameraEngine;)I

    move-result v0

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$1;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1;->val$texture:Landroid/graphics/SurfaceTexture;

    const-string v1, "\u6253\u5f00\u5931\u8d25\uff1a\u76f8\u673a\u5df2\u65ad\u5f00"

    const/4 v2, 0x1

    invoke-static {p1, v0, v1, v2}, Lcom/prismraw/camera/CameraEngine;->access$500(Lcom/prismraw/camera/CameraEngine;Landroid/graphics/SurfaceTexture;Ljava/lang/String;Z)V

    .line 313
    :cond_0
    return-void
.end method

.method public onError(Landroid/hardware/camera2/CameraDevice;I)V
    .locals 2

    .line 315
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    iget p1, p0, Lcom/prismraw/camera/CameraEngine$1;->val$token:I

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$100(Lcom/prismraw/camera/CameraEngine;)I

    move-result v0

    if-eq p1, v0, :cond_0

    return-void

    .line 316
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Camera "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1;->val$selected:Lcom/prismraw/camera/CameraEngine$Lens;

    iget-object v0, v0, Lcom/prismraw/camera/CameraEngine$Lens;->openId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " callback error "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "JCamCamera"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u76f8\u673a\u6682\u4e0d\u53ef\u7528\uff08"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff09"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 318
    packed-switch p2, :pswitch_data_0

    .line 333
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$1;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p2, p1}, Lcom/prismraw/camera/CameraEngine;->access$700(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    goto :goto_0

    .line 327
    :pswitch_0
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$1;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1;->val$texture:Landroid/graphics/SurfaceTexture;

    const/4 v1, 0x0

    invoke-static {p2, v0, p1, v1}, Lcom/prismraw/camera/CameraEngine;->access$500(Lcom/prismraw/camera/CameraEngine;Landroid/graphics/SurfaceTexture;Ljava/lang/String;Z)V

    .line 328
    goto :goto_0

    .line 324
    :pswitch_1
    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$1;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1;->val$texture:Landroid/graphics/SurfaceTexture;

    invoke-static {p2, v0, p1}, Lcom/prismraw/camera/CameraEngine;->access$600(Lcom/prismraw/camera/CameraEngine;Landroid/graphics/SurfaceTexture;Ljava/lang/String;)V

    .line 325
    goto :goto_0

    .line 330
    :pswitch_2
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$1;->this$0:Lcom/prismraw/camera/CameraEngine;

    const-string p2, "\u6253\u5f00\u5931\u8d25\uff1a\u7cfb\u7edf\u5df2\u7981\u6b62\u76f8\u673a\u8bbf\u95ee"

    invoke-static {p1, p2}, Lcom/prismraw/camera/CameraEngine;->access$700(Lcom/prismraw/camera/CameraEngine;Ljava/lang/String;)V

    .line 331
    goto :goto_0

    .line 321
    :pswitch_3
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$1;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget-object p2, p0, Lcom/prismraw/camera/CameraEngine$1;->val$texture:Landroid/graphics/SurfaceTexture;

    const-string v0, "\u6253\u5f00\u5931\u8d25\uff1a\u76f8\u673a\u6b63\u88ab\u5360\u7528"

    const/4 v1, 0x1

    invoke-static {p1, p2, v0, v1}, Lcom/prismraw/camera/CameraEngine;->access$500(Lcom/prismraw/camera/CameraEngine;Landroid/graphics/SurfaceTexture;Ljava/lang/String;Z)V

    .line 322
    nop

    .line 335
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onOpened(Landroid/hardware/camera2/CameraDevice;)V
    .locals 3

    .line 305
    iget v0, p0, Lcom/prismraw/camera/CameraEngine$1;->val$token:I

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$1;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v1}, Lcom/prismraw/camera/CameraEngine;->access$100(Lcom/prismraw/camera/CameraEngine;)I

    move-result v1

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    return-void

    .line 306
    :cond_0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$200(Lcom/prismraw/camera/CameraEngine;)V

    .line 307
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$1;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0, p1}, Lcom/prismraw/camera/CameraEngine;->access$302(Lcom/prismraw/camera/CameraEngine;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;

    .line 308
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$1;->this$0:Lcom/prismraw/camera/CameraEngine;

    iget v0, p0, Lcom/prismraw/camera/CameraEngine$1;->val$token:I

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$1;->val$texture:Landroid/graphics/SurfaceTexture;

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2, v2}, Lcom/prismraw/camera/CameraEngine;->access$400(Lcom/prismraw/camera/CameraEngine;ILandroid/graphics/SurfaceTexture;IZ)V

    .line 309
    return-void
.end method
