# Apache Kudu

- 戻る（[NoSQL](DNET_NoSQL)）
  - [Hadoop](DNET_Hadoop)
  - [列（カラム）指向型](DNET_NoSQLColumn)
  - データレイク（[機械学習（machine learning）](DNET_MachineLearning)の該当節を参照）
    - Apache Kudu
    - [Apache Hudi](DNET_ApacheHudi)
    - [Delta Lake](DNET_DeltaLake)

## 概要

HDFS（[Hadoop](DNET_Hadoop)の該当節を参照）と[HBase](DNET_ApacheHBase)の長年のギャップを埋めるストレージ

- データレイクに保存しているデータに対し更新、削除ができるライブラリ
- OLTPとOLAPの両立により、リアルタイム分析を可能にする。

## 詳細

...。

## 参考

- Apache Kudu - Fast Analytics on Fast Data\
  https://kudu.apache.org/

- 分散型データストアApache Kuduの\
  特徴とユースケース | Think IT（シンクイット）\
  https://thinkit.co.jp/article/15893

- Cloudera Japan Official Blog\
  [Kudu (クドゥ) : HDFSとHBaseを補完する、Hadoopの新しいストレージエンジン](https://blog.cloudera.co.jp/kudu-%E3%82%AF%E3%83%89%E3%82%A5-hdfs%E3%81%A8hbase%E3%82%92%E8%A3%9C%E5%AE%8C%E3%81%99%E3%82%8B-hadoop%E3%81%AE%E6%96%B0%E3%81%97%E3%81%84%E3%82%B9%E3%83%88%E3%83%AC%E3%83%BC%E3%82%B8%E3%82%A8%E3%83%B3%E3%82%B8%E3%83%B3-e339fdb878ec)

- 分散型データストアApache Kuduで大量のIoTデータを処理してみた\
  https://www.ospn.jp/osc2018.enterprise/pdf/OSC2018_Enterprise_Hitachi.pdf

### slideshare.net > cloudera_jp

- 「新製品 Kudu 及び RecordServiceの概要」 #cwt2015\
  https://www.slideshare.net/Cloudera_jp/kudu-recordservice-cwt2015

- 分散DB Apache Kuduのアーキテクチャ\
  DBの性能と一貫性を両立させる仕組み「HybridTime」とは\
  https://www.slideshare.net/Cloudera_jp/kudu-hybridtime-dbts2018

---

Tags: 移行, Apache Kudu, NoSQL, 列指向, データレイク, HDFS, HBase, OLTP, OLAP
