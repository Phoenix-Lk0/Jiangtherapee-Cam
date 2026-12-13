.class public final synthetic Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda6;->f$0:Lcom/prismraw/camera/MainActivity;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda6;->f$0:Lcom/prismraw/camera/MainActivity;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {v0, p1}, Lcom/prismraw/camera/MainActivity;->lambda$buildLenses$18$com-prismraw-camera-MainActivity(Ljava/lang/Integer;)Z

    move-result p1

    return p1
.end method
