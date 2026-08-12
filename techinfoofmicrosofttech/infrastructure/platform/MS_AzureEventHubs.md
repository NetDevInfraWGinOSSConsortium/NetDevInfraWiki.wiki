# Azure Event Hubs

- 戻る（[Azureのメッセージング・サービス](MS_AzureMessagingServices)）
  - Azure Event Hubs
  - [Azure IoT Hub](MS_AzureIoTHub)
  - Azure Event Grid（`MS_AzureEventGrid.md`） / Azure Service Bus（`MS_AzureServiceBus.md`）

## 概要

**ビッグ データのパイプライン**（テレメトリおよびイベント ストリーム データの\
キャプチャ、保持、再生）の開発を容易にする。

- 任意のソースから**毎秒数百万のイベント**をストリーミングする。
- [AMQP](MS_IoTCommunicationProtocols) や [HTTP](MS_HTTP) といった\
  プロトコルを使って、大量のメッセージを中継することができるハブ
  - メッセージをイベントと記載している。
  - OSS 製品だと RabbitMQ などが近い。
  - [MQTT](MS_IoTCommunicationProtocols) はサポートしていない模様。
- **Kafka プロトコル**を使用
  - バージョン 1.0 以降をサポート
  - マネージド Kafka エクスペリエンスを実現
  - 既存の Kafka クライアント（およびアプリが）\
    Event Hubs と通信できるように設定できる。

> **補足（Kafka 互換の意味）**: 「Kafka プロトコルを使用できる」ことの\
> 実務上の価値は大きい。
>
> - **既存の Kafka アプリを、接続文字列の変更だけで移行できる**
> - Kafka の運用（ZooKeeper / ブローカー / パーティション再配置）が**不要**
> - Kafka Connect / Spark / Flink などのエコシステムがそのまま使える
>
> つまり「**Kafka の API を持つマネージド サービス**」として使える。\
> ただし Kafka の全機能ではなく、\
> **Kafka Streams や一部の管理 API は非対応**である点に注意が要る。

## 詳細

### 機能

#### プロトコル

[HTTP](MS_HTTP)、AMQP 1.0、または Kafka プロトコルを使用。

#### クライアント

- [REST](MS_REST) API（[WebAPI](MS_WebAPI)）
- 各クライアント ライブラリ
  - [.NET](MS_DotNetLanguages) / Java / JavaScript / Python / Go
  - Kafka クライアント（プロトコル互換）

#### ストア

- リアルタイムのイベント ストリーム エンジンであるため、\
  **永続的なストアの代わりとして使用されるように設計されていない**。
- **Capture** を有効にすると、\
  任意の BLOB ストレージ アカウント または Azure Data Lake アカウントに\
  永続化できる。

> **補足（保持期間に注意）**: Event Hubs は\
> **既定で 1 日（Standard は最大 7 日、Premium/Dedicated は最大 90 日）**しか\
> データを保持しない。
>
> | 用途 | 手段 |
> | --- | --- |
> | 短期のリアルタイム処理 | Event Hubs のまま |
> | **長期保存・再処理** | **Capture** で Blob / Data Lake へ自動保存 |
>
> Capture は**コードを書かずに** Avro 形式で書き出せるため、\
> 「取り込みは Event Hubs、蓄積は Data Lake」という\
> ラムダ アーキテクチャ的な構成を簡単に組める。

### 用語

| 用語 | 内容 |
| --- | --- |
| **イベント・パブリッシャー** | Event Hubs にデータを送信するエンティティ。**パーティション分割モデルを認識せず、パーティション キーのみ指定**するのがベスト プラクティス |
| パブリッシャー・ポリシー | 多数の独立したイベント発行元を支援するランタイム機能 |
| **名前空間** | イベント ストリームのエンドポイント（DNS 統合、アクセス制御） |
| **パーティション** | イベント ストリームを整理する単位。**スケーリングの単位** |
| **コンシューマ・グループ** | パーティションへの**個別のビュー**。オフセットを持つ |
| **イベント・コンシューマー** | Event Hubs からイベント データを読み取るエンティティ |

#### パーティション

- 送られてきたイベントのシーケンスを 1 つまたは複数のパーティションに整理
- パーティションとスループット ユニットの割り当てを使用してスケーリングされる。

#### コンシューマ・グループ

- パーティションにはコンシューマー・グループを**介してのみ**アクセス可能
- コンシューマ・グループは、
  - パーティション毎に**オフセット**を持ち、\
    イベント ストリームの個別のビューとして機能する。
  - **チェックポイント**でオフセットを管理し以下を実現できる。
    - フェールオーバーの回復性
    - **イベント ストリームの再生**
- 仕様と推奨
  - **推奨**: コンシューマー・グループ毎、\
    1 つのパーティションには **1 つのイベント・コンシューマー**が接続。\
    1 つのコンシューマーが複数のパーティションに接続するのは OK。
  - **仕様**: 1 つのパーティションは、最大 **5 つ**のコンシューマーから接続可能。

> **補足（パーティション数は後から変えられない）**: Event Hubs の設計で\
> 最も重要な決定がこれである。
>
> | 事項 | 内容 |
> | --- | --- |
> | **並列度の上限** | **パーティション数 = 同時に読める最大数** |
> | 変更 | **作成後は変更できない**（Standard の場合） |
> | 順序保証 | **同一パーティション内でのみ**保証される |
>
> 少なすぎるとスケールしない、多すぎるとコンシューマー側が複雑になる。\
> **将来の並列度を見越して決める**必要がある。
>
> また、「パーティション キーのみ指定し、パーティション番号を指定しない」\
> というベスト プラクティスは、**キーのハッシュで自動配分させる**ことで\
> 偏りとパーティション数への依存を避けるためである。

## 参考

- Event Hub の作成\
  https://www.cloudou.net/event-hub/eh001/

- Azure Event Hubs をいい感じにわかりやすくしたい - もずぶろぐ\
  https://moz.hatenablog.jp/entry/2018/04/06/012420

### Microsoft Learn

- Azure Event Hubs とは\
  https://learn.microsoft.com/azure/event-hubs/event-hubs-about

- Event Hubs Capture\
  https://learn.microsoft.com/azure/event-hubs/event-hubs-capture-overview

- Apache Kafka 用の Event Hubs\
  https://learn.microsoft.com/azure/event-hubs/azure-event-hubs-kafka-overview

### 開発基盤部会 Wiki

- Apache Kafka（`DNET_ApacheKafka.md`）

---

Tags: 移行, クラウド, IoT, ビッグデータ, Azure
