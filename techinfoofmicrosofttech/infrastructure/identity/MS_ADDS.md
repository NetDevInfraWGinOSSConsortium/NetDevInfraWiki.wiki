# ドメイン サービス (AD DS)

- 戻る（[インフラストラクチャ](MS_Infrastructure)、[Active Directory（機能一覧）](MS_ActiveDirectoryFeatures)）
  - [ディレクトリ サービス](MS_DirectoryService)
  - ドメイン サービス (AD DS)
  - [DNSサーバ](MS_DNSServer)
  - [LDAPプロトコルでのディレクトリ・エントリ検索処理](MS_LDAPDirectorySearch)

## 概要

Active Directory ドメイン サービス（AD DS）。\
[Active Directory（概要）](MS_ActiveDirectoryOverview)を参照。

### 基礎

- [Active Directory（用語）](MS_ActiveDirectoryTerms)
- [Active Directory（参考情報）](MS_ActiveDirectoryReferences)

## 詳細

### 導入

- [Active Directory（計画）](MS_ActiveDirectoryPlanning)
- [Active Directory（操作マスタ・FSMO）](MS_ActiveDirectoryFSMO)
- [Active Directory（機能レベル）](MS_ActiveDirectoryFunctionalLevel)

### 運用

- [Active Directory（レプリケーション）](MS_ActiveDirectoryReplication)
- Active Directory（バックアップ）（`MS_ActiveDirectoryBackup.md`）
- [Active Directory（正常性の確認）](MS_ActiveDirectoryHealthCheck)
- Active Directory（移行）（`MS_ActiveDirectoryMigration.md`）
  - AD移行の注意点（`MS_ADMigrationNotes.md`）
- [グループ・ポリシー](MS_GroupPolicy)
  - [グループポリシー設定リスト](MS_GroupPolicySettingsList)

### ディレクトリ サービス

[ディレクトリ サービス](MS_DirectoryService)としての側面。

#### 登録できるオブジェクト

- 組織単位（OU）
- コンピュータ
- グループ
- ユーザ
- 連絡先
- プリンタ
- 共有フォルダ

#### アカウントの種類

- [ドメイン アカウント](MS_DomainAccount)

#### グループ・アカウントの種類

- [ドメインのグループ](MS_DomainGroup)

#### グローバル カタログ

（[Active Directory（グローバル カタログ）](MS_ActiveDirectoryGlobalCatalog)）

### ドメイン・ネットワーク

ワークグループ・ネットワークを拡張

- ユーザ認証（[ケルベロス認証](MS_KerberosAuthentication)）
- ユーザ、コンピュータ情報
- 共有フォルダ、プリンタ

### レプリケーション

（[Active Directory（レプリケーション）](MS_ActiveDirectoryReplication)）

### 操作マスタ（FSMO）

（[Active Directory（操作マスタ・FSMO）](MS_ActiveDirectoryFSMO)）

### AD DSの冗長化

（[DCの冗長化](MS_DCRedundancy)）

## セキュリティ

### セキュリティ・ポリシー

[ミラーアカウント](MS_MirrorAccount)からADのアカウントに移行することでIDの集中管理が可能

#### Windowsログオン認証

- [Kerberos](MS_KerberosAuthentication)、NTLM
- シングル・サインオン
- ワンタイムパスワード
- スマートカードログオン
  - 安全で簡単なログオン
  - 離席時の画面ロック
- ユーザ・グループを使用したアクセス許可の設定

#### さまざまなセキュリティ対策への取り組み

- LAN接続認証
- WSUS連携（`MS_WSUS.md`）
  - 更新プログラム入手の完全管理
  - ネットワーク内のPCに更新プログラムを配布
  - GPOと連携
- Rights Management [Service（RMS：情報漏えい対策）](MS_ADRMS)
  - ドキュメントの暗号化、有効期限設定
  - 防止データ利用制限、操作ミス漏洩防止（印刷、転送）
- [Federation Service（ADFS：インターネット・ユーザとの統合認証）](MS_ADFS)

### グループ・ポリシー

ローカル・ポリシー（[ローカル・ポリシー](MS_LocalPolicy)）からグループ・ポリシーに移行することで\
ポリシー設定、クライアント環境の集中管理が可能

- [グループ・ポリシー](MS_GroupPolicy)
- [グループポリシー設定リスト](MS_GroupPolicySettingsList)

> **補足（最新化）**: AD RMS は現在 Azure Information Protection /
> Microsoft Purview Information Protection に統合され、
> AD FS もクラウド前提の構成では Microsoft Entra ID（旧 Azure AD）に置き換えられることが多い。
> オンプレミス AD DS 自体は引き続き提供されているが、
> 新規構築では Entra ID とのハイブリッド（Entra Connect）が前提になる。

---

Tags: Active Directory, 認証基盤, ディレクトリ サービス
