.class public final synthetic Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/WorkspaceActivity;

.field public final synthetic f$1:Lcom/prismraw/camera/PhotoLibrary$Photo;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/WorkspaceActivity;Lcom/prismraw/camera/PhotoLibrary$Photo;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda23;->f$0:Lcom/prismraw/camera/WorkspaceActivity;

    iput-object p2, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda23;->f$1:Lcom/prismraw/camera/PhotoLibrary$Photo;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda23;->f$0:Lcom/prismraw/camera/WorkspaceActivity;

    iget-object v1, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda23;->f$1:Lcom/prismraw/camera/PhotoLibrary$Photo;

    invoke-virtual {v0, v1, p1}, Lcom/prismraw/camera/WorkspaceActivity;->lambda$photoCard$13$com-prismraw-camera-WorkspaceActivity(Lcom/prismraw/camera/PhotoLibrary$Photo;Landroid/view/View;)V

    return-void
.end method
