.class public final synthetic Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda46;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/MainActivity;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Lcom/prismraw/camera/N7Htp$Fallback;


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/MainActivity;Landroid/content/Context;Lcom/prismraw/camera/N7Htp$Fallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda46;->f$0:Lcom/prismraw/camera/MainActivity;

    iput-object p2, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda46;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda46;->f$2:Lcom/prismraw/camera/N7Htp$Fallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda46;->f$0:Lcom/prismraw/camera/MainActivity;

    iget-object v1, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda46;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/prismraw/camera/MainActivity$$ExternalSyntheticLambda46;->f$2:Lcom/prismraw/camera/N7Htp$Fallback;

    invoke-virtual {v0, v1, v2}, Lcom/prismraw/camera/MainActivity;->lambda$n7Fallback$29$com-prismraw-camera-MainActivity(Landroid/content/Context;Lcom/prismraw/camera/N7Htp$Fallback;)V

    return-void
.end method
