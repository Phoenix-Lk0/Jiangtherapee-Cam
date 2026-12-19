.class public final synthetic Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/prismraw/camera/CaptureStyles$Selection;

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/String;Lcom/prismraw/camera/CaptureStyles$Selection;ILandroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda2;->f$2:Lcom/prismraw/camera/CaptureStyles$Selection;

    iput p4, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda2;->f$3:I

    iput-object p5, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda2;->f$4:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda2;->f$2:Lcom/prismraw/camera/CaptureStyles$Selection;

    iget v3, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda2;->f$3:I

    iget-object v4, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda2;->f$4:Landroid/app/Dialog;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/prismraw/camera/CaptureStyles;->lambda$show$2(Landroid/app/Activity;Ljava/lang/String;Lcom/prismraw/camera/CaptureStyles$Selection;ILandroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method
