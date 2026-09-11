# Apache Kafka

- 戻る（[分散処理：データ収集・格納系](DNET_DistributedProcessingCollect)）
  - [Apache Sqoop](DNET_ApacheSqoop)
  - [Fluentd/Embulk](DNET_FluentdEmbulk)
  - Logstash, Beats（[Elasticsearch](DNET_Elasticsearch)の該当節を参照）
  - [Apache Flume](DNET_ApacheFlume)
  - [Apache NiFi](DNET_ApacheNiFi)
  - Apache Kafka

## 概要

- デファクト・スタンダードの分散メッセージング・システム、
  - 複数台のマシンでクラスタを構成
  - 分散処理により高いスループットを発揮

- 最近は、
  - ストリーム処理の中核と言われるようになって来ているらしい。
  - “ETL is Dead; Long Live Stream”なんて言われてるらしい。

### 用途

#### データハブの構築

多数のサービス間で、従来のMQ的に機能する。

#### ストリーム処理の構築

[分散処理のストリーム処理](DNET_DistributedProcessingStream)

#### ストリーム・データハブの構築

複数のデータ・ソースに様々な処理をする際に、\
一度、データハブにキューイングする的な。

#### ストリーム・データ収集基盤の構築

ストリームだけでなく、バッチにも対応した、\
複数のデータ・ソースからのデータ収集基盤としても利用可能。

### 特徴

#### 高性能

