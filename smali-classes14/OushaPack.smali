.class public LOushaPack;
.super Ljava/lang/Object;
.source "OushaPack.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LOushaPack$Entry;
    }
.end annotation


# static fields
.field private static final sCounts:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final sGrid:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/util/ArrayList<",
            "LOushaPack$Entry;",
            ">;>;"
        }
    .end annotation
.end field

.field private static sLastClipAt:J

.field private static volatile sLoaded:Z

.field private static volatile sLoading:Z

.field private static sPlayer:Landroid/media/MediaPlayer;

.field private static final sWarned:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 38
    const/4 v0, 0x0

    sput-boolean v0, LOushaPack;->sLoaded:Z

    .line 39
    sput-boolean v0, LOushaPack;->sLoading:Z

    .line 40
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, LOushaPack;->sGrid:Ljava/util/HashMap;

    .line 41
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, LOushaPack;->sCounts:Ljava/util/HashMap;

    .line 42
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, LOushaPack;->sWarned:Ljava/util/HashSet;

    .line 43
    const/4 v0, 0x0

    sput-object v0, LOushaPack;->sPlayer:Landroid/media/MediaPlayer;

    .line 44
    const-wide/16 v0, 0x0

    sput-wide v0, LOushaPack;->sLastClipAt:J

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 29
    invoke-static {p0, p1, p2}, LOushaPack;->loadFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .line 29
    sput-boolean p0, LOushaPack;->sLoaded:Z

    return p0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .line 29
    sput-boolean p0, LOushaPack;->sLoading:Z

    return p0
.end method

