# Redis Cache

- [戻る](DNET_NoSQL)
  - [KVS型](DNET_NoSQLKVS)

## 概要

KVSイネーブラ型オンメモリタイプ（[NoSQL - KVS型](DNET_NoSQLKVS)の該当節を参照）の [NoSQL](DNET_NoSQL) DB。

## 詳細

### 利用方法（Windows上）

#### インストール

以下から、既定値でインストール。

- Releases · microsoftarchive/redis\
  https://github.com/MicrosoftArchive/redis/releases

#### 実行（Windows上）

- [Visual Studio Tools for Docker](MS_VSToolsForDocker)の該当節を実施

- ただし、CLIツールが標準で付属しているのでこちらを利用。\
  「C:\Program Files\Redis\redis-cli.exe」

#### 参考（Windows上）

- [Windows版Redisをインストールして触ってみる - Morning Girl](https://kageura.hatenadiary.jp/entry/2017/11/30/Windows%E7%89%88Redis%E3%82%92%E3%82%A4%E3%83%B3%E3%82%B9%E3%83%88%E3%83%BC%E3%83%AB%E3%81%97%E3%81%A6%E8%A7%A6%E3%81%A3%E3%81%A6%E3%81%BF%E3%82%8B)

### Dockerコンポーズ化

[Dockerコンポーズ](DNET_DockerCompose)

ローカルに[インストール](#インストール)しないで、[Dockerコンポーズ](DNET_DockerCompose)で使用する。

#### 構築

- [Visual Studio Tools for Docker](MS_VSToolsForDocker)の該当節を実施
- 若しくは、[コチラ](https://github.com/daisukenishino2/EvaluateAspNetCoreOnDocker/blob/master/LocalServices/docker-compose.yml)を実施

#### 実行（Dockerコンポーズ）

[Node.js](DNET_NodeJs)でクライアント処理を書いてみる。

> [コチラ](https://github.com/daisukenishino2/EvaluateAspNetCoreOnDocker/blob/master/LocalServices/test/nodejs/TestRedis.js)

#### 参考（Dockerコンポーズ）

- redis - Docker Hub\
  https://hub.docker.com/_/redis

- Qiita
  - Docker(+ Docker-Compose) に Redis を入れる\
    https://qiita.com/bonkoturyu/items/5e7e743b359ce63767a2
  - Node.jsでRedis使うならioredisがおすすめ\
    https://qiita.com/jnst/items/79589a8008d328f06120
  - Node.jsでRedisのいろんなメソッドを使ってみる\
    https://qiita.com/keitatata/items/7e7c30849a07e98c31f9

- redisサーバー構築メモ - @Konboi memo\
  http://oomatomo.hatenablog.com/entry/docker-machine-redis-mysql

  > 外部から接続する場合、redis.confを修正する必要がある模様。

## 参考

### C#

セッションで利用する。

- [Visual Studio Tools for Docker - マイクロソフト系技術情報 Wiki](MS_VSToolsForDocker)\
  手順４ > Redis > データ・アクセスの実装（該当節を参照）

### マニュアル

- Redis\
  https://redis.io/
- Azure Cache for Redis | Microsoft Azure\
  https://azure.microsoft.com/ja-jp/services/cache/

### 関連ページ

- [MongoDB](DNET_MongoDB)

> **移行メモ**
>
> - 「CLIツールが標準で付属のしているので」→「標準で付属しているので」に修正した。
> - `redis-cli.exe` のパスの先頭に混入していた不可視文字（U+202A）を除去した。
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （「Dockerコンポーズ化」「MongoDB」）は、GitHub Wiki では
>   見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - 同名の見出し（「実行」「参考」）が複数あり GitHub Wiki でアンカが衝突するため、
>   括弧で文脈を補って一意にした。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの
>   [Visual Studio Tools for Docker](MS_VSToolsForDocker) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, Redis, NoSQL, KVS, キャッシュ, Docker, docker-compose, Node.js, Azure Cache for Redis
