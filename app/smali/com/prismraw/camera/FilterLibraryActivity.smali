.class public final Lcom/prismraw/camera/FilterLibraryActivity;
.super Landroid/app/Activity;
.source "FilterLibraryActivity.java"


# instance fields
.field private choices:Landroid/widget/LinearLayout;

.field private decodeEpoch:I

.field private final decoder:Ljava/util/concurrent/ExecutorService;

.field private filename:Landroid/widget/TextView;

.field private jpeg:Z

.field private final main:Landroid/os/Handler;

.field private mode:Ljava/lang/String;

.field private modes:Landroid/widget/LinearLayout;

.field private name:Ljava/lang/String;

.field private preview:Landroid/widget/ImageView;

.field private raw:Z

.field private source:Landroid/net/Uri;

.field private status:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 16
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 19
    const-string v0, ""

    iput-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->name:Ljava/lang/String;

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->main:Landroid/os/Handler;

    .line 25
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->decoder:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private build()V
    .locals 12

    .line 52
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/prismraw/camera/Ui;->window(Landroid/app/Activity;Z)V

    invoke-static {p0}, Lcom/prismraw/camera/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    const v2, -0xeeeeef

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v2, 0x10

    invoke-static {p0, v1, v2}, Lcom/prismraw/camera/Ui;->insets(Landroid/app/Activity;Landroid/view/View;I)V

    invoke-static {p0}, Lcom/prismraw/camera/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v3, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda2;-><init>(Lcom/prismraw/camera/FilterLibraryActivity;)V

    const-string v4, "back"

    const-string v5, "\u8fd4\u56de\u7167\u7247"

    invoke-static {p0, v4, v5, v0, v3}, Lcom/prismraw/camera/Ui;->iconButton(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42300000    # 44.0f

    invoke-direct {p0, v5}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x42500000    # 52.0f

    invoke-direct {p0, v7}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v7

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "\u6ee4\u955c\u5e93"

    const/16 v4, 0x18

    const v6, -0xc0b11

    invoke-direct {p0, v3, v4, v6}, Lcom/prismraw/camera/FilterLibraryActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42600000    # 56.0f

    invoke-direct {p0, v7}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v8

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v4, v9, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda3;-><init>(Lcom/prismraw/camera/FilterLibraryActivity;)V

    const-string v3, "\u65e0\u6ee4\u955c"

    invoke-static {p0, v3, v9, v0, v2}, Lcom/prismraw/camera/Ui;->button(Landroid/content/Context;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0}, Lcom/prismraw/camera/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->modes:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->modes:Landroid/widget/LinearLayout;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v4

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {p0, v8}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v11

    invoke-virtual {v2, v9, v4, v9, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->modes:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 53
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->preview:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->preview:Landroid/widget/ImageView;

    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->preview:Landroid/widget/ImageView;

    const v4, -0xe4e4e5

    const/16 v11, 0xe

    invoke-static {p0, v4, v11}, Lcom/prismraw/camera/Ui;->shape(Landroid/content/Context;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->preview:Landroid/widget/ImageView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v2, 0xc

    const v4, -0x595c62

    const-string v10, "\u9009\u62e9\u7167\u7247"

    invoke-direct {p0, v10, v2, v4}, Lcom/prismraw/camera/FilterLibraryActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->filename:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->filename:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->setSingleLine()V

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->filename:Landroid/widget/TextView;

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->filename:Landroid/widget/TextView;

    invoke-direct {p0, v8}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v3

    invoke-virtual {v2, v9, v4, v9, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->filename:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, ""

    invoke-direct {p0, v2, v11, v6}, Lcom/prismraw/camera/FilterLibraryActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->status:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setAccessibilityLiveRegion(I)V

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->status:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v7}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0}, Lcom/prismraw/camera/Ui;->column(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->choices:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->choices:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 54
    new-instance v2, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda4;-><init>(Lcom/prismraw/camera/FilterLibraryActivity;)V

    invoke-static {p0, v10, v9, v0, v2}, Lcom/prismraw/camera/Ui;->button(Landroid/content/Context;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42400000    # 48.0f

    invoke-direct {p0, v3}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v3

    invoke-direct {v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, v1}, Lcom/prismraw/camera/FilterLibraryActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method private describe()V
    .locals 8

    .line 56
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->raw:Z

    iput-boolean v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->jpeg:Z

    const-string v1, ""

    iput-object v1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->name:Ljava/lang/String;

    .line 57
    nop

    .line 58
    :try_start_0
    invoke-virtual {p0}, Lcom/prismraw/camera/FilterLibraryActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 59
    goto :goto_0

    :catch_0
    move-exception v1

    const/4 v1, 0x0

    .line 60
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Lcom/prismraw/camera/FilterLibraryActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    const-string v4, "_display_name"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_1 .. :try_end_1} :catch_1

    .line 61
    if-eqz v2, :cond_1

    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/prismraw/camera/FilterLibraryActivity;->name:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 60
    :catchall_0
    move-exception v3

    if-eqz v2, :cond_0

    :try_start_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_1
    throw v3

    .line 62
    :cond_1
    :goto_2
    if-eqz v2, :cond_2

    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_3

    :catch_1
    move-exception v2

    .line 63
    :cond_2
    :goto_3
    const-string v2, "image/x-adobe-dng"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->name:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ".dng"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_3
    const/4 v0, 0x1

    :cond_4
    iput-boolean v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->raw:Z

    .line 64
    iget-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->name:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/prismraw/camera/JtlWorker;->isJpeg(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->jpeg:Z

    .line 65
    return-void
.end method

.method private dp(F)I
    .locals 0

    .line 27
    invoke-static {p0, p1}, Lcom/prismraw/camera/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private renderModes()V
    .locals 11

    .line 67
    iget-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->modes:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 68
    const-string v0, "jtl"

    iget-object v1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 69
    new-instance v1, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda5;-><init>(Lcom/prismraw/camera/FilterLibraryActivity;)V

    const-string v2, "JTL"

    const/4 v3, 0x1

    invoke-static {p0, v2, v0, v3, v1}, Lcom/prismraw/camera/Ui;->button(Landroid/content/Context;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    .line 73
    const-string v2, "filter_mode_jtl"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 74
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setSelected(Z)V

    .line 75
    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->modes:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42380000    # 46.0f

    invoke-direct {p0, v5}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    iget-object v1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->filename:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    if-nez v2, :cond_0

    const-string v2, "\u5c1a\u672a\u9009\u62e9\u7167\u7247"

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "\u5df2\u9009\u62e9\u7167\u7247"

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->name:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    iget-object v1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->choices:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 78
    if-nez v0, :cond_2

    .line 79
    iget-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->status:Landroid/widget/TextView;

    const-string v1, "\u65e0\u6ee4\u955c \u00b7 \u539f\u56fe"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    return-void

    .line 82
    :cond_2
    iget-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->status:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->jpeg:Z

    if-eqz v1, :cond_3

    const-string v1, "\u7167\u7247 \u00b7 \u672c\u5730\u663e\u5f71"

    goto :goto_1

    .line 83
    :cond_3
    iget-boolean v1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->raw:Z

    if-eqz v1, :cond_4

    const-string v1, "\u539f\u59cb DNG \u00b7 \u672c\u5730\u663e\u5f71"

    goto :goto_1

    :cond_4
    const-string v1, "\u8bf7\u9009\u62e9 RAW\u3001JPEG\u3001PNG\u3001WebP\u3001HEIF \u6216 AVIF \u7167\u7247"

    .line 82
    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    iget-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->choices:Landroid/widget/LinearLayout;

    const/16 v1, 0x11

    const v2, -0xc0b11

    const-string v4, "JTL \u672c\u5730\u663e\u5f71"

    invoke-direct {p0, v4, v1, v2}, Lcom/prismraw/camera/FilterLibraryActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    const/16 v0, 0xc

    const v1, -0x595c62

    const-string v2, "\u4f7f\u7528\u5f95\u5361\u751f\u52a8\u8c03\u6574\u7167\u7247\u5e76\u4fdd\u5b58\u6210\u7247"

    invoke-direct {p0, v2, v0, v1}, Lcom/prismraw/camera/FilterLibraryActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 86
    const/high16 v1, 0x40a00000    # 5.0f

    invoke-direct {p0, v1}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v1, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 87
    iget-object v1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->choices:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    invoke-static {p0}, Lcom/prismraw/camera/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 89
    const-string v2, "vivid"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v1

    move v5, v4

    :goto_2
    array-length v6, v1

    if-ge v5, v6, :cond_8

    aget-object v6, v1, v5

    .line 90
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 91
    const-string v8, "\u751f\u52a8"

    new-instance v9, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda6;

    invoke-direct {v9, p0, v6}, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda6;-><init>(Lcom/prismraw/camera/FilterLibraryActivity;Ljava/lang/String;)V

    invoke-static {p0, v8, v4, v3, v9}, Lcom/prismraw/camera/Ui;->button(Landroid/content/Context;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    .line 93
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "jtl_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 94
    iget-object v6, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    if-eqz v6, :cond_6

    iget-boolean v6, p0, Lcom/prismraw/camera/FilterLibraryActivity;->raw:Z

    if-nez v6, :cond_5

    iget-boolean v6, p0, Lcom/prismraw/camera/FilterLibraryActivity;->jpeg:Z

    if-eqz v6, :cond_6

    :cond_5
    move v6, v3

    goto :goto_3

    :cond_6
    move v6, v4

    :goto_3
    invoke-virtual {v8, v6}, Landroid/widget/Button;->setEnabled(Z)V

    .line 95
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42580000    # 54.0f

    invoke-direct {p0, v9}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v9

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v6, v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 96
    if-nez v7, :cond_7

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {p0, v7}, Lcom/prismraw/camera/FilterLibraryActivity;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 97
    :cond_7
    invoke-virtual {v0, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 99
    :cond_8
    iget-object v1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->choices:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    iget-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->choices:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/prismraw/camera/Ui;->gap(Landroid/widget/LinearLayout;I)V

    .line 101
    return-void
.end method

.method private show(Landroid/net/Uri;Z)V
    .locals 3

    .line 103
    iget v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->decodeEpoch:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->decodeEpoch:I

    iget-object v1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->decoder:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda0;-><init>(Lcom/prismraw/camera/FilterLibraryActivity;Landroid/net/Uri;ZI)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 0

    .line 28
    invoke-static {p0, p1, p2, p3}, Lcom/prismraw/camera/Ui;->text(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method synthetic lambda$build$0$com-prismraw-camera-FilterLibraryActivity(Landroid/view/View;)V
    .locals 0

    .line 52
    invoke-virtual {p0}, Lcom/prismraw/camera/FilterLibraryActivity;->finish()V

    return-void
.end method

.method synthetic lambda$build$1$com-prismraw-camera-FilterLibraryActivity(Landroid/view/View;)V
    .locals 0

    .line 52
    const-string p1, "none"

    iput-object p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->mode:Ljava/lang/String;

    invoke-direct {p0}, Lcom/prismraw/camera/FilterLibraryActivity;->renderModes()V

    return-void
.end method

.method synthetic lambda$build$2$com-prismraw-camera-FilterLibraryActivity(Landroid/view/View;)V
    .locals 1

    .line 54
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "image/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/16 v0, 0x335

    invoke-virtual {p0, p1, v0}, Lcom/prismraw/camera/FilterLibraryActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method synthetic lambda$renderModes$3$com-prismraw-camera-FilterLibraryActivity(Landroid/view/View;)V
    .locals 0

    .line 70
    const-string p1, "jtl"

    iput-object p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->mode:Ljava/lang/String;

    .line 71
    invoke-direct {p0}, Lcom/prismraw/camera/FilterLibraryActivity;->renderModes()V

    .line 72
    return-void
.end method

.method synthetic lambda$renderModes$4$com-prismraw-camera-FilterLibraryActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 2

    .line 92
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lcom/prismraw/camera/ColorActivity;

    invoke-direct {p2, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "source"

    iget-object v1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p2

    const-string v0, "profile"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/prismraw/camera/FilterLibraryActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$show$5$com-prismraw-camera-FilterLibraryActivity(ILandroid/graphics/Bitmap;)V
    .locals 1

    .line 103
    invoke-virtual {p0}, Lcom/prismraw/camera/FilterLibraryActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->decodeEpoch:I

    if-ne p1, v0, :cond_0

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->preview:Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$show$6$com-prismraw-camera-FilterLibraryActivity(Landroid/net/Uri;ZI)V
    .locals 6

    .line 103
    :try_start_0
    new-instance v5, Landroid/os/CancellationSignal;

    invoke-direct {v5}, Landroid/os/CancellationSignal;-><init>()V

    const/4 v3, 0x0

    const/16 v4, 0x4b0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-static/range {v0 .. v5}, Lcom/prismraw/camera/GalleryThumbnails;->decode(Landroid/content/Context;Landroid/net/Uri;ZZILandroid/os/CancellationSignal;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const/4 p1, 0x0

    :goto_0
    iget-object p2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->main:Landroid/os/Handler;

    new-instance v0, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p3, p1}, Lcom/prismraw/camera/FilterLibraryActivity$$ExternalSyntheticLambda1;-><init>(Lcom/prismraw/camera/FilterLibraryActivity;ILandroid/graphics/Bitmap;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 104
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x335

    if-ne p1, v0, :cond_2

    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    if-eqz p3, :cond_2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    :try_start_0
    invoke-virtual {p0}, Lcom/prismraw/camera/FilterLibraryActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object p2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    invoke-direct {p0}, Lcom/prismraw/camera/FilterLibraryActivity;->describe()V

    iget-boolean p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->raw:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->jpeg:Z

    if-eqz p1, :cond_0

    goto :goto_1

    :cond_0
    const-string p1, "none"

    goto :goto_2

    :cond_1
    :goto_1
    const-string p1, "jtl"

    :goto_2
    iput-object p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->mode:Ljava/lang/String;

    iget-object p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    iget-boolean p2, p0, Lcom/prismraw/camera/FilterLibraryActivity;->raw:Z

    invoke-direct {p0, p1, p2}, Lcom/prismraw/camera/FilterLibraryActivity;->show(Landroid/net/Uri;Z)V

    invoke-direct {p0}, Lcom/prismraw/camera/FilterLibraryActivity;->renderModes()V

    :cond_2
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 31
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 32
    invoke-virtual {p0}, Lcom/prismraw/camera/FilterLibraryActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "mode"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->mode:Ljava/lang/String;

    .line 33
    invoke-virtual {p0}, Lcom/prismraw/camera/FilterLibraryActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "source"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    iput-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    .line 34
    if-eqz p1, :cond_0

    .line 35
    iget-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->mode:Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->mode:Ljava/lang/String;

    .line 36
    const-string v0, ""

    invoke-virtual {p1, v2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 37
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    .line 39
    :cond_0
    iget-object p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/prismraw/camera/FilterLibraryActivity;->describe()V

    .line 40
    :cond_1
    iget-object p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->mode:Ljava/lang/String;

    const-string v0, "jtl"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->mode:Ljava/lang/String;

    const-string v1, "none"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->raw:Z

    if-nez p1, :cond_3

    iget-boolean p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->jpeg:Z

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    move-object v0, v1

    :cond_3
    :goto_0
    iput-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->mode:Ljava/lang/String;

    .line 41
    :cond_4
    invoke-direct {p0}, Lcom/prismraw/camera/FilterLibraryActivity;->build()V

    .line 42
    iget-object p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    iget-boolean v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->raw:Z

    invoke-direct {p0, p1, v0}, Lcom/prismraw/camera/FilterLibraryActivity;->show(Landroid/net/Uri;Z)V

    .line 43
    :cond_5
    invoke-direct {p0}, Lcom/prismraw/camera/FilterLibraryActivity;->renderModes()V

    .line 44
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 105
    iget v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->decodeEpoch:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->decodeEpoch:I

    iget-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->decoder:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 47
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 48
    const-string v0, "mode"

    iget-object v1, p0, Lcom/prismraw/camera/FilterLibraryActivity;->mode:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    iget-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/prismraw/camera/FilterLibraryActivity;->source:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    const-string v1, "source"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    return-void
.end method
