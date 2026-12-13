.class public final synthetic Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda4;->f$0:I

    return-void
.end method


# virtual methods
.method public final onHeaderDecoded(Landroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .locals 1

    .line 0
    iget v0, p0, Lcom/prismraw/camera/WorkspaceActivity$$ExternalSyntheticLambda4;->f$0:I

    invoke-static {v0, p1, p2, p3}, Lcom/prismraw/camera/WorkspaceActivity;->lambda$viewResult$16(ILandroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V

    return-void
.end method
