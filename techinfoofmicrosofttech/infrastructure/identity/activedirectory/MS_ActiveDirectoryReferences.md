# Active Directory（参考情報）

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [ドメイン サービス (AD DS)](MS_ADDS)
  - Active Directory（参考情報）
  - [Active Directory（概要）](MS_ActiveDirectoryOverview)
  - [Active Directory（用語）](MS_ActiveDirectoryTerms)

## 概要

[Active Directory](MS_ActiveDirectory) を学習するための外部資料をまとめたページ。

> **移行メモ**: 元 Wiki のリンク集は 2000 年代〜2010 年代前半に収集されたもので、
> **@IT（`atmarkit.co.jp/fwin2k/...`）、ITpro（`itpro.nikkeibp.co.jp`）、
> TechNet ライブラリ（`technet.microsoft.com`）、MSDN（`msdn.microsoft.com`）、
> Microsoft Virtual Academy の URL は現在ほぼ全てリンク切れ**である
> （TechNet / MSDN は Microsoft Learn に統合、ITpro は日経 xTECH に移行、
> MVA は 2019 年に終了）。
>
> このため、本ページでは
> **①現行の一次情報（Microsoft Learn）を先頭に置き、
> ②元 Wiki の連載リストは「何が扱われていたか」の索引として残す**
> という形に再構成した。個別記事の URL は原則として省略している。

## 一次情報（現行）

