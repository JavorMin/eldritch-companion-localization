.class public final Lreynier/eldritchcompanion/GUI/fx/EndView;
.super Landroid/widget/FrameLayout;
.source "EndView.java"


# static fields
.field private static final BAND_WEIGHT:I = 0x2a

.field private static final DANGER_BORDER:I = -0x1fd7d1

.field private static final DANGER_FILL:I = 0x1fb3121b

.field private static final DANGER_TEXT:I = -0x8586

.field private static final HALO_DP:I = 0x44

.field private static final ICON_DP:I = 0x2c

.field private static final ICON_OVERLAP_DP:I = 0x1e


# instance fields
.field private final a:Landroid/app/Activity;

.field private final onConfirm:Ljava/lang/Runnable;

.field private final reduced:Z

.field private settled:Z


# direct methods
.method private constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 3

    .line 67
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 68
    iput-object p1, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    .line 69
    invoke-static {p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->reducedMotion(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->reduced:Z

    .line 70
    iput-object p2, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->onConfirm:Ljava/lang/Runnable;

    .line 71
    const p1, -0xe9e7da

    invoke-virtual {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/EndView;->setBackgroundColor(I)V

    .line 72
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/EndView;->setClickable(Z)V

    .line 73
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lreynier/eldritchcompanion/GUI/fx/EndView;->setClipChildren(Z)V

    .line 74
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->build()V

    .line 75
    return-void
.end method

.method static synthetic access$000(Lreynier/eldritchcompanion/GUI/fx/EndView;)V
    .registers 1

    .line 30
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->close()V

    return-void
.end method

.method static synthetic access$100(Lreynier/eldritchcompanion/GUI/fx/EndView;)V
    .registers 1

    .line 30
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->confirm()V

    return-void
.end method

.method static synthetic access$200(Lreynier/eldritchcompanion/GUI/fx/EndView;)Ljava/lang/Runnable;
    .registers 1

    .line 30
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->onConfirm:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$300(Lreynier/eldritchcompanion/GUI/fx/EndView;)Landroid/app/Activity;
    .registers 1

    .line 30
    iget-object p0, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    return-object p0
.end method

.method private band()Landroid/view/View;
    .registers 8

    .line 116
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 117
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const v3, 0x3e99999a    # 0.3f

    invoke-direct {v1, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;-><init>(Landroid/content/Context;F)V

    .line 118
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "rd_ao_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lreynier/eldritchcompanion/Config;->ANCIENT_ONE:Ljava/lang/String;

    invoke-static {v4}, Lreynier/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 119
    const v2, 0x3ed70a3d    # 0.42f

    invoke-virtual {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui$CoverImageView;->setAlpha(F)V

    .line 120
    invoke-static {v1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lighten(Landroid/view/View;)V

    .line 121
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/EndView;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 124
    const/4 v2, 0x3

    new-array v3, v2, [I

    fill-array-data v3, :array_da

    new-array v2, v2, [F

    fill-array-data v2, :array_e4

    invoke-static {v3, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->vGradient([I[F)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 126
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/EndView;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/EndView$2;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/EndView$2;-><init>(Lreynier/eldritchcompanion/GUI/fx/EndView;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 135
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 136
    new-instance v2, Landroid/widget/ImageView;

    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 137
    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const-string v4, "rd_ic_close"

    invoke-static {v3, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 138
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v5

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v4

    const/16 v6, 0x11

    invoke-direct {v3, v5, v4, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const-string v3, "rd_close"

    invoke-static {v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 140
    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    new-instance v3, Lreynier/eldritchcompanion/GUI/fx/EndView$3;

    invoke-direct {v3, p0}, Lreynier/eldritchcompanion/GUI/fx/EndView$3;-><init>(Lreynier/eldritchcompanion/GUI/fx/EndView;)V

    const/16 v4, 0x78

    invoke-static {v1, v2, v4, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 146
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x42100000    # 36.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v3

    const v5, 0x800035

    invoke-direct {v2, v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 148
    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 149
    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 150
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    return-object v0

    :array_da
    .array-data 4
        0x1a161826
        0x59161826
        -0xe9e7da
    .end array-data

    :array_e4
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private body()Landroid/view/View;
    .registers 13

    .line 157
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 158
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 159
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 160
    const v1, -0xe9e7da

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 162
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 163
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 164
    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v2

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-direct {p0, v6}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v6

    invoke-virtual {v0, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 166
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->launcherIcon()Landroid/view/View;

    move-result-object v2

    const/high16 v3, 0x42880000    # 68.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v3

    invoke-static {v5, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    const/16 v5, -0x2a

    invoke-direct {p0, v3, v5}, Lreynier/eldritchcompanion/GUI/fx/EndView;->gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "rd_ao_"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v5, Lreynier/eldritchcompanion/Config;->ANCIENT_ONE:Ljava/lang/String;

    invoke-static {v5}, Lreynier/eldritchcompanion/GUI/fx/Fx;->slug(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v5, -0x4a5404

    invoke-static {v2, v3, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->kicker(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 171
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 172
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    const/16 v6, 0xe

    invoke-direct {p0, v5, v6}, Lreynier/eldritchcompanion/GUI/fx/EndView;->gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const-string v5, "rd_end_title"

    invoke-static {v2, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/high16 v7, 0x42000000    # 32.0f

    const v8, -0x161613

    invoke-static {v2, v5, v7, v8}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 175
    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-static {v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->caslon(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 176
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 177
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    const/4 v7, 0x6

    invoke-direct {p0, v5, v7}, Lreynier/eldritchcompanion/GUI/fx/EndView;->gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    new-instance v2, Landroid/view/View;

    iget-object v5, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v2, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 180
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v8, 0x3

    new-array v8, v8, [I

    fill-array-data v8, :array_18e

    invoke-direct {v5, v7, v8}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v2, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 182
    const/high16 v5, 0x430c0000    # 140.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v5

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {p0, v7}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v8

    invoke-static {v5, v8}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    const/16 v8, 0xc

    invoke-direct {p0, v5, v8}, Lreynier/eldritchcompanion/GUI/fx/EndView;->gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const-string v5, "rd_end_body"

    invoke-static {v2, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/high16 v8, 0x41500000    # 13.0f

    const v9, -0x4d4936

    invoke-static {v2, v5, v8, v9}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 185
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 186
    const/4 v3, 0x0

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-virtual {v2, v3, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 187
    const/high16 v3, 0x438c0000    # 280.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 188
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-direct {p0, v3, v6}, Lreynier/eldritchcompanion/GUI/fx/EndView;->gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 190
    new-instance v2, Landroid/view/View;

    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v3, -0x1

    invoke-static {v3, v1, v7}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const-string v5, "rd_end_confirm"

    invoke-static {v2, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41700000    # 15.0f

    const v9, -0x8586

    const v10, -0x1fd7d1

    const v11, 0x1fb3121b

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lreynier/eldritchcompanion/GUI/fx/EndView;->button(Ljava/lang/String;FIII)Landroid/widget/TextView;

    move-result-object v2

    .line 194
    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v5

    int-to-float v5, v5

    new-instance v6, Lreynier/eldritchcompanion/GUI/fx/EndView$4;

    invoke-direct {v6, p0}, Lreynier/eldritchcompanion/GUI/fx/EndView$4;-><init>(Lreynier/eldritchcompanion/GUI/fx/EndView;)V

    const/16 v7, 0xaa

    invoke-static {v2, v5, v7, v6}, Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 200
    const/high16 v5, 0x42380000    # 46.0f

    invoke-direct {p0, v5}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v5

    invoke-static {v3, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-direct {p0, v5, v1}, Lreynier/eldritchcompanion/GUI/fx/EndView;->gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const-string v2, "rd_end_cancel"

    invoke-static {v1, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->str(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41600000    # 14.0f

    const v8, -0x161613

    const v9, -0xc0bdb3

    const/4 v10, 0x0

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lreynier/eldritchcompanion/GUI/fx/EndView;->button(Ljava/lang/String;FIII)Landroid/widget/TextView;

    move-result-object v1

    .line 203
    invoke-direct {p0, v4}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    new-instance v4, Lreynier/eldritchcompanion/GUI/fx/EndView$5;

    invoke-direct {v4, p0}, Lreynier/eldritchcompanion/GUI/fx/EndView$5;-><init>(Lreynier/eldritchcompanion/GUI/fx/EndView;)V

    const/16 v5, 0x78

    invoke-static {v1, v2, v5, v4}, Lreynier/eldritchcompanion/GUI/fx/Ui;->tap(Landroid/view/View;FILjava/lang/Runnable;)V

    .line 209
    const/high16 v2, 0x42300000    # 44.0f

    invoke-direct {p0, v2}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v2

    invoke-static {v3, v2}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    const/16 v3, 0x8

    invoke-direct {p0, v2, v3}, Lreynier/eldritchcompanion/GUI/fx/EndView;->gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    return-object v0

    :array_18e
    .array-data 4
        0x9184d9
        -0x6e7b27
        0x9184d9
    .end array-data
.end method

.method private build()V
    .registers 7

    .line 87
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/SkyView;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/SkyView;-><init>(Landroid/content/Context;)V

    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/EndView;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lreynier/eldritchcompanion/GUI/fx/EndView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 90
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 91
    const/high16 v2, 0x42c80000    # 100.0f

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    .line 92
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 93
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/EndView;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p0, v0, v3}, Lreynier/eldritchcompanion/GUI/fx/EndView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->band()Landroid/view/View;

    move-result-object v3

    const/4 v4, -0x1

    const/high16 v5, 0x42280000    # 42.0f

    invoke-static {v4, v2, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->body()Landroid/view/View;

    move-result-object v3

    const/high16 v5, 0x42680000    # 58.0f

    invoke-static {v4, v2, v5}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    invoke-virtual {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/EndView;->setFocusableInTouchMode(Z)V

    .line 100
    invoke-virtual {p0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->requestFocus()Z

    .line 101
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/EndView$1;

    invoke-direct {v0, p0}, Lreynier/eldritchcompanion/GUI/fx/EndView$1;-><init>(Lreynier/eldritchcompanion/GUI/fx/EndView;)V

    invoke-virtual {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 111
    return-void
.end method

.method private button(Ljava/lang/String;FIII)Landroid/widget/TextView;
    .registers 7

    .line 240
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-static {v0, p1, p2, p3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 241
    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 242
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p0, p2}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result p2

    const/high16 p3, 0x41000000    # 8.0f

    invoke-direct {p0, p3}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result p3

    invoke-static {p5, p4, p2, p3}, Lreynier/eldritchcompanion/GUI/fx/Ui;->rect(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 243
    return-object p1
.end method

.method private close()V
    .registers 4

    .line 271
    iget-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->settled:Z

    if-eqz v0, :cond_5

    .line 272
    return-void

    .line 274
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->settled:Z

    .line 275
    invoke-virtual {p0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-boolean v1, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->reduced:Z

    if-eqz v1, :cond_18

    const-wide/16 v1, 0x96

    goto :goto_1a

    :cond_18
    const-wide/16 v1, 0xb4

    :goto_1a
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/EndView$7;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/EndView$7;-><init>(Lreynier/eldritchcompanion/GUI/fx/EndView;)V

    .line 276
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 281
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 282
    return-void
.end method

.method private confirm()V
    .registers 3

    .line 290
    iget-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->settled:Z

    if-eqz v0, :cond_5

    .line 291
    return-void

    .line 293
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->settled:Z

    .line 294
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 295
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/EndView$8;

    invoke-direct {v1, p0}, Lreynier/eldritchcompanion/GUI/fx/EndView$8;-><init>(Lreynier/eldritchcompanion/GUI/fx/EndView;)V

    invoke-static {v0, v1}, Lreynier/eldritchcompanion/GUI/fx/IrisView;->close(Landroid/view/ViewGroup;Ljava/lang/Runnable;)V

    .line 303
    return-void
.end method

.method private static cover()Landroid/widget/FrameLayout$LayoutParams;
    .registers 2

    .line 82
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private dp(F)I
    .registers 3

    .line 78
    iget-object v0, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lreynier/eldritchcompanion/GUI/fx/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    return p1
.end method

.method private enter()V
    .registers 6

    .line 260
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->setAlpha(F)V

    .line 261
    iget-boolean v1, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->reduced:Z

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_1c

    .line 262
    invoke-virtual {p0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x96

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 263
    return-void

    .line 265
    :cond_1c
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, v1}, Lreynier/eldritchcompanion/GUI/fx/EndView;->setTranslationY(F)V

    .line 266
    invoke-virtual {p0}, Lreynier/eldritchcompanion/GUI/fx/EndView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v3, 0xdc

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/PathInterpolator;

    const v3, 0x3f4ccccd    # 0.8f

    const v4, 0x3e4ccccd    # 0.2f

    invoke-direct {v1, v4, v3, v4, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    .line 267
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 268
    return-void
.end method

.method private gap(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 3

    .line 251
    int-to-float p2, p2

    invoke-direct {p0, p2}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 252
    const/4 p2, 0x1

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 253
    return-object p1
.end method

.method private static halo()Landroid/graphics/drawable/Drawable;
    .registers 2

    .line 226
    new-instance v0, Landroid/graphics/drawable/PaintDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/PaintDrawable;-><init>()V

    .line 227
    new-instance v1, Landroid/graphics/drawable/shapes/OvalShape;

    invoke-direct {v1}, Landroid/graphics/drawable/shapes/OvalShape;-><init>()V

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/PaintDrawable;->setShape(Landroid/graphics/drawable/shapes/Shape;)V

    .line 228
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/EndView$6;

    invoke-direct {v1}, Lreynier/eldritchcompanion/GUI/fx/EndView$6;-><init>()V

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/PaintDrawable;->setShaderFactory(Landroid/graphics/drawable/ShapeDrawable$ShaderFactory;)V

    .line 236
    return-object v0
.end method

.method private launcherIcon()Landroid/view/View;
    .registers 7

    .line 215
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 216
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 217
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/EndView;->halo()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 218
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/EndView;->cover()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 220
    iget-object v2, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, p0, Lreynier/eldritchcompanion/GUI/fx/EndView;->a:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 221
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x42300000    # 44.0f

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lreynier/eldritchcompanion/GUI/fx/EndView;->dp(F)I

    move-result v3

    const/16 v5, 0x11

    invoke-direct {v2, v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    return-object v0
.end method

.method public static show(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .registers 4

    .line 59
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 60
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/EndView;

    invoke-direct {v1, p0, p1}, Lreynier/eldritchcompanion/GUI/fx/EndView;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 61
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p1, -0x1

    invoke-direct {p0, p1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 63
    invoke-direct {v1}, Lreynier/eldritchcompanion/GUI/fx/EndView;->enter()V

    .line 64
    return-void
.end method

.method private wrap()Landroid/widget/LinearLayout$LayoutParams;
    .registers 2

    .line 247
    const/4 v0, -0x2

    invoke-static {v0, v0}, Lreynier/eldritchcompanion/GUI/fx/Ui;->lp(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method
