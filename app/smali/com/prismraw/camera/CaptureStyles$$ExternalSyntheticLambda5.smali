.class public final synthetic Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/HorizontalScrollView;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Landroid/widget/HorizontalScrollView;Landroid/widget/LinearLayout;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda5;->f$0:Landroid/widget/HorizontalScrollView;

    iput-object p2, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda5;->f$1:Landroid/widget/LinearLayout;

    iput p3, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda5;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda5;->f$0:Landroid/widget/HorizontalScrollView;

    iget-object v1, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda5;->f$1:Landroid/widget/LinearLayout;

    iget v2, p0, Lcom/prismraw/camera/CaptureStyles$$ExternalSyntheticLambda5;->f$2:I

    invoke-static {v0, v1, v2}, Lcom/prismraw/camera/CaptureStyles;->lambda$show$5(Landroid/widget/HorizontalScrollView;Landroid/widget/LinearLayout;I)V

    return-void
.end method
