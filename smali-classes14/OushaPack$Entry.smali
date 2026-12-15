.class public LOushaPack$Entry;
.super Ljava/lang/Object;
.source "OushaPack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LOushaPack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Entry"
.end annotation


# instance fields
.field public key:Ljava/lang/String;

.field public kind:Ljava/lang/String;

.field public lat:D

.field public lon:D

.field public name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
