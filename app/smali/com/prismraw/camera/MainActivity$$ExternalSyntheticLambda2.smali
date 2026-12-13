.class public final synthetic Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/MainActivity;

.field public final synthetic f$1:Lcom/prismraw/camera/CameraEngine$Lens;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/MainActivity;Lcom/prismraw/camera/CameraEngine$Lens;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda2;->f$0:Lcom/prismraw/camera/MainActivity;

    iput-object p2, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda2;->f$1:Lcom/prismraw/camera/CameraEngine$Lens;

    iput-object p3, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda2;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda2;->f$0:Lcom/prismraw/camera/MainActivity;

    iget-object v1, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda2;->f$1:Lcom/prismraw/camera/CameraEngine$Lens;

    iget-object v2, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda2;->f$2:Ljava/util/List;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/prismraw/camera/MainActivity;->lambda$showSensorOutputs$39$com-prismraw-camera-MainActivity(Lcom/prismraw/camera/CameraEngine$Lens;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method
