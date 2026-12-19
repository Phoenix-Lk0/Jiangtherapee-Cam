.class public final synthetic Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CaptureStyles$Selection;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CaptureStyles$Selection;IILandroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda3;->f$0:Lcom/prismraw/camera/CaptureStyles$Selection;

    iput p2, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda3;->f$1:I

    iput p3, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda3;->f$2:I

    iput-object p4, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda3;->f$3:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda3;->f$0:Lcom/prismraw/camera/CaptureStyles$Selection;

    iget v1, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda3;->f$1:I

    iget v2, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda3;->f$2:I

    iget-object v3, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda3;->f$3:Landroid/app/Dialog;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/prismraw/camera/CaptureStyles;->lambda$show$3(Lcom/prismraw/camera/CaptureStyles$Selection;IILandroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method
