# NoSQL - KVS型

- [戻る](DNET_NoSQL)

## 概要

KVS型[NoSQL](DNET_NoSQL)に関する情報をまとめる。

## 詳細

### KVS型

#### 特徴（KVS型）

- データアクセスが高速
- 小さい多数のデータの蓄積が得意
- ハードディスクにデータを永続化
- ノードを追加することでスケールアウト可能

#### アーキテクチャ（KVS型）

- マスタ型（Hibari）
  - チェインレプリケーションという\
    独自アーキテクチャにより「強い整合性」を保証
- P2P型
  - Amazon Dynamoは、可用性を重視した「結果整合性」
  - VoldemortとRiakは、Quorumにより整合性が調整可能

#### 用例（KVS型）

- キャッシュサーバ
- ログ蓄積
- オブジェクトストレージ

### KVSイネーブラ型

#### 特徴（KVSイネーブラ型）

- オンメモリなので高速だが永続化されない。
- 他のNoSQLデータベースと組み合わせて永続化を可能にできる。

#### アーキテクチャ（KVSイネーブラ型）

- イネーブラ型オンメモリタイプ
  - Memcached
  - Redis（[Redis Cache](DNET_RedisCache)）
  - Scalaris

- イネーブラ型オンディスクタイプ
  - Tokyo Cabinet
  - Tokyo Tyrant

#### 用例（KVSイネーブラ型）

未記載（元 Wiki も見出しのみ）。

## 参考

### ＠IT

知らないなんて言えないNoSQLまとめ

- （1）：KVS系NoSQLのまとめ（Hibari、Dynamo、Voldemort、Riak編）\
  https://www.atmarkit.co.jp/ait/articles/1211/05/news007.html
- （2）：イネーブラ型NoSQLのまとめ（Memcached、Redis、Scalaris、Tokyo Cabinet/Tyrant編）\
  https://www.atmarkit.co.jp/ait/articles/1211/19/news020.html

### Think IT

IoT時代のデータストア・NoSQLの実力は? 書き込み性能から見る活用ポイント 記事一覧\
https://thinkit.co.jp/series/5171

- IoTに適したNoSQL・分散Key-Valueストア\
  https://thinkit.co.jp/story/2014/09/25/5280
- センサーデータ蓄積を想定したKVS性能検証・観点と方法\
  https://thinkit.co.jp/story/2014/12/03/5458
- Riak、okuyamaのデータ書き込み性能を検証する\
  https://thinkit.co.jp/story/2014/12/17/5488

> **移行メモ**
>
> - 同名の見出し（「特徴」「アーキテクチャ」「用例」）が複数あり
>   GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした。

---

Tags: 移行, NoSQL, KVS, Redis, Memcached, Riak, Dynamo, Quorum, キャッシュ
