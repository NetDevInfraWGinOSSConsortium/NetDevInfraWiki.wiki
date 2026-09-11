# Claimed Https Scheme URI Redirection

- [戻る](DNET_InterAppCommunication)
  - [Private-Use URI Scheme Redirection](DNET_PrivateUseURIScheme)
  - Claimed Https Scheme URI Redirection（本ページ）
  - Loopback Interface Redirection（[アプリケーション間通信](DNET_InterAppCommunication)の該当節を参照）

## 概要

- [Private-Use URI Scheme Redirection](DNET_PrivateUseURIScheme)（カスタムURLスキーム）に代わる新しい方式。
- AndroidではApp Links、iOSではUniversal Linksと呼ばれる。
- iOS9 および Android 6.0 (API level 23) 以上で利用可能。
- http://, https://で可能（アプリが未インストールの場合、通常通りWebページが開く）。
- エンタイトルメント、ホストされたファイル（apple-app-site-association）が必要。

## 詳細

### テスト用ページ

- [テスト用ページ](https://www.osscons.jp/jo5v2ne7n-537/)

## 参考

### Android

App Links

- Handling Android App Links | Android Developers\
  https://developer.android.com/training/app-links/index.html

### iOS

Universal Links

- URLスキーム・独自ディープリンク実装に代わる、Universal Links(iOS 9で導入)でより良いUXを実現 - Qiita\
  https://qiita.com/mono0926/items/2bf651246714f20df626
- Universal Linksを試してみました。関連づけファイル(apple-app-site-association）はS3に置きました。 ｜ Developers.IO\
  https://dev.classmethod.jp/smartphone/universal-links/

> **移行メモ**
>
> - 元 Wiki では見出しそのものがリンクになっていた箇所（「テスト用ページ」）は、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - 「戻る」の並びにある「Claimed Https Scheme URI Redirection」は自ページのため、
>   その旨を補ってプレーン・テキストとした。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, Claimed Https Scheme, App Links, Universal Links, ディープリンク, Android, iOS, apple-app-site-association
