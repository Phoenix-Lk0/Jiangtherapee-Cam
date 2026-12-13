.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda60;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:J

.field public final synthetic f$2:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;JLjava/util/function/Consumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda60;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput-wide p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda60;->f$1:J

    iput-object p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda60;->f$2:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda60;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget-wide v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda60;->f$1:J

    iget-object v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda60;->f$2:Ljava/util/function/Consumer;

    invoke-virtual {v0, v1, v2, v3}, Lcom/prismraw/camera/CameraEngine;->lambda$captureNight$41$com-prismraw-camera-CameraEngine(JLjava/util/function/Consumer;)V

    return-void
.end method
