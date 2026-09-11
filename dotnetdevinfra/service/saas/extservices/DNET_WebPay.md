# WebPay

- 戻る（[オンライン決済サービス](DNET_OnlinePaymentService)）
  - [Stripe](DNET_Stripe)
  - WebPay（本ページ）
  - [PAY.JP](DNET_PayJP)
  - LINE Pay（[LINE](DNET_LINE)の該当節を参照）

## 概要

[WebPay](https://webpay.jp/)について調査してみた。

※ 既に[サービス終了](#サービス終了)している。

## 仕組み

以下を読み進めると解りそうだが、

- 開発者向け情報 | WebPay: 開発者向けクレジットカード決済サービス\
  https://webpay.jp/docs/introduction
  - 決済を行う
  - トークン決済
  - ・・・

先にテスト環境にサインアップしてダッシュボードの手順をこなしたほうが良さそう。

### サインアップしてテスト環境アカウント用の非公開鍵を取得

ここでは[テスト環境にサインアップ](#テスト環境)してテスト環境アカウント用の非公開鍵を取得する。

### カード情報の入力

https://webpay.jp/docs/checkout

CheckoutHelperというJavaScriptライブラリで\
顧客にカード情報を入力させそれをトークンに変換し課金を行なう。

CheckoutHelperと別のライブラリも用意されている模様。

- WebPay.js\
  https://webpay.jp/docs/payments_with_token#webpay-js

### すぐに課金する場合

https://webpay.jp/docs/api#charge_create

トークンを使用して上記のAPIを使用して課金する。

### 後で課金する場合

上記のトークンを顧客オブジェクトに変換しておいて後で課金する。

#### トークンを顧客オブジェクトに変換する。

https://webpay.jp/docs/api#customer_create

#### 顧客オブジェクトのIDを使用して課金する。

https://webpay.jp/docs/api#charge_create

customer（この課金で請求を行う既存の顧客のID）を指定する。\
＃customerかcardのどちらかが必須、両方は必要ない。

## API

RESTful API (JSON) で実装されている。

### 利用方法

色々な言語での実装が書かれているが、\
[curl(cURL)](MS_CurlCommand)をキャプチャして自分の使用する言語に落とし込めばいい。

### I/F仕様

- 上記の[curl(cURL)](MS_CurlCommand)のキャプチャでも確認できる。

- 以下の、ページで公開されている。

  > curl APIドキュメント | WebPay: 開発者向けクレジットカード決済サービス\
  > https://webpay.jp/docs/api

### テスト環境

- https://webpay.jp/#env

テスト環境にサインアップすると、ダッシュボードに遷移、

- ダッシュボード\
  https://webpay.jp/test/dashboard

#### ダッシュボードの手順を遂行

ダッシュボードでカード情報を入力して代替トークンを作成する。

- テスト環境で使用できるクレジットカードの情報\
  https://webpay.jp/docs/mock_cards

２つのAPIをテストする。

- [クレジットカードに課金を行う（Chargeを作成する）](#すぐに課金する場合)
- [顧客の情報を保存しておく（Customerを作成する）](#後で課金する場合)

#### テスト環境アカウント用の非公開鍵

なお、テスト環境にサインアップすると、APIドキュメントにも、\
テスト環境アカウント用の非公開鍵( test_secret_XXXXXX～ )が表示されるようになる。

- curl APIドキュメント\
  https://webpay.jp/docs/api

## サービス終了

### ニュース

- 「WebPay」サービスの終了について | LINE Corporation | ニュース\
  https://linecorp.com/ja/pr/news/ja/2016/1560

- LINE、決済API「WebPay」終了\
  昨年買収したばかりだが……「LINE Payに集中する」 - ITmedia NEWS\
  http://www.itmedia.co.jp/news/articles/1611/04/news061.html

- WebPay Service Closing FAQ - WebPay Engineering Blog\
  http://engineering.webpay.co.jp/2016/10/31/webpay-service-closing-faq/

### 移行先

- 「WebPay」サービスが終了 | かきしちカンパニー Web Magazine\
  http://www.webmagazine.kakisiti.co.jp/?p=800

- WebPayがサービス終了するので移行先を検討してみた - Innovator Japan Engineers' Blog\
  http://tech.innovator.jp.net/entry/migration_from_webpay

- WebPayがサービス終了！これからどの決済代行サービスを選べばいいのか？ | デジタルコンテンツ企画室\
  https://digitalcontent.tokyo/end-of-webpay/

- WebPayのサービス停止で移行先はどこにするべきか。 | クリーニング４０３（ヨンマルサン）\
  https://www.403.co.jp/topics/2016/11/27621.html

- WebPayから乗り換える国内の開発者向けクレジットカード決済の選び方 - Qiita\
  http://qiita.com/akinrt/items/0e56e3df972a207a5a49

- WebPayから乗り換える前にOmise、PAY.JP、StripeのAPIを比べてみよう - Qiita\
  http://qiita.com/akinrt/items/06e54683f6a6d07e8c1e

> **移行メモ**
>
> - 「以下を読み進めるを解りそうだが」→「読み進めると解りそうだが」に正した。
> - 「チャプチャ」→「キャプチャ」に正した（2 箇所）。
> - 元 Wiki の「戻る」の並びにあった「Web Pay」は、
>   ページ名に合わせて「WebPay」（本ページ）とした。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [cURLコマンド](MS_CurlCommand) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, 決済, オンライン決済サービス, WebPay, サービス終了, LINE Pay, cURL, RESTful API, トークン決済
