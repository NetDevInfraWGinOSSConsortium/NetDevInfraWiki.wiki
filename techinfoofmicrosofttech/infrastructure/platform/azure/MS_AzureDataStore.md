# Azureのデータ・ストア

- 戻る（[Azure](MS_Azure)）\
  [Azure@ビッグデータ](MS_Azure)

## 概要

Azure のデータ・ストア

> **補足（選定の観点）**: 本ページは Azure のデータ ストアを\
> 「ストレージ / RDBMS / ビッグデータ / データ分析」という\
> **サービスの系統**で並べている。\
> 実際の選定では、これに加えて**データの形とアクセス パターン**から\
> 絞り込むと分かりやすい。
>
> | データの形 | 代表的な選択肢 |
> | --- | --- |
> | 表形式・強い整合性・結合が必要 | **[Azure SQL Database](MS_AzureSQLDatabase)**、PostgreSQL / MySQL |
> | 半構造化・低遅延・グローバル分散 | **[Azure Cosmos DB](MS_AzureCosmosDB)** |
> | 非構造・大容量・安価 | **[BLOB ストレージ](MS_AzureStorage)**、[Azure Data Lake](MS_AzureDataLake) |
> | 時系列・大量書き込み | [Azure Data Explorer](MS_AzureDataExplorer)、[Log Analytics](MS_LogAnalytics) |
> | 分析・集計（DWH） | **[Azure Synapse](MS_AzureSynapse)** |
> | ファイル共有（SMB/NFS） | [Azure Files](MS_AzureStorage) |

## 詳細

### [Azureのストレージ](MS_AzureStorage)

#### ストレージ

BLOB、テーブル、キュー、ファイル

#### ディスク

BLOB ベースのモノ（非管理ディスク）と、\
ディスクベースのモノ（管理ディスク）がある。

> **補足（最新化）**: **非管理ディスク（アンマネージド ディスク）は\
> 2025 年 9 月末で提供終了**しており、現在は管理ディスクのみである。\
> 詳細は [Azureのディスク ストレージ](MS_AzureDiskStorage) を参照。

#### [Azure Data Lake](MS_AzureDataLake)

### RDBMS

#### IaaS

IaaS 上に構築した RDBMS

#### PaaS

PaaS の RDBMS

- [Azure SQL Database](MS_AzureSQLDatabase)
- Azure Database for MySQL
- Azure Database for PostgreSQL
- Azure Database for MariaDB

> **補足（最新化）**: **Azure Database for MariaDB は\
> 2025 年 9 月に提供終了**した（PostgreSQL / MySQL への移行が案内された）。\
> また、MySQL / PostgreSQL とも\
> **単一サーバー（Single Server）から\
> フレキシブル サーバー（Flexible Server）へ移行**しており、\
> 新規は後者を選ぶ。

### ビッグデータ関連

#### [RDBMS](#rdbms)

#### [Azure Cosmos DB](MS_AzureCosmosDB)

#### [Azure HDInsight](MS_AzureHDInsight)上のストア

- HBase/Phoenix
- Hive LLAP

#### [Azure Databricks](MS_AzureDatabricks)上のストア

DELTA LAKE、DELTA ENGINE

#### [Elastic on Azure](MS_ElasticOnAzure)上のストア

[Premium Storage（SSD）](#ディスク)

#### [Azure Time Series Insights](MS_AzureTimeSeriesInsights)上のストア

時系列型 NoSQL

> **補足（最新化）**: **Azure Time Series Insights は\
> 2024 年 7 月に提供終了**した。\
> 時系列データの用途には\
> [Azure Data Explorer](MS_AzureDataExplorer)や\
> Real-Time Intelligence（Microsoft Fabric）が案内されている。

### データ分析

#### Azure Analysis Services

[SQL Server Analysis Services](MS_SSAS) が基礎

#### [Elastic on Azure](MS_ElasticOnAzure)上のストア

[Premium Storage（SSD）](#ディスク)

#### [Azure Synapse](MS_AzureSynapse)上のストア

### その他

#### Azure Files

> **移行メモ**: 原文にはリンクがあるが、\
> 元 Wiki 側に「Azure Files」という独立したページは存在しない\
> （リンク切れ）。内容は [Azureのストレージ](MS_AzureStorage) に含まれる。
>
> Azure Files は **SMB / NFS でマウントできるマネージドなファイル共有**で、\
> 「既存のファイル サーバをそのまま移す」用途に向く。\
> [DFS](MS_DFS) からの移行では **Azure File Sync** が併用されることが多い。

## 参考

### Microsoft Learn

- Azure Application Architecture Guide

  - アプリケーション アーキテクチャ ガイド > データ ストアの選択

    - データ ストア モデルについて\
      https://learn.microsoft.com/ja-jp/azure/architecture/guide/technology-choices/data-store-overview

    - データ ストアの選択\
      https://learn.microsoft.com/ja-jp/azure/architecture/guide/technology-choices/data-store-decision-tree

  - データ アーキテクチャ ガイド

    - データ ストレージ\
      https://learn.microsoft.com/ja-jp/azure/architecture/data-guide/technology-choices/data-storage

    - 分析データ ストアの選択\
      https://learn.microsoft.com/ja-jp/azure/architecture/data-guide/technology-choices/analytical-data-stores

    - データ レイク\
      https://learn.microsoft.com/ja-jp/azure/architecture/data-guide/scenarios/data-lake

---

Tags: 移行, インフラストラクチャ, クラウド, ビッグデータ, Azure
