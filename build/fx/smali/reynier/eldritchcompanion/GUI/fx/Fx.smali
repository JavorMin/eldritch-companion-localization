.class public final Lreynier/eldritchcompanion/GUI/fx/Fx;
.super Ljava/lang/Object;
.source "Fx.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;,
        Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field static final GLYPHS:Ljava/lang/String; = "\u0394\u0398\u039b\u039e\u03a0\u03a3\u03a6\u03a8\u03a9\u2020\u2021\u2727\u2609\u263d\u26b9\u2234\u2235\u00a7\u00b6\u16df\u16a6\u16c9"

.field private static final MAPS:[[Ljava/lang/String;

.field public static final TAG:Ljava/lang/String; = "eldritch.fx"


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 13
    nop

    .line 61
    const/16 v0, 0xb

    new-array v0, v0, [[Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "AMERICAS"

    const-string v3, "arkham"

    const-string v4, "san_francisco"

    const-string v5, "buenos_aires"

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "EUROPE"

    const-string v3, "london"

    const-string v4, "rome"

    const-string v5, "istanbul"

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "ASIA"

    const-string v3, "shanghai"

    const-string v4, "tokyo"

    const-string v5, "sydney"

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "GENERAL"

    const-string v3, "city"

    const-string v4, "wilderness"

    const-string v5, "sea"

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "RESEARCH"

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "ANTARCTICA-WEST"

    const-string v3, "snowy_mountains"

    const-string v4, "city_of_the_elder_things"

    const-string v5, "plateau_of_leng"

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "ANTARCTICA-EAST"

    const-string v3, "miskatonic_outpost"

    const-string v5, "lake_camp"

    const-string v6, "frozen_waste"

    filled-new-array {v2, v3, v5, v6}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "ANTARCTICA-RESEARCH"

    filled-new-array {v2, v3, v6, v4}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "AFRICA"

    const-string v3, "the_sahara_desert"

    const-string v4, "tel_el_amarna"

    const-string v5, "the_nile_river"

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "EGYPT"

    const-string v3, "alexandria"

    const-string v4, "the_bent_pyramid"

    const-string v5, "cairo"

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "DREAMLANDS"

    const-string v3, "celephais"

    const-string v4, "ulthar"

    const-string v5, "dylath_leen"

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    sput-object v0, Lreynier/eldritchcompanion/GUI/fx/Fx;->MAPS:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method private static checkMorph()V
    .registers 9

    .line 301
    new-instance v0, Ljava/util/Random;

    const-wide/16 v1, 0x4

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    .line 302
    nop

    .line 304
    const-string v1, "Americas"

    const-string v2, "\u0410\u043c\u0435\u0440\u0438\u043a\u0430"

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4, v0}, Lreynier/eldritchcompanion/GUI/fx/Fx;->morph(Ljava/lang/String;Ljava/lang/String;FZLjava/util/Random;)Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;

    .line 305
    nop

    .line 307
    nop

    .line 308
    nop

    .line 310
    const/4 v3, 0x0

    :goto_16
    const/16 v5, 0x13

    if-gt v3, v5, :cond_33

    .line 311
    int-to-float v5, v3

    const/high16 v6, 0x41980000    # 19.0f

    div-float/2addr v5, v6

    invoke-static {v1, v2, v5, v4, v0}, Lreynier/eldritchcompanion/GUI/fx/Fx;->morph(Ljava/lang/String;Ljava/lang/String;FZLjava/util/Random;)Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;

    move-result-object v5

    .line 312
    nop

    .line 313
    const/4 v6, 0x0

    :goto_24
    add-int/lit8 v7, v6, 0x1

    iget-object v8, v5, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;->bands:[I

    array-length v8, v8

    if-ge v7, v8, :cond_30

    .line 314
    nop

    .line 315
    nop

    .line 313
    add-int/lit8 v6, v6, 0x2

    goto :goto_24

    .line 310
    :cond_30
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 319
    :cond_33
    const-string v1, "a b \u00b7 c-d"

    .line 320
    const/4 v2, 0x0

    :goto_36
    const/16 v3, 0xc

    if-gt v2, v3, :cond_54

    .line 321
    int-to-float v3, v2

    const/high16 v5, 0x41400000    # 12.0f

    div-float/2addr v3, v5

    const-string v5, "x y \u00b7 z-w"

    invoke-static {v5, v1, v3, v4, v0}, Lreynier/eldritchcompanion/GUI/fx/Fx;->morph(Ljava/lang/String;Ljava/lang/String;FZLjava/util/Random;)Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;

    move-result-object v3

    iget-object v3, v3, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;->text:Ljava/lang/String;

    .line 322
    const/4 v3, 0x0

    :goto_47
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v3, v5, :cond_51

    .line 323
    nop

    .line 322
    add-int/lit8 v3, v3, 0x1

    goto :goto_47

    .line 320
    :cond_51
    add-int/lit8 v2, v2, 0x1

    goto :goto_36

    .line 327
    :cond_54
    nop

    .line 328
    return-void
.end method

.method private static glyph(Ljava/util/Random;)C
    .registers 3

    .line 228
    const-string v0, "\u0394\u0398\u039b\u039e\u03a0\u03a3\u03a6\u03a8\u03a9\u2020\u2021\u2727\u2609\u263d\u26b9\u2234\u2235\u00a7\u00b6\u16df\u16a6\u16c9"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    return p0
.end method

.method public static hasStations(Ljava/lang/String;)Z
    .registers 2

    .line 88
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lreynier/eldritchcompanion/GUI/fx/Fx;->mapKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 v0, 0x1

    :cond_8
    return v0
.end method

.method public static left(II)I
    .registers 2

    .line 93
    add-int/lit8 p0, p0, -0x1

    sub-int/2addr p0, p1

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static main([Ljava/lang/String;)V
    .registers 4

    .line 253
    nop

    .line 254
    nop

    .line 255
    nop

    .line 256
    nop

    .line 257
    nop

    .line 258
    nop

    .line 260
    nop

    .line 262
    nop

    .line 265
    nop

    .line 268
    nop

    .line 269
    new-instance p0, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;

    const-wide/16 v0, 0x539

    invoke-direct {p0, v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;-><init>(J)V

    new-instance v2, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;

    invoke-direct {v2, v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;-><init>(J)V

    .line 270
    const/4 v0, 0x0

    :goto_17
    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_22

    .line 271
    invoke-virtual {p0}, Lreynier/eldritchcompanion/GUI/fx/Fx$Rnd;->next()D

    .line 272
    nop

    .line 270
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 276
    :cond_22
    nop

    .line 277
    nop

    .line 278
    nop

    .line 279
    nop

    .line 281
    nop

    .line 282
    nop

    .line 284
    nop

    .line 286
    nop

    .line 287
    nop

    .line 289
    nop

    .line 291
    nop

    .line 292
    nop

    .line 293
    nop

    .line 294
    nop

    .line 296
    invoke-static {}, Lreynier/eldritchcompanion/GUI/fx/Fx;->checkMorph()V

    .line 297
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "Fx: ok"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 298
    return-void
.end method

.method public static mapKey(Ljava/lang/String;I)Ljava/lang/String;
    .registers 8

    .line 78
    sget-object v0, Lreynier/eldritchcompanion/GUI/fx/Fx;->MAPS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_19

    aget-object v4, v0, v3

    .line 79
    aget-object v5, v4, v2

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16

    .line 80
    add-int/lit8 p1, p1, 0x1

    aget-object p0, v4, p1

    return-object p0

    .line 78
    :cond_16
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 83
    :cond_19
    const/4 p0, 0x0

    return-object p0
.end method

.method public static morph(Ljava/lang/String;Ljava/lang/String;FZLjava/util/Random;)Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;
    .registers 22

    .line 173
    move-object/from16 v0, p1

    const-string v1, ""

    if-nez p0, :cond_8

    move-object v2, v1

    goto :goto_a

    :cond_8
    move-object/from16 v2, p0

    .line 174
    :goto_a
    const/4 v3, 0x0

    if-nez v0, :cond_f

    const/4 v4, 0x0

    goto :goto_13

    :cond_f
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v4

    .line 175
    :goto_13
    if-nez v4, :cond_20

    .line 176
    new-instance v2, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;

    if-nez v0, :cond_1a

    move-object v0, v1

    :cond_1a
    new-array v1, v3, [I

    invoke-direct {v2, v0, v1}, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;-><init>(Ljava/lang/String;[I)V

    return-object v2

    .line 178
    :cond_20
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 179
    if-eqz v1, :cond_30

    if-eqz p3, :cond_30

    .line 180
    new-instance v1, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;

    new-array v2, v3, [I

    invoke-direct {v1, v0, v2}, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;-><init>(Ljava/lang/String;[I)V

    return-object v1

    .line 182
    :cond_30
    const-wide/16 v5, 0x7

    .line 183
    const/4 v7, 0x0

    :goto_33
    if-ge v7, v4, :cond_48

    .line 184
    const-wide/16 v8, 0x1f

    mul-long v5, v5, v8

    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    int-to-long v8, v8

    add-long/2addr v5, v8

    const-wide v8, 0xffffffffL

    and-long/2addr v5, v8

    .line 183
    add-int/lit8 v7, v7, 0x1

    goto :goto_33

    .line 186
    :cond_48
    int-to-long v7, v4

    rem-long/2addr v5, v7

    long-to-int v6, v5

    .line 187
    sub-int v5, v4, v6

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v5, v5, 0x6

    int-to-float v5, v5

    .line 188
    mul-float v5, v5, p2

    .line 190
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 191
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 192
    nop

    .line 193
    const/4 v9, -0x1

    const/4 v10, 0x0

    const/4 v11, -0x1

    :goto_64
    if-ge v10, v4, :cond_cb

    .line 194
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v12

    .line 195
    sub-int v13, v10, v6

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    .line 197
    int-to-float v13, v13

    const/4 v14, 0x1

    cmpg-float v15, v13, v5

    if-ltz v15, :cond_ab

    const/16 v15, 0x20

    if-eq v12, v15, :cond_ab

    invoke-static {v12}, Ljava/lang/Character;->isLetter(C)Z

    move-result v16

    if-nez v16, :cond_81

    goto :goto_ab

    .line 200
    :cond_81
    const/high16 v12, 0x40c00000    # 6.0f

    add-float/2addr v12, v5

    cmpg-float v12, v13, v12

    if-gez v12, :cond_90

    .line 201
    invoke-static/range {p4 .. p4}, Lreynier/eldritchcompanion/GUI/fx/Fx;->glyph(Ljava/util/Random;)C

    move-result v12

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 202
    goto :goto_af

    .line 204
    :cond_90
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v12

    if-ge v10, v12, :cond_9b

    invoke-virtual {v2, v10}, Ljava/lang/String;->charAt(I)C

    move-result v12

    goto :goto_9c

    :cond_9b
    const/4 v12, 0x0

    .line 205
    :goto_9c
    if-nez v1, :cond_a3

    if-eqz v12, :cond_a3

    if-eq v12, v15, :cond_a3

    goto :goto_a7

    :cond_a3
    invoke-static/range {p4 .. p4}, Lreynier/eldritchcompanion/GUI/fx/Fx;->glyph(Ljava/util/Random;)C

    move-result v12

    :goto_a7
    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 206
    goto :goto_af

    .line 198
    :cond_ab
    :goto_ab
    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 199
    const/4 v14, 0x0

    .line 208
    :goto_af
    if-eqz v14, :cond_b5

    if-gez v11, :cond_b5

    .line 209
    move v11, v10

    goto :goto_c8

    .line 210
    :cond_b5
    if-nez v14, :cond_c8

    if-ltz v11, :cond_c8

    .line 211
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 212
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 213
    const/4 v11, -0x1

    .line 193
    :cond_c8
    :goto_c8
    add-int/lit8 v10, v10, 0x1

    goto :goto_64

    .line 216
    :cond_cb
    if-ltz v11, :cond_db

    .line 217
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 218
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    :cond_db
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [I

    .line 221
    nop

    :goto_e2
    if-ge v3, v0, :cond_f3

    .line 222
    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v1, v3

    .line 221
    add-int/lit8 v3, v3, 0x1

    goto :goto_e2

    .line 224
    :cond_f3
    new-instance v0, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Lreynier/eldritchcompanion/GUI/fx/Fx$Frame;-><init>(Ljava/lang/String;[I)V

    return-object v0
.end method

.method public static slug(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 27
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x5f

    if-ge v2, v3, :cond_47

    .line 28
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    .line 29
    const/16 v5, 0x61

    if-lt v3, v5, :cond_23

    const/16 v5, 0x7a

    if-le v3, v5, :cond_2b

    :cond_23
    const/16 v5, 0x30

    if-lt v3, v5, :cond_2f

    const/16 v5, 0x39

    if-gt v3, v5, :cond_2f

    .line 30
    :cond_2b
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_44

    .line 31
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

    .line 32
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 27
    :cond_44
    :goto_44
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 35
    :cond_47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    .line 36
    :goto_4b
    if-lez p0, :cond_58

    add-int/lit8 v2, p0, -0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v2

    if-ne v2, v4, :cond_58

    .line 37
    add-int/lit8 p0, p0, -0x1

    goto :goto_4b

    .line 39
    :cond_58
    invoke-virtual {v0, v1, p0}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static stations(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 48
    const-string v0, " \u2014 "

    const-string v1, " \u00b7 "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, " - "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static swapTerm(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 127
    const/4 v0, 0x0

    if-eqz p0, :cond_70

    if-eqz p1, :cond_70

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_70

    .line 130
    :cond_c
    const-string v1, "\\|"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_15
    if-ge v3, v1, :cond_6f

    aget-object v4, p1, v3

    .line 131
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 132
    if-gez v5, :cond_22

    .line 133
    goto :goto_6c

    .line 135
    :cond_22
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 136
    invoke-virtual {p0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4c

    .line 137
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 139
    :cond_4c
    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6c

    .line 140
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 130
    :cond_6c
    :goto_6c
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 143
    :cond_6f
    return-object v0

    .line 128
    :cond_70
    :goto_70
    return-object v0
.end method

.method public static tokens(Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 99
    if-nez p0, :cond_8

    .line 100
    return-object v0

    .line 102
    :cond_8
    const/4 v1, 0x0

    .line 104
    :goto_9
    const/16 v2, 0x5b

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 105
    if-gez v1, :cond_12

    .line 106
    goto :goto_1b

    .line 108
    :cond_12
    const/16 v2, 0x5d

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 109
    if-gez v2, :cond_1c

    .line 110
    nop

    .line 118
    :goto_1b
    return-object v0

    .line 112
    :cond_1c
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 113
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_35

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_35

    .line 114
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 116
    :cond_35
    add-int/lit8 v1, v2, 0x1

    .line 117
    goto :goto_9
.end method
