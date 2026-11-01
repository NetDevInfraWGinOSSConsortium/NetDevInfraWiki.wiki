# Azure Databricks

- 戻る（[Azure](MS_Azure)）
  - [ビッグデータ処理テクノロジ](MS_AzureBigDataProcessing)
    - [Azure HDInsight](MS_AzureHDInsight)
    - Azure Databricks
    - [Azure Data Factory](MS_AzureDataFactory)
    - [Elastic on Azure](MS_ElasticOnAzure)
  - [ストリーム処理テクノロジ](MS_AzureStreamProcessing)
    - [Azure Stream Analytics](MS_AzureStreamAnalytics)
    - [Azure HDInsight](MS_AzureHDInsight) の Hadoop、Spark、Storm
    - Azure Databricks の Apache Spark
    - [Azure Data Factory](MS_AzureDataFactory)
  - [AI系サービス](MS_AzureAIServices)
    - [Azure Machine Learning](MS_AzureMachineLearning)
    - Azure Databricks
    - [Azure Cognitive Services](MS_AzureCognitiveServices)
    - [Azure OpenAI Service](MS_AzureOpenAIService)
    - [Azure Applied AI Services](MS_AzureAppliedAIServices)
    - [Azure AI インフラストラクチャ](MS_AzureAIInfrastructure)

## 概要

- 分散処理基盤である Apache Spark（[.NET for Apache Spark](MS_DotNetForApacheSpark)）ベースの\
  ビッグデータ、統合データ分析プラットフォーム

- Apache Spark、Delta Lake、および MLflow の作成者によって設立

### 用途

ビッグデータ分析ワークロードで利用する。

- ETL のようなバッチ処理

- データ・パイプラインの過程

- データ・サイエンティスト向けのフル稼働の計算資源\
  には向かない（→ Data Science Virtual Machines）。

### コンセプト

#### Data と AI の民主化

