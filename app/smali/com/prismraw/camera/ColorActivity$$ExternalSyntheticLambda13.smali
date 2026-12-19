.class public final synthetic Lcom/prismraw/camera/ColorActivity$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/prismraw/camera/ColorActivity;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:[I


# direct methods
.method public synthetic constructor <init>(Lcom/prismraw/camera/ColorActivity;[Ljava/lang/String;[I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/prismraw/camera/ColorActivity$$ExternalSyntheticLambda13;->f$0:Lcom/prismraw/camera/ColorActivity;

    iput-object p2, p0, Lcom/prismraw/camera/ColorActivity$$ExternalSyntheticLambda13;->f$1:[Ljava/lang/String;

    iput-object p3, p0, Lcom/prismraw/camera/ColorActivity$$ExternalSyntheticLambda13;->f$2:[I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/prismraw/camera/ColorActivity$$ExternalSyntheticLambda13;->f$0:Lcom/prismraw/camera/ColorActivity;

    iget-object v1, p0, Lcom/prismraw/camera/ColorActivity$$ExternalSyntheticLambda13;->f$1:[Ljava/lang/String;

    iget-object v2, p0, Lcom/prismraw/camera/ColorActivity$$ExternalSyntheticLambda13;->f$2:[I

    invoke-virtual {v0, v1, v2}, Lcom/prismraw/camera/ColorActivity;->lambda$showControls$13$com-prismraw-camera-ColorActivity([Ljava/lang/String;[I)V

    return-void
.end method
