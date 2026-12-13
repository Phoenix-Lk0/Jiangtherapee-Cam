.class public final synthetic Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/MainActivity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/os/CancellationSignal;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/MainActivity;Landroid/net/Uri;ILandroid/os/CancellationSignal;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda21;->f$0:Lcom/prismraw/camera/MainActivity;

    iput-object p2, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda21;->f$1:Landroid/net/Uri;

    iput p3, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda21;->f$2:I

    iput-object p4, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda21;->f$3:Landroid/os/CancellationSignal;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda21;->f$0:Lcom/prismraw/camera/MainActivity;

    iget-object v1, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda21;->f$1:Landroid/net/Uri;

    iget v2, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda21;->f$2:I

    iget-object v3, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda21;->f$3:Landroid/os/CancellationSignal;

    invoke-virtual {v0, v1, v2, v3}, Lcom/prismraw/camera/MainActivity;->lambda$refreshThumbnail$45$com-prismraw-camera-MainActivity(Landroid/net/Uri;ILandroid/os/CancellationSignal;)V

    return-void
.end method
