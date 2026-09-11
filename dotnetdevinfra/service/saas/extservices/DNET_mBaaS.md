# mBaaS

- 戻る
  - [スマホ](DNET_Smartphone)、PaaS（[クラウド](DNET_Cloud)の該当節を参照）
  - [SaaS設計のポイント](DNET_SaaSDesignPoints) > [SaaS活用](DNET_SaaSUtilization)
  - [サーバレス・アーキテクチャ](DNET_Serverless)

## 概要

- mBaaS = mobile backend as a Service、単に、BaaSともいう。

- 認証・決済・ストレージの３つがあればどんなアプリでも作れる。

- モバイルアプリ開発に必要な、各種[機能](#機能)を提供する。

## 機能

以下のような機能を持つ。

### 認証基盤

[認証基盤](MS_AuthenticationInfrastructure)

IdP & STS のクライアントとして振舞う。

### 各種データストア

- RDB, NoSQL
- ユーザ情報のCRUD処理
- 写真などのファイル管理

### 外部サービス連携

外部サービスに、ユーザアカウントでの紐付けが必要な事が多い。

#### オンライン決済サービス

[オンライン決済サービス](DNET_OnlinePaymentService)との連携

#### プッシュ通知

スマホの[プッシュ通知](DNET_PushNotification)サービスとの連携

#### 位置情報

[位置情報](DNET_Geolocation)サービスとの連携

### その他（機能）

- イベント駆動型サービス（FaaS）（[サーバレス・アーキテクチャ](DNET_Serverless)の該当節を参照）

## サービス

### Firebase

[Firebase](DNET_Firebase)

今では、mBaaS ≒ Firebase という感もある。

### Parse

#### 概要（Parse）

- Facebookが買収した。
- mBaaSといえば、Parseみたいなところがあった。
- Parseサービスの終了が発表され、2017/01/28まで利用可能。

#### 参考（Parse）

- 個人のスマホアプリ開発者がParseを使うべき15の理由 - Qiita\
  https://qiita.com/koyopro/items/b9891aa7bb596b958d7e

### SaaS

mBaaSと言うより、SaaSの寄せ集めと言う感じ。

#### AWS Mobile Service

普段、AWSを使っているなら最適

https://aws.amazon.com/jp/products/

- Amazon DynamoDB（NoSQL）
- Amazon S3（ストレージ）
- Amazon Cognito（IDMaaS）
- Amazon SNS（プッシュ通知）
- AWS Lambda（イベント駆動型）

#### Microsoft Azure

普段、Azureを使っているなら最適

https://azure.microsoft.com/ja-jp/services/

- Azure DocumentDB（NoSQL）
- Azure Storage（ストレージ）
- Azure Active Directory（IDMaaS）
- Azure Notification Hubs（プッシュ通知）
- Azure Functions（イベント駆動型）

#### Google Cloud Platform(Cloud Endpoints)

普段、GCPを使っているなら最適\
[Firebase](#firebase)への移行が促されている機能もある。

https://cloud.google.com/products/

- Google Cloud Datastore（NoSQL）
- Google Cloud Storage（ストレージ）
- Google Cloud Identity（IDMaaS）
- Google Cloud Messaging（プッシュ通知）
- Google Cloud Functions（イベント駆動型）

> **補足（最新化）**\
> 上記のサービス名には、その後に改称・統合されたものがある。
> Azure DocumentDB は Azure Cosmos DB に、
> Azure Active Directory は Microsoft Entra ID に、
> Google Cloud Messaging（GCM）は Firebase Cloud Messaging（FCM）に
> それぞれ移行した（[Android (FCM)](DNET_AndroidFCM) の「GCM廃止」を参照）。

### その他（サービス）

- kinvey
- Appiaries

#### 国産mBaaS

- Kii Cloud
  - MBaaS徹底入門――Kii Cloudでスマホアプリ開発：連載｜gihyo.jp … 技術評論社\
    http://gihyo.jp/dev/serial/01/mbaas

- Milkcocoa
- GMO mBaaS
- Nifty Cloud mobile backend（現・ニフクラ mobile backend）

## OSS

- BaasBox
- Apache Usergrid

### 参考（OSS）

- オープンソースMBaaS「BaasBox」を使ってみる(1)\
  インストールからログインまで - Qiita\
  https://qiita.com/ritou/items/ec8f39ca274e2d5e7b8b

- オープンソースMBaaS「Apache Usergrid」を使ってみる(1)\
  インストールからログインまで - Qiita\
  https://qiita.com/ritou/items/0cd4b4a1750ec854b588

## プロダクト

- NECモバイルバックエンド基盤 デベロッパー マニュアル\
  https://nec-baas.github.io/baas-manual/latest/developer/

## 参考

- mBaaS比較\
  https://intheweb.io/compare-mbaas/

- mBaaSまとめてみた - Qiita\
  https://qiita.com/osamu1203/items/d7d2206cc079092d07c4

- アプリ開発を強力サポート！\
  BaaSの基礎とおすすめサービス10選 | Tech2GO\
  https://blog.codecamp.jp/baas

- Parse.com 終了に伴うmBaaS業界の変化\
  BACKEND AS A SERVICE mbaas BLOG\
  http://blog.mb.cloud.nifty.com/entry/10852

- アプリのバックエンドサービス（BaaS等）のまとめ\
  見積書の書き方チェックリスト「ミツモリスト」\
  https://www.misoca.jp/mlist/article/baas/

- モバイル開発 - MBaaS プラットフォームを使用したモバイル開発の高速化\
  https://msdn.microsoft.com/ja-jp/magazine/mt707530.aspx

> **移行メモ**
>
> - Parse の説明の「mBaas」は「mBaaS」の誤記のため修正した。
> - 本文の無い見出し（「kinvey」「Appiaries」「BaasBox」「Apache Usergrid」）は
>   箇条書きにまとめた。
> - 同名の見出し（「その他」「参考」「概要」）が複数あり GitHub Wiki で
>   アンカが衝突するため、括弧で文脈を補って一意にした。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, mBaaS, BaaS, Firebase, Parse, スマホ, クラウド, 認証基盤, プッシュ通知
