# ケルベロス認証

- [戻る](MS_FrontPage) > [インフラストラクチャ](Infrastructure) > [ドメイン サービス (AD DS)](ADDS)
  - ケルベロス認証

※ 元 Wiki の「戻る」は 認証基盤（`AuthenticationInfrastructure.md`）、[Windows](Windows)、
[ドメイン サービス (AD DS)](ADDS) の 3 つ。

## 概要

ケルベロス認証（Kerberos Authentication）

- クライアント・サーバ間のネットワーク認証方式の一つ。
- [Active Directory](ADDS)で[ドメイン アカウント](DomainAccount)を使用しシングルサインオンを提供する。
- MITのAthenaプロジェクトによって開発され、RFCで規定されている。
  - [RFC 1510](https://www.ietf.org/rfc/rfc1510.txt)（Kerberos V5、現在は RFC 4120 に置き換え）
  - [RFC 4120](https://www.ietf.org/rfc/rfc4120.txt)
  - [RFC 4121](https://www.ietf.org/rfc/rfc4121.txt)

## 用語

### KDC : Key Distribution Center

- [Active Directory（以下、ADと略す）のドメイン コントローラ](ADDS)に同梱される。
- クライアント・サーバから見て第3者であるKDCを介してユーザとホストが互いに相互認証する。
  - 2者間認証は行わず、3者間認証を行う。
  - KDCは
    - 認証と暗号化用の鍵の配布を行う鍵管理センタ。
    - 各参加者とそれぞれ秘密の鍵（暗号鍵）を共有する。
    - 下記の3つのサーバ機能を持っている。

#### AS : Authentication Server

認証サーバー機能。ユーザーからの認証を受け付ける。

#### TGS : Ticket Granting Server

チケット交付サーバー機能。各サーバーを利用するためのチケットを発行する。

#### KDB : Kerberos Database Server

ケルベロスDBサーバー機能。

- 各ユーザの認証情報や、共通鍵などを保存する。
- 内部的に[ディレクトリ サービス](DirectoryService)などが利用される。

### その他の用語

#### TGT : Ticket Granting Ticket

- チケット発行のための大もとのチケット。
- TGTは以下を含む。
  - [AS](#as--authentication-server)とユーザ間で共有する… ASキー
  - [TGS](#tgs--ticket-granting-server)とユーザ間で共有する… TGSチケット / TGSキー

#### レルム : realm

- ケルベロスで管理される範囲を示す（ADであればドメインのこと）。
- ≒ 全て大文字で記載されたドメイン名

#### プリンシパル : principals

レルム内で管理されるユーザ、ホスト、サービス

- ユーザ プリンシパル
  - ユーザ名@レルム
  - ユーザ名/グループ名@レルム
- ホスト プリンシパル
  - ホスト名/FQDN名@レルム
- サービス プリンシパル（[SPN](SPN)）
  - サービス名/FQDN名@レルム
- Kerberosチケット交付サービスプリンシパル

## 詳細

### シーケンス

#### (1) ユーザー

[ドメイン アカウント](DomainAccount)を KDC-[AS](#as--authentication-server) に送信する。

#### (2) KDC-AS

- ドメイン アカウントを認証する。
- ユーザーに対してASキーで暗号化したTGTを発行する。

#### (3) ユーザー

- TGTをASキーで復号化して、TGSキーとチケットを取得。
- TGSチケットに情報を付与してTGSキーで暗号化する。
- コレを用いて、KDCのTGSに対して証明書（チケットとセッション鍵）の発行を依頼する。

#### (4) KDC-TGS

- TGSキーでTGSチケットを取り出す。
- ユーザーを認証し、KDBの共通鍵で暗号化された証明書（チケットとセッション鍵）を発行する。

#### (5) ユーザー

- 証明書をKDBの共通鍵で復号化し証明書（チケットとセッション鍵）を取り出す。
- チケットにクライアント情報を付与し、認証チケットとする。
- 認証チケットをセッション鍵で暗号化して、アクセス先のサーバへ提出する。

#### (6) サーバー

- 認証チケットをセッション鍵で復号化する。
- これを、更にKDBの共通鍵で復号化する。
- ユーザーを識別してアクセスを許可する。

> **移行メモ（正誤）**: 上記シーケンスの (4)〜(6) で「KDBの共通鍵」としている鍵は、
> 正確には **アクセス先サービス（サーバー）とKDCが共有する長期鍵**（サービス アカウントの鍵）。
> サービス チケットはこの鍵で暗号化されるため、
> クライアントはチケットの中身を復号できず、そのままサーバーへ提示する。
> したがって (5) の「証明書をKDBの共通鍵で復号化し」は、
> 正しくは「TGSキーで包まれた外側だけを復号し、サービス チケットは復号せずそのまま提示する」。
> 原文はKDCの内部鍵をまとめて「KDBの共通鍵」と表現したものと解される。

### 構築手順

#### 概要

- WWWクライアントとWWWサーバをドメインに追加
- WWWクライアント側、ブラウザを構成
  - 統合 Windows 認証の有効化
- WWWサーバ側、IIS（`IIS.md`）を構成
  - 統合 Windows 認証の有効化
  - [SPN](SPN)をIISのマシン上に登録（IISでは暗黙的に行われるもよう）
- ドメイン、[Active Directory](ActiveDirectory)を構成
  - 委任の資格情報を持つすべてのコンピュータで委任を有効にする
- アプリケーションサーバ、ASP.NET（`ASPNET.md`）側を構成
  - 統合 Windows 認証の有効化
  - [委任](Delegation)を行う場合は偽装（サービス・タスク系のアカウント問題: `ServiceAndTaskAccountIssues.md`）を設定

#### 参考

- 設定方法
  - [認証を委任する場合の ASP.NET アプリケーションの構成方法](https://learn.microsoft.com/ja-jp/troubleshoot/developer/webapps/aspnet/development/configure-asp-net-delegation)
  - [IIS で Kerberos を利用する方法](https://www.keicode.com/iis/iis-kerberos.php)
- 確認方法
  - [IdM実験室: Kerberos 認証の設定を確認する](https://idmlab.eidentity.jp/2012/11/kerberos.html)

### 複数ドメインを跨るSSO

#### 信頼関係

ドメイン間のフォレストの信頼関係を設定する必要がある\
（Active Directory（概要）: `ActiveDirectoryOverview.md`）。

#### FIM/MIM

- FIM/MIM（`FIMMIM.md`）などの統合ID管理ソリューションの、プロビジョニング機能を使用して、\
  異なるドメインで同じアカウントを使用して認証可能（ただし、OSSにならない）。
- クレームベース認証（`ClaimsBasedAuthentication.md`）を使用するという手段も有効（こちらはSSOになる）。

> **補足（最新化）**: FIM は 2021年、MIM 2016 も延長サポートが 2029年1月までとされている。
> 現在の統合 ID 管理は Microsoft Entra ID Governance が後継。

## 参考

- [Insider's Computer Dictionary [Kerberos] － ＠IT](https://atmarkit.itmedia.co.jp/icd/root/11/87736911.html)
- [Kerberos 認証の概要 - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows-server/security/kerberos/kerberos-authentication-overview)
- 3 Minutes Networking 補講 Kerberos(1)〜(5)
  - [(1) プリンシパルとレルム](http://www5e.biglobe.ne.jp/%7eaji/3min/ex/sup04.html)
  - [(2) 鍵配布センター](http://www5e.biglobe.ne.jp/%7eaji/3min/ex/sup05.html)
  - [(3) チケット](http://www5e.biglobe.ne.jp/%7eaji/3min/ex/sup06.html)
  - [(4) KDCセキュリティ](http://www5e.biglobe.ne.jp/%7eaji/3min/ex/sup07.html)
  - [(5) クロスレルム認証](http://www5e.biglobe.ne.jp/%7eaji/3min/ex/sup08.html)

### 関連

- ベース クライアント セキュリティ モデル（`BaseClientSecurityModel.md`）
- [SPN](SPN)
- [委任](Delegation)
- [ドメイン アカウント](DomainAccount)

---

Tags: IT国際標準, Windows, 認証基盤
