# メール送信

- 戻る（[通知プロバイダ](DNET_NotificationProvider)）

## 概要

所謂一つのE-Mail。ユーザのE-Mailアドレスに通知がくる。

- ユーザID ＝ メアドにするケースが多く、通知の基本的な基盤として殆どのサービスで使用される。
- メール送信では、出先での２要素認証に対応できないので、\
  別途、[SMS送信](DNET_SMSSending)の[通知プロバイダ](DNET_NotificationProvider)を使用すると良い。

## 詳細

### プロトコル

#### SMTP

- [メール](MS_Mail)

が送信のプロトコル。

#### POP3

は受信のプロトコル。

#### 技術的な脆弱性

- [SC：脆弱性](DNET_SecurityVulnerabilities)の該当節（電子メール）を参照。

### テスト方法

- [Gmail](#gmailを使用した例)などを使用して簡単にテストできる。
- 社外サービスを使用できないようなClosed環境の場合、自前でSMTPサーバを構築する必要がある。

### 大量配信

- [メール](MS_Mail)の該当節を参照。

## 参考

- SSL/TLSを使用してSMTPでメールを送信する: .NET Tips: C#, VB.NET\
  http://dobon.net/vb/dotnet/internet/smtpssltls.html

### Gmailを使用した例

- c#でgmailを利用してメールを送るだけのプログラム - 39Si\
  http://inner2.hatenablog.com/entry/2014/12/02/232518
- C#でGmailからメールを送信する - いてづきブログ\
  http://iteduki.hateblo.jp/entry/2013/09/03/152644

> **移行メモ**
>
> - 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所
>   （「SMTP」「技術的な脆弱性」「大量配信」）は、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [メール](MS_Mail) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, 通知, メール送信, SMTP, POP3, Gmail, 大量配信, 通知プロバイダ
