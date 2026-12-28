# classes6.dex

.class Lcom/thon/ui/LocalExport$1;
.super Ljava/lang/Object;
.source "LocalExport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/thon/ui/LocalExport;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/thon/ui/LocalExport;

.field final synthetic val$ids:Ljava/util/List;

.field final synthetic val$target:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/thon/ui/LocalExport;Ljava/util/List;Landroid/net/Uri;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 36
    iput-object p1, p0, Lcom/thon/ui/LocalExport$1;->this$0:Lcom/thon/ui/LocalExport;

    iput-object p2, p0, Lcom/thon/ui/LocalExport$1;->val$ids:Ljava/util/List;

    iput-object p3, p0, Lcom/thon/ui/LocalExport$1;->val$target:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 37
    const/4 v1, 0x0

    .line 39
    :try_start_1
    const-string v0, "pack"

    const-string v2, ".amproj"

    iget-object v3, p0, Lcom/thon/ui/LocalExport$1;->this$0:Lcom/thon/ui/LocalExport;

    invoke-virtual {v3}, Lcom/thon/ui/LocalExport;->getCacheDir()Ljava/io/File;

    move-result-object v3

    invoke-static {v0, v2, v3}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 40
    iget-object v0, p0, Lcom/thon/ui/LocalExport$1;->this$0:Lcom/thon/ui/LocalExport;

    iget-object v2, p0, Lcom/thon/ui/LocalExport$1;->val$ids:Ljava/util/List;

    invoke-virtual {v0, v2, v1}, Lcom/thon/ui/LocalExport;->pack(Ljava/util/List;Ljava/io/File;)I

    move-result v0

    .line 41
    iget-object v2, p0, Lcom/thon/ui/LocalExport$1;->this$0:Lcom/thon/ui/LocalExport;

    iget-object v3, p0, Lcom/thon/ui/LocalExport$1;->val$target:Landroid/net/Uri;

    invoke-virtual {v2, v1, v3}, Lcom/thon/ui/LocalExport;->copy(Ljava/io/File;Landroid/net/Uri;)V

    .line 42
    if-nez v0, :cond_32

    const-string v0, "Proyek berhasil disimpan"
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_22} :catch_4c
    .catchall {:try_start_1 .. :try_end_22} :catchall_65

    .line 47
    :goto_22
    if-eqz v1, :cond_27

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 49
    :cond_27
    :goto_27
    iget-object v1, p0, Lcom/thon/ui/LocalExport$1;->this$0:Lcom/thon/ui/LocalExport;

    new-instance v2, Lcom/thon/ui/LocalExport$1$1;

    invoke-direct {v2, p0, v0}, Lcom/thon/ui/LocalExport$1$1;-><init>(Lcom/thon/ui/LocalExport$1;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/thon/ui/LocalExport;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 50
    return-void

    .line 42
    :cond_32
    :try_start_32
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Disimpan, tetapi "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " media tidak ditemukan dan tidak ikut dikemas"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_32 .. :try_end_4a} :catch_4c
    .catchall {:try_start_32 .. :try_end_4a} :catchall_65

    move-result-object v0

    goto :goto_22

    .line 43
    :catch_4c
    move-exception v0

    .line 44
    :try_start_4d
    const-string v2, "ThonExport"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_52
    .catchall {:try_start_4d .. :try_end_52} :catchall_65

    .line 45
    :try_start_52
    iget-object v0, p0, Lcom/thon/ui/LocalExport$1;->this$0:Lcom/thon/ui/LocalExport;

    invoke-virtual {v0}, Lcom/thon/ui/LocalExport;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v2, p0, Lcom/thon/ui/LocalExport$1;->val$target:Landroid/net/Uri;

    invoke-static {v0, v2}, Landroid/provider/DocumentsContract;->deleteDocument(Landroid/content/ContentResolver;Landroid/net/Uri;)Z
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_5d} :catch_6c
    .catchall {:try_start_52 .. :try_end_5d} :catchall_65

    .line 46
    :goto_5d
    :try_start_5d
    const-string v0, "Gagal mengekspor proyek"
    :try_end_5f
    .catchall {:try_start_5d .. :try_end_5f} :catchall_65

    .line 47
    if-eqz v1, :cond_27

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_27

    :catchall_65
    move-exception v0

    if-eqz v1, :cond_6b

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_6b
    throw v0

    .line 45
    :catch_6c
    move-exception v0

    goto :goto_5d
.end method
