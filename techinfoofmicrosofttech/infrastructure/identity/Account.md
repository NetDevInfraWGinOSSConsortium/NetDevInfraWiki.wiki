# アカウント

- [戻る](MS_FrontPage) > [インフラストラクチャ](Infrastructure) > [Windows](Windows) > [Windows OSの基礎的トピック](WindowsOSBasicTopics)
  - [ACL・ACE](ACLandACE)
  - アカウント
  - [ローカル・ポリシー](LocalPolicy)

※ 元 Wiki の「戻る」は `セキュリティ`（`Security.md`）と `Windows OSの基礎的トピック` の 2 つ。

## 概要

- コンピュータの利用者（ユーザ）を識別する。
- 一般的に「ユーザ名」と「パスワード」で認証する。
- 環境設定（プロファイル）や利用権限（[ACL・ACE](ACLandACE)）等も含まれる。

## 詳細

### SAM

[SAM](SAM)

#### ユーザー

- [ローカル アカウント](LocalAccount)
  - ミラーアカウント（`MirrorAccount.md`）
- [ドメイン アカウント](DomainAccount)

#### グループ

[グループ](Group)

- ローカル グループ（`LocalGroup.md`）
- ドメインのグループ（`DomainGroup.md`）

### サービス・タスクのアカウント

（サービス・タスク系のいろいろ: `ServiceAndTaskTopics.md`）

#### ビルトイン システム アカウント

[ビルトイン システム アカウント](BuiltInSystemAccounts)

- サービスで使用されるビルトイン システム アカウント

#### ドメイン アカウント

[ドメイン アカウント](DomainAccount)

#### 新しいアカウント

- 仮想アカウント（`VirtualAccount.md`）
- gMSA（`gMSA.md`）（Group Managed Service Accounts：グループの管理されたサービス アカウント）

### リソース アクセス ストラテジ

[リソース アクセス ストラテジ](ResourceAccessStrategy)

- サーバ信頼セキュリティ モデル（`ServerTrustSecurityModel.md`）
- ベース クライアント セキュリティ モデル（`BaseClientSecurityModel.md`）
  - [ケルベロス認証](KerberosAuthentication) > [委任](Delegation) > [SPN](SPN)

> **補足（最新化）**: 現在は、ローカル / ドメイン アカウントに加えて
> **Microsoft アカウント**（コンシューマ）と **Microsoft Entra ID**（旧 Azure AD）の
> 職場・学校アカウントが主要な選択肢になっている。
> Entra ID 参加デバイスでは、オンプレミス AD のドメイン参加とは
> 認証・ポリシー適用の仕組みが異なる点に注意。

---

Tags: セキュリティ, アカウント, Windows
