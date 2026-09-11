# IFTTT

- 戻る
  - [Wio Node](DNET_WioNode)
  - [複数のWebサービスを連携させるツール](DNET_WebServiceIntegrationTools)

## 概要

そもそも、IFTTTとは。

- if this then that略で、イフトと読む。
- Webサービスを、連結させて相互に情報のやり取りを可能にする。
- 多数のWebサービスに対応したレシピを提供している。

## 詳細

### レシピ

- レシピとは「きっかけ（if this）」と「行動（then that）」の組み合わせ。
- 「XXXの時に、YYYする。」というイベント処理を実装できる（if thisが、XXXの時、then thatが、YYYする）。

#### XXXの例

- 「Facebookで写真をタグ付けした時」
- 「Foursquareでチェックした時」

#### YYYの例

- 「テキストメッセージの送信」
- 「Facebookでステータスメッセージを作成」

### 認証

アプリケーション間連携で行う。

- IFTTTにサインアップ・サインイン
- 連携先のサービスで、IFTTTを連携する。

### Webhook

Webhookとの関係

- Webhookとはユーザー定義のHTTPコールバック
- [XXX](#xxxの例) → [YYY](#yyyの例)のインターフェイスに利用される。
- スプーフィング攻撃を回避するために、リクエストを認証する必要がある。

## 参考

- 便利すぎる連携サービス「IFTTT」とは何か、初心者向けに改めてご説明 | Tipstour\
  http://tipstour.net/website/9203

- 【保存版】今話題の『IFTTT』の使い方を分かりやすく解説するよ | かみあぷ – iPhoneひとすじ！\
  http://www.appps.jp/2074668/

- イッツコムのスマートホーム・サービスがIoT基盤の「IFTTT」に登録 - ケータイ Watch\
  http://k-tai.watch.impress.co.jp/docs/news/1058093.html

- IFTTT（イフト）で、Webhooksを使用した簡単に自動で\
  Lineにメッセージを送信する方法 | 株式会社AMG Solution\
  https://amg-solution.jp/blog/14267

- 作りながら覚える「IFTTT」レシピの使い方活用講座！（全5回） | hoomey\
  http://hoomey.net/ifttt_study_1/
  - 第1回 : まったく別々のWebサービスを連結する！？
  - 第2回 : IFTTTの出来ないことを知る！
  - 第3回 : 今、話題のIFTTTレシピ一挙公開！
  - 第4回 : iPhoneとIFTTTを活用してみる！
  - 第5回 : IFTTTでWebサービスを複数連結する！

### Wikipedia

- IFTTT\
  https://ja.wikipedia.org/wiki/IFTTT
- Webhook\
  https://ja.wikipedia.org/wiki/Webhook

### Qiita

- Webhookとは？\
  https://qiita.com/soarflat/items/ed970f6dc59b2ab76169
- IFTTTをcurlで操作\
  https://qiita.com/mbamba/items/c9ec0ffa9de35823e1d0

> **補足**：IFTTT の「レシピ」は 2016 年の刷新で
> 「アプレット（Applet）」という名称に変わっている。

> **移行メモ**
>
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替えた。
> - リンク先が未移行のページは、移行先のファイル名を
>   `` `DNET_○○.md` `` の形で示し TODO.md に登録した。

---

Tags: 移行, IFTTT, Webhook, レシピ, アプレット, Webサービス連携, IoT
