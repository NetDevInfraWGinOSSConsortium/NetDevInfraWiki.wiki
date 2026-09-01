# Azure Event Hubsチュートリアル

- 戻る（[Azure Event Hubs](MS_AzureEventHubs)）
  - Azure Event Hubsチュートリアル
  - [Kafka .NET クライアント](MS_KafkaDotNetClient)
  - [Azure Databricksチュートリアル](MS_AzureDatabricksTutorial)

## 概要

ここでは、C# で、IoT デバイス → Azure Event Hubs → [Azure Databricks](MS_AzureDatabricks)と\
繋いでみる。

## 詳細

### 契約

#### [Azure の契約](MS_AzurePoCContract)

#### Event Hubs の契約

Basic レベル、Standard レベルを選択できるらしい。

> **補足（現在の SKU）**: 現在は **Basic / Standard / Premium / Dedicated** の\
> 4 段階である。後述のとおり **Kafka エンドポイントは Basic では使えない**ため、\
> 本チュートリアルの構成では Standard 以上が必要になる。\
> なお **Basic は 2025 年に新規作成が停止**されており、\
> 新規構築では Standard が実質的な最小構成となる。

### 構築

取り敢えず、[Kafka](MS_AzureEventHubs)エンドポイントを持つ Event Hubs を構築してみる。

#### Kafka エンドポイント

- SKU
  - Basic レベルではサポートされていない。
  - Standard レベルを選択すれば利用可能である模様。

- マッピング

| Event Hubs | Kafka |
| --- | --- |
| 名前空間 | クラスター |
| イベントハブ | トピック |
| Partition | Partition |
| コンシューマーグループ | コンシューマーグループ |
| Offset | Offset |

- 圧縮 / メッセージフォーマットは現在サポートしていない。

- 認証機構として SASL 認証をサポートしている。\
  が、その場合（≒ IoT デバイスから接続する場合）、\
  推奨は、標準の接続文字列（SAS トークン）の利用らしい。

- [コンシューマ・グループ](MS_AzureEventHubs)は別モノ（完全に区別される）。

- 追加の制限事項
  - `group.id` プロパティの最大長は 256 文字
  - `offset.metadata.max.bytes` の最大サイズは 1024 バイト

> **補足（Kafka API の互換範囲）**: Event Hubs の Kafka エンドポイントは\
> **Kafka のプロトコルを喋る Event Hubs**であって、Kafka そのものではない。\
> このため、
>
> - **ログ圧縮（log compaction）**、トランザクション、\
>   `AdminClient` によるトピック作成といった一部の API は使えない。
> - パーティション数は作成後に増やせるが減らせない、\
>   保持期間は SKU の上限に従う、といった Event Hubs 側の制約が効く。
>
> 「Kafka のクライアント ライブラリをそのまま使える」ことが主眼で、\
> Kafka クラスタの完全な代替ではない点に注意する。

#### Event Hubs の作成

- ポータルから

  - リソース グループを作成\
    データ・パイプライン系は「West US 2」辺りが良いかも。

  - Event Hubs 名前空間を作成

  - Event Hubs を作成

> **移行メモ（誤字）**: 元ページの「データ・**パープライン**系」は\
> 「データ・**パイプライン**系」の誤りと解して修正した（2 箇所）。

- IaC 化

  - [Azure CLI](MS_AzureCLI)で

    - リソース・グループがない場合、作成

      ```text
      az group create --name [ResourceGroupName] --location [Location]
      例：az group create --name EventHubsRG --location "Japan East"
      ```

    - Event Hubs 名前空間を作成

      ```text
      az eventhubs namespace create --name [EventHubsNamespace] --resource-group [既存のRG名] -l [Location]
      例：az eventhubs namespace create --name osscjpdevinfra --resource-group EventHubsRG -l "Japan East"
      ```

      ※ 省略してある `--sku` の既定値は Standard になっている。

    - イベント ハブの作成

      ```text
      az eventhubs eventhub create --name [EventHubsName] --resource-group [既存のRG名] --namespace-name [EventHubs名前空間]
      例：az eventhubs eventhub create --name OsscJpDevInfra --resource-group EventHubsRG --namespace-name osscjpdevinfra
      ```

    - IP アドレス制限

      ```text
      az eventhubs namespace network-rule add --resource-group [ResourceGroupName] --namespace-name [EventHubs名前空間] --ip-address xxx.xxx.xxx.xxx/24 --action Allow
      例：az eventhubs namespace network-rule add --resource-group EventHubsRG --namespace-name osscjpdevinfra --ip-address xxx.xxx.xxx.xxx/24 --action Allow
      ```

    - 参考\
      ・https://opentouryo.osscons.jp/index.php?%E9%83%A8%E4%BC%9A%E3%83%A1%E3%83%A2%EF%BC%882021%E5%B9%B4%EF%BC%89 \
      ・https://github.com/OpenTouryoProject/DataPipeline/tree/develop/Gateway/EventHubs/IaC

