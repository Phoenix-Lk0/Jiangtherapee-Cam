.class Lcom/prismraw/camera/CameraEngine$11;
.super Ljava/lang/Object;
.source "CameraEngine.java"

# interfaces
.implements Lcom/prismraw/camera/RenderPipeline$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/prismraw/camera/CameraEngine;->developSingle(Lcom/prismraw/camera/RawStore$Saved;Lcom/prismraw/camera/CaptureStyles$Shot;Ljava/lang/String;D)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/prismraw/camera/CameraEngine;


# direct methods
.method constructor <init>(Lcom/prismraw/camera/CameraEngine;)V
    .locals 0

    .line 2412
    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$11;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public complete(Landroid/net/Uri;)V
    .locals 1

    .line 2413
    iget-object p1, p0, Lcom/prismraw/camera/CameraEngine$11;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {p1}, Lcom/prismraw/camera/CameraEngine;->access$6500(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/CameraEngine$Listener;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/prismraw/camera/CameraEngine$Listener;->singleJpegFinished(Ljava/lang/String;)V

    return-void
.end method

.method public unavailable(Ljava/lang/String;)V
    .locals 1

    .line 2414
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$11;->this$0:Lcom/prismraw/camera/CameraEngine;

    invoke-static {v0}, Lcom/prismraw/camera/CameraEngine;->access$6500(Lcom/prismraw/camera/CameraEngine;)Lcom/prismraw/camera/CameraEngine$Listener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/prismraw/camera/CameraEngine$Listener;->singleJpegFinished(Ljava/lang/String;)V

    return-void
.end method
