.class public final synthetic Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda43;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/WorkspaceActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/WorkspaceActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda43;->f$0:Lcom/prismraw/camera/WorkspaceActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda43;->f$0:Lcom/prismraw/camera/WorkspaceActivity;

    invoke-virtual {v0}, Lcom/prismraw/camera/WorkspaceActivity;->lambda$renderPhotos$10$com-prismraw-camera-WorkspaceActivity()V

    return-void
.end method