> **移行メモ（脱字）**: IP アドレス制限のコマンド例が\
> 「`--action`」で終わっており値が欠けていたため、\
> 直前の書式例に合わせて `Allow` を補った。

## 送受信

### 純正 Kafka クライアントで送受信

- 先ずは、正しく構築できたことを確認するために送受信を行う。
- 参考：https://github.com/Azure/azure-event-hubs-for-kafka/tree/master/quickstart/kafka-cli

（純正 Kafka クライアントの導入は\
https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Kafka%E3%83%81%E3%83%A5%E3%83%BC%E3%83%88%E3%83%AA%E3%82%A2%E3%83%AB を参照）

#### 環境構築

- 純正 Kafka クライアント
- 上記「Event Hubs の作成」

#### 接続文字列の取得

- `primaryConnectionString` を取得する。

- 参考：
  - https://github.com/Azure/azure-event-hubs-for-kafka/tree/master/quickstart/kafka-cli
  - https://github.com/OpenTouryoProject/DataPipeline/tree/develop/Gateway/EventHubs/IaC

#### コマンドで送受信

[WSL2](MS_WSL)で実行する。

- 準備
  - 取得

    ```sh
    git clone https://github.com/Azure/azure-event-hubs-for-kafka.git
    cd azure-event-hubs-for-kafka/quickstart/kafka-cli
    ```

  - 編集\
    `password` 部分に `primaryConnectionString` 値を埋める。

    ```sh
    $ dir
    README.md  client_common.properties  jaas.conf
    $ vi jaas.conf
    ```

- 送受信

  ```sh
  kafkaInstallHome=/usr/local/kafka
  export KAFKA_OPTS="-Djava.security.auth.login.config=jaas.conf"
  echo $kafkaInstallHome
  echo $KAFKA_OPTS
  ```

  - 受信

    ```sh
    $kafkaInstallHome/bin/kafka-console-consumer.sh --topic test_topic --bootstrap-server $eventhubsNameSpace.servicebus.windows.net:9093 --consumer.config client_common.properties
    ```

  - 送信

    ```sh
    $kafkaInstallHome/bin/kafka-console-producer.sh --topic test_topic --broker-list $eventhubsNameSpace.servicebus.windows.net:9093 --producer.config client_common.properties
    ```

  > ※ `$eventhubsNameSpace` は、上記「環境構築」で設定した値。

### [Kafka .NET クライアント](MS_KafkaDotNetClient)で送受信

- 先ずは、正しく構築できたことを確認するために送受信を行う。
- 参考：https://github.com/Azure/azure-event-hubs-for-kafka/tree/master/quickstart/dotnet

#### 接続文字列の取得

ポータルの「共有アクセス ポリシー」から取得する。

```text
Endpoint=sb://[EventHubsNamespace].servicebus.windows.net/;SharedAccessKeyName=RootManageSharedAccessKey;SharedAccessKey=xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```

※ 内部的には、[SAS トークン](MS_Token)を使用する。

> **補足（`RootManageSharedAccessKey` は使わない）**: 上記の例で使われている\
> `RootManageSharedAccessKey` は**名前空間全体に対する管理権限**を持つため、\
> デバイスやアプリに配るべきではない。\
> 実運用では、
>
> - イベント ハブ単位で **Send / Listen だけを持つポリシー**を作る、
> - あるいは接続文字列を配らず **Microsoft Entra ID のマネージド ID**で\
>   接続する（`Azure Event Hubs Data Sender` などのロールを割り当てる）
>
> のが現在の推奨である。

#### サンプルをクローンして実行

- 設定値

  - 環境に合わせて設定する。
    - `EH_FQDN`
    - `EH_CONNECTION_STRING`

  - 必要に応じて設定する。
    - `EH_NAME`：`test`（トピック名）
    - `CONSUMER_GROUP`：`$Default`（既定の[コンシューマ・グループ](MS_AzureEventHubs)）

  - `CA_CERT_LOCATION`
    - そのままでも動作する（また、設定しなくても動作する）
    - パラメタとしては、`Confluent.Kafka` の `SslCaLocation`。
    - Azure Event Hubs の Kafka エンドポイントは既定で SSL らしい。
    - 必要であれば、このパラメタで、認証局の証明書をポイントする。

