.class public final synthetic Lcom/prismraw/camera/CameraCatalog$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Lcom/prismraw/camera/CameraCatalog$Stream;

    invoke-static {p1}, Lcom/prismraw/camera/CameraCatalog;->lambda$sessionStreams$8(Lcom/prismraw/camera/CameraCatalog$Stream;)I

    move-result p1

    return p1
.end method
