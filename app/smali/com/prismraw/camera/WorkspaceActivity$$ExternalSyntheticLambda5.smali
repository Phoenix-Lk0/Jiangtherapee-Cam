.class public final synthetic Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/WorkspaceActivity;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Landroid/widget/ImageView;

.field public final synthetic f$3:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/WorkspaceActivity;Landroid/app/AlertDialog;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda5;->f$0:Lcom/prismraw/camera/WorkspaceActivity;

    iput-object p2, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda5;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda5;->f$2:Landroid/widget/ImageView;

    iput-object p4, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda5;->f$3:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda5;->f$0:Lcom/prismraw/camera/WorkspaceActivity;

    iget-object v1, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda5;->f$1:Landroid/app/AlertDialog;

    iget-object v2, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda5;->f$2:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda5;->f$3:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2, v3}, Lcom/prismraw/camera/WorkspaceActivity;->lambda$viewResult$17$com-prismraw-camera-WorkspaceActivity(Landroid/app/AlertDialog;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    return-void
.end method
