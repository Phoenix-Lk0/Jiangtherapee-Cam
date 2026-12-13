.class public final synthetic Lcom/prismraw/camera/CameraProfile$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraProfile$Tag;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraProfile$Tag;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraProfile$$ExternalSyntheticLambda1;->f$0:Lcom/prismraw/camera/CameraProfile$Tag;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraProfile$$ExternalSyntheticLambda1;->f$0:Lcom/prismraw/camera/CameraProfile$Tag;

    check-cast p1, Lcom/prismraw/camera/CameraProfile$Tag;

    invoke-static {v0, p1}, Lcom/prismraw/camera/CameraProfile;->lambda$parse$0(Lcom/prismraw/camera/CameraProfile$Tag;Lcom/prismraw/camera/CameraProfile$Tag;)Z

    move-result p1

    return p1
.end method
