.class Lcom/prismraw/camera/MainActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/prismraw/camera/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/prismraw/camera/MainActivity;


# direct methods
.method constructor <init>(Lcom/prismraw/camera/MainActivity;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/prismraw/camera/MainActivity$1;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 49
    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$1;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1}, Lcom/prismraw/camera/MainActivity;->access$000(Lcom/prismraw/camera/MainActivity;)V

    iget-object p1, p0, Lcom/prismraw/camera/MainActivity$1;->this$0:Lcom/prismraw/camera/MainActivity;

    invoke-static {p1}, Lcom/prismraw/camera/MainActivity;->access$100(Lcom/prismraw/camera/MainActivity;)V

    return-void
.end method
