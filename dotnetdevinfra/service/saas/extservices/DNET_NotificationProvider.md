# 通知プロバイダ

- 戻る
  - [mBaaS](DNET_mBaaS)
  - [SaaS設計のポイント](DNET_SaaSDesignPoints)

## 概要

通知プロバイダについてまとめた。

## 詳細

### メール送信

- [メール送信](DNET_MailSending)

ユーザのE-Mailアドレスに通知がくる。

以下で使用される。

- E-Mail confirmation
- Password Reset
- two-factor authentication (2 要素認証)

### SMS送信

- [SMS送信](DNET_SMSSending)

ユーザのスマホ・携帯電話に通知がくる。

以下で使用される。

- TEL No confirmation
- two-factor authentication (2 要素認証)

### プッシュ通知

- [プッシュ通知](DNET_PushNotification)

ユーザの特定の"スマホアプリ"に通知がくる。

以下で使用される。

- two-factor authentication (2 要素認証)
- その他、各種お知らせ。

"スマホアプリ"が対象になるので、

上記の二つ

- [メール送信](#メール送信)
- [SMS送信](#sms送信)

と異なり、

- Authorization Server側ではなく、
- Resource Server側に実装する。

> **移行メモ**
>
> - 元 Wiki では見出しそのものが他ページへのリンクになっていたが、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替えた。
> - リンク先が未移行のページは、移行先のファイル名を
>   `` `DNET_○○.md` `` の形で示し TODO.md に登録した。

---

Tags: 移行, 通知プロバイダ, メール送信, SMS送信, プッシュ通知, 2要素認証, mBaaS
