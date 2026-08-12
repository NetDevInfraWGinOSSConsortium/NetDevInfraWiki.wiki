# アカウント

- 戻る（[Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)、[セキュリティ](MS_Security)）
  - [ACL・ACE](MS_ACLandACE)
  - アカウント
  - [ローカル・ポリシー](MS_LocalPolicy)

## 概要

- コンピュータの利用者（ユーザ）を識別する。
- 一般的に「ユーザ名」と「パスワード」で認証する。
- 環境設定（プロファイル）や利用権限（[ACL・ACE](MS_ACLandACE)）等も含まれる。

## 詳細

### SAM

[SAM](MS_SAM)

#### ユーザー

- [ローカル アカウント](MS_LocalAccount)
  - [ミラーアカウント](MS_MirrorAccount)
- [ドメイン アカウント](MS_DomainAccount)

#### グループ

[グループ](MS_Group)

- ローカル [グループ](MS_LocalGroup)
- [ドメインのグループ](MS_DomainGroup)

### サービス・タスクのアカウント

（サービス・タスク系のいろいろ: [サービス・タスク系のいろいろ](MS_ServiceAndTaskTopics)）

#### ビルトイン システム アカウント

[ビルトイン システム アカウント](MS_BuiltInSystemAccounts)

- サービスで使用されるビルトイン システム アカウント

#### ドメイン アカウント

[ドメイン アカウント](MS_DomainAccount)

#### 新しいアカウント

- [仮想アカウント](MS_VirtualAccount)
- [gMSA](MS_gMSA)（Group Managed Service Accounts：グループの管理されたサービス アカウント）

### リソース アクセス ストラテジ

[リソース アクセス ストラテジ](MS_ResourceAccessStrategy)

- サーバ信頼セキュリティ [モデル](MS_ServerTrustSecurityModel)
- ベース クライアント セキュリティ [モデル](MS_BaseClientSecurityModel)
  - [ケルベロス認証](MS_KerberosAuthentication) > [委任](MS_Delegation) > [SPN](MS_SPN)

> **補足（最新化）**: 現在は、ローカル / ドメイン アカウントに加えて
> **Microsoft アカウント**（コンシューマ）と **Microsoft Entra ID**（旧 Azure AD）の
> 職場・学校アカウントが主要な選択肢になっている。
> Entra ID 参加デバイスでは、オンプレミス AD のドメイン参加とは
> 認証・ポリシー適用の仕組みが異なる点に注意。

---

Tags: セキュリティ, アカウント, Windows
