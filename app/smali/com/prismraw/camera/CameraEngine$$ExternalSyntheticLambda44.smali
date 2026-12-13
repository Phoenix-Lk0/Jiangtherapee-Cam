.class public final synthetic Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda44;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraEngine;

.field public final synthetic f$1:Lcom/prismraw/camera/N7CaptureDiagnostics;

.field public final synthetic f$2:Lcom/prismraw/camera/JsrSfBurst;

.field public final synthetic f$3:J


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraEngine;Lcom/prismraw/camera/N7CaptureDiagnostics;Lcom/prismraw/camera/JsrSfBurst;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda44;->f$0:Lcom/prismraw/camera/CameraEngine;

    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda44;->f$1:Lcom/prismraw/camera/N7CaptureDiagnostics;

    iput-object p3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda44;->f$2:Lcom/prismraw/camera/JsrSfBurst;

    iput-wide p4, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda44;->f$3:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda44;->f$0:Lcom/prismraw/camera/CameraEngine;

    iget-object v1, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda44;->f$1:Lcom/prismraw/camera/N7CaptureDiagnostics;

    iget-object v2, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda44;->f$2:Lcom/prismraw/camera/JsrSfBurst;

    iget-wide v3, p0, Lcom/prismraw/camera/CameraEngine$$ExternalSyntheticLambda44;->f$3:J

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/prismraw/camera/CameraEngine;->lambda$writeN7Burst$68$com-prismraw-camera-CameraEngine(Lcom/prismraw/camera/N7CaptureDiagnostics;Lcom/prismraw/camera/JsrSfBurst;J)V

    return-void
.end method
