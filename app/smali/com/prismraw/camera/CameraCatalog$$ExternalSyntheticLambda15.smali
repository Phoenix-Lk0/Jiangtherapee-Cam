.class public final synthetic Lcom/prismraw/camera/CameraCatalog$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/CameraCatalog$Output;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/CameraCatalog$Output;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraCatalog$$ExternalSyntheticLambda15;->f$0:Lcom/prismraw/camera/CameraCatalog$Output;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraCatalog$$ExternalSyntheticLambda15;->f$0:Lcom/prismraw/camera/CameraCatalog$Output;

    check-cast p1, Lcom/prismraw/camera/VendorDcg;

    invoke-static {v0, p1}, Lcom/prismraw/camera/CameraCatalog;->lambda$supports$2(Lcom/prismraw/camera/CameraCatalog$Output;Lcom/prismraw/camera/VendorDcg;)Z

    move-result p1

    return p1
.end method
