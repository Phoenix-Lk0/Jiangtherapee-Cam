.class public final synthetic Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/FilterLibraryActivity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Z

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/FilterLibraryActivity;Landroid/net/Uri;ZI)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda0;->f$0:Lcom/prismraw/camera/FilterLibraryActivity;

    iput-object p2, p0, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iput-boolean p3, p0, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda0;->f$2:Z

    iput p4, p0, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda0;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda0;->f$0:Lcom/prismraw/camera/FilterLibraryActivity;

    iget-object v1, p0, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iget-boolean v2, p0, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda0;->f$2:Z

    iget v3, p0, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda0;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/prismraw/camera/FilterLibraryActivity;->lambda$show$6$com-prismraw-camera-FilterLibraryActivity(Landroid/net/Uri;ZI)V

    return-void
.end method
