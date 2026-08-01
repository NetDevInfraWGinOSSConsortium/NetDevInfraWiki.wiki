# ライトウェイト ディレクトリ サービス (AD LDS)

- [TOP](MS_FrontPage) > [インフラストラクチャ](Infrastructure) > [Windows OSの機能と役割](WindowsOSFeaturesAndRoles) > [Active Directory](ActiveDirectory) > [Active Directory（機能一覧）](ActiveDirectoryFeatures)
  - ライトウェイト ディレクトリ サービス (AD LDS)
  - [ドメイン サービス (AD DS)](ADDS)
  - [証明書サービス (AD CS)](ADCS)
  - [フェデレーション サービス (AD FS)](ADFS)
  - [Rights Management Services (AD RMS)](ADRMS)

## 概要

### LDAP（Lightweight Directory Access Protocol）

RFC 2251 で定義されている X.500 準拠の[ディレクトリ サービス](DirectoryService)に\
アクセスするためのプロトコル。

> **移行メモ（最新化）**: LDAP v3 の仕様は RFC 2251 で定義されていたが、
> 現在は **RFC 4510〜4519**（2006 年）に置き換えられている（RFC 2251 は廃止）。
> LDAP v3 のプロトコル本体は RFC 4511 である。

### ライトウェイト ディレクトリ サービス (AD LDS)

[LDAP](LDAPDirectorySearch) を使用したディレクトリ サービス機能を、\
[ドメイン サービス (AD DS)](ADDS)のインフラストラクチャに依存せずに提供するサービス。

> **移行メモ（正誤）**: 元 Wiki には
> 「LDAP を使用した Active Directory の AD DS の情報の検索や更新機能を提供するサービス」
> とあったが、これは**誤り**である。
> AD LDS は AD DS の情報にアクセスするための機能ではなく、
> **AD DS とは独立した、アプリケーション専用のディレクトリ ストア**である。
>
> - ドメイン、フォレスト、[DNS](DNSServer)、[FSMO](ActiveDirectoryFSMO) を必要としない。
> - 1 台のサーバー上に**複数インスタンス**を並立できる（それぞれ別ポート）。
> - ドメイン参加していないサーバーやワークグループ環境でも動作する。
> - スキーマをアプリケーションごとに自由に拡張できる
>   （AD DS のスキーマはフォレスト全体に影響するため気軽に拡張できない）。
>
> つまり「アプリケーションが必要とする ID 情報を、
> AD DS を汚さずに格納するための軽量ディレクトリ」という位置付けである。
> Windows Server 2003 では **ADAM（Active Directory Application Mode）** と呼ばれ、
> Windows Server 2008 で AD LDS に改称された。

### 用途

- ディレクトリ対応アプリケーションのデータ ストア\
  （アプリケーション固有の属性を AD DS のスキーマ拡張なしに保持する）。
- エクストラネットの認証ストア\
  （社外ユーザのアカウントを、社内の AD DS とは分離して管理する）。
- AD DS への移行前の検証環境。

なお、AD LDS 自体は Windows 認証（[Kerberos](KerberosAuthentication)）を提供しないため、\
Windows のログオン認証には利用できない。\
ユーザ認証は LDAP の simple bind、\
または AD DS ユーザのプロキシ バインドで行う。

## Active Directoryの属性型

[LDAPプロトコルでのディレクトリ・エントリ検索処理](LDAPDirectorySearch)を参照。

## 参考

- [AD LDS の概要 - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows-server/identity/ad-lds/active-directory-lightweight-directory-services-overview)
- [RFC 4511 - Lightweight Directory Access Protocol (LDAP): The Protocol](https://datatracker.ietf.org/doc/html/rfc4511)

---

Tags: Active Directory, 認証基盤, ディレクトリ サービス
