# Spark Structured Streaming

- 戻る（[Spark Streaming](DNET_SparkStreaming)）

## 概要

構造化ストリーミングとも呼ばれる、集めない[ビッグデータ](DNET_BigData)処理技術

- [Spark SQL](DNET_SparkSQL)エンジン（DataframeとDatasetのAPI）に基づいて構築

- データストリームを連続して追加される無限の入力テーブルとして扱う。

- これによりストリーミングを\
  バッチと同じ方法（[Spark SQLとDataFrame API](DNET_SparkSQL)）で\
  記述できる（ただし、少数のサポートされない操作がある）。

## 詳細

### 特徴

[Spark Streaming](DNET_SparkStreaming)と比較した優位性。

#### よりリアルなストリーミング

- トリガーで受信したデータは、継続的に流れているデータ・ストリームに追加される。

- データ・ストリームを深さが無限のテーブルとして表すため、
  - 不完全な集計結果を長時間維持でき、
  - 遅延したデータを再処理することが可能となり、
  - その都度結果を更新できる。

#### RDD(DStream) vs. DataFrames/DataSet

- API
  - [Spark Streaming](DNET_SparkStreaming)は内部でRDDを使用しているDStream APIで動作、
  - Spark Structured StreamingはDataFrameやDataset APIを使用している。

- DataFramesの方が処理が最適化されており、\
  様々な関数が用意されているため、集約などの処理の選択肢が多い。

#### イベント・タイムによる遅延データへの対応

受信したデータにイベントのタイムスタンプが含まれている場合、\
イベントタイムを基準にしてデータを処理する機能がある。

#### その他（特徴）

- 端から端まで確実に一回のセマンティクスを保証。
- Spark 2.4以降、入出力が柔軟になった。

### 処理

#### ステートレス・ステートフル

- ステートレスな処理
  - 属性の選択(プロジェクション)やフィルタなど
  - 他のレコードと 独立に処理可能なもの
  - マイクロバッチごとに、新規に到着した\
    レコードで構成された DataFrameを処理する

- ステートフルな処理

  - 集約処理や、イベント発生回数のカウントなど

  - 新規に到着したレコードに加えて、\
    直前までのマイクロバッチにより更新された\
    ステートを加味してDataFrameを処理する。

  - ６つのフェーズ
    - ① 部分集約処理
    - ② 部分マージ処理 (1)
    - ③ ステート・リストア
    - ④ 部分マージ処理 (2)
    - ⑤ ステート・セーブ
    - ⑥ 最終処理

#### イベントタイム・ウィンドウ集約処理

- ステートフル集約処理の一種
  - Spark Streamingでは、到着時刻に基づくウィンドウ集約処理（[Spark Streaming](DNET_SparkStreaming)の該当節を参照）のみ実装されていた。
  - Spark Structured Streamingでは、到着時刻ではなく、イベントタイムに基づくウィンドウ集約が可能になった。

- イベントタイムに基づき、
  - スライディングし、
  - ウィンドウ幅で集約する。

- イベントタイム
  - イベントの生起時刻など、
  - データ自身の中に埋め込まれている
  - レコードに意味付けされた時間。
  - （自動付与することも可能）

#### ウォーターマーク

