# Azure Data Factory

- 戻る（[Azure](MS_Azure)）
  - [ビッグデータ処理テクノロジ](MS_AzureBigDataProcessing)
    - [Azure HDInsight](MS_AzureHDInsight)
    - [Azure Databricks](MS_AzureDatabricks)
    - Azure Data Factory
    - [Elastic on Azure](MS_ElasticOnAzure)
  - [ストリーム処理テクノロジ](MS_AzureStreamProcessing)
    - [Azure Stream Analytics](MS_AzureStreamAnalytics)
    - [Azure HDInsight](MS_AzureHDInsight) の Hadoop、Spark、Storm
    - [Azure Databricks](MS_AzureDatabricks) の Apache Spark
    - Azure Data Factory

## 概要

[NiFi と同じ様な ETL、ELT](MS_DataIntegration)ツールの SaaS らしい。

> **補足（ETL と ELT の違い）**: 原文が両方を挙げているのは、\
> Data Factory が**どちらの形でも使える**ためである。
>
> ```
> 【ETL】 抽出 → 変換 → ロード
>         変換を専用エンジンで行ってから DWH に入れる（従来型）
>
> 【ELT】 抽出 → ロード → 変換
>         まず生のまま入れ、DWH / Spark の計算力で変換する（クラウド型）
> ```
>
> クラウドでは**格納が安く、計算がスケールする**ため、\
> **ELT が主流**になっている。\
> Data Factory は「変換」を自前で行うより、\
> [Databricks](MS_AzureDatabricks) や [Synapse](MS_AzureSynapse) に\
> 委ねる（オーケストレーションに徹する）使い方が多い。

## 詳細

> **補足（原文が空欄のため、要点を補う）**
>
> ### 構成要素
>
> | 要素 | 役割 |
> | --- | --- |
> | **パイプライン** | アクティビティの集合。実行の単位 |
> | **アクティビティ** | 1 つの処理（コピー、Databricks ノートブック実行、ストアド プロシージャ実行 …） |
> | **データセット** | 入出力データの構造・場所の定義 |
> | **リンク サービス** | 接続情報（接続文字列に相当） |
> | **統合ランタイム (IR)** | **実際に処理を実行する場所** |
> | **トリガー** | 起動条件（スケジュール、タンブリング ウィンドウ、イベント） |
>
> ### 統合ランタイム（IR）が要点
>
> 「どこで動くか」を決めるのが IR で、これが構成の分かれ目になる。
>
> | IR の種類 | 用途 |
> | --- | --- |
> | **Azure IR** | クラウド上のデータストア間。マネージド |
> | **セルフホステッド IR** | **オンプレミスや閉域内のデータ**にアクセスする。自前のマシンにインストール |
> | **Azure-SSIS IR** | 既存の [SSIS](MS_SSIS) パッケージをそのまま実行する |
>
> **Azure-SSIS IR の存在が実務では大きい**。\
> オンプレミスの [SSIS](MS_SSIS) 資産を書き直さずにクラウドへ持ち込めるため、\
> 移行の第一歩として選ばれることが多い。
>
> ### 90 種以上のコネクタ
>
> [Azure SQL Database](MS_AzureSQLDatabase)、[ストレージ](MS_AzureStorage)、\
> オンプレミスの SQL Server / Oracle、SaaS（Salesforce、SAP）など、\
> 多数のデータソースに対応する。\
> 「コピー アクティビティ」だけでも大半のデータ移動が組める。
>
> ### 注意点
>
> - **課金はアクティビティの実行回数と IR の稼働時間**で決まる。\
>   細かいパイプラインを大量に回すと想定外に高くなる。
> - **データ フロー**（GUI で変換を書く機能）は\
>   内部で Spark クラスタを起動するため、\
>   起動時間（数分）と課金が発生する。単純なコピーには使わない。
> - **Microsoft Fabric の Data Factory** が後継として登場しており、\
>   新規では Fabric 側が案内されることがある。

## 参考

### microsoft.com

#### Microsoft Azure

- Data Factory - データ統合サービス\
  https://azure.microsoft.com/ja-jp/products/data-factory/

#### Microsoft Learn

- Azure Data Factory
  - Azure Data Factory のドキュメント\
    https://learn.microsoft.com/ja-jp/azure/data-factory/
  - Azure Data Factory の概要\
    https://learn.microsoft.com/ja-jp/azure/data-factory/introduction
  - 統合ランタイムの概要\
    https://learn.microsoft.com/ja-jp/azure/data-factory/concepts-integration-runtime

---

Tags: 移行, インフラストラクチャ, クラウド, ビッグデータ, Azure
