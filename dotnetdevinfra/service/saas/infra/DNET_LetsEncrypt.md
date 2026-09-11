# Lets’s Encrypt

- [戻る](DNET_SaaSDesignPoints)

## 概要

多くの場合、サイト構築にSSLが必要になるので、[Lets’s Encrypt](https://letsencrypt.jp/)について調査してみた。

## 詳細

### 特徴

#### ドメイン認証までしか行わない。

ドメイン認証までしか行わない事の問題。

- 暗号化は行われる。
- 認証はドメインレベルのみ行われる。

#### その他の制限事項

- 有効期限が発行から３ヶ月
- 証明書を定期的に自動更新する仕組みを導入する必要がある。

#### Lets’s Encrypt のパトロン企業

- 以下の問題で、

  - UID & PWD 認証のアカウント使い回し問題。
  - 非暗号化サイトからアカウントが抜かれる。

  > 自サイトも被害に合わないように、\
  > 非暗号化サイトを根絶するための動きである模様。

- 参考
  - Current Sponsors - Let's Encrypt - Free SSL/TLS Certificates\
    https://letsencrypt.org/sponsors/

### IISで自動更新

Windowsで動作するLet's Encrypt クライアントソフトウェア。

#### letsencrypt-win-simple

コチラは、[win-acme](#win-acme)の旧名とのこと。

#### win-acme

- IISマネージャーでサイトのバインディングにホスト名を入力しておく。
- 管理者モードで起動する（IISの設定を確認するため）。
- 「N: Create certificate (default settings)」を選択する。
- 「1: Default Web Site (1 binding)」を選択する。
- 「1: ...ホスト名... (Site 1)」を選択する。
- 「Continue with this selection? (y*/n)」で、yを選択する。
- Terms of service（LET’S ENCRYPT SUBSCRIBER AGREEMENT）が出力される
- 「Open in default application? (y/n*)」で、yで確認する。
- 「Do you agree with the terms? (y*/n)」で、yで同意する。
- 「Enter email(s) for notifications about problems and abuse (comma-separated):」で、メアド入力。

- ...DNSレコードの検証を行う（ココでプライベートIPを設定してたのでNGに）。

## 参考

### 証明書のランク分け

[DV](#dvdomain-validation)では社名確認ができず、空目する問題もある。\
従って、[OV](#ovorganization-validation)以上を使用する必要がある。

#### DV（Domain Validation）

- [Lets’s Encrypt](https://letsencrypt.jp/)で取得可能。

- 実在性審査\
  なし。
  - 申請者がドメインを所有していることのみを審査
  - 組織が実在しているかの審査は実施しない。

- 効用
  - ページが暗号化される。
  - サブジェクト名に組織名が表示されない。

#### OV（Organization Validation）

- [Lets’s Encrypt](https://letsencrypt.jp/)で取得**不可能**。

- 実在性審査\
  実施。認証機関に発行してもらう。
  - 結構なお金を払い、
  - 様々な書類を提出する。
    - 第3者機関のデータベースや電話連絡などにより組織の実在性を審査。
    - 発行元によっては、帝国データバンクを使うと若干提出書類を減らせる。
  - 審査を受ける。

- 効用
  - DV（Domain Validation）の効用に加え、
  - 証明書のサブジェクト名に組織名が表示される。

#### EV（Extended Validation）

- [Lets’s Encrypt](https://letsencrypt.jp/)で取得**不可能**。

- 実在性審査\
  **厳格**に実施。認証機関に発行してもらう。

  - 世界共通で発行元による審査方法に差異が無く、\
    社会的信用の高い「[EV SSLガイドライン](https://cabforum.org/extended-validation/)」に基づく。
  - 結構なお金を払い、
  - 様々な書類を提出する。
    - [OV証明書](#ovorganization-validation)より更に厳格に組織の実在性を審査する。
    - 発行元によっては、帝国データバンクを使うと若干提出書類を減らせる。
  - **厳格**に審査を受ける。

- 効用
  - OV（Organization Validation）に加え、
  - ブラウザのアドレスバーに組織名が表示される。

#### 確認方法

- EV（Extended Validation）\
  アドレスバーに表示される組織名はそのまま確認できる。
- DV（Domain Validation）\
  サブジェクト名は、以下の手順を行なうことによって、ようやく確認できる。
  - ChromeでSSL証明書を確認する方法 | ChunkyNews\
    http://chunkynews.com/?p=76

### サイト

- GMOグローバルサインブログ > SSL/TLS証明書無料化は進むか？\
  ～Let's Encryptに見る無料SSL/TLS証明書の台頭とその注意点～\
  https://jp.globalsign.com/blog/2016/freessltls_letsencrypt.html

- TechRacho - Ruby on Rails と EPUBの電子書籍を扱うシステムやビューワ開発
  - Let’s EncryptがVerisignと棲み分けできる理由:SSL証明書の「DV、OV、EV」とは何か\
    https://techracho.bpsinc.jp/hachi8833/2016_09_23/26188
  - 続編: Let’s Encrypt・激安SSL・AWS Certificate Managerの比較と注意点\
    https://techracho.bpsinc.jp/hachi8833/2016_09_26/26324

- IISでLet's Encrypt を利用してSSLサイトを構築する\
  (letsencrypt-win-simple クライアントを利用)\
  https://www.ipentec.com/document/document.aspx?page=software-iis-ssl-certificate-using-lets-encrypt
  - https://github.com/Lone-Coder/letsencrypt-win-simple/releases

- win-acme を利用してIISでLet's Encrypt を\
  利用したSSLサイトを作成する - Windows Server Tips\
  https://www.ipentec.com/document/software-iis-ssl-certificate-using-win-acme
  - https://github.com/win-acme/win-acme/releases

- 【無料SSL】Let’s EncryptでIIS上にSSLサイトをカンタン構築！\
  誰でもできるインストール方法を解説！ | エク短｜Extan.jp\
  https://extan.jp/?p=2076

> **補足**
>
> - ページ名の「Lets’s Encrypt」は元 Wiki のページ名ママ
>   （正しくは「Let's Encrypt」）。ページ名のため変更していない。
> - EV 証明書の「アドレスバーに組織名が表示される」（EV インジケータ）は、
>   Chrome 77 / Firefox 70（2019 年）以降、アドレスバーからは削除されており、
>   証明書の詳細でのみ確認できる。
> - Let's Encrypt は 2025 年から証明書の有効期間 6 日のオプションも提供している
>   （既定は引き続き 90 日）。

> **移行メモ**
>
> - `&color(red){...};` による赤字強調は、太字に置き換えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替えた。

---

Tags: 移行, Let's Encrypt, SSL/TLS証明書, ACME, win-acme, DV, OV, EV, IIS, 無料SSL
