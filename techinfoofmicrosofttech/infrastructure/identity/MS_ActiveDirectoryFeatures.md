# Active Directory（機能一覧）

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows OSの機能と役割](MS_WindowsOSFeaturesAndRoles) > [Active Directory](MS_ActiveDirectory)
  - Active Directory（機能一覧）
  - [ドメイン サービス (AD DS)](MS_ADDS)

## 概要

社内 IT ガバナンスを強化する

## 詳細

### 標準技術

Active Directory では、インターネットの標準技術を採用しており、\
インターネットとの相互運用性を強化している。具体的には、以下の標準技術を採用している。

| 項番 | 機能 | 技術名 |
| --- | --- | --- |
| 1 | 名前解決 | [DNS](MS_DNSServer) |
| 2 | データベース | [ディレクトリ サービス](MS_DirectoryService)（X.500規格） |
| 3 | 情報検索 | [LDAP](MS_LDAPDirectorySearch) |
| 4 | 認証 | [Kerberos](MS_KerberosAuthentication) |

### ディレクトリ サービス

[ディレクトリ サービス](MS_DirectoryService)

### DNS

必須のインフラストラクチャ（[DNSサーバ](MS_DNSServer)）

- AD DS を使用すると、Active Directory 名前空間を既存の DNS 名前空間に統合できる。
- 組織に既存の DNS がある場合、AD DS の DNS 所有者は、\
  組織の DNS 所有者と共同で AD DS を既存のインフラストラクチャに統合する必要がある。

#### ゾーン情報の管理モード

| 種類 | 内容 |
| --- | --- |
| 標準プライマリ・ゾーン / 標準セカンダリ・ゾーン | 組織に既存の DNS がある場合。ゾーン転送による「シングル・マスター・レプリケーション」 |
| Active Directory統合ゾーン | AD DS に統合する場合。[Active Directory のレプリケーション](MS_ActiveDirectoryReplication)の仕組みで複製される |

※ Active Directory 統合ゾーンにすると、\
**どの DC でもゾーンを更新できる**（マルチマスタ）ほか、\
セキュリティで保護された動的更新が使えるという利点がある。

### ドメイン サービス (AD DS)

[ドメイン サービス (AD DS)](MS_ADDS)

### ライトウェイト ディレクトリ サービス (AD LDS)

[ライトウェイト ディレクトリ サービス (AD LDS)](MS_ADLDS)

### 証明書サービス (AD CS)

[証明書サービス (AD CS)](MS_ADCS)

### フェデレーション サービス (AD FS)

[フェデレーション サービス (AD FS)](MS_ADFS)

### Rights Management Services (AD RMS)

[Rights Management Services (AD RMS)](MS_ADRMS)

### 関係する機能

- 移動ユーザプロファイル
- 分散ファイル システム (DFS)（`MS_DFS.md`）

## Microsoft Azure Active Directory

[Microsoft Azure Active Directory](MS_AzureActiveDirectory)

## 参考

- [Active Directory ドメイン サービスの概要 - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows-server/identity/ad-ds/get-started/virtual-dc/active-directory-domain-services-overview)
- [Active Directory 統合 DNS ゾーン - Microsoft Learn](https://learn.microsoft.com/ja-jp/previous-versions/windows/it-pro/windows-server-2008-R2-and-2008/cc731204(v=ws.10))

---

Tags: Active Directory, 認証基盤, ディレクトリ サービス
