# Apache NiFi

- 戻る（[分散処理：データ収集・格納系](DNET_DistributedProcessingCollect)、[EAI/ETL](DNET_EAIETL)）
  - [Apache Sqoop](DNET_ApacheSqoop)
  - [Fluentd/Embulk](DNET_FluentdEmbulk)
  - Logstash, Beats（[Elasticsearch](DNET_Elasticsearch)の該当節を参照）
  - [Apache Flume](DNET_ApacheFlume)
  - Apache NiFi
  - [Apache Kafka](DNET_ApacheKafka)

## 概要

- [EAI/ETL](DNET_EAIETL)系のデータフロー・オーケストレーション・ツール。

- システム間のデータフロー自動化を行うために構築された。

- NSA（アメリカ国家安全保障局）で開発されていたものが、\
  2014年にオープンソースソフトウェアとして公開された。

- 2015年7月にApacheのTopレベルプロジェクトになった。

### 特徴

- もともと、Niagrafilesという名前だった。\
  （ナイアガラの滝のようにドーッと降りてくる大量の水を処理するという発想。）

- ツールの仕様としては、ETL（[EAI/ETL](DNET_EAIETL)の該当節を参照）ツールに近い（GUIを使ってデータとプロセスを定義する）。

- しかし、ETLは本来、バッチ指向なので、イベント指向の EAI（[EAI/ETL](DNET_EAIETL)の該当節を参照）に近いと言える。

- ビッグデータの3V（[ビッグデータ](DNET_BigData)の該当節を参照）のコンテキストでは、
  - [Apache Storm](DNET_ApacheStorm)代替のエッジ・コンピューティング・ツール。
  - 「多様性」を重視している（カチッと整形されたデータではなくても様々なデータが処理可能）。

### 関連PJ

#### Registry

フロー定義を「as a code」として管理するサブ・プロジェクト

#### MiNiFi（関連PJ）

小さなフットプリントでデータフローを実行できるサブ・プロジェクト（[MiNiFi](DNET_MiNiFi)）

#### Apache Atlas

大量のデータがどこから来てどこに行くのか、コンプライアンスの観点で追跡するプロジェクト

### 設計コンセプト

#### FBP

- 基本的な設計コンセプトはFlow Based Programming(FBP)と関連が強い。
- Flow Based Programming(FBP)の用語とのマッピングは下表のようになっている。

| # | NiFi 用語 | FBP 用語 | Description |
| --- | --- | --- | --- |
| 1 | FlowFile | Information Packet | システム間を移動する各オブジェクトのことを示している。<br>バイナリ形式でKeyValueの属性文字列を保持している。 |
| 2 | Processor | Black Box Process | Enterprise Integration Patterns(EIP)においてルーティング、変換、システム仲介を行うもの。<br>与えられたFlowFileの属性、およびFlowFileの流れるストリームにアクセスする。<br>0から任意の数のFlowFile群を処理単位として認識し、その単位で処理やコミット、ロールバックを可能とする。 |
| 3 | Connection | Bounded Buffer | Processor間の実接続を示す。<br>キューとして動作し、様々な処理を異なるタイミングで差し込むことが可能。<br>これらのキューは動的な優先度付け機構、バックプレッシャー機構を有する。 |
| 4 | Controller | Scheduler | プロセス、スレッドの配置や接続関係について統括している。<br>Processor間のFlowFileのやり取りを容易にするBrokerとして動作する。 |
| 5 | Process Group | subnet | プロセスとConnectionの一群を指し、外部からメッセージを受け取るInputPortや出力するOutputPortを有する。<br>これらの組み合わせによってProcess Groupは新たなコンポーネントの生成も可能になっている。 |

#### SEDA

- この設計コンセプトはstaged event-driven architecture(SEDA)とも似ている。
- staged event-driven architecture(SEDA)から様々な設計アイディアをえている。

- 参考
  - SEDA: An Architecture for Well-Conditioned, Scalable Internet Services\
    http://www.mdw.la/papers/seda-sosp01.pdf

