.class public final Lreynier/eldritchcompanion/GUI/fx/Fx;
.super Ljava/lang/Object;
.source "Fx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final TAG:Ljava/lang/String; = "eldritch.fx"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 9
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .registers 4

    .line 69
    nop

    .line 70
    nop

    .line 71
    nop

    .line 72
    nop

    .line 73
    nop

    .line 74
    nop

    .line 76
    nop

    .line 78
    nop

    .line 81
    nop

    .line 84
    nop

    .line 85
    new-instance p0, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide/16 v0, 0x539

    invoke-direct {p0, v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;-><init>(J)V

    new-instance v2, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;

    invoke-direct {v2, v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;-><init>(J)V

    .line 86
    const/4 v0, 0x0

    :goto_17
    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_22

    .line 87
    invoke-virtual {p0}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;->next()D

    .line 88
    nop

    .line 86
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 90
    :cond_22
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "Fx: ok"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 91
    return-void
.end method

.method public static slug(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 23
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x5f

    if-ge v2, v3, :cond_47

    .line 24
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    .line 25
    const/16 v5, 0x61

    if-lt v3, v5, :cond_23

    const/16 v5, 0x7a

    if-le v3, v5, :cond_2b

    :cond_23
    const/16 v5, 0x30

    if-lt v3, v5, :cond_2f

    const/16 v5, 0x39

    if-gt v3, v5, :cond_2f

    .line 26
    :cond_2b
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_44

    .line 27
    :cond_2f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_44

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v3

    if-eq v3, v4, :cond_44

    .line 28
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 23
    :cond_44
    :goto_44
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 31
    :cond_47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    .line 32
    :goto_4b
    if-lez p0, :cond_58

    add-int/lit8 v2, p0, -0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    if-ne v2, v4, :cond_58

    .line 33
    add-int/lit8 p0, p0, -0x1

    goto :goto_4b

    .line 35
    :cond_58
    invoke-virtual {v0, v1, p0}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static stations(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 44
    const-string v0, " \u2014 "

    const-string v1, " \u00b7 "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, " - "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