- 実行結果の例

  ```text
  Initializing Producer
  Sending 10 messages to topic: test, broker(s): osscjpdevinfra.servicebus.windows.net:9093
  Message 0 sent (value: 'Sample message #0 sent at 2021-07-23_18:19:22.9101')
  Message 1 sent (value: 'Sample message #1 sent at 2021-07-23_18:19:23.3055')
  Message 2 sent (value: 'Sample message #2 sent at 2021-07-23_18:19:23.3599')
  Message 3 sent (value: 'Sample message #3 sent at 2021-07-23_18:19:23.4080')
  Message 4 sent (value: 'Sample message #4 sent at 2021-07-23_18:19:23.4652')
  Message 5 sent (value: 'Sample message #5 sent at 2021-07-23_18:19:23.5150')
  Message 6 sent (value: 'Sample message #6 sent at 2021-07-23_18:19:23.5784')
  Message 7 sent (value: 'Sample message #7 sent at 2021-07-23_18:19:23.6300')
  Message 8 sent (value: 'Sample message #8 sent at 2021-07-23_18:19:23.6865')
  Message 9 sent (value: 'Sample message #9 sent at 2021-07-23_18:19:23.7695')

  Initializing Consumer
  Consuming messages from topic: test, broker(s): osscjpdevinfra.servicebus.windows.net:9093
  Received: 'Sample message #0 sent at 2021-07-23_18:19:22.9101'
  Received: 'Sample message #1 sent at 2021-07-23_18:19:23.3055'
  Received: 'Sample message #2 sent at 2021-07-23_18:19:23.3599'
  Received: 'Sample message #3 sent at 2021-07-23_18:19:23.4080'
  Received: 'Sample message #4 sent at 2021-07-23_18:19:23.4652'
  Received: 'Sample message #5 sent at 2021-07-23_18:19:23.5150'
  Received: 'Sample message #6 sent at 2021-07-23_18:19:23.5784'
  Received: 'Sample message #7 sent at 2021-07-23_18:19:23.6300'
  Received: 'Sample message #8 sent at 2021-07-23_18:19:23.6865'
  Received: 'Sample message #9 sent at 2021-07-23_18:19:23.7695'
  ```

### Apache Spark 系

#### [.NET for Apache Spark で送受信](MS_DotNetForApacheSparkDataAccess)

#### [Scala で送受信](https://docs.microsoft.com/ja-jp/azure/event-hubs/event-hubs-kafka-spark-tutorial)

#### [PySpark で送受信](MS_AzureDatabricksTutorial)

#### [Azure Databricks](MS_AzureDatabricks)から接続

上記の受信処理を\
[Azure Databricks](MS_AzureDatabricksTutorial)上で実行する。

## 参考

- Azure Event Hubs を Apache Kafka のブローカーとして利用したメッセージの送受信 -\
  Fusic Tech Blog\
  https://tech.fusic.co.jp/posts/2020-12-22-azure-event-hub-as-kafka/

### Qiita

https://qiita.com/tags/eventhubs

- dz_\
  Check! ESP-WROOM-02 から Azure Event Hubs にデータを送り、Power BI で可視化する
  - （1） ～ 構成編\
    https://qiita.com/dz_/items/7093ec21802d1dc03464
  - （2） ～ クラウド準備編\
    https://qiita.com/dz_/items/a6fc28699e3b63c93c61
  - （3） ～ データ送信編\
    https://qiita.com/dz_/items/edf96e7f852b62600848

### GitHub

#### confluent-kafka-dotnet

- https://github.com/confluentinc/confluent-kafka-dotnet
- https://github.com/mhowlett/confluent-kafka-dotnet/

#### Azure Event Hubs for Apache Kafka Ecosystems

https://github.com/Azure/azure-event-hubs-for-kafka

- quickstart/dotnet\
  https://github.com/Azure/azure-event-hubs-for-kafka/tree/master/quickstart/dotnet

- tutorials/spark\
  https://github.com/Azure/azure-event-hubs-for-kafka/tree/master/tutorials/spark

### Microsoft Docs

#### クイック スタート

