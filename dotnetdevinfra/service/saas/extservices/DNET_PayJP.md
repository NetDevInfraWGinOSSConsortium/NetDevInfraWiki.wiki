# PAY.JP

- 戻る（[オンライン決済サービス](DNET_OnlinePaymentService)）
  - [Stripe](DNET_Stripe)
  - [WebPay](DNET_WebPay)
  - PAY.JP（本ページ）
  - LINE Pay（[LINE](DNET_LINE)の該当節を参照）

## 概要

https://pay.jp/

[EC基盤「BASE」](https://thebase.in/)という上モノの基盤となっており、\
同じ会社によって運営されている。\
2015/9/7にローンチし、2016/10月時点で、\
30万店舗のマーケットと20万IDの決済が結びついた状態にあるらしい。

## 基本

### 仕組み

- 大枠は、WebPayと同じと思われる。
- 2017/6に店子運営の決済代行機能（ユーザー間決済機能）が追加された。

### サインアップ・ログイン

https://pay.jp/

### WebAPIの認証

以下が、WebAPIの認証機構（基本的に基本認証を使用する）。

#### 秘密鍵と公開鍵

- PAY.JP - クレジットカード決済サービス\
  https://pay.jp/d/settings

で、以下の4つの鍵を取得可能。

- テスト
  - テスト秘密鍵（sk_test_xxx...）
  - テスト公開鍵（pk_test_xxx...）

- 本番
  - 本番秘密鍵（sk_live_xxx...）
  - 本番公開鍵（pk_live_xxx...）

基本的に、

- 秘密鍵は、サーバー側で使用する。
- 公開鍵は、露見しうる、クライアント側で使用する。\
  （公開鍵には、トークン化する権限しか無い）

#### 認証方法

- PAY.JP API リファレンス > Introduction > 認証\
  https://pay.jp/docs/api/

## 参考

### ニュース

- BASEがオンライン決済サービス「PAY.JP」を開始、\
  EC事業者をメインターゲットに | TechCrunch Japan\
  http://jp.techcrunch.com/2015/09/07/base-launch-pay-jp/
- ASCII.jp：Eコマースプラットフォーム「BASE」、Apple Payに対応\
  http://ascii.jp/elem/000/001/226/1226262/
- テクロコ、Eコマースプラットフォーム「BASE」が開始する\
  ローカル特化型プロジェクト「&BASE」のオフィシャルパートナーに就任\
  ～Webマーケティング支援のクラウドソーシング「Draft」を通じた地域の経済活動活性化を実現～\
  https://www.techloco.co.jp/news/release/176
- 「BASE」が日本全国のEC活性化を支えるローカル特化型プロジェクト「&BASE」を\
  開始オフィシャルパートナー向けセミナー第一弾を福岡で開催！ | BASE, Inc.\
  https://binc.jp/news/pr_20160929/
- EC基盤「BASE」と決済サービス「PAY.JP」運営のBASEが\
  15億円の資金調達、今後は金融領域強化へ | TechCrunch Japan\
  http://jp.techcrunch.com/2016/10/13/base-raised/

### 検証

- BASEでネットショップ店長歴7年の私がお店を開いて検証してみた | ヨッセンス\
  http://yossense.com/base-start/
- 無料で一番簡単にネット販売できる方法「BASE」は評判どおり凄いのか？\
  http://websae.net/base-20150721/
- BASEでネットショップを始めて1ヵ月！「BASEは売れない」は本当か？\
  ひと月の売り上げや売り方、商品ラインナップをご紹介 - 名古屋で暮らす\
  http://www.kikkafe.nagoya/entry/2016/09/24/013219

> **移行メモ**
>
> - 「認証方法」のリンク先は、日本語のフラグメント（`#認証`）を含む URL のため、
>   ページの URL に置き換えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, 決済, オンライン決済サービス, PAY.JP, BASE, クレジットカード決済, WebAPI, 秘密鍵, 公開鍵