- [スケールアウト](#高可用性)
- 都度フラッシュしない（OS任せ）。

#### 高可用性

スケールアウト＋レプリケーション

- スケールアウト
  - オートスケール
    - 対応していない
    - 送信・受信側の設定変更必要になるため。

- レプリケーション
  - Leader / Follower型レプリケーション
  - レプリケーションは、メッセージ受信後、直ぐに行われる。
  - 都度フラッシュしない問題をレプリケーションで担保。

#### 高信頼性

高信頼性メッセージング（再取得が可能な、確実な送受信）

- データ送信者（Publisher）のメッセージングを受信し、[レプリケーション](#高可用性)まで完了したら、ACKを返す。
- データ受信者（Subscriber）がメッセージを受信したら、メッセージに処理完了を記録する。

#### エコシステム

連携可能なプロダクトが多い。

- Kafka本体に含まれている[Producer](#producer)/[Consumer](#consumer)ライブラリはJava製
- 他にもサードパーティからPythonやC++など様々な言語製のライブラリが提供される。

## 詳細

### アーキテクチャ

#### メッセージングモデル・プロトコル

- Publisher / Subscriberメッセージングモデルを採用
- MQTTなどの標準プロトコルではなく、独自プロトコルを使用

#### 論理 / 物理データ

の構造と管理

- 論理データ

  - 構造
    - 1つのTopicは複数の[Partition](#partition)で構成される。
    - 各[Partition](#partition)は[Broker](#broker)間で複製された複数のReplicaで構成される。
    - 各[Partition](#partition)には1個のLeader Replicaと0個以上のFollower Replicaが存在する。

  - 管理方法
    - メッセージはRecordと言うキーバリュー形式
    - Leader Replicaに書き込まれたRecordはFollower Replicaに複製される。
    - [Partition](#partition)への書き込み / 読み出しはLeader Replicaにのみ行われる。
    - Leader Replicaに障害が発生したら、いずれかのFollower Replicaが昇格する。
    - 同期しているFollower Replicaを、In Sync Replica（ISR）と呼ぶ。
    - ISR数が最小数まで回復すると、書き込みはコミットされ読み出し可能になる。

- 物理データ構造

  - 構造
    - [Broker](#broker)はReplicaごとにデータディレクトリを作成する。
    - RecordをSegmentファイルに保存することで永続化する。
    - Segmentファイルの集合をLogと呼ぶ。

  - 管理方法
    - [Broker](#broker)には、複数のディスクが接続される。
    - データディレクトリは各ディスクにラウンドロビン方式で割り当てられる。
    - Segmentファイルのキャッシュは OS制御（[WindowsユーザがLinuxに乗り換える際に、知っておくとイイ情報集。](DNET_LinuxForWindowsUsers)の該当節を参照）の処理で高速化可能

#### Partition

Partitioning（1つのTopicは複数のPartitionで構成される）の話。

- Partitioner
  - デフォルトのPartitionerのPartitioning方式はハッシュ方式
    - partition key が null の場合は、ラウンドロビン方式になる。
    - partition key に基づいてメッセージをルーティングできる。
  - 別途、独自のPartitionerを実装できる。

- Partition数は、後から増やすことダケはできる。\
  ただし、Partitioner＋partition keyでPartitioningしている場合、\
  後からPartition数を増やすことが難しくなりがち。

#### Broker

クラスタ内のサーバ・ノードのことをBrokerと呼ぶ。

- Broker同士はクラスタコーディネータであるZooKeeperを使用して連携する。
- Brokerの１つがリーダーとなりBrokerクラスタを管理する。

#### Producer

- 書き込み側のアプリケーション（Publisher）は、\
  Producerと呼ばれる書き込み用ライブラリを使用してRecordを書き込む。

- データ送信者（Publisher）は、
  - Recordを送信するためにProducerのSend APIを呼び出す。

  - Producerは、以下を行う。
    - 定期的にいずれかのBrokerからメタデータを取得する。
    - 各Brokerのホスト名、接続先ポート、Leader Replicaの場所など把握する。
    - Produce リクエストでは、通信オーバーヘッド削減のため、ネットワークスレッドが\
      複数Topicの「Record Batch」を1回のリクエストでまとめて送信する。

  - acksの設定によって、異なる返信タイミングで、リクエスト完了通知を受信する。
    - 0：即時
    - 1：Leader Replicaへの書き込み完了時
    - all：最小ISR数まで複製完了時

#### Consumer

- 読み出し側のアプリケーション（Subscriber）は、\
  Consumerと呼ばれる読み出し用ライブラリを使用してRecordを取り出す。

- データ受信者（Subscriber）は、
  - Recordを取得するためにConsumerのPoll APIを呼び出す。

  - Consumerは、以下を行う。
    - 定期的にいずれかのBrokerからメタデータを取得する。
    - 各Brokerのホスト名、接続先ポート、Leader Replicaの場所など把握する。
    - Recordをどこまで読みだしたのかを示すOffsetを管理する。

    - Consumer内部のキューに取得対象のRecordがなかった場合\
      ・BrokerにFetchリクエストを投げてRecordを取得\
      ・Fetchリクエストでは、以下の3つを指定\
      　・取得対象のTopic\
      　・[Partition](#partition)のリスト\
      　・各[Partition](#partition)で取得したいOffset（Record番号）の範囲\
      ・取得したRecord BatchはConsumer内部のキューに格納される。

- Consumer Group\
  1つ以上のConsumerでConsumer Groupを構成することで、\
  1TopicのデータをGroup内のConsumerで分散読み出しできる。

#### 順序保証

[分散処理：ストリーム系](DNET_DistributedProcessingStream)の該当節を参照。

- リクエストの並列送信数（max.in.flight.requests.per.connection）を1に設定
- 特定のキーに対応するRecordを、特定の[Partition](#partition)（のRecord Batch）に集める
  - Consumer Groupの中でもパーティション毎に割り当てが可能

### 機能

#### セキュリティ

- 接続認証、通信データの暗号化
  - SSL/SASL（[メール](MS_Mail)の該当節を参照）
  - クライアント証明書（[証明書](MS_Certificate)の該当節を参照）

- クライアントによる読み取り/書き込み操作の認証

#### リソース割り当て制限（Quotas）

クライアントが使用するBrokerリソースを制御できる。

- ネットワーク帯域幅
- ネットワークI/O
- ディスクI/O
- スレッドのCPU要求レート

#### Logコンパクション

- 各キーの最新Recordのみを保持する。

- 一定期間が過ぎたRecordを削除するのではなく、\
  同じキーの最新のRecord以外を削除する機能。

#### モニタリング

- JMX (Java Management Extensions) により性能情報などのメトリックを公開。
- JMXに対応した監視ソフトウェアを使用することで、これらのメトリックを収集できる。

#### Recordの重複排除

- At-least-once保証
  - 最低一回。重複が有り得る。
  - Kafkaの既定値。

- At-most-once保証
  - 最大一回。ロストが有り得る。
  - 設定＆AP実装（冪等性）により可能。\
    冪等性 → 連番を付与的な。そんなレベル感。

- Exactly-once保証
  - 必ず一回。理想的であるが技術的には難しい。
  - トランザクション、エンドツーエンドで保障。

### ツール

#### Kafka Connect

DBなどの外部システムとKafka間でデータを書き込み/読み出しするコネクタを定義

#### Kafka Streams

- クライアントライブラリとして機能し、
- ウィンドウ処理などの[ストリーム系の分散処理](DNET_DistributedProcessingStream)を実装可能。

#### MirrorMaker

- Kafkaクラスタ間で（Produceによる）ミラーリングしバックアップを行う。
- フォールトトレランス機能としての使用は意図されていない。

### チュートリアル

[Kafkaチュートリアル](DNET_KafkaTutorial)

## 参考

- Apache Kafka\
  https://kafka.apache.org/

- Apache Kafka - Wikipedia\
  https://en.wikipedia.org/wiki/Apache_Kafka

- StormとKafkaによる\
  リアルタイムデータ処理 - Yahoo! JAPAN Tech Blog\
  https://techblog.yahoo.co.jp/programming/storm/

- ITアーキテクトブログ - Medium\
  [Apache Kafkaを使ったアプリ設計で反省している件を正直ベースで話す](https://medium.com/@laqiiz/apache-kafka%E3%82%92%E4%BD%BF%E3%81%A3%E3%81%9F%E3%82%A2%E3%83%97%E3%83%AA%E8%A8%AD%E8%A8%88%E3%81%A7%E5%8F%8D%E7%9C%81%E3%81%97%E3%81%A6%E3%81%84%E3%82%8B%E4%BB%B6%E3%82%92%E6%AD%A3%E7%9B%B4%E3%83%99%E3%83%BC%E3%82%B9%E3%81%A7%E8%A9%B1%E3%81%99-6116544cc6fd)

- ETLは過去のものか - Apache Kafkaがデータ処理の未来なのか？\
  https://www.infoq.com/jp/articles/batch-etl-streams-kafka/

### Qiita

- Kafka\
  https://qiita.com/kenji-kondo/items/0e9beffb91406f4d7122

- sigmalist\
  https://qiita.com/sigmalist

  - Apache Kafkaの
    - 概要とアーキテクチャ\
      https://qiita.com/sigmalist/items/5a26ab519cbdf1e07af3

    - Producer/Broker/Consumerのしくみと設定一覧\
      https://qiita.com/sigmalist/items/3b512e2ab49b07271665

    - 推奨構成と性能の見積もり方法\
      https://qiita.com/sigmalist/items/b3d25e914dc30539ece4

  - Apache Kafkaの性能検証

    - (1): 検証環境とパラメータチューニングの内容\
      https://qiita.com/sigmalist/items/730c7c82e02e5a837b9a

    - (2): Producerのチューニング結果\
      https://qiita.com/sigmalist/items/0cd76d7edb055e89d1e6

    - (3): Brokerのチューニング結果\
      https://qiita.com/sigmalist/items/0795bde01bcbd78b1c47

    - (4): Producerの再チューニングおよびConsumerのチューニング\
      https://qiita.com/sigmalist/items/b0bc222f449a9f3cc273

    - (5): システム全体のレイテンシについて\
      https://qiita.com/sigmalist/items/111e96cdae69bb2d89e6

### ospn.jp

- オープンソースカンファレンス2017 .Enterprise - イベント案内\
  2017-12-08 (金): めざせ！Kafkaマスター　～Apache Kafkaで最高の性能を出すには～\
  https://www.ospn.jp/osc2017.enterprise/modules/eguide/e33.html

  - めざせ！Kafkaマスター ～Apache Kafkaで最高の性能を出すには～\
    https://www.ospn.jp/osc2017.enterprise/pdf/OSC2017.enterprise_Hitachi_Kafka.pdf

- 最近広がりつつあるストリーム処理を知ろう！\
  ～Apache Kafkaを活用したストリーム処理の基本とユースケース～\
  セミナープログラム - オープンソースカンファレンス2020 Online/Fall\
  https://event.ospn.jp/osc2020-online-fall/session/202763

  - OSC2020 OnlineFall 10-24 A-6 - YouTube\
    https://www.youtube.com/watch?v=dQyxa-d8zUI

- ストリーム処理に広く使われるApache Kafkaの超概要\
  ～一問一答形式で簡単にKafkaをご紹介～\
  セミナープログラム - オープンソースカンファレンス2020 Online/Fukuoka\
  https://event.ospn.jp/osc2020-online-fukuoka/session/244772

  - OSC2020 Online/Fukuoka 2020-11-28 B-5 - YouTube\
    https://www.youtube.com/watch?v=38LUK4hl3so

### Partitioning関連

- KafkaのCustom Partitionerを試す - abcdefg.....\
  http://pppurple.hatenablog.com/entry/2018/11/02/234505
- Apache KafkaのConsumerを、特定のパーティションに手動で割り当てる - CLOVER🍀\
  https://kazuhira-r.hatenablog.com/entry/20180413/1523631913

### Azure Event Hubs

[Azure Event Hubs](MS_AzureEventHubs)

> **移行メモ**
>
> - 「Miller Maker」は「MirrorMaker」の誤記のため修正した。
> - 「Logsatsh, Beats」→「Logstash, Beats」、
>   「レプリケーションLeader / Follower型レプリケーション」→
>   「Leader / Follower型レプリケーション」（語の重複）、
>   「これらのメリックを収集」→「メトリックを収集」に修正した。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [メール](MS_Mail) / [証明書](MS_Certificate) /
>   [Azure Event Hubs](MS_AzureEventHubs) に張り替えた。

---

Tags: 移行, Apache Kafka, 分散メッセージング, Publisher, Subscriber, Broker, Partition, Kafka Streams, Kafka Connect, ストリーム処理
