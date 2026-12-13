.class public final synthetic Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/MainActivity;

.field public final synthetic f$1:Landroid/os/CancellationSignal;

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/MainActivity;Landroid/os/CancellationSignal;Landroid/graphics/Bitmap;Landroid/net/Uri;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda9;->f$0:Lcom/prismraw/camera/MainActivity;

    iput-object p2, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda9;->f$1:Landroid/os/CancellationSignal;

    iput-object p3, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda9;->f$2:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda9;->f$3:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda9;->f$0:Lcom/prismraw/camera/MainActivity;

    iget-object v1, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda9;->f$1:Landroid/os/CancellationSignal;

    iget-object v2, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda9;->f$2:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda9;->f$3:Landroid/net/Uri;

    invoke-virtual {v0, v1, v2, v3}, Lcom/prismraw/camera/MainActivity;->lambda$refreshThumbnail$44$com-prismraw-camera-MainActivity(Landroid/os/CancellationSignal;Landroid/graphics/Bitmap;Landroid/net/Uri;)V

    return-void
.end method