- [Active Directory ドメイン サービス - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows-server/identity/ad-ds/active-directory-domain-services)
  - [AD DS の設計と計画](https://learn.microsoft.com/ja-jp/windows-server/identity/ad-ds/plan/ad-ds-design-and-planning)
  - [AD DS の展開](https://learn.microsoft.com/ja-jp/windows-server/identity/ad-ds/deploy/ad-ds-deployment)
  - [AD DS の管理](https://learn.microsoft.com/ja-jp/windows-server/identity/ad-ds/manage/component-updates/ad-ds-simplified-administration)
- [Active Directory のセキュリティ保護に関するベスト プラクティス - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows-server/identity/ad-ds/plan/security-best-practices/best-practices-for-securing-active-directory)
- [ActiveDirectory PowerShell モジュール - Microsoft Learn](https://learn.microsoft.com/ja-jp/powershell/module/activedirectory/)
- [Microsoft Entra ID（旧 Azure AD）のドキュメント](https://learn.microsoft.com/ja-jp/entra/identity/)

### 用語・概要

- [Active Directory - Wikipedia](https://ja.wikipedia.org/wiki/Active_Directory)
- 本 Wiki 内：[Active Directory（概要）](MS_ActiveDirectoryOverview)、
  [Active Directory（用語）](MS_ActiveDirectoryTerms)

## 書籍

- Windows Server 2008 パーフェクトガイド Active Directory
- ひと目でわかる Microsoft Active Directory Windows Server 2008 版（マイクロソフト公式解説書）

> **補足（最新化）**: 上記はいずれも Windows Server 2008 世代の書籍である。
> 現行バージョンを学ぶなら、Microsoft Learn の
> [Windows Server ラーニング パス](https://learn.microsoft.com/ja-jp/training/browse/?products=windows-server)
> や、Entra ID との連携を扱った書籍を併読するとよい。

## 連載記事（索引）

以下は元 Wiki が収集していた連載の索引である（URL はリンク切れのため省略）。\
同等の内容は上記 Microsoft Learn で参照できる。

### ＠IT（Windows Server Insider）

- **NT 管理者のための Active Directory 入門**（全 6 回）\
  アカウント管理、アカウント登録のコツ、移行の予備知識、DNS の仕組み、OU、障害からの回復。

- **管理者のための Active Directory 入門**（全 8 回、2002〜2003 / 伊藤 将人）\
  ディレクトリ サービスとは → ディレクトリ管理 → 用語集（前編・後編）→\
  導入準備（前編・後編）→ 導入 → 導入後の作業。

- **改訂 管理者のための Active Directory 入門**（Windows Server 2003 対応改訂版、2006）\
  上記の 2003 対応版。機能レベル、DNS 階層の 3 パターン、GC サーバと 2 台目の DC の追加などを追補。

- **Windows Server 2008 / 2008 R2 / 2012 の新機能解説**\
  複数パスワード ポリシー、ディレクトリ アクセス監査、RODC とパスワード複製、\
  Web サービス ベースのアーキテクチャ、AD ごみ箱、オフライン ドメイン参加、\
  PowerShell モジュール、管理されたサービス アカウント、\
  Active Directory 管理センター、AD の仮想化対応。

- **グループ・ポリシーのしくみ**（全 7 回）\
  システム ポリシー → グループ ポリシーとは → 設定ファイル → 適用 →\
  Active Directory におけるグループ ポリシー → リンクの継承と優先度／フィルタ → GPMC。\
  本 Wiki 内：[グループ・ポリシー](MS_GroupPolicy)

### ITpro（現 日経 xTECH）

- **Active Directory 活用術**\
  認証一元化と設定の一括配布、仮想マシン環境での検証、アクセス権設定、\
  セキュリティ対策、クライアント PC の管理。

- **完成度を増した Active Directory**（全 4 回）\
  基本設計は不変 → 設計編（ドメイン名やフォレスト構造の後からの変更）→\
  展開編（互換モード）→ 運用編。

- **初歩から理解する Active Directory**（全 8 回）\
  ディレクトリ サービス → DNS → 論理構造 → サイトと GC →\
  新規構築 → サイトと GC の構築 → OU の管理委任 → グループ ポリシー。

### ITmedia

- **Windows 2000 ネットワーク解剖 〜信頼関係と認証〜**\
  ドメイン ツリーとフォレスト／サイトの分割とログオンの挙動／NT DC との混在環境。

- **Windows 2000 時代の DNS 展開作法**（全 11 回）\
  NetBIOS による名前解決 → DHCP と WINS → DNS の概要 → 委任と内部ルート →\
  Active Directory と DNS → Dynamic DNS → 名前解決方法の選択 →\
  MS DNS 単独構成 → BIND との相互運用 → NT ドメインとの相互運用。

- **検証値に基づく Active Directory ドメインの設計**（全 2 回）\
  ディレクトリ容量の見積もり（オブジェクト／属性の容量、容量が縮小されない理由）、\
  複製トラフィックから見たドメイン設計（低速 WAN 回線でのサイト分割、複製トラフィックの見積もり）。

- **真・ディレクトリサービス入門**（全 7 回）\
  ディレクトリとは → なぜディレクトリ サービスか → 利用形態 →\
  支えるテクノロジ群（X.500 / [LDAP](MS_LDAPDirectorySearch) / [Kerberos](MS_KerberosAuthentication) /\
  SSL / デジタル署名 / 暗号化 / 時刻同期）→ 構築時の考慮点 → 製品比較 → まとめ。\
  本 Wiki 内：[ディレクトリ サービス](MS_DirectoryService)

### マイナビニュース

- **【連載】にわか管理者のための Active Directory 入門**（全 100 回）\
  構成要素・ドメイン設計から、機能レベル、RODC、ユーザー／グループ／OU の管理、\
  グループ ポリシー（GPMC・管理用テンプレート・セキュリティ テンプレート）、\
  操作マスタ（FSMO）、障害復旧、信頼関係、サイト設計、ドメイン名変更（RENDOM）、\
  移動ユーザー プロファイル、Server Core での操作まで網羅した長期連載。

### ASCII.jp

- **Windows Server で学ぶサーバ OS 入門**\
  ディレクトリ サービスの理解／フォレスト・ドメイン・ツリー／アカウントとグループ／\
  [機能レベル](MS_ActiveDirectoryFunctionalLevel)／AD の構築と削除／認証と承認の違い／\
  [グループ ポリシー](MS_GroupPolicy)とその適用順序／\
  [DC の冗長構成](MS_DCRedundancy)と追加時のトラブル対策／\
  遠隔地拠点での運用とブランチ オフィス／DFS／IIS の認証機能との連携。

### スライド資料

- SlideShare（安納 順一 氏「はじめての Windows Server」、\
  知北 直宏 氏「おさらい Active Directory」「おさらいグループポリシー」\
  「Active Directory の移行」「Active Directory のセキュリティ対策」など）

## Active Directoryに関連する技術

- [ディレクトリ サービス](MS_DirectoryService)
- [DNS](MS_DNSServer)
- [LDAP](MS_LDAPDirectorySearch)
- [ケルベロス認証](MS_KerberosAuthentication)システム

### Windowsネットワーク

- [DHCP](MS_NetworkBasics)
- [WINS](MS_WindowsNetworking)

---

Tags: Active Directory
