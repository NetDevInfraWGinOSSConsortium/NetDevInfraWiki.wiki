# Azureのメッセージング・サービス

- 戻る（[Azure](MS_Azure)）
  - Azureのメッセージング・サービス
  - [Azure Event Hubs](MS_AzureEventHubs) / [Azure IoT Hub](MS_AzureIoTHub)

## 概要

[Azure](MS_Azure)のメッセージング・サービス。

## 詳細

### イベント系

| サービス | 位置づけ |
| --- | --- |
| **[Azure Event Hubs](MS_AzureEventHubs)** | ビッグデータ（データ・パイプライン）寄り |
| Azure HDInsight 上の Kafka | 同上。HDInsight が discon 入っているのでコチラは追わない |
| **[Azure IoT Hub](MS_AzureIoTHub)** | IoT（Device / Edge）同士をクラウド経由で接続する Hub |
| **Azure Event Grid**（`MS_AzureEventGrid.md`） | イベント駆動のリアクティブ・プログラミングを可能にするメッセージのイベントハンドラ |

### メッセージ系

| サービス | 位置づけ |
| --- | --- |
| Queue Storage（[Azureのストレージ](MS_AzureStorage)） | メッセージング・サービスとして利用することも可能 |
| Azure Functions（`MS_AzureFunctions.md`） | 同上 |
| **Azure Service Bus**（`MS_AzureServiceBus.md`） | 従来のエンタープライズ・アプリケーションを対象とした、**ブローカー・メッセージング システム** |

> **補足（「イベント」と「メッセージ」の違い）**: この 2 分類は\
> Azure の公式ドキュメントでも使われる重要な軸である。
>
> | | **イベント** | **メッセージ** |
> | --- | --- | --- |
> | 意味 | 「**何かが起きた**」という**通知** | 「**これを処理してほしい**」という**依頼** |
> | 発行者の関心 | 受信者が何をするかに**関心が無い** | **処理されることを期待する** |
> | データ | 軽い（「どこで何が起きたか」） | **重い**（処理に必要な情報を含む） |
> | 例 | 「Blob が作成された」 | 「この注文を処理せよ」 |
> | 代表 | Event Grid / Event Hubs | **Service Bus** / Queue Storage |
>
> 「配送依頼を落としてはいけない」のがメッセージ、\
> 「気づいた人が反応すればよい」のがイベント、と捉えると選びやすい。

## 比較

### IoT Hub vs Event Hubs

IoT（Device / Edge）から接続される。

| | **[Azure IoT Hub](MS_AzureIoTHub)** | **[Azure Event Hubs](MS_AzureEventHubs)** |
| --- | --- | --- |
| 位置づけ | IoT 間の Hub。**バックエンドとも接続** | ビッグデータのゲートウェイ |
| 送信側 | IoT デバイス | 何でも |
| **受信側** | **IoT デバイスも可**（双方向） | **サーバを想定**（一方向） |
| 接続数 | 多くの送信・受信クライアント | 多くの送信クライアント。**受信は少数** |
| IP アドレス制限 | 可 | **不可** |
| メッセージ削除 | 可 | **不可**（オフセットによる管理のみ） |

### Event Grid vs Service Bus

[Azure IoT Hub](MS_AzureIoTHub)のバックエンド的な。

| | **Azure Event Grid** | **Azure Service Bus** |
| --- | --- | --- |
| 特徴 | IoT Hub のルーティングより強力 | **冪等性や重複排除**を追加する |

> **補足（4 サービスの選び分け）**: 混乱しやすいので、\
> **1 つの判断軸**にまとめておく。
>
> | 問い | Yes なら |
> | --- | --- |
> | デバイスを**双方向に制御**したい？ | **[IoT Hub](MS_AzureIoTHub)** |
> | 毎秒数万〜のイベントを**取り込んで分析**したい？ | **[Event Hubs](MS_AzureEventHubs)** |
> | 「起きたこと」を**複数の受信者に配りたい**？ | **Event Grid** |
> | **確実に 1 回処理**したい（順序・重複排除・トランザクション）？ | **Service Bus** |
> | とにかく簡単なキューが欲しい？ | **Queue Storage** |
>
> 最後の 2 つの違いも整理しておく。
>
> | | Queue Storage | **Service Bus Queue** |
> | --- | --- | --- |
> | 最大サイズ | 64KB | **256KB〜1MB** |
> | 順序保証 | 無し | **FIFO（セッション使用時）** |
> | 重複排除 | 無し | **あり** |
> | トランザクション | 無し | **あり** |
> | トピック（Pub/Sub） | 無し | **あり** |
> | 料金 | **安い** | 高い |
>
> [クラウド設計パターン](MS_CloudDesignPatterns)で述べたとおり、\
> **冪等性はどのみち実装側で必要**になる点は変わらない。

## 参考

- Azureのメッセージングサービス4種 - Qiita\
  https://qiita.com/gtracker64/items/b54c43ce5fe41fd4bd47

### Microsoft Learn

- Azure メッセージング サービスの比較\
  https://learn.microsoft.com/azure/event-grid/compare-messaging-services

- リアルタイム メッセージ取り込みテクノロジの選択\
  https://learn.microsoft.com/azure/architecture/data-guide/technology-choices/real-time-ingestion

- Azure IoT Hub と Azure Event Hubs の比較\
  https://learn.microsoft.com/azure/iot-hub/iot-hub-compare-event-hubs

---

Tags: 移行, インフラストラクチャ, クラウド, 通信技術, IoT, ビッグデータ, Azure
