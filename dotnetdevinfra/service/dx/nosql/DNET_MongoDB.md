# MongoDB

- [戻る](DNET_NoSQL)
  - [ドキュメント指向型](DNET_NoSQLDocument)

## 概要

ドキュメント指向型（[NoSQL](DNET_NoSQL)の該当節を参照）の [NoSQL](DNET_NoSQL) DB。

## 詳細

### 利用方法（Windows上）

#### インストール

Completeでインストール（それ以外は既定値）

- Download Center: Community Server | MongoDB\
  https://www.mongodb.com/download-center/community

#### 実行（Windows上）

- パスを通して、

  ```
  >set PATH=%PATH%;"C:\Program Files\MongoDB\Server\4.2\bin\"
  ```

- Clientコマンドを実行

  - 開始

    ```
    >mongo
    MongoDB shell version v4.2.6
    connecting to: mongodb:/...
    ```

  - バージョンを確認

    ```
    >db.version();
    4.2.6
    ```

  - 終了

    ```
    >quit();
    ```

  - testdbを作成

    ```
    >mongo testdb
    MongoDB shell version v4.2.6
    connecting to: mongodb:/...
    ```

  - testtblを作成

    ```
    >db.createCollection("testtbl");
    { "ok" : 1 }
    ```

  - 挿入

    ```
    >db.testtbl.insert( { key:"aaa", val:"AAA" } );
    WriteResult({ "nInserted" : 1 })
    ```

  - 参照

    ```
    >db.testtbl.find();
    { "_id" : ObjectId("5ea1c3571d645024be9b4cd0"), "key" : "aaa", "val" : "AAA" }
    ```

  - 終了

    ```
    >quit();
    ```

#### GUIツール

mongo-expressと言うGUIツールがあるらしい。

#### 参考（Windows上）

- [Windows版MongoDBのインストール・MongoShellを通してCRUDコマンドを打ってみる - Morning Girl](https://kageura.hatenadiary.jp/entry/2018/01/09/Windows%E7%89%88MongoDB%E3%81%AE%E3%82%A4%E3%83%B3%E3%82%B9%E3%83%88%E3%83%BC%E3%83%AB%E3%83%BBMongoShell%E3%82%92%E9%80%9A%E3%81%97%E3%81%A6CRUD%E3%82%B3%E3%83%9E%E3%83%B3%E3%83%89%E3%82%92%E6%89%93)

- windows10にmongoDBをインストールする | mebee\
  https://mebee.info/2019/11/27/post-3520/

- 【MongoDb】windows環境でMongoDbを\
  ローカル開発用にインストールする | IT土方の奮闘記\
  https://it-blue-collar-dairy.com/mongodb-install/

- MongoのGUIツールはmongo-express\
  一択だった - 気になるから言いたい。\
  http://38ch.hateblo.jp/entry/2017/01/30/230649

- Qiita
  - MongoDB4.0をインストール(Windows10)\
    https://qiita.com/takako_sudou/items/c48c360eca4d1488daee
  - Windows で MongoDB を動かすメモ\
    https://qiita.com/t-koyama/items/9b8804cbec59b3c93eb0
  - mongodbをGUIで。mongo-express\
    https://qiita.com/AkihiroTakamura/items/54c6a5bc1e4d67e94d46

### Dockerコンポーズ化

[Dockerコンポーズ](DNET_DockerCompose)

ローカルに[インストール](#インストール)しないで、[Dockerコンポーズ](DNET_DockerCompose)で使用する。

#### 構築

[コチラ](https://github.com/daisukenishino2/EvaluateAspNetCoreOnDocker/blob/master/LocalServices/docker-compose.yml)を実施

#### 実行（Dockerコンポーズ）

[Node.js](DNET_NodeJs)でクライアント処理を書いてみる。

> [コチラ](https://github.com/daisukenishino2/EvaluateAspNetCoreOnDocker/blob/master/LocalServices/test/nodejs/TestMongo.js)

#### 参考（Dockerコンポーズ）

- mongo - Docker Hub\
  https://hub.docker.com/_/mongo

- How to spin MongoDB server with Docker and Docker Compose - DEV Community\
  https://dev.to/sonyarianto/how-to-spin-mongodb-server-with-docker-and-docker-compose-2lef

- Windows docker-compose gets unexpected mongo exit code 14 · Issue #30 · jsbroks/coco-annotator\
  https://github.com/jsbroks/coco-annotator/issues/30

- Qiita
  - docker-composeでmongoDB環境を構築して使う\
    https://qiita.com/mistolteen/items/ce38db7981cc2fe7821a
  - Node.jsからMongoDBに接続してみる\
    https://qiita.com/one-kelvin/items/c0c036f774f0b3b98ae5

### その他

#### 標準SQL規格との違い

- SQLからMongoDB入門(SQL文との対応)\
  https://www.tech-tech.xyz/mongodb-sql.html

## 参考

- Microsoft Azure で新たに MongoDBインスタンスが利用可能に | Microsoft Azure Japan Team Blog (ブログ)\
  https://blogs.msdn.microsoft.com/windowsazurej/2014/04/28/microsoft-azure-mongodb/

- MicrosoftのNoSQLデータベースDocumentDBがMongoDB完全互換になる | TechCrunch Japan\
  http://jp.techcrunch.com/2016/04/01/20160331microsofts-documentdb-now-lets-you-use-your-mad-mongodb-skills/

### C#

- [MongoDB] C#を使用して MongoDB を使用する簡単なプログラムを作成してみる - Netplanetes\
  http://www.pine4.net/Memo/Article/Archives/564

### マニュアル

- MongoDB Manual 3.2
  - Introduction to MongoDB\
    https://docs.mongodb.org/manual/introduction/
  - MongoDB CRUD Introduction\
    https://docs.mongodb.org/manual/core/crud-introduction/
  - SQL to MongoDB Mapping Chart\
    https://docs.mongodb.org/manual/reference/sql-comparison/

### 関連ページ

- [Redis Cache](DNET_RedisCache)

> **移行メモ**
>
> - `set PATH=...` の例で閉じ二重引用符が欠落していたため補った。
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （「Dockerコンポーズ化」「Redis Cache」）は、GitHub Wiki では
>   見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - 同名の見出し（「実行」「参考」）が複数あり GitHub Wiki でアンカが衝突するため、
>   括弧で文脈を補って一意にした。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, MongoDB, NoSQL, ドキュメント指向, Docker, docker-compose, mongo-express, Node.js
