.class Lcom/prismraw/camera/WorkspaceActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "WorkspaceActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/WorkspaceActivity;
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

    .line 18
    iput-object p1, p0, Lcom/prismraw/camera/WorkspaceActivity$1;->this$0:Lcom/prismraw/camera/WorkspaceActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 19
    iget-object p1, p0, Lcom/prismraw/camera/WorkspaceActivity$1;->this$0:Lcom/prismraw/camera/WorkspaceActivity;

    invoke-static {p1}, Lcom/prismraw/camera/WorkspaceActivity;->access$000(Lcom/prismraw/camera/WorkspaceActivity;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "library"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/WorkspaceActivity$1;->this$0:Lcom/prismraw/camera/WorkspaceActivity;

    invoke-static {p1}, Lcom/prismraw/camera/WorkspaceActivity;->access$100(Lcom/prismraw/camera/WorkspaceActivity;)V

    :cond_0
    return-void
.end method
