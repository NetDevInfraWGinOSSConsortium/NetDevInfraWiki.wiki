# データ・パイプライン

- 戻る（[DX設計のポイント](DNET_DXDesignPoints)（[IoT](DNET_IoT)、[ビッグデータ](DNET_BigData)、[BI / AI](DNET_BIAI)））
  - データ・パイプライン
  - [ハブ＆メッセージ・サービス](DNET_HubAndMessageService)
  - IoTシステムの共通的なアーキテクチャ（[Microsoft Azure IoT](MS_AzureIoT)の該当節を参照）

## 概要

データからの知識発見（[ビッグデータ](DNET_BigData)の該当節を参照）を行うための実装。

- データ・パイプライン...まさに配管。
- 良く、DX（[IoT](DNET_IoT)、[ビッグデータ](DNET_BigData)、[AI](DNET_ArtificialIntelligence)）のコンテキストで語られる方

### v1

取り敢えず書いてみた、最初の版。

![イメージ](DNET_DataPipeline_1.png)

### v2

[Databricks](MS_AzureDatabricks)のセミナーに影響を受けた結果を反映。

![イメージ](DNET_DataPipeline_2.png)

DXは＝[IoT](DNET_IoT), [ビッグデータ](DNET_BigData)（[分散処理](DNET_DistributedProcessing)）,\
[AI](DNET_ArtificialIntelligence)じゃねーよ。\
みたいな話があったりしましたが、まぁ、ワリと、\
＝IoT, ビッグデータ（分散処理）, AI になってしまってます♨。

- DXを体系的に説明する説明会向けコンテンツ。 - OSSコンソーシアム\
  `https://www.osscons.jp/joo6fh11o-537/`

まぁ、技術マッピング中に含まれているから良いのでは？と。

### v3

- [Microsoft Azure IoTの参照アーキテクチャ](MS_AzureIoT)を参考にブレークダウン。
- Path（Hot、Warm、Cold）によって、構成が変わってくる。

![イメージ](DNET_DataPipeline_3.png)

#### Path（Hot、Warm、Cold）

