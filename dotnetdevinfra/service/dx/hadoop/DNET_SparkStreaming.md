# Spark Streaming

- 戻る
  - [Apache Spark](DNET_ApacheSpark)
  - [ストリーム処理](DNET_DistributedProcessingStream)
    - [Hadoop Streaming](DNET_HadoopStreaming)
    - Spark Streaming
    - [Apache Storm](DNET_ApacheStorm)

## 概要

- [ビッグデータ](DNET_BigData)のストリーム処理のプロダクト
- [Apache Spark](DNET_ApacheSpark)のストリーム処理コンポーネント

## 詳細

- リアルタイム ストリーミング
- マイクロ・バッチ処理とも呼ばれる。
- 分散処理型でない[ストリーム型のデータ並列計算](#ストリーム型のデータ並列計算)を実行
- 配信保証は[安全なデータソース](#安全なデータソース)に依存

### ストリーム型のデータ並列計算

- 属性の選択やフィルタ
- エンリッチメント
- リアルタイム・ウィンドウ集約処理\
  到着時刻に基づき、ウィンドウ・スライディング幅で集約する。

### 安全なデータソース

※ 出力先は、データ・ストレージ、RDB、NoSQL、ダッシュボード等。

#### ストリーム系データソース

[分散処理](DNET_DistributedProcessing)の該当節を参照。

- [Apache Kafka](DNET_ApacheKafka)
- [Apache Flume](DNET_ApacheFlume)
- Amazon Kinesis

#### データ・ストレージ

- Hadoop Distributed File System (HDFS)（[Hadoop](DNET_Hadoop)の該当節を参照）
- [Amazon S3](DNET_AmazonS3)などのクラウド・ストレージ・サービス

#### その他

- Twitter
- , etc.

### Spark Structured Streaming

- Spark Streaming (DStreams) は\
  [Spark Structured Streaming](DNET_SparkStructuredStreaming)に置き換えられる。

- 将来的には、
  - [Spark Structured Streaming](DNET_SparkStructuredStreaming)のみ、拡張機能やメンテナンスを受ける。
  - 従って、Spark Streaming (DStreams)はメンテナンス モードのみになる。

## 参考

- Spark Streamingの概要と検証シナリオ | Think IT（シンクイット）\
  https://thinkit.co.jp/article/9958

- Apache Storm vs Spark Streaming - Ericsson\
  https://www.ericsson.com/en/blog/2015/7/apache-storm-vs-spark-streaming

- Spark Streaming vs. Structured Streaming - DZone Big Data\
  https://dzone.com/articles/spark-streaming-vs-structured-streaming

> **移行メモ**
>
> - 「ストリーム型のデータ並列計算」配下の「属性の選択やフィルタ」
>   「エンリッチメント」は本文の無い見出しだったため、箇条書きにまとめた。

---

Tags: 移行, Spark Streaming, Apache Spark, ストリーム処理, DStreams, マイクロ・バッチ, ビッグデータ
