.class public LOushaPlaces;
.super Ljava/lang/Object;
.source "OushaPlaces.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LOushaPlaces$Entry;
    }
.end annotation


# static fields
.field private static volatile sCtx:Landroid/content/Context;

.field private static volatile sEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "LOushaPlaces$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sLoading:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 98
    const/4 v0, 0x0

    sput-object v0, LOushaPlaces;->sEntries:Ljava/util/List;

    .line 99
    const/4 v1, 0x0

    sput-boolean v1, LOushaPlaces;->sLoading:Z

    .line 100
    sput-object v0, LOushaPlaces;->sCtx:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/content/Context;
    .registers 1

    .line 31
    sget-object v0, LOushaPlaces;->sCtx:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$100()Ljava/util/List;
    .registers 1

    .line 31
    sget-object v0, LOushaPlaces;->sEntries:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$102(Ljava/util/List;)Ljava/util/List;
    .registers 1

    .line 31
    sput-object p0, LOushaPlaces;->sEntries:Ljava/util/List;

    invoke-static {p0}, LOushaPlaceIndex;->build(Ljava/util/List;)V

    return-object p0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .line 31
    sput-boolean p0, LOushaPlaces;->sLoading:Z

    return p0
.end method

.method public static count()I
    .registers 1

    .line 109
    sget-object v0, LOushaPlaces;->sEntries:Ljava/util/List;

    .line 110
    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_a
    return v0
.end method

.method public static ensureLoaded(Landroid/content/Context;)V
    .registers 3

    .line 114
    invoke-static {p0}, LOushaPlaces;->noteContext(Landroid/content/Context;)V

    .line 115
    sget-object v0, LOushaPlaces;->sEntries:Ljava/util/List;

    if-nez v0, :cond_1f

    sget-boolean v0, LOushaPlaces;->sLoading:Z

    if-eqz v0, :cond_c

    goto :goto_1f

    .line 116
    :cond_c
    const/4 v0, 0x1

    sput-boolean v0, LOushaPlaces;->sLoading:Z

    .line 117
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, LOushaPlaces$2;

    invoke-direct {v1, p0}, LOushaPlaces$2;-><init>(Landroid/content/Context;)V

    const-string p0, "ousha-places-load"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 128
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 129
    return-void

    .line 115
    :cond_1f
    :goto_1f
    return-void
.end method

.method public static isLoaded()Z
    .registers 1

    .line 106
    sget-object v0, LOushaPlaces;->sEntries:Ljava/util/List;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public static noteContext(Landroid/content/Context;)V
    .registers 1

    .line 103
    if-eqz p0, :cond_a

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, LOushaPlaces;->sCtx:Landroid/content/Context;
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_9

    goto :goto_a

    :catchall_9
    move-exception p0

    .line 104
    :cond_a
    :goto_a
    return-void
.end method

