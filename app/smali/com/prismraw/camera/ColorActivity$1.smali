.class Lcom/prismraw/camera/ColorActivity$1;
.super Ljava/lang/Object;
.source "ColorActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/prismraw/camera/ColorActivity;->slider(Ljava/lang/String;Ljava/lang/String;III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/prismraw/camera/ColorActivity;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$lo:I

.field final synthetic val$value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/prismraw/camera/ColorActivity;Ljava/lang/String;ILandroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lcom/prismraw/camera/ColorActivity$1;->this$0:Lcom/prismraw/camera/ColorActivity;

    iput-object p2, p0, Lcom/prismraw/camera/ColorActivity$1;->val$key:Ljava/lang/String;

    iput p3, p0, Lcom/prismraw/camera/ColorActivity$1;->val$lo:I

    iput-object p4, p0, Lcom/prismraw/camera/ColorActivity$1;->val$value:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    .line 61
    if-eqz p3, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/ColorActivity$1;->this$0:Lcom/prismraw/camera/ColorActivity;

    iget-object p3, p0, Lcom/prismraw/camera/ColorActivity$1;->val$key:Ljava/lang/String;

    iget v0, p0, Lcom/prismraw/camera/ColorActivity$1;->val$lo:I

    add-int/2addr v0, p2

    invoke-virtual {p1, p3, v0}, Lcom/prismraw/camera/ColorActivity;->setting(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/prismraw/camera/ColorActivity$1;->val$value:Landroid/widget/TextView;

    iget-object p3, p0, Lcom/prismraw/camera/ColorActivity$1;->this$0:Lcom/prismraw/camera/ColorActivity;

    iget-object v0, p0, Lcom/prismraw/camera/ColorActivity$1;->val$key:Ljava/lang/String;

    iget v1, p0, Lcom/prismraw/camera/ColorActivity$1;->val$lo:I

    add-int/2addr p2, v1

    invoke-virtual {p3, v0, p2}, Lcom/prismraw/camera/ColorActivity;->number(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/prismraw/camera/ColorActivity$1;->this$0:Lcom/prismraw/camera/ColorActivity;

    invoke-virtual {p1}, Lcom/prismraw/camera/ColorActivity;->debounce()V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 61
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 61
    iget-object p1, p0, Lcom/prismraw/camera/ColorActivity$1;->this$0:Lcom/prismraw/camera/ColorActivity;

    invoke-virtual {p1}, Lcom/prismraw/camera/ColorActivity;->debounce()V

    return-void
.end method
