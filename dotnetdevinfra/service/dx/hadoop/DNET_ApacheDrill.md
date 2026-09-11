# Apache Drill

- 戻る
  - [NoSQL](DNET_NoSQL)
  - [Hadoop](DNET_Hadoop)

## 概要

大規模データセットの対話型分析のための\
分散アプリケーションをサポートするOSSのソフトウェアフレームワーク

- DrillはDremelのOSSバージョン
- GoogleのDremelシステムはGoogle BigQuery

## 詳細

### 特徴

- スキーマ不要のJSONドキュメントモデル

- Apache Avro、Apache Parquet、JSONを含む複数のデータ形式の扱い

- 業界標準API: ANSI SQL、ODBC/JDBC、RESTful API

- プラガブル・アーキテクチャにより
  - 複数のデータストアに接続が可能
  - ストレージプラグインを開発することで、\
    新しいデータストアを追加することができる。

### サポート

多様なファイルシステム〜[NoSQL](DNET_NoSQL)データベースをサポート

#### ファイル・システム

- MapR-FS
- HDFS（[Hadoop](DNET_Hadoop)の該当節を参照）
- ローカル・ファイル・システム

#### ネットワーク・ストレージ

- NAS
- OpenStack Swift
- Amazon S3
- Azure Blob Storage
- Google Cloud Storage

#### NoSQL

- [Apache HBase](DNET_ApacheHBase)
- [MongoDB](DNET_MongoDB)
- MapR-DB

## 参考

- Apache Drill - Wikipedia\
  https://ja.wikipedia.org/wiki/Apache_Drill

> **移行メモ**
>
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, Apache Drill, Dremel, BigQuery, SQL, NoSQL, Hadoop, 分散クエリ
