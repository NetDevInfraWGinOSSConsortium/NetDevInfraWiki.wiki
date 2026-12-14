# Private-Use URI Scheme Redirection

- [戻る](DNET_InterAppCommunication)
  - Private-Use URI Scheme Redirection（本ページ）
  - [Claimed Https Scheme URI Redirection](DNET_ClaimedHttpsSchemeURI)
  - Loopback Interface Redirection（[アプリケーション間通信](DNET_InterAppCommunication)の該当節を参照）

## 概要

- 任意の一意のスキームで、ホストを指定せず動作する。
- 一般的には、カスタムURLスキームと呼ばれる。
- アプリの特定の画面に遷移(遷移先のアプリ側で実装が必要です)させることのできるリンク
- myapp:// のような、固有の Private-Use URL Schemeを実装することで、これを実現できる。
- Private-Use URL Schemeが設定されたアプリが事前にインストールされていることが前提になる。

## 詳細

### テスト用ページ

- テスト用ページ（`https://www.osscons.jp/jo5v2ne7n-537/`）

## 参考

- カスタムURLスキームを使ったアプリ間連携 | 株式会社クロノス\
  http://www.kronos.jp/technologies/knowledge/knowledge-7/528.html

### Android

- 【Android】はじめてのカスタムURLスキーム : アシアルブログ\
  http://blog.asial.co.jp/1415

- WebブラウザでURLリンクをクリックした際にアプリケーションを\
  起動する (暗黙的インテントの受信) - Android プログラミング\
  https://www.ipentec.com/document/document.aspx?page=android-start-application-at-url-link-click-on-web-browser

- 他のアプリからのアクティビティの開始を許可する | Android Developers\
  https://developer.android.com/training/basics/intents/filters.html?hl=ja

### iOS

- [iOS] ディープリンク（Custom URL Scheme）でアプリを起動する ｜ Developers.IO\
  https://dev.classmethod.jp/smartphone/ios-custom-url-scheme/

> **移行メモ**
>
> - 元 Wiki では見出しそのものがリンクになっていた箇所（「テスト用ページ」）は、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - リンク先が未移行のページは、移行先のファイル名を
>   `` `DNET_○○.md` `` の形で示し TODO.md に登録した。

---

Tags: 移行, Private-Use URI Scheme, カスタムURLスキーム, ディープリンク, Android, iOS, アプリ間連携
