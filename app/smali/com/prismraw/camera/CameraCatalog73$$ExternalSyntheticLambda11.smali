.class public final synthetic Lcom/prismraw/camera/CameraCatalog73$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToLongFunction;


# instance fields
.field public final synthetic f$0:Landroid/util/Size;

.field public final synthetic f$1:Landroid/graphics/Rect;


# direct methods
.method public synthetic constructor <init>(Landroid/util/Size;Landroid/graphics/Rect;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/CameraCatalog73$$ExternalSyntheticLambda11;->f$0:Landroid/util/Size;

    iput-object p2, p0, Lcom/prismraw/camera/CameraCatalog73$$ExternalSyntheticLambda11;->f$1:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method public final applyAsLong(Ljava/lang/Object;)J
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/CameraCatalog73$$ExternalSyntheticLambda11;->f$0:Landroid/util/Size;

    iget-object v1, p0, Lcom/prismraw/camera/CameraCatalog73$$ExternalSyntheticLambda11;->f$1:Landroid/graphics/Rect;

    check-cast p1, Landroid/util/Size;

    invoke-static {v0, v1, p1}, Lcom/prismraw/camera/CameraCatalog73;->lambda$rawChoices$4(Landroid/util/Size;Landroid/graphics/Rect;Landroid/util/Size;)J

    move-result-wide v0

    return-wide v0
.end method
