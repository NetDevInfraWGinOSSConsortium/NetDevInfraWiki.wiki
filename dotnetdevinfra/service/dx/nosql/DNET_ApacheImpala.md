# Apache Impala

- 戻る
  - データウェアハウス（[ビジネス インテリジェンス（BI）](DNET_BusinessIntelligence)の該当節を参照）
  - [NoSQL](DNET_NoSQL), [分散処理](DNET_DistributedProcessing)
    - [Hadoop](DNET_Hadoop) > [Apache HBase](DNET_ApacheHBase) > [Apache Hive](DNET_ApacheHive)

## 概要

- Apache [Hadoop](DNET_Hadoop)ベース
- 大規模並列処理（MPP）SQLクエリエンジン
- 低レイテンシのSQLクエリを発行できる

- [Apache Hive](DNET_ApacheHive)のHive Query Language（HiveQL）との対比
  - Hiveの特性に合わないアドホックなSQL処理の要望に応える。
  - Hiveより高速な、新規に開発された並列データ処理系エンジン。
  - バッチ処理としての高スループットを目指す用途ではHiveを用い，\
    分析などのアドホッククエリに対して高速に応答を返す用途ではImpalaを用いる。
    - 耐障害性を多少犠牲にしてメモリ上で処理を完結することにより高速化を実現する。
    - 事前に取得された統計情報を元にメモリの使用量なども推測し、当該処理の並列化方法を決定する。

## 詳細

### 機能

#### 基本機能

- HDFS（[Hadoop](DNET_Hadoop)の該当節を参照）と[Apache HBase](DNET_ApacheHBase)ストレージをサポート

- [Hadoop](DNET_Hadoop)ファイル形式を読み込み。

- [Apache Hive](DNET_ApacheHive)の
  - メタデータ
  - ODBCドライバ
  - SQL構文

  > を使用。

#### 認証機能

- [Hadoop](DNET_Hadoop)セキュリティ（Kerberos認証）をサポート
- Apache Sentryでのきめ細かなロールベースのアクセス制御。

### コンポーネント

#### Impala クライアント

ユーザーのアプリケーションからクエリを実行する。

- JDBC / ODBC
- impala-shell（CUI）

#### Catalog Server（catalogd）

- Hadoopクラスタ上のDataNodeで起動される。
- ImpalaにおけるSQL処理の中核を担うデーモン

#### Impala Daemon（impalad）

- Hadoopクラスタ上で１つだけ起動される。
- Impalaが使用するメタデータを管理するデーモン

#### StateStore

- Hadoopクラスタ上で１つだけ起動される。
- [impalad](#impala-daemonimpalad)の状態を監視するデーモン

#### Hive Metastore Server（HMS）

Hiveのメタデータを管理するデーモン

#### HDFS NameNode（NN）

HDFSが管理するブロックのメタデータを管理するデーモン

#### HDFS DataNode（DN）

HDFSが管理するブロック自体を管理するデーモン

## 参考

- Apache Impala - Wikipedia\
  https://en.wikipedia.org/wiki/Apache_Impala

- Impalaとは？：Hadoop上で稼動するクエリエンジン｜データ分析用語を解説 - GiXo Ltd.\
  https://www.gixo.jp/blog/12489/

- ImpalaとHiveの戦略について | by Sho Shimauchi | Cloudera Japan Official Blog\
  https://blog.cloudera.co.jp/impala%E3%81%A8hive%E3%81%AE%E6%88%A6%E7%95%A5%E3%81%AB%E3%81%A4%E3%81%84%E3%81%A6-c08913d991a0

### gihyo.jp … 技術評論社

Hadoopはどのように動くのか\
─並列・分散システム技術から読み解くHadoop処理系の設計と実装

- Impalaの設計と実装
  - 第17回［1］\
    https://gihyo.jp/admin/serial/01/how_hadoop_works/0017
  - 第18回［2］\
    https://gihyo.jp/admin/serial/01/how_hadoop_works/0018
  - 第19回［3］\
    https://gihyo.jp/admin/serial/01/how_hadoop_works/0019

> **正誤**
>
> - 「Catalog Server（catalogd）」と「Impala Daemon（impalad）」の説明が
>   入れ替わっている。正しくは、impalad が各 DataNode 上で起動され
>   SQL 処理の中核を担うデーモン、catalogd がクラスタ上で 1 つだけ起動され
>   メタデータを管理するデーモンである。**原文はそのまま残し、ここに注記した。**

> **補足**：Apache Sentry は 2020 年に Apache Attic 入りしており、
> 現在の権限管理は Apache Ranger などが用いられる。

> **移行メモ**
>
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, Apache Impala, Hadoop, MPP, SQLクエリエンジン, Hive, HBase, HDFS, impalad, catalogd