.method public static ahead(Landroid/location/Location;D)Ljava/util/ArrayList;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/location/Location;",
            "D)",
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 215
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 217
    if-nez p0, :cond_8

    return-object v1

    .line 218
    :cond_8
    :try_start_8
    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v4

    .line 219
    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->hasSpeed()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getSpeed()F

    move-result v0

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    .line 220
    :goto_1c
    const v6, 0x3fb33333    # 1.4f

    cmpl-float v0, v0, v6

    if-ltz v0, :cond_25

    const/4 v0, 0x1

    goto :goto_26

    :cond_25
    const/4 v0, 0x0

    .line 221
    :goto_26
    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->hasBearing()Z

    move-result v6

    if-eqz v6, :cond_32

    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getBearing()F

    move-result v6

    float-to-double v6, v6

    goto :goto_34

    :cond_32
    const-wide/high16 v6, -0x4010000000000000L    # -1.0

    :goto_34
    move-wide v10, v6

    .line 222
    move-wide/from16 v6, p1

    invoke-static/range {v2 .. v7}, LOushaPack;->nearby(DDD)Ljava/util/ArrayList;

    move-result-object v6

    .line 223
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_3f
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7f

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v13, v6

    check-cast v13, LOushaPack$Entry;

    .line 224
    iget-wide v6, v13, LOushaPack$Entry;->lat:D

    iget-wide v8, v13, LOushaPack$Entry;->lon:D

    invoke-static/range {v2 .. v9}, LOushaPack;->haversine(DDDD)D

    move-result-wide v14

    .line 225
    if-eqz v0, :cond_73

    const-wide/16 v6, 0x0

    cmpl-double v6, v10, v6

    if-ltz v6, :cond_73

    .line 226
    iget-wide v6, v13, LOushaPack$Entry;->lat:D

    iget-wide v8, v13, LOushaPack$Entry;->lon:D

    invoke-static/range {v2 .. v9}, LOushaPack;->bearing(DDDD)D

    move-result-wide v6

    .line 227
    invoke-static {v6, v7, v10, v11}, LOushaPack;->angDiff(DD)D

    move-result-wide v6

    const-wide/high16 v8, 0x404e000000000000L    # 60.0

    cmpl-double v6, v6, v8

    if-lez v6, :cond_73

    cmpl-double v6, v14, v8

    if-lez v6, :cond_73

    goto :goto_3f

    .line 229
    :cond_73
    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    filled-new-array {v13, v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 230
    goto :goto_3f

    .line 232
    :cond_7f
    new-instance v0, LOushaPack$2;

    invoke-direct {v0}, LOushaPack$2;-><init>()V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_87
    .catchall {:try_start_8 .. :try_end_87} :catchall_88

    goto :goto_89

    .line 237
    :catchall_88
    move-exception v0

    :goto_89
    nop

    .line 238
    return-object v1
.end method

.method public static angDiff(DD)D
    .registers 6

    .line 175
    sub-double/2addr p0, p2

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    const-wide p2, 0x4076800000000000L    # 360.0

    rem-double/2addr p0, p2

    .line 176
    const-wide v0, 0x4066800000000000L    # 180.0

    cmpl-double v0, p0, v0

    if-lez v0, :cond_16

    sub-double p0, p2, p0

    :cond_16
    return-wide p0
.end method

.method public static bearing(DDDD)D
    .registers 12

    .line 167
    sub-double/2addr p6, p2

    invoke-static {p6, p7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p2

    .line 168
    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p6

    invoke-static {p4, p5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    mul-double/2addr p6, v0

    .line 169
    invoke-static {p0, p1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    invoke-static {p4, p5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    .line 170
    invoke-static {p0, p1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    invoke-static {p4, p5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p4

    invoke-static {p4, p5}, Ljava/lang/Math;->cos(D)D

    move-result-wide p4

    mul-double/2addr p0, p4

    invoke-static {p2, p3}, Ljava/lang/Math;->cos(D)D

    move-result-wide p2

    mul-double/2addr p0, p2

    sub-double/2addr v0, p0

    .line 171
    invoke-static {p6, p7, v0, v1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide p0

    const-wide p2, 0x4076800000000000L    # 360.0

    add-double/2addr p0, p2

    rem-double/2addr p0, p2

    return-wide p0
.end method

.method private static cellKey(DD)J
    .registers 6

    .line 55
    const-wide/high16 v0, 0x4049000000000000L    # 50.0

    mul-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->floor(D)D

    move-result-wide p0

    double-to-long p0, p0

    .line 56
    mul-double/2addr p2, v0

    invoke-static {p2, p3}, Ljava/lang/Math;->floor(D)D

    move-result-wide p2

    double-to-long p2, p2

    .line 57
    const/16 v0, 0x20

    shl-long/2addr p0, v0

    const-wide v0, 0xffffffffL

    and-long/2addr p2, v0

    xor-long/2addr p0, p2

    return-wide p0
.end method

.method private static cnt(Ljava/lang/String;)I
    .registers 2

    .line 77
    sget-object v0, LOushaPack;->sCounts:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    .line 78
    if-nez p0, :cond_c

    const/4 p0, 0x0

    goto :goto_10

    :cond_c
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    :goto_10
    return p0
.end method

.method private static copyAssetToPack(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z
    .registers 14

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".tmp"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_1d
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "pack/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v3, 0x2000

    new-array v3, v3, [B

    const/4 v10, 0x0

    :goto_42
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-ltz v4, :cond_4c

    invoke-virtual {v2, v3, v10, v4}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_42

    :cond_4c
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    invoke-virtual {v5, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v9
    :try_end_56
    .catchall {:try_start_1d .. :try_end_56} :catchall_57

    return v9

    :catchall_57
    move-exception v0

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    const/4 v9, 0x0

    return v9
.end method

.method public static countsText()Ljava/lang/String;
    .registers 3

    .line 64
    :try_start_0
    sget-boolean v0, LOushaPack;->sLoaded:Z

    if-nez v0, :cond_7

    const-string v0, "\u0627\u0644\u062d\u0632\u0645\u0629 \u0644\u0633\u0647 \u0645\u0627 \u0627\u062a\u062d\u0645\u0644\u062a\u0634"

    return-object v0

    .line 65
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 66
    const-string v1, "\u0645\u0639\u0627\u0628\u0631 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "rail"

    invoke-static {v2}, LOushaPack;->cnt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 \u0645\u062f\u0627\u0631\u0633 "

    .line 67
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "school"

    invoke-static {v2}, LOushaPack;->cnt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 \u0645\u0637\u0628\u0627\u062a "

    .line 68
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "bump"

    invoke-static {v2}, LOushaPack;->cnt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 \u0642\u0641 "

    .line 69
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "stop"

    invoke-static {v2}, LOushaPack;->cnt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 \u0625\u0634\u0627\u0631\u0627\u062a "

    .line 70
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "signal"

    invoke-static {v2}, LOushaPack;->cnt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 \u0645\u0634\u0627\u0629 "

    .line 71
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "zebra"

    invoke-static {v2}, LOushaPack;->cnt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 72
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_6f
    .catchall {:try_start_0 .. :try_end_6f} :catchall_70

    return-object v0

    .line 73
    :catchall_70
    move-exception v0

    const-string v0, ""

    return-object v0
.end method

.method public static ensureLoaded(Landroid/content/Context;)V
    .registers 3

    .line 82
    sget-boolean v0, LOushaPack;->sLoaded:Z

    if-nez v0, :cond_1c

    sget-boolean v0, LOushaPack;->sLoading:Z

    if-eqz v0, :cond_9

    goto :goto_1c

    .line 83
    :cond_9
    const/4 v0, 0x1

    sput-boolean v0, LOushaPack;->sLoading:Z

    .line 84
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, LOushaPack$1;

    invoke-direct {v1, p0}, LOushaPack$1;-><init>(Landroid/content/Context;)V

    const-string p0, "ousha-pack-load"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 98
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 99
    return-void

    .line 82
    :cond_1c
    :goto_1c
    return-void
.end method

.method public static haversine(DDDD)D
    .registers 12

    .line 157
    nop

    .line 158
    sub-double v0, p4, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 159
    sub-double/2addr p6, p2

    invoke-static {p6, p7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p2

    .line 160
    const-wide/high16 p6, 0x4000000000000000L    # 2.0

    div-double/2addr v0, p6

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double/2addr v2, v0

    .line 161
    invoke-static {p0, p1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide p0

    invoke-static {p4, p5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p4

    invoke-static {p4, p5}, Ljava/lang/Math;->cos(D)D

    move-result-wide p4

    mul-double/2addr p0, p4

    div-double/2addr p2, p6

    .line 162
    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p4

    mul-double/2addr p0, p4

    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    mul-double/2addr p0, p2

    add-double/2addr v2, p0

    .line 163
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->asin(D)D

    move-result-wide p0

    const-wide p2, 0x41684dae00000000L    # 1.2742E7

    mul-double/2addr p2, p0

    return-wide p2
.end method

.method public static isLoaded()Z
    .registers 1

    .line 60
    sget-boolean v0, LOushaPack;->sLoaded:Z

    return v0
.end method

.method private static isNum(Ljava/lang/String;)Z
    .registers 4

    if-eqz p0, :cond_false

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_false

    :try_start_0
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_false

    invoke-static {v0, v1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v2

    if-nez v2, :cond_false

    const/4 v0, 0x1

    return v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :cond_false

    :cond_false
    const/4 v0, 0x0

    return v0
.end method

.method public static kindIcon(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 190
    const-string v0, "rail"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "\ud83d\ude82"

    return-object p0

    .line 191
    :cond_b
    const-string v0, "school"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "\ud83c\udfeb"

    return-object p0

    .line 192
    :cond_16
    const-string v0, "bump"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string p0, "\u26a0"

    return-object p0

    .line 193
    :cond_21
    const-string v0, "stop"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const-string p0, "\ud83d\uded1"

    return-object p0

    .line 194
    :cond_2c
    const-string v0, "giveway"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    const-string p0, "\u25bd"

    return-object p0

    .line 195
    :cond_37
    const-string v0, "signal"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    const-string p0, "\ud83d\udea6"

    return-object p0

    .line 196
    :cond_42
    const-string v0, "zebra"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    const-string p0, "\ud83e\udd93"

    return-object p0

    .line 197
    :cond_4d
    const-string v0, "camera"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    const-string p0, "\ud83d\udcf7"

    return-object p0

    :cond_58
    const-string v0, "report"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_63

    const-string p0, "\ud83d\udccc"

    return-object p0

    .line 198
    :cond_63
    const-string p0, "\u2022"

    return-object p0
.end method

.method public static kindLabel(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 202
    const-string v0, "rail"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "\u0645\u0639\u0628\u0631 \u0633\u0643\u0629 \u062d\u062f\u064a\u062f"

    return-object p0

    .line 203
    :cond_b
    const-string v0, "school"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "\u0645\u062f\u0631\u0633\u0629"

    return-object p0

    .line 204
    :cond_16
    const-string v0, "bump"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string p0, "\u0645\u0637\u0628"

    return-object p0

    .line 205
    :cond_21
    const-string v0, "stop"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const-string p0, "\u0639\u0644\u0627\u0645\u0629 \u0642\u0641"

    return-object p0

    .line 206
    :cond_2c
    const-string v0, "giveway"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    const-string p0, "\u0623\u0648\u0644\u0648\u064a\u0629"

    return-object p0

    .line 207
    :cond_37
    const-string v0, "signal"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    const-string p0, "\u0625\u0634\u0627\u0631\u0629 \u0645\u0631\u0648\u0631"

    return-object p0

    .line 208
    :cond_42
    const-string v0, "zebra"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    const-string p0, "\u0645\u0639\u0628\u0631 \u0645\u0634\u0627\u0629"

    return-object p0

    .line 209
    :cond_4d
    const-string v0, "camera"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    const-string p0, "\u0643\u0627\u0645\u064a\u0631\u0627 \u0633\u0631\u0639\u0629"

    return-object p0

    :cond_58
    const-string v0, "report"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    const-string p0, "\u0628\u0644\u0627\u063a"

    return-object p0

    .line 210
    :cond_63
    return-object p0
.end method

.method private static loadFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .line 102
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 103
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_c

    return-void

    .line 104
    :cond_c
    nop

    .line 106
    const/4 p0, 0x0

    :try_start_e
    new-instance p1, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {p1, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_18
    .catchall {:try_start_e .. :try_end_18} :catchall_f0

    .line 108
    :cond_18
    :goto_18
    :try_start_18
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0
    :try_end_1c
    .catchall {:try_start_18 .. :try_end_1c} :catchall_ed

    if-eqz p0, :cond_ec

    .line 110
    :try_start_1e
    const-string v0, "\t"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 111
    array-length v0, p0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_29

    goto :goto_18

    .line 112
    :cond_29
    invoke-static {p0}, LOushaPack;->normRow([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_18

    new-instance v0, LOushaPack$Entry;

    invoke-direct {v0}, LOushaPack$Entry;-><init>()V

    .line 113
    const/4 v2, 0x1

    aget-object v3, p0, v2

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    iput-wide v3, v0, LOushaPack$Entry;->lat:D

    .line 114
    const/4 v3, 0x2

    aget-object v3, p0, v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    iput-wide v3, v0, LOushaPack$Entry;->lon:D

    .line 115
    array-length v3, p0
    :try_end_47
    .catchall {:try_start_1e .. :try_end_47} :catchall_e9

    const-string v4, ""

    if-le v3, v1, :cond_52

    :try_start_4b
    aget-object p0, p0, v1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_53

    :cond_52
    move-object p0, v4

    .line 116
    :goto_53
    const-string v1, "sign"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6d

    .line 117
    const-string v1, "give_way"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_66

    const-string p0, "giveway"

    goto :goto_68

    :cond_66
    const-string p0, "stop"

    :goto_68
    iput-object p0, v0, LOushaPack$Entry;->kind:Ljava/lang/String;

    .line 118
    iput-object v4, v0, LOushaPack$Entry;->name:Ljava/lang/String;

    goto :goto_71

    .line 120
    :cond_6d
    iput-object p2, v0, LOushaPack$Entry;->kind:Ljava/lang/String;

    .line 121
    iput-object p0, v0, LOushaPack$Entry;->name:Ljava/lang/String;

    .line 123
    :goto_71
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v0, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "@"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "%.5f,%.5f"

    iget-wide v4, v0, LOushaPack$Entry;->lat:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    iget-wide v5, v0, LOushaPack$Entry;->lon:D

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, LOushaPack$Entry;->key:Ljava/lang/String;

    .line 124
    iget-wide v3, v0, LOushaPack$Entry;->lat:D

    iget-wide v5, v0, LOushaPack$Entry;->lon:D

    invoke-static {v3, v4, v5, v6}, LOushaPack;->cellKey(DD)J

    move-result-wide v3

    .line 125
    sget-object p0, LOushaPack;->sGrid:Ljava/util/HashMap;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    .line 126
    if-nez p0, :cond_c8

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, LOushaPack;->sGrid:Ljava/util/HashMap;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v3, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    :cond_c8
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 128
    sget-object p0, LOushaPack;->sCounts:Ljava/util/HashMap;

    iget-object v1, v0, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    .line 129
    sget-object v1, LOushaPack;->sCounts:Ljava/util/HashMap;

    iget-object v0, v0, LOushaPack$Entry;->kind:Ljava/lang/String;

    if-nez p0, :cond_dc

    goto :goto_e1

    :cond_dc
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    add-int/2addr v2, p0

    :goto_e1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e8
    .catchall {:try_start_4b .. :try_end_e8} :catchall_e9

    goto :goto_ea

    .line 130
    :catchall_e9
    move-exception p0

    :goto_ea
    goto/16 :goto_18

    .line 132
    :cond_ec
    goto :goto_f2

    :catchall_ed
    move-exception p0

    move-object p0, p1

    goto :goto_f1

    :catchall_f0
    move-exception p1

    :goto_f1
    move-object p1, p0

    .line 133
    :goto_f2
    if-eqz p1, :cond_f9

    :try_start_f4
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_f7
    .catchall {:try_start_f4 .. :try_end_f7} :catchall_f8

    goto :goto_f9

    :catchall_f8
    move-exception p0

    .line 134
    :cond_f9
    :goto_f9
    return-void
.end method

.method public static loadPackFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {p0, p1, p2}, LOushaPack;->copyAssetToPack(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z

    :cond_e
    const-string v0, "places"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    return-void

    :cond_17
    invoke-static {p1, p2, p3}, LOushaPack;->loadFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1b

    return-void

    :catchall_1b
    move-exception v0

    return-void
.end method

.method public static nearby(DDD)Ljava/util/ArrayList;
    .registers 33
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(DDD)",
            "Ljava/util/ArrayList<",
            "LOushaPack$Entry;",
            ">;"
        }
    .end annotation

    .line 138
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 140
    const-wide v2, 0x40a1300000000000L    # 2200.0

    div-double v2, p4, v2

    :try_start_c
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v0, v2

    add-int/lit8 v0, v0, 0x1

    .line 141
    const-wide/high16 v2, 0x4049000000000000L    # 50.0

    mul-double v4, p0, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-long v4, v4

    .line 142
    mul-double v2, v2, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-long v2, v2

    .line 143
    int-to-long v6, v0

    sub-long v8, v4, v6

    :goto_26
    add-long v10, v4, v6

    cmp-long v0, v8, v10

    if-gtz v0, :cond_93

    .line 144
    sub-long v10, v2, v6

    :goto_2e
    add-long v12, v2, v6

    cmp-long v0, v10, v12

    if-gtz v0, :cond_8b

    .line 145
    sget-object v0, LOushaPack;->sGrid:Ljava/util/HashMap;

    const/16 v14, 0x20

    shl-long v14, v8, v14

    const-wide v16, 0xffffffffL

    and-long v16, v10, v16

    xor-long v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 146
    if-nez v0, :cond_54

    move-wide/from16 v25, v2

    const-wide/16 v23, 0x1

    goto :goto_86

    .line 147
    :cond_54
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_58
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_82

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, LOushaPack$Entry;

    .line 148
    const-wide/16 v23, 0x1

    iget-wide v12, v14, LOushaPack$Entry;->lat:D

    move-wide/from16 v25, v2

    iget-wide v2, v14, LOushaPack$Entry;->lon:D

    move-wide/from16 v15, p0

    move-wide/from16 v17, p2

    move-wide/from16 v21, v2

    move-wide/from16 v19, v12

    invoke-static/range {v15 .. v22}, LOushaPack;->haversine(DDDD)D

    move-result-wide v2

    cmpg-double v2, v2, p4

    if-gtz v2, :cond_7f

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_7f
    .catchall {:try_start_c .. :try_end_7f} :catchall_92

    .line 149
    :cond_7f
    move-wide/from16 v2, v25

    goto :goto_58

    .line 147
    :cond_82
    move-wide/from16 v25, v2

    const-wide/16 v23, 0x1

    .line 144
    :goto_86
    add-long v10, v10, v23

    move-wide/from16 v2, v25

    goto :goto_2e

    .line 143
    :cond_8b
    move-wide/from16 v25, v2

    const-wide/16 v23, 0x1

    add-long v8, v8, v23

    goto :goto_26

    .line 152
    :catchall_92
    move-exception v0

    :cond_93
    nop

    .line 153
    return-object v1
.end method

.method private static normRow([Ljava/lang/String;)[Ljava/lang/String;
    .registers 14

    const/4 v0, 0x0

    array-length v1, p0

    const/4 v2, 0x3

    if-ge v1, v2, :cond_6

    return-object v0

    :cond_6
    const-wide/16 v4, 0x0

    const-wide/16 v7, 0x0

    const-wide/16 v10, 0x0

    const/4 v1, 0x0

    aget-object v12, p0, v1

    invoke-static {v12}, LOushaPack;->isNum(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1b

    aget-object v12, p0, v1

    invoke-static {v12}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    :cond_1b
    const/4 v1, 0x1

    aget-object v12, p0, v1

    invoke-static {v12}, LOushaPack;->isNum(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2a

    aget-object v12, p0, v1

    invoke-static {v12}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    :cond_2a
    const/4 v1, 0x2

    aget-object v12, p0, v1

    invoke-static {v12}, LOushaPack;->isNum(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_39

    aget-object v12, p0, v1

    invoke-static {v12}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v10

    :cond_39
    if-eqz v6, :cond_70

    invoke-static {v7, v8}, LOushaPack;->okLat(D)Z

    move-result v1

    if-eqz v1, :cond_70

    if-eqz v9, :cond_70

    invoke-static {v10, v11}, LOushaPack;->okLon(D)Z

    move-result v1

    if-eqz v1, :cond_70

    if-eqz v3, :cond_51

    invoke-static {v4, v5}, LOushaPack;->okLat(D)Z

    move-result v1

    if-nez v1, :cond_70

    :cond_51
    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v12, p0, v2

    aput-object v12, v1, v2

    const/4 v2, 0x1

    aget-object v12, p0, v2

    aput-object v12, v1, v2

    const/4 v2, 0x2

    aget-object v12, p0, v2

    aput-object v12, v1, v2

    const/4 v2, 0x3

    const-string v12, ""

    aput-object v12, v1, v2

    array-length v12, p0

    if-le v12, v2, :cond_6f

    aget-object v12, p0, v2

    aput-object v12, v1, v2

    :cond_6f
    return-object v1

    :cond_70
    if-eqz v3, :cond_a5

    invoke-static {v4, v5}, LOushaPack;->okLat(D)Z

    move-result v1

    if-eqz v1, :cond_a5

    if-eqz v6, :cond_a5

    invoke-static {v7, v8}, LOushaPack;->okLon(D)Z

    move-result v1

    if-eqz v1, :cond_a5

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v12, ""

    aput-object v12, v1, v2

    const/4 v2, 0x1

    aget-object v12, p0, v2

    aput-object v12, v1, v2

    const/4 v2, 0x2

    aget-object v12, p0, v2

    aput-object v12, v1, v2

    const/4 v2, 0x3

    const-string v12, ""

    aput-object v12, v1, v2

    array-length v12, p0

    if-le v12, v2, :cond_9f

    aget-object v12, p0, v2

    aput-object v12, v1, v2

    goto :goto_a4

    :cond_9f
    const/4 v12, 0x2

    aget-object v12, p0, v12

    aput-object v12, v1, v2

    :goto_a4
    return-object v1

    :cond_a5
    return-object v0
.end method

.method private static okLat(D)Z
    .registers 6

    const-wide v0, 0x4056800000000000L    # 90.0

    cmpl-double v0, p0, v0

    if-lez v0, :cond_b

    const/4 v0, 0x0

    return v0

    :cond_b
    const-wide v0, -0x3fa9800000000000L    # -90.0

    cmpg-double v0, p0, v0

    if-ltz v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method private static okLon(D)Z
    .registers 6

    const-wide v0, 0x4066800000000000L    # 180.0

    cmpl-double v0, p0, v0

    if-lez v0, :cond_b

    const/4 v0, 0x0

    return v0

    :cond_b
    const-wide v0, -0x3f99800000000000L    # -180.0

    cmpg-double v0, p0, v0

    if-ltz v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method public static onFix(Landroid/content/Context;Landroid/location/Location;)V
    .registers 35

    .line 244
    move-object/from16 v1, p0

    if-eqz v1, :cond_382

    if-nez p1, :cond_8

    goto/16 :goto_382

    .line 245
    :cond_8
    :try_start_8
    invoke-static {v1}, LOushaPack;->ensureLoaded(Landroid/content/Context;)V

    .line 246
    sget-boolean v0, LOushaPack;->sLoaded:Z

    if-nez v0, :cond_10

    return-void

    .line 247
    :cond_10
    const-string v0, "pack_warn_on"

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, LOushaPort;->prefBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1a

    return-void

    .line 248
    :cond_1a
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v3

    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v5

    .line 249
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->hasSpeed()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getSpeed()F

    move-result v0

    goto :goto_2e

    :cond_2d
    const/4 v0, 0x0

    :goto_2e
    move v11, v0

    .line 250
    const v0, 0x3fb33333    # 1.4f

    cmpl-float v0, v11, v0

    const/4 v12, 0x0

    if-ltz v0, :cond_39

    move v13, v2

    goto :goto_3a

    :cond_39
    move v13, v12

    .line 251
    :goto_3a
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->hasBearing()Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getBearing()F

    move-result v0

    float-to-double v7, v0

    goto :goto_48

    :cond_46
    const-wide/high16 v7, -0x4010000000000000L    # -1.0

    :goto_48
    move-wide v14, v7

    .line 252
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    .line 253
    invoke-static/range {v16 .. v17}, LOushaPack;->schoolTime(J)Z

    move-result v18

    invoke-static/range {v16 .. v17}, LOushaVoiceCmd;->clearStaleListen(J)Z

    move-result v0
    :try_end_55
    .catchall {:try_start_8 .. :try_end_55} :catchall_37f

    .line 257
    :try_start_55
    sget-object v0, LOushaPack;->sWarned:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 258
    :goto_5b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9d

    .line 259
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 260
    const/16 v8, 0x40

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    .line 261
    if-gez v8, :cond_70

    goto :goto_5b

    .line 262
    :cond_70
    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, ","

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 263
    aget-object v8, v7, v12

    invoke-static {v8}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v8

    aget-object v7, v7, v2

    invoke-static {v7}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v19

    move-wide v7, v8

    move-wide/from16 v9, v19

    invoke-static/range {v3 .. v10}, LOushaPack;->haversine(DDDD)D

    move-result-wide v7

    .line 264
    const-wide v9, 0x407c200000000000L    # 450.0

    cmpl-double v7, v7, v9

    if-lez v7, :cond_9b

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V
    :try_end_9b
    .catchall {:try_start_55 .. :try_end_9b} :catchall_9c

    .line 265
    :cond_9b
    goto :goto_5b

    .line 266
    :catchall_9c
    move-exception v0

    :cond_9d
    nop

    .line 268
    const-wide v7, 0x4082c00000000000L    # 600.0

    :try_start_a3
    invoke-static/range {v3 .. v8}, LOushaPack;->nearby(DDD)Ljava/util/ArrayList;

    move-result-object v0

    .line 269
    nop

    .line 270
    nop

    .line 271
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v19

    const/4 v7, 0x0

    const-wide v8, 0x7fefffffffffffffL    # Double.MAX_VALUE

    move-wide/from16 v20, v8

    :goto_b5
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v8
    :try_end_b9
    .catchall {:try_start_a3 .. :try_end_b9} :catchall_37f

    const-string v9, "giveway"

    const-string v10, "stop"

    const-string v2, "school"

    const-string v12, "rail"

    move-object/from16 p1, v0

    const-string v0, "bump"

    if-eqz v8, :cond_1a8

    :try_start_c7
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LOushaPack$Entry;

    .line 272
    move-wide/from16 v23, v3

    iget-wide v3, v8, LOushaPack$Entry;->lat:D

    move-object/from16 v25, v9

    move-object/from16 v26, v10

    iget-wide v9, v8, LOushaPack$Entry;->lon:D

    move-object v1, v8

    move/from16 v27, v13

    move-object/from16 v13, v25

    move-wide/from16 v31, v23

    move-object/from16 v23, v7

    move-wide v7, v3

    move-wide/from16 v24, v14

    move-wide/from16 v3, v31

    move-object/from16 v14, v26

    invoke-static/range {v3 .. v10}, LOushaPack;->haversine(DDDD)D

    move-result-wide v28

    .line 274
    iget-object v7, v1, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_101

    float-to-double v7, v11

    const-wide/high16 v9, 0x4022000000000000L    # 9.0

    mul-double/2addr v7, v9

    const-wide v9, 0x406b800000000000L    # 220.0

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    goto :goto_14f

    .line 275
    :cond_101
    iget-object v7, v1, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_115

    if-nez v18, :cond_10f

    move-wide/from16 v9, v24

    goto/16 :goto_19b

    :cond_10f
    const-wide v7, 0x4072c00000000000L    # 300.0

    goto :goto_14f

    .line 276
    :cond_115
    iget-object v2, v1, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_123

    const-wide v7, 0x406f400000000000L    # 250.0

    goto :goto_14f

    .line 277
    :cond_123
    iget-object v0, v1, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/high16 v7, 0x4069000000000000L    # 200.0

    if-eqz v0, :cond_12e

    goto :goto_14f

    .line 278
    :cond_12e
    iget-object v0, v1, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14f

    const-string v0, "signal"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14f

    const-string v0, "zebra"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14f

    const-string v0, "camera"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14f

    const-string v0, "residential"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :goto_199

    const-wide v7, 0x4072c00000000000L    # 300.0

    goto :cond_14f

    .line 280
    :cond_14f
    :goto_14f
    cmpl-double v0, v28, v7

    if-lez v0, :cond_156

    move-wide/from16 v9, v24

    goto :goto_19b

    .line 281
    :cond_156
    if-eqz v27, :cond_177

    const-wide/16 v7, 0x0

    cmpl-double v0, v24, v7

    if-ltz v0, :cond_177

    const-wide/high16 v12, 0x404e000000000000L    # 60.0

    cmpl-double v0, v28, v12

    if-lez v0, :cond_177

    .line 282
    iget-wide v7, v1, LOushaPack$Entry;->lat:D

    iget-wide v9, v1, LOushaPack$Entry;->lon:D

    invoke-static/range {v3 .. v10}, LOushaPack;->bearing(DDDD)D

    move-result-wide v7

    move-wide/from16 v9, v24

    invoke-static {v7, v8, v9, v10}, LOushaPack;->angDiff(DD)D

    move-result-wide v7

    cmpl-double v0, v7, v12

    if-lez v0, :cond_179

    goto :goto_19b

    .line 281
    :cond_177
    move-wide/from16 v9, v24

    .line 284
    :cond_179
    sget-object v0, LOushaPack;->sWarned:Ljava/util/HashSet;

    iget-object v2, v1, LOushaPack$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_184

    goto :goto_19b

    .line 285
    :cond_184
    cmpg-double v0, v28, v20

    if-gez v0, :cond_18c

    move-object v7, v1

    move-wide/from16 v20, v28

    goto :goto_18e

    :cond_18c
    move-object/from16 v7, v23

    .line 286
    :goto_18e
    move-object/from16 v0, p1

    move-wide v14, v9

    move/from16 v13, v27

    const/4 v2, 0x1

    const/4 v12, 0x0

    move-object/from16 v1, p0

    goto/16 :goto_b5

    .line 278
    :goto_199
    move-wide/from16 v9, v24

    .line 271
    :goto_19b
    move-object/from16 v0, p1

    move-wide v14, v9

    move-object/from16 v7, v23

    move/from16 v13, v27

    const/4 v2, 0x1

    const/4 v12, 0x0

    move-object/from16 v1, p0

    goto/16 :goto_b5

    .line 287
    :cond_1a8
    move-object/from16 v23, v7

    move-object v13, v9

    move-object v14, v10

    if-nez v23, :cond_1af

    return-void

    .line 290
    :cond_1af
    nop

    .line 291
    move-object/from16 v7, v23

    iget-object v1, v7, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1fb

    .line 292
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/16 v22, 0x0

    :cond_1c0
    :goto_1c0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1fd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LOushaPack$Entry;

    .line 293
    if-eq v3, v7, :cond_1c0

    iget-object v4, v3, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1d7

    goto :goto_1c0

    .line 294
    :cond_1d7
    iget-wide v4, v7, LOushaPack$Entry;->lat:D

    iget-wide v8, v7, LOushaPack$Entry;->lon:D

    iget-wide v10, v3, LOushaPack$Entry;->lat:D

    move-wide/from16 v23, v4

    iget-wide v4, v3, LOushaPack$Entry;->lon:D

    move-wide/from16 v29, v4

    move-wide/from16 v25, v8

    move-wide/from16 v27, v10

    invoke-static/range {v23 .. v30}, LOushaPack;->haversine(DDDD)D

    move-result-wide v4

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    cmpg-double v4, v4, v8

    if-gtz v4, :cond_1fa

    sget-object v4, LOushaPack;->sWarned:Ljava/util/HashSet;

    iget-object v3, v3, LOushaPack$Entry;->key:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const/16 v22, 0x1

    .line 295
    :cond_1fa
    goto :goto_1c0

    .line 291
    :cond_1fb
    const/16 v22, 0x0

    .line 297
    :cond_1fd
    sget-object v1, LOushaPack;->sWarned:Ljava/util/HashSet;

    iget-object v3, v7, LOushaPack$Entry;->key:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 299
    iget-object v1, v7, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-static {v1}, LOushaPack;->kindLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 300
    iget-object v3, v7, LOushaPack$Entry;->name:Ljava/lang/String;

    if-eqz v3, :cond_22f

    iget-object v3, v7, LOushaPack$Entry;->name:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_22f

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ": "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, v7, LOushaPack$Entry;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 301
    :cond_22f
    if-eqz v22, :cond_233

    const-string v1, "\u0645\u0646\u0637\u0642\u0629 \u0645\u0637\u0628\u0627\u062a"

    .line 302
    :cond_233
    const-string v2, "OushaPack"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "pack-alert kind="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v0, v7, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v0, " dist="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static/range {v20 .. v21}, LOushaPort;->fmtDist(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v7, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-static {v4}, LOushaPack;->kindIcon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u2014 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static/range {v20 .. v21}, LOushaPort;->fmtDist(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v3, p0

    invoke-static {v3, v1}, LOushaPort;->flashBanner(Landroid/content/Context;Ljava/lang/String;)V

    .line 304
    invoke-static {}, LOushaAudio;->shouldPlaySound()Z

    move-result v1

    if-nez v1, :cond_2cf

    invoke-static {}, LOushaAudio;->isCommandListening()Z

    move-result v0

    if-eqz v0, :cond_29a

    const-string v5, "listening"

    goto :goto_29c

    :cond_29a
    const-string v5, "tts"

    :goto_29c
    const-string v2, "OushaPack"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "pack-suppressed sound-off reason="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v0, " kind="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v0, v7, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v0, " dist="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static/range {v20 .. v21}, LOushaPort;->fmtDist(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, LOushaPack;->sWarned:Ljava/util/HashSet;

    iget-object v2, v7, LOushaPack$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    return-void

    .line 305
    :cond_2cf
    sget-wide v4, LOushaPack;->sLastClipAt:J

    sub-long v4, v16, v4

    const-wide/16 v8, 0x9c4

    cmp-long v1, v4, v8

    if-gez v1, :cond_302

    const-string v2, "OushaPack"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "pack-suppressed cooldown kind="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v0, v7, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v0, " dist="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static/range {v20 .. v21}, LOushaPort;->fmtDist(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, LOushaPack;->sWarned:Ljava/util/HashSet;

    iget-object v2, v7, LOushaPack$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    return-void

    .line 306
    :cond_302
    iget-object v1, v7, LOushaPack$Entry;->kind:Ljava/lang/String;

    const-string v5, "rail"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_310

    const-string v0, "railroad_crossing_nearby"

    invoke-static {v3, v0}, LOushaPack;->playRaw(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_37c

    .line 307
    :cond_310
    iget-object v1, v7, LOushaPack$Entry;->kind:Ljava/lang/String;

    const-string v5, "school"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_31e

    const-string v0, "alert_school_zone_ahead"

    invoke-static {v3, v0}, LOushaPack;->playRaw(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_37c

    .line 308
    :cond_31e
    iget-object v1, v7, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_331

    if-eqz v22, :cond_32b

    const-string v0, "warn_bump_zone.mp3"

    goto :goto_32d

    :cond_32b
    const-string v0, "warn_bump.mp3"

    :goto_32d
    invoke-static {v3, v0}, LOushaPack;->playAsset(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_37c

    .line 309
    :cond_331
    iget-object v0, v7, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33f

    const-string v0, "alert_stop"

    invoke-static {v3, v0}, LOushaPack;->playRaw(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_37c

    :cond_33f
    iget-object v0, v7, LOushaPack$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34d

    const-string v0, "alert_giveway"

    invoke-static {v3, v0}, LOushaPack;->playRaw(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_37c

    :cond_34d
    const-string v0, "signal"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35b

    const-string v0, "alert_signal"

    invoke-static {v3, v0}, LOushaPack;->playRaw(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_37c

    :cond_35b
    const-string v0, "zebra"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_369

    const-string v0, "alert_zebra"

    invoke-static {v3, v0}, LOushaPack;->playRaw(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_37c

    :cond_369
    const-string v0, "camera"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_377

    const-string v0, "warn_camera.mp3"

    invoke-static {v3, v0}, LOushaPack;->playAsset(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_37c

    :cond_377
    const-string v0, "residential"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_378

    const-string v0, "warn_residential.mp3"

    invoke-static {v3, v0}, LOushaPack;->playAsset(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_37c

    :cond_378
    const-string v0, "warn_danger.mp3"

    invoke-static {v3, v0}, LOushaPack;->playAsset(Landroid/content/Context;Ljava/lang/String;)V

    .line 310
    :goto_37c
    sput-wide v16, LOushaPack;->sLastClipAt:J
    :try_end_37e
    .catchall {:try_start_c7 .. :try_end_37e} :catchall_37f

    goto :goto_380

    .line 311
    :catchall_37f
    move-exception v0

    :goto_380
    nop

    .line 312
    return-void

    .line 244
    :cond_382
    :goto_382
    return-void
.end method

.method public static packDir(Landroid/content/Context;)Ljava/io/File;
    .registers 4

    .line 48
    const-string v0, "pack"

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 49
    if-eqz v1, :cond_10

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_f

    return-object v2

    .line 50
    :catchall_f
    move-exception v1

    :cond_10
    nop

    .line 51
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method public static playAsset(Landroid/content/Context;Ljava/lang/String;)V
    .registers 8

    .line 335
    :try_start_0
    invoke-static {}, LOushaPack;->stopPlayer()V

    .line 336
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0

    .line 337
    if-nez p0, :cond_e

    return-void

    .line 338
    :cond_e
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 339
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v2

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 340
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 341
    new-instance p0, LOushaPack$4;

    invoke-direct {p0}, LOushaPack$4;-><init>()V

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 344
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    add-int/lit16 v1, v1, 0x258

    int-to-long v2, v1

    invoke-static {v2, v3}, LOushaAudio;->noteSelfAudio(J)V

    .line 345
    sput-object v0, LOushaPack;->sPlayer:Landroid/media/MediaPlayer;

    .line 346
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_3f
    .catchall {:try_start_0 .. :try_end_3f} :catchall_40

    goto :goto_41

    .line 347
    :catchall_40
    move-exception v0

    :goto_41
    nop

    .line 348
    return-void
.end method

.method public static playRaw(Landroid/content/Context;Ljava/lang/String;)V
    .registers 8

    .line 316
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "raw"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    move-object v5, p1

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 317
    if-nez p1, :cond_2a

    const-string v0, "OushaPack"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "playRaw-missing raw="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 318
    :cond_2a
    invoke-static {}, LOushaPack;->stopPlayer()V

    .line 319
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 320
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->openRawResourceFd(I)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0

    .line 321
    if-nez p0, :cond_3d

    return-void

    .line 322
    :cond_3d
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v2

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 323
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 324
    new-instance p0, LOushaPack$3;

    invoke-direct {p0}, LOushaPack$3;-><init>()V

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 327
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    add-int/lit16 v1, v1, 0x258

    int-to-long v2, v1

    invoke-static {v2, v3}, LOushaAudio;->noteSelfAudio(J)V

    .line 328
    sput-object v0, LOushaPack;->sPlayer:Landroid/media/MediaPlayer;

    .line 329
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_69
    .catchall {:try_start_0 .. :try_end_69} :catchall_6a

    goto :goto_6b

    .line 330
    :catchall_6a
    move-exception v0

    :goto_6b
    nop

    .line 331
    return-void
.end method

.method public static refreshStalePackFile(Ljava/io/File;Ljava/lang/String;I)Z
    .registers 8

    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_d

    const/4 v0, 0x0

    return v0

    :cond_d
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    const/4 v2, 0x0

    :goto_18
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_23

    add-int/lit8 v2, v2, 0x1

    if-ge v2, p2, :cond_2b

    goto :goto_18

    :cond_23
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    return v0

    :cond_2b
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    const/4 v0, 0x0

    return v0
    :try_end_30
    .catchall {:try_start_0 .. :try_end_30} :catchall_30

    :catchall_30
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

.method public static schoolTime(J)Z
    .registers 3

    const/4 v0, 0x1

    return v0
.end method

.method private static stopPlayer()V
    .registers 2

    .line 352
    const/4 v0, 0x0

    :try_start_1
    sget-object v1, LOushaPack;->sPlayer:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_19

    .line 353
    sget-object v1, LOushaPack;->sPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_12

    sget-object v1, LOushaPack;->sPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->stop()V

    .line 354
    :cond_12
    sget-object v1, LOushaPack;->sPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->release()V

    .line 355
    sput-object v0, LOushaPack;->sPlayer:Landroid/media/MediaPlayer;
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1a

    .line 357
    :cond_19
    goto :goto_1d

    :catchall_1a
    move-exception v1

    sput-object v0, LOushaPack;->sPlayer:Landroid/media/MediaPlayer;

    .line 358
    :goto_1d
    return-void
.end method
