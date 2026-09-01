# Azure Data Lake

- 戻る（[Azureのデータ・ストア](MS_AzureDataStore)）

## 概要

> **補足（原文が空欄のため、補う）**: 「データ レイク」は\
> **加工前の生データを、形式を問わずそのまま大量に置いておく場所**を指す考え方である。
>
> ```
> 【データ ウェアハウス（DWH）】
>   入れる前にスキーマを決めて整形する（schema-on-write）
>   → 使い道が決まっているデータに強い
>
> 【データ レイク】
>   生のまま入れておき、読むときに解釈する（schema-on-read）
>   → 「後で何に使うか分からない」データに強い
> ```
>
> Azure Data Lake は、この考え方を実現するための
>
> - **Storage**（置き場所）
> - **Analytics**（その上での分析基盤）
>
> の 2 系統からなる、というのが本ページの構成である。

## 詳細

### Analytics

#### Data Lake Analytics

> **補足（最新化）**: **Azure Data Lake Analytics は\
> 2024 年 2 月に提供終了**した。\
> 独自言語 **U-SQL**（SQL ＋ C# のハイブリッド）で\
> サーバーレスに分析ジョブを実行するサービスだったが、\
> [Azure Databricks](MS_AzureDatabricks) や\
> [Azure Synapse](MS_AzureSynapse) の Spark プールへの\
> 移行が案内されている。

#### [Azure HDInsight](MS_AzureHDInsight)

### Storage

- ビッグ データ分析用のスケーラブルで費用対効果の高いストレージ
- 複数のプラットフォームと言語であらゆる種類の処理と分析を簡単に実行するために必要な機能

#### Azure Data Lake Storage Gen1

- 2024 年 2 月 29 日 に Azure Data Lake Storage Gen1 は廃止予定
- ビッグ データの分析ワークロードに対応するエンタープライズ レベルのハイパースケール リポジトリ
- 運用分析や調査分析を目的として任意のサイズ、種類、および取り込み速度のデータを 1 か所でキャプチャ
- Hadoop (HDInsight クラスターで使用可能) から、WebHDFS と互換性のある REST API を使用してアクセス可能

> **補足（最新化）**: 予告どおり **Gen1 は 2024 年 2 月 29 日に廃止**された。\
> 現在は Gen2 のみである。

#### Azure Data Lake Storage Gen2

- [Azure Blob Storage](MS_AzureStorage) と [Azure Data Lake Storage Gen1](#azure-data-lake-storage-gen1) の機能を集約。
- [Azure Blob Storage](MS_AzureStorage) に基づいて構築された、ビッグ データ分析専用の機能セット。
  - ファイル システム セマンティクス、ファイルレベルのセキュリティ、スケーリング機能が提供される。
  - 高可用性およびディザスター リカバリー機能を備えた低コストの階層型ストレージも利用可能。

> **補足（Gen2 の実体）**: Gen2 は独立したサービスではなく、\
> **[ストレージ アカウント](MS_AzureStorage)の「階層構造の名前空間\
> （Hierarchical Namespace, HNS）」を有効にしたもの**である。
>
> ```
> 【通常の Blob】     フラットな key-value。"/" は名前の一部でしかない
>                     → ディレクトリの一括リネーム = 全ファイルのコピー
>
> 【Gen2（HNS 有効）】 本物のディレクトリ構造を持つ
>                     → ディレクトリのリネーム = メタデータ操作のみ（高速）
>                     → ディレクトリ単位の ACL（POSIX 風）が付けられる
> ```
>
> 分析処理では**中間結果をディレクトリごと移動する**操作が頻出するため、\
> この違いが性能に直結する。
>
> **実務上の注意**:
>
> - **HNS はアカウント作成時にしか有効化できない**\
>   （後から有効化する移行機能はあるが、計画的に決めるべき）。
> - HNS を有効にすると**使えなくなる機能がある**（一部の Blob 機能）ため、\
>   汎用ストレージと分析用ストレージは**アカウントを分ける**のが定石。
> - アクセス制御は **RBAC（粗い）と ACL（細かい）の併用**になる。

## 参考

- Azure Datalake 大全\
  https://www.slideshare.net/dahatake/azure-datalake-114348550

### Qiita

- Azure Data Lake に触れてみた\
  https://qiita.com/shingo_kawahara/items/937b9e5ee6c8107f2840
- Azure Data Lake Storage Gen2 使ってみた\
  https://qiita.com/ume67026265/items/85a629fc9827e873c34b

### microsoft.com

#### Microsoft Azure

- Data Lake\
  https://azure.microsoft.com/ja-jp/solutions/data-lake/
- ビッグ データ分析用の Data Lake Storage\
  https://azure.microsoft.com/ja-jp/products/storage/data-lake-storage/
  - Azure Storage Data Lake Gen2 の価格\
    https://azure.microsoft.com/ja-jp/pricing/details/storage/data-lake/

#### Microsoft Learn

- Azure Data Lake Storage Gen2 の概要\
  https://learn.microsoft.com/ja-jp/azure/storage/blobs/data-lake-storage-introduction
- 階層構造の名前空間\
  https://learn.microsoft.com/ja-jp/azure/storage/blobs/data-lake-storage-namespace

---

Tags: 移行, クラウド, ビッグデータ, Azure
