# OpenShiftの設定画面

- [戻る](DNET_OpenShift)

## 概要

- OpenShiftの設定画面の例
- 選択したDockerイメージ（？）によって設定項目が異なる。

## JBoss EAP 7.0 (no https)

### Application Name

アプリケーション名

### Custom http Route Hostname

- httpサービスルートのカスタムホスト名。
- 空白のままで、デフォルトのホスト名
- 例：
  - &lt;application-name&gt;-&lt;project&gt;
  - &lt;default-domain-suffix&gt;

### Gitリポジトリ

#### Git Repository URL

アプリケーションのGitソースURI

#### Git Reference

Gitブランチ/タグリファレンス

#### Context Directory

- ビルドするGitプロジェクト内のパス。
- 空白のままで、ルートプロジェクトディレクトリ。

### Queues

キュー名

### Topics

トピック名

### A-MQ cluster password

A-MQクラスタ管理者パスワード

### Github Webhook Secret

GitHub trigger secret

### Generic Webhook Secret

Generic build trigger secret

### ImageStream Namespace

- Red Hat MiddlewareイメージのImageStreamがインストールされている名前空間。
- これらのImageStreamは通常、OpenShiftの名前空間にインストールされる。
- 別の名前空間/プロジェクトにImageStreamをインストールした場合は、変更する必要がある。

### JGroups Cluster Password

JGroupsクラスタのパスワード。\
（空の場合生成される）

### Deploy Exploded Archives

展開された展開コンテンツを自動的に展開するかどうかを制御。

### Maven mirror URL

S2Iビルドに使用するMavenミラーのURL

### ARTIFACT_DIR

- アーカイブが展開フォルダにコピーされるディレクトリのリスト。
- 指定されていない場合、/ target内のすべてのアーカイブがコピーされる。

### MEMORY_LIMIT

コンテナが使用できる最大メモリ量。

### ラベル

作成された各リソースに適用される各ラベル

- template : eap70-basic-s2i
- xpaas : 1.4.8
- app : eap70-basic-s2i

## MongoDB (Ephemeral)

### Memory Limit

コンテナが使用できる最大メモリ量。

### Namespace

ImageStreamが存在するOpenShift名前空間。

### MongoDB Connection Info

#### Database Service Name

データベースに公開されているOpenShiftサービスの名前。

- mongodb

#### MongoDB Connection Username

データ・アクセスに使用されるMongoDBユーザーのユーザ名。\
（空の場合生成される）

#### MongoDB Connection Password

MongoDB接続ユーザのパスワード。\
（空の場合生成される）

#### MongoDB Database Name

MongoDBデータベースの名前。

- sampledb

#### MongoDB Admin Password

データベース管理者のパスワード。\
（空の場合生成される）

### Version of MongoDB Image

使用するMongoDBイメージのバージョン（2.4, 2.6, 3.2またはlatest）。

### Labels

作成された各リソースに適用される各ラベル

- template : mongodb-ephemeral-template
- app : mongodb-ephemeral

## , etc.

未記載（元 Wiki も見出しのみ）。

> **移行メモ**
>
> - `<application-name>` などの山括弧は、そのままでは HTML タグとして
>   解釈されるため、実体参照（`&lt;` / `&gt;`）で記述した。
> - 「MEMORY_LIMIT」と「Memory Limit」、「ラベル」と「Labels」は
>   元 Wiki のまま（別テンプレートの設定項目のため）。
> - 本文の無い見出し（「, etc.」）は、その旨を明示した。

---

Tags: 移行, OpenShift, 設定画面, JBoss EAP, MongoDB, ImageStream, S2I, テンプレート