## 用語

### FlowFile

ユーザデータ

- ユーザが処理および配信のためにもたらすデータ
- [Content](#content)と[Attributes](#attributes)からなる。

#### Content

扱うデータの本体（バイナリ形式）

#### Attributes

- ユーザーデータに関連付けられたKeyValueのメタ情報。
- 以下の、3つの主要な利点がある。

  1. [Processor](#processor)毎に独自のAttributesを持つ。\
     例えば、PutFile Processorであれば、ディレクトリとファイル名の属性を持つ。
  1. 起源・出所など、データに関する非常に貴重なcontextを提供する。
  1. 属性に基づいてフロー内でFlowFileのルーティングを決定できる。

- 共通の属性

| # | 属性名 | 説明 | 変更可否 |
| --- | --- | --- | --- |
| 1 | filename | ファイル名 | |
| 2 | path | ディレクトリ名 | |
| 3 | fileSize | ファイルのバイト数 | 不可 |
| 4 | uuid | 他のFlowFilesとFlowFileを区別する汎用一意識別子 | 不可 |
| 5 | entryDate | FlowFileが作成された日時（UTC） | 不可 |
| 6 | lineageStartDate | 先祖の連鎖の最古の日時（UTC） | 不可 |

- 属性の設定
  - 属性を抽出する[Processor](#processor)がある。
    - 特定のデータフォーマットを理解し、
    - FlowFileのコンテンツから適切な情報を抽出し、
    - その情報を保持する属性を作成し、
    - データのルーティングや処理方法の決定を行う。

  - ユーザー定義属性をする[Processor](#processor)がある。
    - フロー内の特定の場所にある各FlowFileに\
      独自のユーザー定義属性を追加することも一般的。
    - これには、UpdateAttribute Processorを使用する。

- 属性の利用

  - 属性を使用した分岐
    - NiFiの最も強力な機能の1つに、属性に基づいてFlowFilesを分岐させる機能がある。
    - これには、RouteOnAttribute Processorに、Expression Languageの式を設定する。
    - Processorは構成によって、一致と不一致の[Relationship](#relationship)を公開する。

  - Expression Language/プロパティ値での利用

    - 属性値の参照：`${` tag and the closing `}`（`${uuid}` など）\
      次のケースでは、属性名を引用符で囲む必要がある。\
      ・必要属性名が文字以外の文字で始まる場合\
      ・または数字、文字、ピリオド、アンダースコア以外の文字が含まれている場合

    - 属性に対して多くの機能と比較を実行\
      ・ファイル名に大小を区別しない「r」が含まれる。：

      ```
      ${filename:toLower():contains('r')}
      ```

      ・属性１と２が一致している。：

      ```
      ${attr1:equals(${attr2})}
      ```

  - 参考
    - Apache NiFi Expression Language Guide\
      https://nifi.apache.org/docs/nifi-docs/html/expression-language-guide.html

### Processor

- データフローを記述したグラフ（DAG）におけるノード（節点・頂点）に相当する。

- 「[FlowFile](#flowfile)にどんな処理を施すか」を表す、最も重要なビルディング・ブロック。

  - FlowFilesの作成、送信、受信、変換、ルーティング、分割、マージ、および処理を担当する。

  - 組込Processorに加え、カスタムProcessorを開発して組込むことも可能。

#### 詳細

[Apache NiFi - Processor](DNET_ApacheNiFiProcessor)

### Connection

データフローを記述したグラフ（DAG）におけるエッジ（枝・辺）の属性に相当する。

#### Relationship

- 「[Processor](#processor)が行った処理に応じて，どの[Processor](#processor)にどの[FlowFile](#flowfile)を届けるか」を表す。

- 各[Processor](#processor)ごとにあらかじめ定義されている。
  - original
  - failure
  - , etc.

- RouteOnAttribute Processorに、Expression Languageの式を設定すると公開される。
  - 一致
  - 不一致

#### Selected Prioritizers

キューから取り出す優先順位は、大方、

- FirstInFirstOutPrioritizer
- OldestFlowFileFirstPrioritizer

などを設定しておけば良いのでは。

## アーキテクチャ

ホストOS上のJVM内で実行される。

### 図

https://nifi.apache.org/docs/nifi-docs/html/images/zero-master-node.png

引用：nifi.apache.org/docs/nifi-docs/html/images/zero-master-node.png

### 主要コンポーネント

以下は、JVM上の主なコンポーネント。

#### Web Server

HTTPベースのコマンドと制御APIをホストする。

#### Extensions

- 様々なタイプの拡張がある。
- JVM内で動作して実行される。

#### Flow Controller

操作の頭脳

- [Extensions](#extensions)の
  - スレッド実行
  - リソース受け取りのスケジューリング
  - [Processor](#processor)間でのコンテキストの共有
    - HTTPContext
    - データストアとの接続

#### FlowFile Repository

- 現在アクティブな[FlowFile](#flowfile)の状態を追跡する場所。
- リポジトリの実装はプラガブル。
  - デフォルトの場所は、...\nifi-n.n.n\flowfile_repository

#### Content Repository

- [FlowFile](#flowfile)の実際のコンテンツバイトが存在する場所。
- リポジトリの実装はプラガブル。
  - ファイルシステムにデータのブロックを格納する。
  - 複数のファイルシステム格納場所を指定できる。
  - デフォルトの場所は、...\nifi-n.n.n\content_repository

#### Provenance Repository

- すべてのProvenance イベント・データが格納される場所。
- リポジトリの構成はプラガブル。
  - デフォルトの構成では、1つ以上の物理ディスク・ボリュームを使用
  - 各ロケーション内でイベントデータが索引付けされ、検索可能。

### クラスタリング

- 1.0以降、[Apache ZooKeeper](#zookeeper)のクラスタ内で動作できる。
- 各ノードは、データに対して同じタスクを実行する。
- しかし、それぞれ異なるデータセットで動作する。

#### ZooKeeper

[Apache ZooKeeper](DNET_ApacheZooKeeper)

#### コーディネータ

- フェイルオーバーは[ZooKeeper](#zookeeper)によって自動的に処理される。
- すべてのノードは、ハートビートとステータス情報をコーディネータに報告。
- コーディネータはノードの切断と接続を行う。

#### プライマリノード

- DataFlowマネージャとして、UIを介してクラスタとやりとりできる。
- 変更は、クラスタ内のすべてのノードに複製され、複数のエントリポイントが可能になる。

## その他

### カスタム・プロパティ

- 属性の使用に加えて、\
  nifi.propertiesファイルのnifi.variable.registry.propertiesフィールドで\
  Expression Languageで使用するカスタムプロパティを定義することもできる。
  - 接続プロパティ
  - サーバープロパティ
  - およびサービスプロパティ

- データフローの処理と構成の柔軟性が向上する。

### Template

- [Processor](#processor)の組み合わせをフローのビルディング・ブロックとして再利用できる。
- 作成には、複数のコンポーネントを選択し、Operatorから[Create Template]ボタンを選択。

### 監視

- Status Bar
- Component Statistics
- Bulletins

### データの起源・出所

- イベントの詳細
- リネージュ・グラフ

## ユースケース

[公式文書](http://nifi.apache.org/docs.html)に、

> SOA、APIベースのシステム結合、IoT、BigData、あとはMicroServices\
> (These include things like; Service Oriented Architecture [soa],\
> the rise of the API [api][api2], Internet of Things [iot], and Big Data [bigdata].)

と書かれている。

### EAI/ETL

ツールの仕様としては、どちらにも適合する可能性がある（[EAI/ETL](DNET_EAIETL)）。

#### ETL

バッチ指向なので適合しない可能性がある（性能検証などが必要）。

#### EAI

イベント指向なのでこちらのほうが適合し易い。

### WebAPI

#### 簡易WebAPI開発

Remote Process GroupでHTTPなどのEndpointを定義してS2Sが可能。

#### 複雑な業務プロセスを開発

- ExecuteScript（[Apache NiFi - ExecuteScript Processor](DNET_ApacheNiFiExecuteScript)）の利用
- BRMSと組合せ

### ビッグデータ

#### Apache Storm代替

CEPも実は単純な事（SEP）しかしていないことが多い（[分散処理](DNET_DistributedProcessing)の該当節を参照）。

### IoT

#### エッジ

- データマネージメント
- データのエンリッチメント

#### デバイス（MiNiFi）

以下での利用が想定されている。

- IoTデバイス
- エッジ・コンピューティング

### その他（ユースケース）

- System Workflow代替
- [API Gateway](DNET_APIGateway)の変換部分の代替

## step by step的な

- ファースト・ステップ（[Apache NiFiファースト・ステップ](DNET_ApacheNiFiFirstStep)）
- セカンド・ステップ（[Apache NiFiセカンド・ステップ](DNET_ApacheNiFiSecondStep)）

## 参考

- NiFi.rocks\
  http://www.nifi.rocks
- Fun with Apache NiFi\
  http://funnifi.blogspot.com

- Apache NiFiのコミッターに聞く\
  「OSSコミッター」になる秘訣 | Think IT（シンクイット）\
  https://thinkit.co.jp/article/12605

- HortonworksのCTOが語る「Apache NiFi」\
  IoT分野で重視される理由 - ZDNet Japan\
  https://japan.zdnet.com/article/35070853/

### nifi.apache.org

- Apache NiFi\
  https://nifi.apache.org

- Apache NiFi Documentation\
  https://nifi.apache.org/docs.html

  - Processors（[Apache NiFi - Processor](DNET_ApacheNiFiProcessor)の該当節を参照）
  - Controller Services
  - Reporting Tasks

  - General
    - Overview / Getting Started / User Guide\n      （URL は「[step by step的な（参考リンク）](#step-by-step的な参考リンク)」を参照）
    - Expression Language Guide
    - RecordPath Guide
    - Admin Guide

  - Developer

    - Rest Api\
      https://nifi.apache.org/docs/nifi-docs/rest-api/index.html

      > NiFiインスタンスをリアルタイムでコマンドおよび制御するためのプログラムによるアクセスを提供する。

    - Developer Guide\
      https://nifi.apache.org/developer-guide.html

      > Apache NiFi拡張の開発方法を理解し、コンポーネント開発の思考プロセスを説明するのに必要な情報を読者に提供する。

    - Apache NiFi In Depth\
      https://nifi.apache.org/docs/nifi-docs/html/nifi-in-depth.html

      > 高度なレベルのドキュメント。NiFiの実装と設計に関する決定を詳細に検討することを目的とする。

### SlideShare

- Apache NiFi の紹介 #streamctjp\
  https://www.slideshare.net/techblogyahoo/apache-nifi-streamctjp
- Apache NiFiと他プロダクトのつなぎ方\
  https://www.slideshare.net/SotaroKimura/apache-nifi
- Kafkaを活用するためのストリーム処理の基本\
  https://www.slideshare.net/SotaroKimura/kafka-62558083

#### KojiKawamura

https://www.slideshare.net/KojiKawamura/presentations

- そのデータフロー NiFiで楽にしてあげましょう\
  https://www.slideshare.net/KojiKawamura/nifi
- Apache NiFi 1.0 in Nutshell\
  https://www.slideshare.net/KojiKawamura/apache-nifi-10-in-nutshell

- Kafka含むデータ処理フローを NiFiで構築するさまを実演する5分間\
  https://www.slideshare.net/KojiKawamura/kafka-nifi5
- Apache NiFiで、楽して、つながる、広がる IoTプロジェクト\
  https://www.slideshare.net/KojiKawamura/apache-nifi-iot
- What will be new in Apache NiFi 1.2.0\
  https://www.slideshare.net/KojiKawamura/whats-newnifi120
- Apache NiFi 流れるデータにもスキーマを\
  https://www.slideshare.net/KojiKawamura/apache-nifi-78564874

### Qiita

#### kimutansk

https://qiita.com/kimutansk

- Apache NiFiのそもそものコンセプトは？\
  https://qiita.com/kimutansk/items/59c9dacf01bd342295c3

- ストリーム処理とは何か？＋2016年の出来事\
  https://qiita.com/kimutansk/items/60e48ec15e954fa95e1c

### GitHub.com

#### Apache

- apache/nifi\
  https://github.com/apache/nifi

#### Hortonworks

- hortonworks-gallery > nifi-templates\
  https://github.com/hortonworks-gallery/nifi-templates/tree/master/templates

### step by step的な（参考リンク）

#### nifi.apache.org（step by step）

- Apache NiFi Overview\
  https://nifi.apache.org/docs/nifi-docs/html/overview.html

- Getting Started with Apache NiFi\
  https://nifi.apache.org/docs/nifi-docs/html/getting-started.html

- Apache NiFi User Guide\
  https://nifi.apache.org/docs/nifi-docs/html/user-guide.html

#### hortonworks.com

- Hortonworks DataFlow\
  https://docs.hortonworks.com/HDPDocuments/HDF3/HDF-3.1.1/bk_getting-started-with-apache-nifi/content/index.html

#### ijokarumawak/hdf-tutorials-ja

- [Learning the Ropes of Apache NiFi](https://github.com/ijokarumawak/hdf-tutorials-ja/wiki/Learning-the-Ropes-of-Apache-NiFi)

  - [チュートリアル 0](https://github.com/ijokarumawak/hdf-tutorials-ja/wiki/Ropes-of-Apache-NiFi%3A-Tutorial-0)

  - [チュートリアル 1](https://github.com/ijokarumawak/hdf-tutorials-ja/wiki/Ropes-of-Apache-NiFi%3A-Tutorial-1)

  - [チュートリアル 2](https://github.com/ijokarumawak/hdf-tutorials-ja/wiki/Ropes-of-Apache-NiFi%3A-Tutorial-2)

  - [チュートリアル 3](https://github.com/ijokarumawak/hdf-tutorials-ja/wiki/Ropes-of-Apache-NiFi%3A-Tutorial-3)

- HDFハンズオン

  - [HDFハンズオン 0: NiFi, Kafka, Stormを組み合わせて利用する](https://github.com/ijokarumawak/hdf-tutorials-ja/wiki/HDF%E3%83%8F%E3%83%B3%E3%82%BA%E3%82%AA%E3%83%B3-0:-NiFi,-Kafka,-Storm%E3%82%92%E7%B5%84%E3%81%BF%E5%90%88%E3%82%8F%E3%81%9B%E3%81%A6%E5%88%A9%E7%94%A8%E3%81%99%E3%82%8B)

  - [HDFハンズオン 1: データの取込](https://github.com/ijokarumawak/hdf-tutorials-ja/wiki/HDF%E3%83%8F%E3%83%B3%E3%82%BA%E3%82%AA%E3%83%B3-2:-%E3%83%87%E3%83%BC%E3%82%BF%E3%81%AE%E5%A4%89%E6%8F%9B)

  - [HDFハンズオン 2: データの変換](https://github.com/ijokarumawak/hdf-tutorials-ja/wiki/HDF%E3%83%8F%E3%83%B3%E3%82%BA%E3%82%AA%E3%83%B3-3:-Kafka%E3%81%B8%E3%83%A1%E3%83%83%E3%82%BB%E3%83%BC%E3%82%B8%E7%99%BB%E9%8C%B2)

  - [HDFハンズオン 3: Kafkaへメッセージ登録](https://github.com/ijokarumawak/hdf-tutorials-ja/wiki/HDF%E3%83%8F%E3%83%B3%E3%82%BA%E3%82%AA%E3%83%B3-4:-Storm%E3%81%A7%E3%83%AA%E3%82%A2%E3%83%AB%E3%82%BF%E3%82%A4%E3%83%A0%E5%88%86%E6%9E%90)

  - [HDFハンズオン 4: Stormでリアルタイム分析](https://github.com/ijokarumawak/hdf-tutorials-ja/wiki/HDF%E3%83%8F%E3%83%B3%E3%82%BA%E3%82%AA%E3%83%B3-5:-%E5%88%86%E6%9E%90%E7%B5%90%E6%9E%9C%E3%82%92%E4%BF%9D%E5%AD%98)

  - [HDFハンズオン 5: 分析結果を保存](https://github.com/ijokarumawak/hdf-tutorials-ja/wiki/HDF%E3%83%8F%E3%83%B3%E3%82%BA%E3%82%AA%E3%83%B3-5:-%E5%88%86%E6%9E%90%E7%B5%90%E6%9E%9C%E3%82%92%E4%BF%9D%E5%AD%98)

  - [HDFハンズオン 6: おまけ Zeppelinで可視化](https://github.com/ijokarumawak/hdf-tutorials-ja/wiki/HDF%E3%83%8F%E3%83%B3%E3%82%BA%E3%82%AA%E3%83%B3-6:-%E3%81%8A%E3%81%BE%E3%81%91-Zeppelin%E3%81%A7%E5%8F%AF%E8%A6%96%E5%8C%96)

#### Qiita（step by step）

- kimutansk\
  https://qiita.com/kimutansk
  - データフローオーケストレーションツールApache NiFiとは？\
    https://qiita.com/kimutansk/items/a083fc963fbe31068cf8
  - Apache NiFiで基本のデータフローを作成するには？\
    https://qiita.com/kimutansk/items/b235fe6cdd0c04ab7e10

- lethe2211\
  https://qiita.com/lethe2211
  - Apache NiFiについて調べてみた\
    https://qiita.com/lethe2211/items/a180373c5c25839bb470
  - Apache NiFiのCustom Processorを作ってみた\
    https://qiita.com/lethe2211/items/ed2c97070b229fdca447

- Apache NiFiでSQLを投げてみる\
  https://qiita.com/grachro/items/2933606bf5c276a87572

### MiNiFi

[MiNiFi](DNET_MiNiFi)

### OSSコンソーシアム

#### 開発基盤部会 Blog

- Apache NiFiのファースト・ステップをしてみました。\
  `https://www.osscons.jp/joq3c6bgf-537/`
- Apache NiFiのセカンド・ステップをしてみました。\
  `https://www.osscons.jp/jodqs94fu-537/`

> **移行メモ**
>
> - FBP 用語対応表の 2 行目「Processor」の FBP 用語が
>   1 行目（FlowFile）と同じ「Information Packet」になっていたが、
>   FBP では処理ノードにあたるため「Black Box Process」に修正した。
> - 「Attirbutes」は「Attributes」の誤記のため修正した。
> - 「複数のファイルシステム格納場所を指定するできる。」→「指定できる。」、
>   「CEPも実は単純な事（SEP）しかシていない」→「しかしていない」、
>   「Logsatsh, Beats」→「Logstash, Beats」に修正した。
> - 冒頭の「戻る」で括弧が閉じていなかったため補完した。
> - 「監視」「データの起源・出所」配下は本文の無い見出しだったため箇条書きにまとめた。
> - 同名の見出し（「その他」「step by step的な」「Qiita」「nifi.apache.org」「MiNiFi」）が
>   複数あり、GitHub Wiki ではアンカが衝突するため、括弧で文脈を補って一意にした。
> - 「API Gateway」は本 Wiki（dotnetdevelopmentinfrastructure）側にも同名ページが
>   存在するため、そちらの [API Gateway](DNET_APIGateway) を指すようにした
>   （マイクロソフト系技術情報 Wiki の [API Gateway](MS_APIGateway) とは別ページ）。

---

Tags: 移行, Apache NiFi, データフロー, EAI, ETL, FlowFile, Processor, FBP, IoT, MiNiFi
