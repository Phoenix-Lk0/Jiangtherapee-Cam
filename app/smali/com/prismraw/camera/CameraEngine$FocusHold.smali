.class final Lcom/prismraw/camera/CameraEngine$FocusHold;
.super Ljava/lang/Object;
.source "CameraEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/CameraEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FocusHold"
.end annotation


# instance fields
.field final distance:F

.field lastDistance:Ljava/lang/Float;

.field settled:Z

.field stableFrames:I

.field submitted:Z


# direct methods
.method constructor <init>(F)V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/prismraw/camera/CameraEngine$FocusHold;->distance:F

    return-void
.end method
