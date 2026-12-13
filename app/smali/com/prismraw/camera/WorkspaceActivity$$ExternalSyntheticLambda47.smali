.class public final synthetic Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda47;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/WorkspaceActivity;

.field public final synthetic f$1:Lcom/prismraw/camera/PhotoLibrary$Photo;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/app/AlertDialog;

.field public final synthetic f$4:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/WorkspaceActivity;Lcom/prismraw/camera/PhotoLibrary$Photo;ILandroid/app/AlertDialog;Landroid/widget/ImageView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda47;->f$0:Lcom/prismraw/camera/WorkspaceActivity;

    iput-object p2, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda47;->f$1:Lcom/prismraw/camera/PhotoLibrary$Photo;

    iput p3, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda47;->f$2:I

    iput-object p4, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda47;->f$3:Landroid/app/AlertDialog;

    iput-object p5, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda47;->f$4:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda47;->f$0:Lcom/prismraw/camera/WorkspaceActivity;

    iget-object v1, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda47;->f$1:Lcom/prismraw/camera/PhotoLibrary$Photo;

    iget v2, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda47;->f$2:I

    iget-object v3, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda47;->f$3:Landroid/app/AlertDialog;

    iget-object v4, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda47;->f$4:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/prismraw/camera/WorkspaceActivity;->lambda$viewResult$19$com-prismraw-camera-WorkspaceActivity(Lcom/prismraw/camera/PhotoLibrary$Photo;ILandroid/app/AlertDialog;Landroid/widget/ImageView;)V

    return-void
.end method
