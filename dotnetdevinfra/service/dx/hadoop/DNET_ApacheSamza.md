# Apache Samza

- 戻る
  - [NoSQL](DNET_NoSQL)
  - [分散処理](DNET_DistributedProcessing) > [Hadoop](DNET_Hadoop)

## 概要

- リアルタイム・ストリーム処理のためのOSS

- 開発
  - Scala と Java で開発されている。
  - [Apache Kafka](DNET_ApacheKafka)と共同で開発されている。
  - どちらも元々はLinkedInが開発したもの。

## 詳細

- [Apache Kafka](DNET_ApacheKafka)を含む複数のソースから
- リアルタイムでデータを処理する。
- ステートフルなアプリケーションを構築できる。

- 基本的に YARN（[Hadoop](DNET_Hadoop)）上にデプロイされる。
  - フォールトトレランス、分離、ステートフル処理を提供。
  - Apache [Hadoop](DNET_Hadoop)や[Apache Spark](DNET_ApacheSpark)のようなバッチシステムとは異なり、
  - Samzaは連続的な計算と出力を提供し、１秒以下の応答時間を実現する。

## 参考

- Apache Samza - Wikipedia\
  https://en.wikipedia.org/wiki/Apache_Samza

---

Tags: 移行, Apache Samza, ストリーム処理, Apache Kafka, YARN, LinkedIn
