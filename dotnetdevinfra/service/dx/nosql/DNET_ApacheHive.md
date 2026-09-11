# Apache Hive

- 戻る
  - データウェアハウス（[ビジネス インテリジェンス（BI）](DNET_BusinessIntelligence)の該当節を参照）
  - [NoSQL](DNET_NoSQL), [分散処理](DNET_DistributedProcessing)
    - [Hadoop](DNET_Hadoop) > [Apache HBase](DNET_ApacheHBase), [Apache Tez](DNET_ApacheTez)

## 概要

- [Hadoop](DNET_Hadoop)の上に構築されたデータウェアハウス（[ビジネス インテリジェンス（BI）](DNET_BusinessIntelligence)の該当節を参照）の構築環境

- 事前定義されたスキーマを提供する必要がある。

- [Hadoop](DNET_Hadoop)用高級言語
  - 言語はHive Query Language（HiveQL）と呼ばれている。
  - [Apache Pig](DNET_ApachePig)と同様にSQLライクな記法でMapReduce（[Hadoop](DNET_Hadoop)の該当節を参照）を書けるDSL

- バッチ処理としての高スループットを目指す用途ではHiveを用い、\
  分析などのアドホッククエリに対して高速に応答を返す用途では [Impala](DNET_ApacheImpala)を用いる。

## 詳細

実行プランにおいては、

- map()関数を実行するオペレータと
- reduce()関数を実行するオペレータを

Left-Deep Tree型で接続する。

### 機能

#### バッチ分析ワークロード

データウェアハウス（[ビジネス インテリジェンス（BI）](DNET_BusinessIntelligence)の該当節を参照）スタイルのバッチ分析ワークロードを処理する機能。

- クエリの高速化のため、ビットマップインデックスを含めたインデクス機能
- 日付型・文字列型を扱ったり他のデータ操作を可能とする組み込みユーザ定義関数

- MapReduce（[Hadoop](DNET_Hadoop)の該当節を参照）をサポートしたSQLライクなHiveQLでデータの集約・問合・分析を行う。\
  コンパイラがHiveQL文をMapReduceジョブの有向非巡回グラフに変換し、それが[Hadoop](DNET_Hadoop)に渡され実行される。

#### SQLに基づいている。

JDBCに準拠するものの、

- 厳密にはSQL-92をフルサポートしてはいない。
- 副問い合わせ、インデクスのサポートも限定的。
- 更新処理、トランザクション、マテリアライズドビューはサポートしない。

#### ストレージタイプ

- プレーンテキスト
- [RCFile](DNET_RCFile)
- [Apache HBase](DNET_ApacheHBase)
- メタデータをRDBMSに格納する機能
- [Hadoop](DNET_Hadoop)環境に格納された圧縮データを扱う機能

### コンポーネント

主要コンポーネントで構成されている。

- クエリプランナ
- クエリ実行エンジン
- メタデータリポジトリ
- カラム型ストレージレイアウト

## 参考

- Apache Hive - Wikipedia\
  https://ja.wikipedia.org/wiki/Apache_Hive

> **移行メモ**
>
> - 「コンポーネント」の導入が「以下の5つの主要コンポーネント」となっていたが、
>   列挙されているのは 4 項目のみだったため、件数を書かない表現に改めた。
>   また 4 項目はいずれも本文の無い見出しだったため箇条書きにまとめた。

---

Tags: 移行, Apache Hive, HiveQL, データウェアハウス, Hadoop, MapReduce, NoSQL
