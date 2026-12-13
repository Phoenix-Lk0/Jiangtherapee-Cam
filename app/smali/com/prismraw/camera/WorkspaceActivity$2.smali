.class Lcom/prismraw/camera/WorkspaceActivity$2;
.super Ljava/lang/Object;
.source "WorkspaceActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/prismraw/camera/WorkspaceActivity;->library()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/prismraw/camera/WorkspaceActivity;


# direct methods
.method constructor <init>(Lcom/prismraw/camera/WorkspaceActivity;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/prismraw/camera/WorkspaceActivity$2;->this$0:Lcom/prismraw/camera/WorkspaceActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 64
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 64
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 64
    iget-object p2, p0, Lcom/prismraw/camera/WorkspaceActivity$2;->this$0:Lcom/prismraw/camera/WorkspaceActivity;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/prismraw/camera/WorkspaceActivity;->access$202(Lcom/prismraw/camera/WorkspaceActivity;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lcom/prismraw/camera/WorkspaceActivity$2;->this$0:Lcom/prismraw/camera/WorkspaceActivity;

    invoke-static {p1}, Lcom/prismraw/camera/WorkspaceActivity;->access$300(Lcom/prismraw/camera/WorkspaceActivity;)V

    return-void
.end method