- Hot
  - リアルタイム性の高い処理
    - デバイスから直接、MQTTブローカに送信する。
    - MQTTブローカ経由で[ストリーミング型](#ストリーミング型streaming)に繋げる。\
      ・.NET for Apache Spark - MQTT Streaming • 3rd man\
      　https://3rdman.de/2019/08/dotnet-for-apache-spark-mqtt-streaming/ \
      ・Spark Structured Streaming MQTT\
      　https://bahir.apache.org/docs/spark/current/spark-sql-streaming-mqtt/

  - 認証は
    - MQTTブローカ経由で行う。
    - 認証方式は[IoT関連の通信プロトコル](MS_IoTCommunicationProtocols)を参照。

- Warm
  - [Hot](#pathhotwarmcold)と Cold の中間
    - デバイス → エッジ（[IoT Edge Computing](DNET_IoTEdgeComputing)）から\
      [FaaS](DNET_FaaS)/CaaS（[Open PaaS](DNET_OpenPaaS)の該当節を参照）などにデータを送信する。
    - FaaS/CaaS から [NoSQL](DNET_NoSQL)などにデータを蓄積する。
    - データを、適宜、[ストリーミング型](#ストリーミング型streaming)、\
      [バルク型分散処理](#バルク型bulk)が取り出して実行する。

  - 認証は
    - デバイス → エッジ間で認証。
    - エッジ → FaaS/CaaS 間で認証。

- Cold
  - より長い間隔 (毎時または毎日) のバッチ処理
    - デバイス → エッジと、データを集約して、ストレージにアップロード。
    - アップロードしたデータを、適宜、[バルク型分散処理](#バルク型bulk)が取り出して実行する。

  - 認証は
    - デバイス → エッジ間で認証。
    - エッジ → ストレージ間で認証。

#### 認証について。

[IoTデバイスの認証](DNET_IoTDeviceAuthentication)を参照。

#### 監視 → 制御へ。

- 効果の段階（[IoT](DNET_IoT)の該当節を参照）の監視 → 制御の段階の進化を検討する。
- エッジ（や認証基盤）から、デバイスへの通信方法を検討する。

## 詳細

### データ収集（データ転送）

#### バルク型（bulk）

分散（バッチ）処理（[分散処理](DNET_DistributedProcessing)の該当節を参照）

#### ストリーミング型（streaming）

ストリーム処理（[分散処理](DNET_DistributedProcessing)の該当節を参照）

### データレイク → データマート

- 複雑化したETLプロセス（[EAI/ETL](DNET_EAIETL)の該当節を参照）に追加された概念。

- 単なるストレージで、
  - 前述の[データ収集（データ転送）](#データ収集データ転送)の後、
  - 分散（バッチ）処理で、データマートに切り出される。

- データマート、データレイク\
  （いずれも [ビジネス インテリジェンス（BI）](DNET_BusinessIntelligence)の該当節を参照）

### ワークフロー管理ツール

前述の、[データレイク → データマート](#データレイク--データマート)の処理をワークフロー化する。

- データ集約プロセス
  - データ検索
  - データ加工

- 可視化プロセス
  - データ可視化

### エンジニア、アナリスト

- データ エンジニア\
  データの設計や統合、クレンジングの仕組み、カタログの整備。

- データベース エンジニア\
  データ基盤のインフラ・アーキテクチャを設計し、安定して運用する。

- データ アナリスト\
  データから価値ある情報を引き出す。

## 参考

### Qiita

- 分散ストリーム処理エンジンあれこれ\
  https://qiita.com/takanorig/items/aaa4f116d1564ec20dd3

- 急成長する《現場》の、データエンジニアというお仕事。\
  https://qiita.com/e-a-st/items/42c03c61e4003c3b3ee5

### NoSQLプロダクトのタイプ

[NoSQL](DNET_NoSQL)の該当節を参照。

ビッグデータ界隈のシステムにおいて、

- 事例の理解には、先ず、ココの理解が重要になりそう。

- 「"こう言う業務"だから、"こう言うプロダクト"が選定されているのか。」的な。

  - データの利用目的によってデータストアを使い分けることが多い。

  - これは、データベースの種類によって得意不得意があるため。

    - RDB：構造化されたデータをビジネス要件に矛盾なく永続化する

    - [DWH](#dwhとは異なる)：大規模なデータの蓄積・分析、大規模なユースケースには不向き。

    - NoSQL：Volume & Velocity、Varietyに対応しているが、\
      複雑なクエリやソートなどが苦手。

#### DWHとは異なる。

DWH（[ビジネス インテリジェンス（BI）](DNET_BusinessIntelligence)の該当節を参照）は、\
業務データを長期的に蓄積し管理したもの（なので、バッチ的アーキテクチャである）。

#### NoSQLはイベント駆動型である。

NoSQL は、業務データではなく、様々なデータソースから発生するデータを対象にする。

### スタック＆コラボレーション的例

[スタック＆コラボレーション](DNET_StackAndCollaboration)も参照。

#### NiFi, Kafka, Storm

- HDFハンズオン 0: NiFi, Kafka, Stormを組み合わせて利用する\
  （[Apache NiFi](DNET_ApacheNiFi)の該当節を参照）

- Qiita

  - Apache Kafka/Storm連携を試してみる\
    https://qiita.com/ttsubo/items/4521cd31ce061dc6529f

  - Nifi + Kafka + Strom を用いたデータ処理ハンズオン
    - (1) Nifiの基礎部分\
      https://qiita.com/ryojsb/items/f03267f5899277e421f8
    - (2) Kafkaへのメッセージ送信\
      https://qiita.com/ryojsb/items/a7a667240d572640e205

#### Elastic Stack

[Elasticsearch](DNET_Elasticsearch)の該当節を参照。\
Elastic Stack は、１つの完成された事例的。

#### [Databricksのレイクハウス](MS_AzureDatabricks)

[Apache Spark](DNET_ApacheSpark)を使用し、

- [NoSQL](#nosqlはイベント駆動型である)的なイベント駆動処理から

- バッチ処理による[DWH](#dwhとは異なる)作成

までをこなす。

---

Tags: 移行, DX, ビッグデータ, データ・パイプライン, 開発基盤
