# Elastic on Azure

- 戻る（[Azure](MS_Azure)）
  - [ビッグデータ処理テクノロジ](MS_AzureBigDataProcessing)
    - [Azure HDInsight](MS_AzureHDInsight)
    - [Azure Databricks](MS_AzureDatabricks)
    - [Azure Data Factory](MS_AzureDataFactory)
    - Elastic on Azure
  - [AzureのBI系サービス](MS_AzureBIServices)
    - [Power BI](MS_PowerBI)
    - [Azure Analysis Services](MS_SSAS)
    - [Azure Data Explorer](MS_AzureDataExplorer)
    - Elastic on Azure
    - [Azure Synapse](MS_AzureSynapse)

## 概要

> **補足（原文が空欄のため、補う）**: **Elastic 社の Elastic Cloud を\
> Azure Marketplace 経由で利用する**形態を指す。\
> Microsoft が提供するサービスではなく、\
> **Azure と統合された「サードパーティのマネージド サービス」**である。

## 詳細

> **補足（原文が空欄のため、要点を補う）**
>
> ### 何が「Azure 統合」なのか
>
> Elasticsearch は Azure の VM に自前で立てることもできるが、\
> Elastic on Azure（Azure Native ISV Service）では次が統合される。
>
> | 項目 | 内容 |
> | --- | --- |
> | **課金** | Azure サブスクリプションに統合（EA のコミットメントを消費できる） |
> | **プロビジョニング** | Azure ポータルからデプロイ・管理 |
> | **認証** | [Azure AD](MS_AzureActiveDirectory) の ID でシングル サインオン |
> | **ログ転送** | Azure リソースの診断ログを**そのまま Elastic に送れる** |
> | **ネットワーク** | [Private Link](MS_AzurePrivateLink) による閉域接続 |
>
> ### [Log Analytics](MS_LogAnalytics) / [Data Explorer](MS_AzureDataExplorer) との比較
>
> 用途が重なるため、選定の観点を整理する。
>
> | | Elastic | [Log Analytics](MS_LogAnalytics) | [Data Explorer](MS_AzureDataExplorer) |
> | --- | --- | --- | --- |
> | クエリ言語 | ES\|QL / Query DSL / KQL 風 | **[KQL](MS_KQL)** | **[KQL](MS_KQL)** |
> | 可視化 | **Kibana** | Workbooks / [Dashboard](MS_AzurePortalDashboard) | Web UI / [Power BI](MS_AzureBIServices) |
> | 得意 | **全文検索**、ログ、APM、SIEM | Azure の運用監視 | 大量の時系列分析 |
> | マルチクラウド | **強い**（AWS / GCP でも同じもの） | Azure 中心 | Azure 中心 |
>
> **既に Elastic を使っている組織が Azure に来る**場合、\
> あるいは**マルチクラウドで監視基盤を統一したい**場合に選ばれる。\
> Azure だけで完結するなら、[Azure Monitor](MS_AzureMonitor) 系の方が\
> 統合の手間は少ない。
>
> ### 原文が BI 系とビッグデータ処理の両方に置いている理由
>
> Elasticsearch は**検索エンジンでありながら集計もできる**ため、
>
> - 大量ログの**取り込み・保管**（ビッグデータ処理側）
> - Kibana による**可視化・探索**（BI 側）
>
> の両面を持つ。原文の分類はこの二面性を反映したものと解される。

## 参考

### microsoft.com

#### Microsoft Azure

- Elastic on Azure\
  https://azure.microsoft.com/ja-jp/products/elastic/

#### Microsoft Learn

- Azure での Elastic 統合の概要\
  https://learn.microsoft.com/ja-jp/azure/partner-solutions/elastic/overview

### Elasticsearch（`DNET_Elasticsearch.md`）

---

Tags: 移行, インフラストラクチャ, クラウド, ビッグデータ, Azure
