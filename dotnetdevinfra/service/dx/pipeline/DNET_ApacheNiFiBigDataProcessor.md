# Apache NiFi - ビッグデータ系のProcessor

- [戻る](DNET_ApacheNiFiProcessor)

## 概要

Apache NiFi の ビッグデータ系のProcessor

## 詳細

### NoSQL

- [NoSQL](DNET_NoSQL)

#### MongoDB

- [MongoDB](DNET_MongoDB)

- GetMongo\
  - PutMongo\
    - PutMongoRecord\
      - DeleteMongo\
        - RunMongoAggregation\

#### Apache Cassandra

- [Cassandra](DNET_Cassandra)

- QueryCassandra\
  - PutCassandraQL\
    - Apache Ignite\
      - GetIgniteCache\
        - PutIgniteCache\

#### InfluxDB（NoSQL - 時系列型の該当節を参照）

- [NoSQL - 時系列型](DNET_NoSQLTimeSeries)

- PutInfluxDB\
  - ExecuteInfluxDBQuery\
    - RethinkDB
- GetRethinkDB\
  - PutRethinkDB\
    - DeleteRethinkDB\

#### Couchbase

- GetCouchbaseKey
- PutCouchbaseKey

### Hadoop

- [Hadoop](DNET_Hadoop)

CreateHadoopSequenceFile

#### HDFS（Hadoopの該当節を参照）

- [Hadoop](DNET_Hadoop)

- PutHDFS\
  - GetHDFS\
    - GetHDFSEvents\
      - GetHDFSFileInfo\
        - GetHDFSSequenceFile\
          - FetchHDFS\
            - ListHDFS\
              - MoveHDFS\
                - DeleteHDFS\

#### Apache HBase（Hadoopの該当節を参照）

- [Hadoop](DNET_Hadoop)

- GetHBase\
  - PutHBaseCell\
    - PutHBaseJSON\
      - PutHBaseRecord\
        - ScanHBase\
          - FetchHBaseRow\
            - DeleteHBaseCells\
              - DeleteHBaseRow\

#### Apache Hive（Hadoopの該当節を参照）

- [Hadoop](DNET_Hadoop)

- SelectHiveQL\
  - PutHiveQL\
    - PutHiveStreaming\

#### Apache Kudu（Hadoopの該当節を参照）

- [Hadoop](DNET_Hadoop)

- PutKudu\

#### Apache Kafka（Hadoopの該当節を参照）

- [Hadoop](DNET_Hadoop)

分散ストリーミングプラットフォーム

- GetKafka\
  - PutKafka\
    - PublishKafka\
      - PublishKafka_0_10\
        - PublishKafka_0_11\
          - PublishKafka_1_0\
            - PublishKafkaRecord_0_10\
              - PublishKafkaRecord_0_11\
                - PublishKafkaRecord_1_0\
                  - ConsumeKafka\
                    - ConsumeKafka_0_10\
                      - ConsumeKafka_0_11\
                        - ConsumeKafka_1_0\
                          - ConsumeKafkaRecord_0_10\
                            - ConsumeKafkaRecord_0_11\
                              - ConsumeKafkaRecord_1_0\

#### Splunk

データの収集、検索、分析、可視化を行うデータ分析プラットフォーム
- GetSplunk\
  - PutSplunk\

#### 全文検索エンジン

- [Elasticsearch](DNET_Elasticsearch)
  - PutElasticsearch\
  - PutElasticsearch5\
  - PutElasticsearchHttp\
  - PutElasticsearchHttpRecord\
  - FetchElasticsearch\
  - FetchElasticsearch5\
  - FetchElasticsearchHttp\
  - QueryElasticsearchHttp\
  - JsonQueryElasticsearch\
  - ScrollElasticsearchHttp\
  - DeleteByQueryElasticsearch\
  - DeleteElasticsearch5\

- Apache Solr\
  - GetSolr\
  - QuerySolr\
  - PutSolrContentStream

> **移行メモ**
>
> - 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
>   フェンス付きコードブロックにした。

---

Tags: 移行, Apache NiFi, Processor, ビッグデータ, NoSQL, Hadoop, MongoDB, Cassandra, Elasticsearch
