# Apache HBase

- 戻る（[NoSQL](DNET_NoSQL)）
  - [Hadoop](DNET_Hadoop)
  - [列（カラム）指向型](DNET_NoSQLColumn)

## 概要

- Javaにより書かれている。
- Powerset社において自然言語処理を行うため、\
  大規模データの処理プロジェクトとして始まった。

## 詳細

### 特徴

- オープンソースの、[列（カラム）指向型](DNET_NoSQLColumn)、分散データベース。\
  HDFS（[Hadoop](DNET_Hadoop)の該当節を参照）を活用する。
- ビッグデータに対してランダムなリアルタイムの読み書きアクセスを行う必要がある場合に使う。\
  普通のハードウェアのクラスタ上で、数十億行 x 数百万列規模の超巨大テーブルを格納できる。

### 機能

- HDFS（[Hadoop](DNET_Hadoop)の該当節を参照）の上でGoogleのBigTableのような機能を提供する。\
  MapReduce（[Hadoop](DNET_Hadoop)の該当節を参照）ジョブではなくデータベース上でリアルタイムに実行される。
  - 圧縮
  - インメモリ処理
  - 各列毎にブルームフィルタ

- 独自のメタデータリポジトリとカラム型ストレージレイアウトがある。
  - テーブルは[Hadoop](DNET_Hadoop)上のMapReduceジョブの入出力として機能
  - Java APIのほか、REST、Avro、ThriftといったゲートウェイAPIを通じアクセス可能

- クエリ
  - カスタム言語でパーサ、クエリプランナ、クエリ実行エンジンを利用できる。
  - 完全にACIDに準拠しておらず、複雑なアクセスパターン（結合など）は使用できない。
  - 近年ではパフォーマンスが向上し、データ駆動型のWebサイトでも使用されている。

## 参考

- Apache HBase - Wikipedia\
  https://ja.wikipedia.org/wiki/Apache_HBase

> **移行メモ**
>
> - 本文中の HDFS へのリンクが `#l2a0cd99`（[Hadoop](DNET_Hadoop) 側のアンカ）を
>   本ページ内アンカとして参照しており解決できなかったため、
>   [Hadoop](DNET_Hadoop) の該当節への参照に置き換えた。

---

Tags: 移行, Apache HBase, NoSQL, 列指向, HDFS, Hadoop, BigTable