.method public static parse(Ljava/io/File;)Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/ArrayList<",
            "LOushaPlaces$Entry;",
            ">;"
        }
    .end annotation

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 44
    if-eqz p0, :cond_74

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_74

    .line 45
    :cond_e
    nop

    .line 49
    const/4 v1, 0x0

    :try_start_10
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string p0, "UTF-8"

    invoke-direct {v3, v4, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_21
    .catchall {:try_start_10 .. :try_end_21} :catchall_6a

    .line 51
    :goto_21
    :try_start_21
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0
    :try_end_25
    .catchall {:try_start_21 .. :try_end_25} :catchall_67

    if-eqz p0, :cond_66

    .line 53
    :try_start_27
    const-string v1, "\t"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 54
    array-length v1, p0

    const/4 v3, 0x3

    if-ge v1, v3, :cond_32

    goto :goto_21

    .line 55
    :cond_32
    new-instance v1, LOushaPlaces$Entry;

    invoke-direct {v1}, LOushaPlaces$Entry;-><init>()V

    .line 56
    const/4 v4, 0x0

    aget-object v4, p0, v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    iput-wide v4, v1, LOushaPlaces$Entry;->lat:D

    .line 57
    const/4 v4, 0x1

    aget-object v4, p0, v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    iput-wide v4, v1, LOushaPlaces$Entry;->lng:D

    .line 58
    const/4 v4, 0x2

    aget-object v4, p0, v4

    iput-object v4, v1, LOushaPlaces$Entry;->name:Ljava/lang/String;

    .line 59
    iget-object v4, v1, LOushaPlaces$Entry;->name:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, LOushaPlaces$Entry;->nameLower:Ljava/lang/String;

    .line 60
    array-length v4, p0

    if-le v4, v3, :cond_5c

    aget-object p0, p0, v3

    goto :goto_5e

    :cond_5c
    const-string p0, ""

    :goto_5e
    iput-object p0, v1, LOushaPlaces$Entry;->category:Ljava/lang/String;

    .line 61
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_63
    .catchall {:try_start_27 .. :try_end_63} :catchall_64

    goto :goto_65

    .line 62
    :catchall_64
    move-exception p0

    :goto_65
    goto :goto_21

    .line 64
    :cond_66
    goto :goto_6c

    :catchall_67
    move-exception p0

    move-object v1, v2

    goto :goto_6b

    :catchall_6a
    move-exception p0

    :goto_6b
    move-object v2, v1

    .line 65
    :goto_6c
    if-eqz v2, :cond_73

    :try_start_6e
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_71
    .catchall {:try_start_6e .. :try_end_71} :catchall_72

    goto :goto_73

    :catchall_72
    move-exception p0

    .line 66
    :cond_73
    :goto_73
    return-object v0

    .line 44
    :cond_74
    :goto_74
    return-object v0
.end method

.method public static searchAsync(DDLjava/lang/String;ILOushaOsm$OsmCallback;)V
    .registers 16

    .line 134
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, LOushaPlaces$3;

    move-wide v2, p0

    move-wide v4, p2

    move-object v6, p4

    move v7, p5

    move-object v8, p6

    invoke-direct/range {v1 .. v8}, LOushaPlaces$3;-><init>(DDLjava/lang/String;ILOushaOsm$OsmCallback;)V

    const-string p0, "ousha-places-search"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 151
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 152
    return-void
.end method

.method public static searchList(Ljava/util/List;DDLjava/lang/String;I)Ljava/util/ArrayList;
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "LOushaPlaces$Entry;",
            ">;DD",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/ArrayList<",
            "LOushaOsm$OsmPlace;",
            ">;"
        }
    .end annotation

    .line 72
    invoke-static/range {p0 .. p6}, LOushaPlaceIndex;->search(Ljava/util/List;DDLjava/lang/String;I)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 74
    if-eqz p0, :cond_a8

    if-nez p5, :cond_12

    goto/16 :goto_a8

    .line 75
    :cond_12
    :try_start_12
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 76
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_21

    return-object v1

    .line 77
    :cond_21
    move/from16 v2, p6

    int-to-double v2, v2

    const-wide v4, 0x40fb198000000000L    # 111000.0

    div-double v6, v2, v4

    .line 78
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    mul-double/2addr v8, v4

    div-double v4, v2, v8

    .line 79
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_3a
    :goto_3a
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LOushaPlaces$Entry;

    .line 80
    iget-wide v10, v9, LOushaPlaces$Entry;->lat:D

    sub-double v12, p1, v6

    cmpg-double v10, v10, v12

    if-ltz v10, :cond_3a

    iget-wide v10, v9, LOushaPlaces$Entry;->lat:D

    add-double v12, p1, v6

    cmpl-double v10, v10, v12

    if-lez v10, :cond_57

    goto :goto_3a

    .line 81
    :cond_57
    iget-wide v10, v9, LOushaPlaces$Entry;->lng:D

    sub-double v12, p3, v4

    cmpg-double v10, v10, v12

    if-ltz v10, :cond_3a

    iget-wide v10, v9, LOushaPlaces$Entry;->lng:D

    add-double v12, p3, v4

    cmpl-double v10, v10, v12

    if-lez v10, :cond_68

    goto :goto_3a

    .line 82
    :cond_68
    iget-object v10, v9, LOushaPlaces$Entry;->nameLower:Ljava/lang/String;

    if-eqz v10, :cond_3a

    iget-object v10, v9, LOushaPlaces$Entry;->nameLower:Ljava/lang/String;

    invoke-virtual {v10, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_75

    goto :goto_3a

    .line 83
    :cond_75
    iget-wide v10, v9, LOushaPlaces$Entry;->lat:D

    iget-wide v12, v9, LOushaPlaces$Entry;->lng:D

    move-wide v15, v10

    move-wide/from16 v17, v12

    move-wide/from16 v11, p1

    move-wide/from16 v13, p3

    invoke-static/range {v11 .. v18}, LOushaPack;->haversine(DDDD)D

    move-result-wide v20

    .line 84
    cmpl-double v10, v20, v2

    if-lez v10, :cond_89

    goto :goto_3a

    .line 85
    :cond_89
    new-instance v14, LOushaOsm$OsmPlace;

    iget-object v15, v9, LOushaPlaces$Entry;->name:Ljava/lang/String;

    iget-wide v10, v9, LOushaPlaces$Entry;->lat:D

    iget-wide v12, v9, LOushaPlaces$Entry;->lng:D

    move-wide/from16 v16, v10

    move-wide/from16 v18, v12

    invoke-direct/range {v14 .. v21}, LOushaOsm$OsmPlace;-><init>(Ljava/lang/String;DDD)V

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 86
    goto :goto_3a

    .line 87
    :cond_9c
    new-instance v0, LOushaPlaces$1;

    invoke-direct {v0}, LOushaPlaces$1;-><init>()V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_a4
    .catchall {:try_start_12 .. :try_end_a4} :catchall_a5

    goto :goto_a6

    .line 92
    :catchall_a5
    move-exception v0

    :goto_a6
    nop

    .line 93
    return-object v1

    .line 74
    :cond_a8
    :goto_a8
    return-object v1
.end method
