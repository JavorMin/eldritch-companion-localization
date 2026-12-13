.class final Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;
.super Ljava/lang/Object;
.source "CardFx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "D"
.end annotation


# instance fields
.field final art:Ljava/lang/String;

.field final footAlpha:F

.field final footContain:Z

.field final footFocus:F

.field final footHeight:I

.field final hue:I

.field final key:Ljava/lang/String;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIFFZ)V
    .registers 9

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    iput-object p1, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->key:Ljava/lang/String;

    .line 86
    iput-object p2, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->title:Ljava/lang/String;

    .line 87
    iput-object p3, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->art:Ljava/lang/String;

    .line 88
    iput p4, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->hue:I

    .line 89
    iput p5, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->footHeight:I

    .line 90
    iput p6, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->footAlpha:F

    .line 91
    iput p7, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->footFocus:F

    .line 92
    iput-boolean p8, p0, Lio/github/javormin/eldritchcompanion/GUI/fx/CardFx$D;->footContain:Z

    .line 93
    return-void
.end method
