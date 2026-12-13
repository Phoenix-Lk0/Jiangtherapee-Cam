.class final Lcom/prismraw/camera/CameraEngine$TapFocus;
.super Ljava/lang/Object;
.source "CameraEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/CameraEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TapFocus"
.end annotation


# instance fields
.field lastState:Ljava/lang/Integer;

.field final region:[Landroid/hardware/camera2/params/MeteringRectangle;

.field final result:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field scanning:Z

.field final startedAt:J

.field triggerFrame:J


# direct methods
.method constructor <init>(Landroid/hardware/camera2/params/MeteringRectangle;Ljava/util/function/Consumer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/params/MeteringRectangle;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/prismraw/camera/CameraEngine$TapFocus;->startedAt:J

    .line 52
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/prismraw/camera/CameraEngine$TapFocus;->triggerFrame:J

    .line 53
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/prismraw/camera/CameraEngine$TapFocus;->scanning:Z

    .line 57
    filled-new-array {p1}, [Landroid/hardware/camera2/params/MeteringRectangle;

    move-result-object p1

    iput-object p1, p0, Lcom/prismraw/camera/CameraEngine$TapFocus;->region:[Landroid/hardware/camera2/params/MeteringRectangle;

    .line 58
    iput-object p2, p0, Lcom/prismraw/camera/CameraEngine$TapFocus;->result:Ljava/util/function/Consumer;

    .line 59
    return-void
.end method