- XXXX を使用したイベント ハブの作成
  - Azure portal\
    https://docs.microsoft.com/ja-jp/azure/event-hubs/event-hubs-create
  - Azure CLI\
    https://docs.microsoft.com/ja-jp/azure/event-hubs/event-hubs-quickstart-cli

- イベントの送受信

  - 古い
    - .NET Framework：\
      https://docs.microsoft.com/ja-jp/azure/event-hubs/event-hubs-dotnet-framework-getstarted-send
    - .NET Core：\
      https://docs.microsoft.com/ja-jp/azure/event-hubs/event-hubs-dotnet-standard-get-started-send-legacy

  - 新しい\
    .NET Core：\
    https://docs.microsoft.com/ja-jp/azure/event-hubs/event-hubs-dotnet-standard-getstarted-send

- Kafka プロトコルを使用した Azure Event Hubs によるデータ ストリーミング\
  https://docs.microsoft.com/ja-jp/azure/event-hubs/event-hubs-quickstart-kafka-enabled-event-hubs

- Azure portal を使用した Event Hubs 専用クラスターの作成\
  https://docs.microsoft.com/ja-jp/azure/event-hubs/event-hubs-dedicated-cluster-create-portal

#### チュートリアル

- Event Hubs を使用してデータを Azure Databricks にストリーム配信する\
  https://docs.microsoft.com/ja-jp/azure/databricks/scenarios/databricks-stream-from-eventhubs

- Azure Synapse Analytics にイベント データを移行する\
  https://docs.microsoft.com/ja-jp/azure/event-hubs/store-captured-data-data-warehouse

- Stream Analytics を使用して... Apache Kafka イベントを処理する\
  https://docs.microsoft.com/ja-jp/azure/event-hubs/event-hubs-kafka-stream-analytics

#### 操作方法ガイド

- 開発
  - 接続文字列を取得する\
    https://docs.microsoft.com/ja-jp/azure/event-hubs/event-hubs-get-connection-string

- Kafka エンドポイント

  - Apache Kafka アプリからイベント ハブを使用する\
    https://docs.microsoft.com/ja-jp/azure/event-hubs/event-hubs-for-kafka-ecosystem-overview

  - Apache Kafka との統合 > Event Hubs 用 Kafka
    - 開発者ガイド\
      https://docs.microsoft.com/ja-jp/azure/event-hubs/apache-kafka-developer-guide
    - 移行ガイド\
      https://docs.microsoft.com/ja-jp/azure/event-hubs/apache-kafka-migration-guide

  - Apache Kafka 用 Azure Event Hubs に関する問題をトラブルシューティングする\
    https://docs.microsoft.com/ja-jp/azure/event-hubs/apache-kafka-troubleshooting-guide

  - よく寄せられる質問 - Apache Kafka 用 Azure Event Hubs\
    https://docs.microsoft.com/ja-jp/azure/event-hubs/apache-kafka-frequently-asked-questions

### ナレコム Azure レシピ

https://azure-recipe.kc-cloud.jp/category/azure-event-hubs/

#### 概要とパフォーマンス

- Azure Event Hubs の概要とパフォーマンスについて\
  https://azure-recipe.kc-cloud.jp/2016/06/ebent-hubs/

#### 触ってみた

- Azure Event Hubs を触ってみた
  - ① 作成編\
    https://azure-recipe.kc-cloud.jp/2015/09/eventhubs-1/
  - ② メッセージ送信編\
    https://azure-recipe.kc-cloud.jp/2015/09/eventhubs-2/
  - ③ メッセージ送受信編\
    https://azure-recipe.kc-cloud.jp/2015/09/eventhubs-3/
  - ④ REST API 送信編\
    https://azure-recipe.kc-cloud.jp/2015/12/eventhubs-4/

> **移行メモ（重複）**: 「③ メッセージ送受信編」が元ページで\
> 2 回書かれていたため、1 つにまとめた。

### 本 Wiki 内

- [Azure Event Hubs](MS_AzureEventHubs)（[Apache Kafka](MS_AzureEventHubs)）
- [Kafka .NET クライアント](MS_KafkaDotNetClient)
- [Azure Databricks](MS_AzureDatabricks) / [Azure Databricksチュートリアル](MS_AzureDatabricksTutorial)
- [.NET for Apache Spark](MS_DotNetForApacheSpark) / [.NET for Apache Sparkのデータ接続](MS_DotNetForApacheSparkDataAccess)

---

Tags: クラウド, ビッグデータ, Azure
