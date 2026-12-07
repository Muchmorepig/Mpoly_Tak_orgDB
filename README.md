# org.Mp.tak.db
info from: https://marchantia.info/
**org.Mp.tak.db 7.1.2** 为地钱（*Marchantia polymorpha*）MpTak v7.1r2 标准参考基因组提供可用于 `clusterProfiler::enrichGO()` 的 OrgDb。主键 `GID` 使用 `Mp2g17310` 这样的基因 ID。数据库收录 18,265 个基因，其中 10,348 个有直接 GO 注释，共 39,199 对基因–GO 关联。

## 安装

在 R 中运行以下命令。首次使用时先通过 Bioconductor 安装依赖。

```r
if (!requireNamespace("BiocManager", quietly = TRUE)) install.packages("BiocManager")
BiocManager::install(c("AnnotationDbi", "clusterProfiler"))
install.packages(
    "https://raw.githubusercontent.com/Muchmorepig/Mpoly_Tak_orgDB/main/tools/org.Mp.tak.db-7.1.2.tar.gz",
    repos = NULL, type = "source"
)
library(org.Mp.tak.db)
```

安装好上述 Bioconductor 依赖后，也可以用 `remotes::install_github("Muchmorepig/Mpoly_Tak_orgDB")` 从源码安装。源码安装会从仓库随附的安装包提取同一份 SQLite 数据库。

## 查询注释和运行 GO 富集

```r
AnnotationDbi::select(org.Mp.tak.db, keys = "Mp2g17310",
                      keytype = "GID", columns = c("SYMBOL", "GO", "ONTOLOGY"))

# 两个文本文件均无表头，每行一个基因 ID。背景包含该次比较中全部受检基因。
target <- unique(scan("target_genes.txt", what = character(), quiet = TRUE))
background <- unique(scan("background_genes.txt", what = character(), quiet = TRUE))
stopifnot(length(target) > 0L, all(target %in% background),
          all(background %in% AnnotationDbi::keys(org.Mp.tak.db, keytype = "GID")))
ego <- clusterProfiler::enrichGO(
    gene = target, universe = background, OrgDb = org.Mp.tak.db,
    keyType = "GID", ont = "BP", pAdjustMethod = "BH", pvalueCutoff = 0.05
)
as.data.frame(ego)
```

`ont` 可取 `BP`、`MF` 或 `CC`。输入为转录本 ID 时，先以 `TXNAME` 查询对应的 `GID`，再按基因去重。数据库依据标准参考 GFF3 的转录本–基因关系合并 GO 注释。原始 GO 表没有证据代码，相应字段记为 `unspecified`。
