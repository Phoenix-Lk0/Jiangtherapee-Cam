.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda37;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:Lcom/prismraw/camera/JsrSfBurst;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:J

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/JsrSfBurst;Ljava/lang/String;JI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda37;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda37;->f$1:Lcom/prismraw/camera/JsrSfBurst;

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda37;->f$2:Ljava/lang/String;

    iput-wide p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda37;->f$3:J

    iput p6, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda37;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda37;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda37;->f$1:Lcom/prismraw/camera/JsrSfBurst;

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda37;->f$2:Ljava/lang/String;

    iget-wide v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda37;->f$3:J

    iget v5, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda37;->f$4:I

    invoke-virtual/range {v0 .. v5}, Lcom/prismraw/camera/CameraEngine;->lambda$finishJsrSfIfReady$62$com-prismraw-camera-CameraEngine(Lcom/prismraw/camera/JsrSfBurst;Ljava/lang/String;JI)V

    return-void
.end method
