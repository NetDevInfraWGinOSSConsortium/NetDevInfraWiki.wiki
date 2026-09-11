# 分散処理：データ収集・格納系

- 戻る（[分散処理](DNET_DistributedProcessing)）
  - [分散（バッチ）系](DNET_DistributedProcessingBatch)
  - [ストリーム系](DNET_DistributedProcessingStream)
  - データ収集・格納系

## 概要

（ストリーム系の）データ収集・格納系の処理には、

- [データ収集(DC)系](#データ収集dc系)、
- [シングル・イベント・プロセッサ(SEP)系](#シングルイベントプロセッサsep系)

のプロダクトを使用する。

※ 複雑な、[データ収集(DC)系](#データ収集dc系)には、\
　[シングル・イベント・プロセッサ(SEP)系](#シングルイベントプロセッサsep系)や、\
　複雑イベントプロセッサ(CEP)系（[分散処理：ストリーム系](DNET_DistributedProcessingStream)の該当節を参照）を、\
　使うこともある模様。

## 詳細

### 目的別

#### データ収集(DC)系

- [Apache Sqoop](#apache-sqoop)
- [Fluentd/Embulk](#fluentdembulk)
- [Logstash, Beats](#logstash-beats)
- [Apache Flume](#apache-flume)
- [Apache NiFi](#apache-nifi)
- [Apache Kafka](#apache-kafka)（保存）

#### シングル・イベント・プロセッサ(SEP)系

データフロー・ETL（Extract/Transform/Load）のエンリッチメント。

- [Apache Flume](#apache-flume)
- [Apache NiFi](#apache-nifi)

### プロダクト

- データ生成元 → HadoopのHDFS（[Hadoop](DNET_Hadoop)の該当節を参照）, etc. の部分の課題。
- スクラッチ開発が必要なので、OSSのプロダクトが存在する。

#### Apache Sqoop

[Apache Sqoop](DNET_ApacheSqoop)

業務データベースからのデータ

#### Fluentd/Embulk

[Fluentd/Embulk](DNET_FluentdEmbulk)

非構造化データ

#### Logstash, Beats

Elastic Stack（[Elasticsearch](DNET_Elasticsearch)の該当節を参照）

- Logstash（[Elasticsearch](DNET_Elasticsearch)の該当節を参照）
- Beats（[Elasticsearch](DNET_Elasticsearch)の該当節を参照）

#### Apache Flume

[Apache Flume](DNET_ApacheFlume)

非構造化データ

#### Apache NiFi

[Apache NiFi](DNET_ApacheNiFi)

[EAI/ETL](DNET_EAIETL)系のデータフロー・オーケストレーション・ツールだが、\
[ビッグデータ](DNET_BigData)のコンテキストでデータ収集＋エンリッチメント役割を担う。

#### Apache Kafka

[Apache Kafka](DNET_ApacheKafka)

処理性能を重視したメッセージキュー

- データをロストし難い仕組みを備える。
  - 複数台のマシンでクラスタを構成
  - 分散処理により高いスループットを発揮

- 以下のような組み合わせで使用する。
  - [Apache NiFi](#apache-nifi) → Kafka → Storm
  - [Fluentd](#fluentdembulk) → Kafka → Hadoop/Spark

## 参考

[分散処理](DNET_DistributedProcessing)の該当節を参照。

> **移行メモ**
>
> - 「Logsatsh」は「Logstash」の誤記のため修正した。
> - 「データ生成元 → HadoopのHDFS, etc. 部の課題」は文意が取りにくかったため
>   「〜 etc. の部分の課題。」と整えた。
> - 元の PukiWiki は「概要」に本文のない見出しを並べて詳細への索引としていたが、
>   GitHub Wiki では同名見出しのアンカが衝突するため、箇条書きのリンクに置き換えた。

---

Tags: 移行, 分散処理, データ収集, ビッグデータ, Apache Kafka, Apache NiFi, Fluentd, Embulk, Sqoop, Flume