[イベントタイム・ウィンドウ集約処理](#イベントタイムウィンドウ集約処理)で用いられる。

- 遅れてきたデータをハンドリングする仕組み。
- ユーザが遅れたデータの閾値を指定することができる。

#### 入力と出力

- 入力ソース

  - 耐障害性有り

    - ファイルソース（CSV, JSON, ORC, Parquet）

      ```scala
      val userSchema = new StructType().add("name", "string").add("age", "integer")
      val csvDF = spark
        .readStream
        .option("sep", ";")
        .schema(userSchema)        // Specify schema of the csv files
        .csv("/path/to/directory") // Equivalent to format("csv").load("/path/to/directory")
      ```

    - Kafka ソース

      ```scala
      val df = spark
        .readStream
        .format("kafka")
        .option("kafka.bootstrap.servers", "host1:port1,host2:port2")
        .option("subscribe", "topic1")
        .load()
      ```

  - 耐障害性無し（テスト用）

    - ソケット ソース

      ```scala
      // Read text from socket
      val socketDF = spark
        .readStream
        .format("socket")
        .option("host", "localhost")
        .option("port", 9999)
        .load()
      ```

    - レート ソース

- 出力

  - 出力モード\
    出力はクエリの特定の型に適用可能なモードで定義できる

    - 完全モード\
      ・更新された結果テーブル全体が外部ストレージに書き込まれる。\
      ・テーブル全体の書き込みをどう扱うかはストレージのコネクタによる。

    - 追加モード\
      ・追加された新しい行だけが外部ストレージに書き込まれる。\
      ・結果テーブルの既存行が変更されないクエリ上でのみ適用可能。

    - 更新モード\
      Spark 2.1.1から利用可能\
      ・更新された行だけが外部ストレージに書き込まれる。\
      ・クエリが集約を含まない場合、追加モードと同じ。

  - 出力シンク

    - ファイル sink\
      出力をディレクトリに格納

      ```scala
      writeStream
          .format("parquet") // can be "orc", "json", "csv", etc.
          .option("path", "path/to/destination/dir")
          .start()
      ```

    - Kafka sink\
      Kafka内の1つ以上のトピックに出力

      ```scala
      writeStream
          .format("kafka")
          .option("kafka.bootstrap.servers", "host1:port1,host2:port2")
          .option("topic", "updates")
          .start()
      ```

    - Foreach sink\
      出力内のレコードの任意の計算を実行

      ```scala
      writeStream
          .foreach(...)
          .start()
      ```

    - コンソール sink (デバッグのため)\
      トリガーの度に出力。Append と Complete の出力モードをサポート。

      ```scala
      writeStream
          .format("console")
          .start()
      ```

    - メモリ sink (デバッグのため)\
      ≒ コンソール sink

      ```scala
      writeStream
          .format("memory")
          .queryName("tableName")
          .start()
      ```

  - トリガー\
    バッチの実行≒出力タイミング？
    - 無指定 (デフォルト)
    - 固定間隔のマイクロ バッチ
    - 1回だけのマイクロバッチ
    - 固定のチェックポイント間隔の連続

### その他（詳細）

#### join オペレーション

主に、エンリッチメントを行う目的か。

- Stream-static Joins\
  Spark 2.0でサポート。
- Stream-stream Joins\
  Spark 2.3でサポート。

#### サポートされないオペレーション

（現段階で）

- クエリ的な
  - 多段ストリーミング集約
  - ストリーミング データセット上の
    - LIMIT句
    - TOP句的な(df.show(n))
    - distinct操作
    - Sort操作（完全モード以外）

- アクション的な

  - count()\
    df.groupBy().count()は可

  - foreach()\
    df.writeStream.foreach(...)は可

  - show()\
    writeStreamのconsole sinkは可

### サンプル

- Pythonの例（[PySpark](DNET_PySpark)の該当節を参照）
- .NETの例（[Spark SQL](DNET_SparkSQL)の該当節を参照）

## 参考

- Structured Streaming - The Internal -\
  https://www.slideshare.net/hadoopxnttdata/structured-streaming-the-internal

- Spark Structured Streaming で遅延データを処理する方法 - MicroAd Developers Blog\
  https://developers.microad.co.jp/entry/2019/07/12/063000

### Azure Stream Analytics

[Azure Stream Analytics](MS_AzureStreamAnalytics)

### Programming Guide

- Spark 2.2.0 Documentation\
  https://spark.apache.org/docs/2.2.0/structured-streaming-programming-guide.html

- Spark 3.0.0 Documentation\
  https://spark.apache.org/docs/3.0.0/structured-streaming-programming-guide.html

- Spark latest Documentation\
  https://spark.apache.org/docs/latest/structured-streaming-programming-guide.html

- 日本語訳 3.0.0\
  http://mogile.web.fc2.com/spark/structured-streaming-programming-guide.html

### Microsoft Docs

Azure HDInsight資産が多い感。

- Azure HDInsight

  - Azure HDInsight での Spark Structured Streaming\
    https://docs.microsoft.com/ja-jp/azure/hdinsight/spark/apache-spark-structured-streaming-overview

  - チュートリアル:Apache Spark ストリーミング & Apache Kafka\
    https://docs.microsoft.com/ja-jp/azure/hdinsight/hdinsight-apache-kafka-spark-structured-streaming

  - Cosmos DB を使用した Apache Spark と Apache Kafka\
    https://docs.microsoft.com/ja-jp/azure/hdinsight/apache-kafka-spark-structured-streaming-cosmosdb

  - Hive Warehouse Connector
    - Azure HDInsight の Hive Warehouse Connector でサポートされる Apache Spark の操作\
      https://docs.microsoft.com/ja-jp/azure/hdinsight/interactive-query/apache-hive-warehouse-connector-operations
    - Azure HDInsight で Hive Warehouse Connector を使用して Apache Spark と Apache Hive を統合する\
      https://docs.microsoft.com/ja-jp/azure/hdinsight/interactive-query/apache-hive-warehouse-connector

### Qiita

- DatabricksでSpark Structured Streamingをやってみる\
  https://qiita.com/yabooun/items/f7f649a457fdbd2952b2
- KafkaからのデータをStructured Streamingで処理してElasticsearchに流す\
  https://qiita.com/whata/items/4c9c15164e0bd87bc5cb

> **移行メモ**
>
> - ファイルソースのコード例で、`.csv(...)` の行末コメント
>   「Equivalent to format("csv").load(...)」が改行で分断され、
>   `format("csv").load("/path/to/directory")` がコードのように見えていたため、
>   1 行のコメントにまとめた。
> - ソケット ソースの `// Read text from socket` がコードブロックの外にあったため、
>   コードブロック内に収めた。
> - 入力ソースの「ソースのレート」は Rate source のことのため「レート ソース」とした。
> - 「その他」の見出しが「特徴」配下と「詳細」直下で重複し、
>   GitHub Wiki ではアンカが衝突するため、括弧で文脈を補って一意にした。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [Azure Stream Analytics](MS_AzureStreamAnalytics) に張り替えた。

---

Tags: 移行, Spark Structured Streaming, 構造化ストリーミング, Apache Spark, Spark SQL, イベントタイム, ウォーターマーク, Kafka