「Data と AI の民主化」を実現する[機能](#機能)

#### レイクハウス

- データレイク（[ビジネス インテリジェンス（BI）](DNET_BusinessIntelligence) の該当節を参照）と\
  データウェアハウス（[ビジネス インテリジェンス（BI）](DNET_BusinessIntelligence) の該当節を参照）の特徴を併せ持つ。

- ただ、

  - ブロンズ
  - シルバー
  - ゴールド

  > データ領域とか、そう言う概念はあるらしい。

> **補足（メダリオン アーキテクチャ）**: 原文が触れている\
> ブロンズ／シルバー／ゴールドは、Databricks が提唱する\
> **メダリオン アーキテクチャ**というデータ品質の段階分けである。
>
> ```
> [ブロンズ] 生データをそのまま取り込む（追記のみ・変更しない）
>      │ クレンジング、重複排除、型付け
>      ▼
> [シルバー] 検証済み・結合済みの整ったデータ
>      │ 集計、ビジネス ロジックの適用
>      ▼
> [ゴールド] 業務・BI がそのまま使える集計済みデータ
> ```
>
> **ブロンズを消さずに残す**のが要点で、\
> 後から変換ロジックを直したときに**再処理できる**。\
> 「データ レイクに生のまま貯める」という利点を、\
> 品質の段階分けで実務に耐える形にしたもの、と理解するとよい。

## 詳細

### 機能

#### 業務領域

- ビジネス分析(BI/レポート)
- 自由検索(SQL アナリティクス)
- 機械学習(+深層学習)

#### データ種類

- 構造化(CRM(の RDB)など)
- 半構造化(JSON/XML など)
- 非構造化(画像・動画など)

#### 処理タイプ

- バッチ処理（[分散処理](DNET_DistributedProcessing)の該当節を参照）
- ストリーミング処理（[分散処理](DNET_DistributedProcessing)の該当節を参照）

#### 拡張性

- ストレージ拡張
- リソース拡張
- クラウド(マネージドサービス)

#### コラボレーション

同時編集・コメント・ロギング機能にて、チームでの開発を加速

- ビジネス・アナリスト
- データ・サイエンティスト
- データ・エンジニア

→ デジタルイニシアティブ実行体制（[ユースケース検証（DX系）](DNET_UseCaseVerificationDX)）

#### 言語

多言語対応にて、スキルの壁を跨いでコラボレーション

- SQL
- Python/R
- Scala

### アーキテクチャ

#### コントロール プレーン

- MSFT サブスクリプションにデプロイされる。
- クラスタを構成するドライバーとワーカー両方のノードに使用する VM を管理する。

#### データ プレーン

- 自サブスクリプションの VNET にデプロイされる。
  - MSFT が管理する VNET
  - 自身で管理する VNET

- サーバーレス プールを使用することもできる？

#### [Azure Kubernetes Service (AKS)](MS_AKS)

- データ プレーンでは、[Azure Kubernetes Service (AKS)](MS_AKS) が使用される。
- NvMe SSD を使用する Dv3 VM 上で動作するコンテナ上で動作する。

> **補足（この 2 プレーン構成が閉域設計の要）**: [AKS](MS_AKS) と同様、\
> **管理面（コントロール プレーン）は Microsoft/Databricks 側、\
> 計算面（データ プレーン）は利用者側**という分離になっている。
>
> ```
> ┌── Databricks 管理のサブスクリプション ──┐
> │  コントロール プレーン                    │
> │  （Web UI、ジョブ管理、ノートブック保存）  │
> └───────────────┬──────────────────────────┘
>                 │ 制御
> ┌───────────────▼── 利用者のサブスクリプション ──┐
> │  データ プレーン（VNET 内のクラスタ VM）        │
> │  → 実データはここでしか処理されない             │
> └────────────────────────────────────────────────┘
> ```
>
> したがって閉域構成では、
>
> - **VNET インジェクション**でデータ プレーンを自社 VNET に置き、
> - **[Private Link](MS_AzurePrivateLink)** でコントロール プレーンへの経路も閉じる、
>
> という 2 段構えになる（後述の「ネットワーク」節）。
>
> なお「サーバーレス プール」は現在 **サーバーレス コンピュート**として\
> 正式に提供されている（クラスタ起動待ちが不要になる）。

### スタック

#### データレイク

- データレイクとは（[ビジネス インテリジェンス（BI）](DNET_BusinessIntelligence) の該当節を参照）

- 多種多様な全てのデータをデータレイクに格納

  - [Azure Blob Storage](MS_AzureStorage)
  - [Azure Data Lake Storage](MS_AzureDataLake)

  - その他
    - [Azure Cosmos DB](MS_AzureCosmosDB)
    - [Azure SQL Data Warehouse、Azure Synapse](MS_AzureSynapse)

#### DELTA LAKE

- 高信頼性、高性能 ≒ 高品質なデータレイク ≒ [レイクハウス](#レイクハウス)の構築

- 以下を実現する

  - 高信頼性
    - ACID トランザクション
    - タイムトラベル / スナップショット
    - バッチとストリーミング統合（[Apache Spark](MS_DotNetForApacheSpark)）
    - スキーマ妥当性検証とエボリューション

  - 高性能\
    [Apache Spark](MS_DotNetForApacheSpark) Optimized Engine
    - インデックス
    - コンパクション
    - データスキッピング
    - キャッシング

  - オープンソースのオープンな形式をベース(Parquet)

> **補足（Delta Lake が何を解決したか）**: 素の Parquet ファイルを\
> データ レイクに置いただけでは、
>
> - **書き込み中のファイルを読まれる**（中途半端な状態が見える）、
> - **UPDATE / DELETE ができない**（追記しかできない）、
> - **過去の状態に戻せない**、
>
> という問題があった。\
> Delta Lake は Parquet に**トランザクション ログ（`_delta_log`）** を\
> 付け加えることでこれらを解決している。
>
> ```
> テーブル/
>   ├─ part-0001.parquet    ← 実データ（Parquet のまま）
>   ├─ part-0002.parquet
>   └─ _delta_log/
>        ├─ 00000000000000000000.json   ← 「この時点で有効なファイルはこれ」
>        └─ 00000000000000000001.json
> ```
>
> **タイムトラベル**（`VERSION AS OF`）はログを遡ることで実現される。\
> 「データ レイクなのに DWH のように扱える」というレイクハウスの主張は、\
> この仕組みに支えられている。

#### DELTA ENGINE

- SQL 分析・ダッシュボード（要するにウワモノ）の高速化を支える。

- 高性能なクエリ・エンジン。

  - [Apache Spark](MS_DotNetForApacheSpark) 3.0 で開発されている。

  - Spark SQL と DataFrame API のワークロードを加速させる。
    - インプットを自動的にキャッシュ化
    - [Apache Spark](MS_DotNetForApacheSpark) のオプティマイザを拡張
    - ネイティブ（C++）でベクトル化された実行エンジン（Photon）

#### [上モノ](#上モノ)

### セキュリティ

#### 暗号化

- 保存時の暗号化\
  ストレージ系サービスの標準的な方式
  - サービス マネージド キー（Microsoft が管理）
  - ユーザー マネージド キー（[Key Vault](MS_AzureKeyVault) と併用して管理）

- 転送中の暗号化（[TLS](MS_SSLTLS)）\
  コントロール プレーン → データ プレーンへのトラフィック

#### [AzAD](MS_AzureActiveDirectory) を使用

[RBAC](MS_RBAC) と IAM を利用可能。

- アクセス制御
  - クラスタ
  - ノートブックとフォルダー
  - テーブルとビュー
  - Azure Data Lake Storage (ADLS)
  - ジョブの実行結果

- [AzAD トークンのサポート](MS_AzureActiveDirectory)

> **補足（最新化）**: 現在は **Unity Catalog** により、\
> **カタログ / スキーマ / テーブル / 列 / 行**の単位で\
> 一元的にアクセス制御と系譜（リネージ）管理ができるようになっている。\
> ワークスペースをまたいだガバナンスが可能になった点が大きい。

#### ネットワーク

- [VNet ピアリング](MS_AzureVNetPeering)（標準デプロイ時）

- VNet インジェクション
  - データ プレーン リソースを独自 VNet にデプロイ
  - 以下が利用可能になる。
    - 独自 VNet へのネットワーク・アクセス
    - 独自 VNet からのネットワーク・アクセス

### 違い

#### OSS 版との違い

...

| クラウド・サービス | OSS |
| --- | --- |
| DELTA LAKE | DELTA LAKE |
| DELTA ENGINE | － |

> **補足**: 「Delta Lake は OSS、Delta Engine（Photon）は商用のみ」\
> という整理は現在も基本的に正しい。\
> Databricks は **Delta Lake / MLflow / Spark を OSS として公開**しつつ、\
> **実行エンジンの最適化（Photon）と\
> 運用機能（Unity Catalog、ジョブ管理、ノートブック協働）を商用**とする\
> ビジネス モデルを採っている。

#### [Azure HDInsight](MS_AzureHDInsight) との違い

- [Apache Spark](MS_DotNetForApacheSpark) に特化している。
- Hadoop テクノロジ スタックをドロップ\
  HDFS ではない、[データ ソース](#データレイク)を使用できる。

### 上モノ

#### 多様なユースケース

さまざまなデータソースから集約された、\
高品質なデータセットにアクセス可能であるため、\
１つのプラットフォーム上で多様なユースケースを実現可能。

- Redash\
  BI レポート&ダッシュボード

#### Workspace

機械学習のツールの課題（[機械学習（machine learning）](DNET_MachineLearning) の該当節を参照）に対するソリューション

- データ・サイエンスチームの生産性を向上
- 1 つのプラットフォームにて多種多様な\
  ツール・言語・フレームワークを利用可能
- コラボレーション可能な[ノートブック](MS_AzureDatabricksNotebook)

#### MLflow

機械学習のデプロイの課題（[機械学習（machine learning）](DNET_MachineLearning) の該当節を参照）に対するソリューション

- 標準化された機械学習ライフサイクル

  > モデル学習 → モデル登録 → モデル比較 → 承認ワークフロー → モデルデプロイ

- シームレスにセキュアに機械学習モデルをステージングから本番環境へ連携可能

  - MLflow トラッキング
    - 実験のトラッキングと検索
    - レコードとクエリの実験：コード、データ、コンフィグ、結果

  - MLflow プロジェクト
    - 再現可能なプロジェクト
    - あらゆるプラットフォームで再現可能なように\
      パッケージ化されたデータ・サイエンス・コード

  - MLflow モデル・レジストリ
    - モデル管理とレビュー
    - セントラルのレポジトリーにて\
      モデルを保存、注釈付与、管理

  - MLflow モデル・サービング
    - 柔軟なデプロイ方法
    - 機械学習モデルを様々な環境に簡易にデプロイ可能
    - REST エンドポイント

> **補足（MLflow の位置づけ）**: 機械学習の「実験は動くが本番に載らない」\
> という問題（MLOps の課題）に対し、
>
> - **何をどう学習したか**を記録し（トラッキング）、
> - **同じ結果を再現でき**（プロジェクト）、
> - **どのモデルが本番かを管理し**（レジストリ）、
> - **API として配信する**（サービング）、
>
> という 4 点を標準化したもの。\
> MLflow 自体は OSS で、Databricks 以外でも使える\
> （[Azure Machine Learning](MS_AzureMachineLearning) も MLflow 互換）。

### [チュートリアル](MS_AzureDatabricksTutorial)

## 参考

### gihyo.jp … 技術評論社

- 2019年10月17日　"データレイク"のスタンダードをめざす ―\
  Databricks，「Delta Lake」を Linux Foundation に寄贈：Linux Daily Topics\
  https://gihyo.jp/admin/clip/01/linux_dt/201910/17

### クリエーションライン株式会社

- Azure Databricks の紹介\
  https://www.creationline.com/blog/20865

### ナレコム Azure レシピ

https://azure-recipe.kc-cloud.jp/category/databricks/

- [Azure Databricks を使ってみた](https://azure-recipe.kc-cloud.jp/2018/08/azure-databricks/)

- [Databricks Introduction について簡単にまとめてみた](https://azure-recipe.kc-cloud.jp/2020/05/databricks-introduction-%e3%81%ab%e3%81%a4%e3%81%84%e3%81%a6%e7%b0%a1%e5%8d%98%e3%81%ab%e3%81%be%e3%81%a8%e3%82%81%e3%81%a6%e3%81%bf%e3%81%9f/)

- Azure Databricks:
  - [1. リソースの作成](https://azure-recipe.kc-cloud.jp/2019/07/azure-databricks-1-%e3%83%aa%e3%82%bd%e3%83%bc%e3%82%b9%e3%81%ae%e4%bd%9c%e6%88%90/)
  - [2. Databricks の基本事項](https://azure-recipe.kc-cloud.jp/2019/07/azure-databricks-2-databricks%e3%81%ae%e5%9f%ba%e6%9c%ac%e4%ba%8b%e9%a0%85/)

- Databricks 事例紹介
  - [〜金融編〜](https://azure-recipe.kc-cloud.jp/2020/09/databricks-%E4%BA%8B%E4%BE%8B%E7%B4%B9%E4%BB%8B%E3%80%80%E9%87%91%E8%9E%8D%E7%B7%A8/)
  - [〜医療編〜](https://azure-recipe.kc-cloud.jp/2020/09/databricks%e4%ba%8b%e4%be%8b%e7%b4%b9%e4%bb%8b%e3%80%80%ef%bd%9e%e5%8c%bb%e7%99%82%e7%b7%a8%ef%bd%9e/)
  - [〜教育編〜](https://azure-recipe.kc-cloud.jp/2020/09/databrciks-%e4%ba%8b%e4%be%8b%e7%b4%b9%e4%bb%8b%e3%80%80%e6%95%99%e8%82%b2%e7%b7%a8/)
  - [〜コンシューマー編〜](https://azure-recipe.kc-cloud.jp/2020/09/databricks%e4%ba%8b%e4%be%8b%e7%b4%b9%e4%bb%8b-%e3%82%b3%e3%83%b3%e3%82%b7%e3%83%a5%e3%83%bc%e3%83%9e%e3%83%bc%e7%b7%a8/)
  - [〜メディア編〜](https://azure-recipe.kc-cloud.jp/2020/09/databricks%E4%BA%8B%E4%BE%8B%E7%B4%B9%E4%BB%8B%E3%80%80%EF%BD%9E%E3%83%A1%E3%83%87%E3%82%A3%E3%82%A2%E7%B7%A8%EF%BD%9E/)

- 【はじめての Databricks】金融取引データから異常検知
  - [#1 導入/環境構築](https://azure-recipe.kc-cloud.jp/2020/09/%e3%80%90%e3%81%af%e3%81%98%e3%82%81%e3%81%a6%e3%81%ae-databricks%e3%80%91%e9%87%91%e8%9e%8d%e5%8f%96%e5%bc%95%e3%83%87%e3%83%bc%e3%82%bf%e3%81%8b%e3%82%89%e7%95%b0%e5%b8%b8%e6%a4%9c%e7%9f%a5-1/)
  - [#2 データ可視化](https://azure-recipe.kc-cloud.jp/2020/09/%e3%80%90%e3%81%af%e3%81%98%e3%82%81%e3%81%a6%e3%81%ae-databricks%e3%80%91%e9%87%91%e8%9e%8d%e5%8f%96%e5%bc%95%e3%83%87%e3%83%bc%e3%82%bf%e3%81%8b%e3%82%89%e7%95%b0%e5%b8%b8%e6%a4%9c%e7%9f%a5-2/)
  - [#3 Anomaly Detector](https://azure-recipe.kc-cloud.jp/2020/09/%e3%80%90%e3%81%af%e3%81%98%e3%82%81%e3%81%a6%e3%81%ae-databricks%e3%80%91%e9%87%91%e8%9e%8d%e5%8f%96%e5%bc%95%e3%83%87%e3%83%bc%e3%82%bf%e3%81%8b%e3%82%89%e7%95%b0%e5%b8%b8%e6%a4%9c%e7%9f%a5-3-anoma/)
  - [#4 初期モデル構築](https://azure-recipe.kc-cloud.jp/2020/09/%e3%80%90%e3%81%af%e3%81%98%e3%82%81%e3%81%a6%e3%81%ae-databricks%e3%80%91%e9%87%91%e8%9e%8d%e5%8f%96%e5%bc%95%e3%83%87%e3%83%bc%e3%82%bf%e3%81%8b%e3%82%89%e7%95%b0%e5%b8%b8%e6%a4%9c%e7%9f%a5-4/)
  - [#5 リモデル/モデル比較](https://azure-recipe.kc-cloud.jp/2020/09/%e3%80%90%e3%81%af%e3%81%98%e3%82%81%e3%81%a6%e3%81%ae-databricks%e3%80%91%e9%87%91%e8%9e%8d%e5%8f%96%e5%bc%95%e3%83%87%e3%83%bc%e3%82%bf%e3%81%8b%e3%82%89%e7%95%b0%e5%b8%b8%e6%a4%9c%e7%9f%a5-5/)

- Databricks でワインの品質を予測するモデルを構築
  - [１](https://azure-recipe.kc-cloud.jp/2020/09/databricks-%e3%81%a7%e3%83%af%e3%82%a4%e3%83%b3%e3%81%ae%e5%93%81%e8%b3%aa%e3%82%92%e4%ba%88%e6%b8%ac%e3%81%99%e3%82%8b%e3%83%a2%e3%83%87%e3%83%ab%e3%82%92%e6%a7%8b%e7%af%89-2/)
  - [２](https://azure-recipe.kc-cloud.jp/2020/09/databricks-%e3%81%a7%e3%83%af%e3%82%a4%e3%83%b3%e3%81%ae%e5%93%81%e8%b3%aa%e3%82%92%e4%ba%88%e6%b8%ac%e3%81%99%e3%82%8b%e3%83%a2%e3%83%87%e3%83%ab%e3%82%92%e6%a7%8b%e7%af%89-2/)

- [Excel / Azure Notebook / Databricks で同じことをやってみる](MS_AzureDatabricksNotebook)

### Microsoft Azure

- Azure Databricks\
  https://azure.microsoft.com/ja-jp/products/databricks/

### Microsoft Learn

#### Azure Databricks のドキュメント

https://learn.microsoft.com/ja-jp/azure/databricks/

- 概要\
  https://learn.microsoft.com/ja-jp/azure/databricks/introduction/

- クイックスタート\
  ワークスペースの作成
  - ポータル
  - Azure PowerShell
  - ARM テンプレート
  - 仮想ネットワーク

- チュートリアル
  - Docker コンテナで稼働している SQL Server に対するクエリ
  - Azure Key Vault を使用したストレージへのアクセス
  - Cosmos DB サービス エンドポイントの使用
  - ETL 操作の実行
  - Event Hubs を使用したデータのストリーミング
  - Cognitive Services を使用した感情分析

- リファレンス
  - Databricks CLI\
    https://learn.microsoft.com/ja-jp/azure/databricks/dev-tools/cli/

#### [.NET for Apache Spark ガイド](MS_DotNetForApacheSpark)

...

- 使い方ガイド
  - データーへの接続（[.NET for Apache Sparkチュートリアル](MS_DotNetForApacheSparkTutorial)）
  - リモート ジョブを送信する
    - Databricks にジョブを送信する\
      https://learn.microsoft.com/ja-jp/previous-versions/dotnet/spark/how-to-guides/databricks-deploy-methods

- チュートリアル（[.NET for Apache Sparkチュートリアル](MS_DotNetForApacheSparkTutorial)）
  - .NET for Apache Spark アプリケーションをデプロイする
    - Azure Databricks\
      https://learn.microsoft.com/ja-jp/previous-versions/dotnet/spark/tutorials/databricks-deployment

- Channel 9 > .NET for Apache Spark 101\
  Deploy .NET for Apache Spark App to
  - Azure Databricks [7 of 8]\
    https://learn.microsoft.com/ja-jp/shows/net-for-apache-spark-101/

#### Learn

- Azure Databricks を使用した Data Engineering\
  https://learn.microsoft.com/ja-jp/training/paths/data-engineer-azure-databricks/
  - Azure Databricks の説明
  - Spark アーキテクチャの基礎
  - Azure Databricks でデータの読み取りと書き込みを行う
  - Azure Databricks におけるプラットフォーム\
    アーキテクチャ、セキュリティ、データ保護について説明する
  - Delta Lake の構築とクエリ
  - Azure Data Factory を使用して\
    Azure Databricks の運用ワークロードを作成する
  - Azure DevOps を使用した CI/CD の実装
  - Azure Databricks を Azure Synapse と統合する
  - Azure Databricks のベスト プラクティスについて説明する

  - [DataFrames（Spark SQL）関連](DNET_SparkSQL)

### YouTube

- はじめての Azure Databricks | 日本マイクロソフト\
  https://www.youtube.com/watch?v=ftoMWOzWncw
- はじめての Azure Databricks ストリーム分析\
  https://www.youtube.com/watch?v=N8q8iCJzt34

### slideshare.net

- アプリケーション開発者のための Azure Databricks 入門\
  https://www2.slideshare.net/yokawasa/azure-databricks-111821479
- [Microsoft Tech Summit 2018] Azure Machine Learning サービスと Azure Datab…\
  https://www2.slideshare.net/satonaoki/20181107techsummitazuremldatabricks

### 開発基盤部会 Wiki & Blog（[.NET for Apache Spark](MS_DotNetForApacheSpark)）

---

Tags: 移行, インフラストラクチャ, クラウド, ビッグデータ, BI/AI, Azure
