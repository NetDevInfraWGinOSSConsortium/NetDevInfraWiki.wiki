# 分散処理：分散（バッチ）系

- 戻る（[分散処理](DNET_DistributedProcessing)）
  - 分散（バッチ）系
  - [ストリーム系](DNET_DistributedProcessingStream)
  - [データ収集・格納系](DNET_DistributedProcessingCollect)

## 概要

得意とするストレージによってフレームワークが異なる感じ。

※ Hadoop MapReduce（[Hadoop](DNET_Hadoop)の該当節を参照）は\
　他の分散エンジンの隆盛によってフェードアウト気味らしいが、\
　[Hadoop](#hadoop) や Hadoop Distributed File System (HDFS)（[Hadoop](DNET_Hadoop)の該当節を参照）は\
　進化しつつあるらしい。

### Hadoop（フレームワークとストレージ）

- フレームワーク（いずれも[Hadoop](DNET_Hadoop)の該当節を参照）
  - Hadoop MapReduce
  - Hadoop Yet Another Resource Negotiator (YARN)

- ストレージ
  - HDFS（[Hadoop](DNET_Hadoop)の該当節を参照）

### Apache Spark（フレームワークとストレージ）

- フレームワーク
  - Spark Core（[Apache Spark](DNET_ApacheSpark)の該当節を参照）
  - Spark SQL（[Apache Spark](DNET_ApacheSpark)の該当節を参照、詳細は[Spark SQL](DNET_SparkSQL)）

- ストレージ
  - RDD（[Apache Spark](DNET_ApacheSpark)の該当節を参照）
  - HDFS（[Hadoop](DNET_Hadoop)の該当節を参照）

## 詳細

### 目的別

#### Hadoop系

- 複数台のサーバのディスクを効率よく利用

- 大規模データの保存と処理を、
  - 適合した並列分散処理で実行
  - 現実的コストで実行

- 繰返しの多い処理や、複雑な処理が苦手
  - 複雑な処理は、MapReduceジョブの組み合わせで実現
  - MapReduceジョブの都度、ディスクの読み書きが発生

- [Apache Spark系](#apache-spark系)と比べ、スループット重視

#### Apache Spark系

- [Hadoop系](#hadoop系)の弱点を克服したもの。

- 複数台のサーバのメモリ/CPU/ディスクを効率よく利用
  - データのキャッシュ
  - 実行プランの最適化

- 複雑な処理を実行できる。
  - SQL（汎用化）
  - 機械学習
  - ストリーム
  - ライブラリ、API

  - ストレージとしては、\
    [Hadoop](#hadoop)のHDFS（[Hadoop](DNET_Hadoop)の該当節を参照）を使用。

- [Hadoop系](#hadoop系)と比べ、レスポンス重視

#### Asakusa Framework

[Asakusa Framework](DNET_AsakusaFramework)

- [Hadoop](#hadoop)系の[分散（バッチ）系](#目的別)技術を土台としている。
- バッチアプリケーションを開発するための包括的なフレームワーク

### プロダクト

#### Hadoop

[Hadoop](DNET_Hadoop)

HDFS（[Hadoop](DNET_Hadoop)の該当節を参照）を使った[ビッグデータ](DNET_BigData)の分散（バッチ）処理のプロダクト。

#### Apache Spark

[Apache Spark](DNET_ApacheSpark)

[ビッグデータ](DNET_BigData)の分散（バッチ）処理のプロダクト。

- 主にRDD（[Apache Spark](DNET_ApacheSpark)の該当節を参照）を使用する。
- オプションでHDFS（[Hadoop](DNET_Hadoop)の該当節を参照）も利用できる。

## 参考

[分散処理](DNET_DistributedProcessing)の該当節を参照。

> **移行メモ**
>
> - 元の PukiWiki は「概要」の中で「フレームワーク」「ストレージ」という
>   同名の見出しを Hadoop / Apache Spark の 2 系統で繰り返していたが、
>   GitHub Wiki では同名見出しのアンカが衝突するため、箇条書きにまとめた。

---

Tags: 移行, 分散処理, バッチ処理, ビッグデータ, Hadoop, Apache Spark, HDFS, MapReduce, YARN
