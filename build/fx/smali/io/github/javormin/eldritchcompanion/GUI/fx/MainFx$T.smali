.class final Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;
.super Ljava/lang/Object;
.source "MainFx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "T"
.end annotation


# instance fields
.field final art:Ljava/lang/String;

.field artAlpha:F

.field focusY:F

.field height:I

.field final hue:I

.field final id:Ljava/lang/String;

.field pencil:Z

.field span:Z

.field final sub:Ljava/lang/String;

.field final title:Ljava/lang/String;

.field titleColor:I

.field token:Z

.field washAlpha:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    const/16 v0, 0x6c

    iput v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->height:I

    const/16 v0, 0x40

    iput v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->washAlpha:I

    .line 57
    const v0, 0x3e8f5c29    # 0.28f

    iput v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->focusY:F

    const v0, 0x3f59999a    # 0.85f

    iput v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->artAlpha:F

    .line 61
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->id:Ljava/lang/String;

    .line 62
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->title:Ljava/lang/String;

    .line 63
    iput-object p3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->sub:Ljava/lang/String;

    .line 64
    iput-object p4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->art:Ljava/lang/String;

    .line 65
    iput p5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->hue:I

    .line 66
    iput p5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->titleColor:I

    .line 67
    return-void
.end method


# virtual methods
.method crop(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;
    .registers 2

    .line 70
    iput p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->focusY:F

    return-object p0
.end method

.method h(I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;
    .registers 2

    .line 69
    iput p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->height:I

    return-object p0
.end method

.method op(F)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;
    .registers 2

    .line 71
    iput p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->artAlpha:F

    return-object p0
.end method

.method pencil()Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;
    .registers 2

    .line 76
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->pencil:Z

    return-object p0
.end method

.method span()Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;
    .registers 2

    .line 74
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->span:Z

    return-object p0
.end method

.method title(I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;
    .registers 2

    .line 72
    iput p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->titleColor:I

    return-object p0
.end method

.method token()Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;
    .registers 2

    .line 75
    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->token:Z

    return-object p0
.end method

.method wash(I)Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;
    .registers 2

    .line 73
    iput p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/MainFx$T;->washAlpha:I

    return-object p0
.end method
