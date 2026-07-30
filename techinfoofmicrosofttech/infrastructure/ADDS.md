# ドメイン サービス (AD DS)

- [戻る](MS_FrontPage) > [インフラストラクチャ](Infrastructure)
  - [ディレクトリ サービス](DirectoryService)
  - ドメイン サービス (AD DS)
  - [DNSサーバ](DNSServer)
  - [LDAPプロトコルでのディレクトリ・エントリ検索処理](LDAPDirectorySearch)

※ 元 Wiki の「戻る」は Active Directory（機能一覧）（`ActiveDirectoryFeatures.md`）。

## 概要

Active Directory ドメイン サービス（AD DS）。\
Active Directory（概要）（`ActiveDirectoryOverview.md`）を参照。

### 基礎

- Active Directory（用語）（`ActiveDirectoryTerms.md`）
- Active Directory（参考情報）（`ActiveDirectoryReferences.md`）

## 詳細

### 導入

- Active Directory（計画）（`ActiveDirectoryPlanning.md`）
- Active Directory（操作マスタ・FSMO）（`ActiveDirectoryFSMO.md`）
- Active Directory（機能レベル）（`ActiveDirectoryFunctionalLevel.md`）

### 運用

- Active Directory（レプリケーション）（`ActiveDirectoryReplication.md`）
- Active Directory（バックアップ）（`ActiveDirectoryBackup.md`）
- Active Directory（正常性の確認）（`ActiveDirectoryHealthCheck.md`）
- Active Directory（移行）（`ActiveDirectoryMigration.md`）
  - AD移行の注意点（`ADMigrationNotes.md`）
- [グループ・ポリシー](GroupPolicy)
  - グループポリシー設定リスト（`GroupPolicySettingsList.md`）

### ディレクトリ サービス

[ディレクトリ サービス](DirectoryService)としての側面。

#### 登録できるオブジェクト

- 組織単位（OU）
- コンピュータ
- グループ
- ユーザ
- 連絡先
- プリンタ
- 共有フォルダ

#### アカウントの種類

- [ドメイン アカウント](DomainAccount)

#### グループ・アカウントの種類

- ドメインのグループ（`DomainGroup.md`）

#### グローバル カタログ

（Active Directory（グローバル カタログ）: `ActiveDirectoryGlobalCatalog.md`）

### ドメイン・ネットワーク

ワークグループ・ネットワークを拡張

- ユーザ認証（[ケルベロス認証](KerberosAuthentication)）
- ユーザ、コンピュータ情報
- 共有フォルダ、プリンタ

### レプリケーション

（Active Directory（レプリケーション）: `ActiveDirectoryReplication.md`）

### 操作マスタ（FSMO）

（Active Directory（操作マスタ・FSMO）: `ActiveDirectoryFSMO.md`）

### AD DSの冗長化

（DCの冗長化: `DCRedundancy.md`）

## セキュリティ

### セキュリティ・ポリシー

ミラーアカウント（`MirrorAccount.md`）からADのアカウントに移行することでIDの集中管理が可能

#### Windowsログオン認証

- [Kerberos](KerberosAuthentication)、NTLM
- シングル・サインオン
- ワンタイムパスワード
- スマートカードログオン
  - 安全で簡単なログオン
  - 離席時の画面ロック
- ユーザ・グループを使用したアクセス許可の設定

#### さまざまなセキュリティ対策への取り組み

- LAN接続認証
- WSUS連携（`WSUS.md`）
  - 更新プログラム入手の完全管理
  - ネットワーク内のPCに更新プログラムを配布
  - GPOと連携
- Rights Management Service（RMS：情報漏えい対策）（`ADRMS.md`）
  - ドキュメントの暗号化、有効期限設定
  - 防止データ利用制限、操作ミス漏洩防止（印刷、転送）
- Federation Service（ADFS：インターネット・ユーザとの統合認証）（`ADFS.md`）

### グループ・ポリシー

ローカル・ポリシー（[ローカル・ポリシー](LocalPolicy)）からグループ・ポリシーに移行することで\
ポリシー設定、クライアント環境の集中管理が可能

- [グループ・ポリシー](GroupPolicy)
- グループポリシー設定リスト（`GroupPolicySettingsList.md`）

> **補足（最新化）**: AD RMS は現在 Azure Information Protection /
> Microsoft Purview Information Protection に統合され、
> AD FS もクラウド前提の構成では Microsoft Entra ID（旧 Azure AD）に置き換えられることが多い。
> オンプレミス AD DS 自体は引き続き提供されているが、
> 新規構築では Entra ID とのハイブリッド（Entra Connect）が前提になる。

---

Tags: Active Directory, 認証基盤, ディレクトリ サービス
