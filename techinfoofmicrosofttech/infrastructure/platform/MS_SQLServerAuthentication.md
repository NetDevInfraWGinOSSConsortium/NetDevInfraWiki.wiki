# SQL Server の認証

- 戻る（SQL Server の基本的な設定（`MS_SQLServerBasicSettings.md`）、[SQL Server](MS_SQLServer)）
  - SQL Server の認証
  - [リソース アクセス ストラテジ](MS_ResourceAccessStrategy)

## 概要

[SQL Server](MS_SQLServer)の認証には、以下の 2 つがあります。

- SQL Server 認証
- Windows 認証

## 詳細

### SQL Server認証

[SQL Server](MS_SQLServer)の接続文字列にユーザアカウントを指定して認証します。

```text
Data Source=localhost\sqlexpress;Initial Catalog=Northwind;User ID=xxxx;Password=yyyy;
```

サーバアプリケーション経由でのリソース アクセス ストラテジとしては、\
「[サーバ信頼セキュリティ モデル](MS_ServerTrustSecurityModel)」にのみ対応します。

### Windows認証

Windows のアカウントを使用して認証します。

```text
Data Source=localhost\sqlexpress;Initial Catalog=Northwind;Integrated Security=True;
```

※ `Integrated Security` の部分は、`=SSPI;` でも同じ意味らしい。

#### 使用するアカウント

DBClient と DBServer が別のマシンにインストールされる場合は、

- [Active Directory](MS_ActiveDirectory)アカウントを利用する方法
- [ミラーアカウント](MS_MirrorAccount)を利用する方法

が考えられますが、「ミラーアカウントを利用する方法」は少々、裏ワザ的です。\
従って、通常は、Active Directory アカウントを利用する方法を採用して下さい。

> **補足（Windows 認証が推奨される理由）**: 2 方式のうち、\
> **可能なら Windows 認証（現在は Entra ID 認証）を選ぶ**のが原則である。
>
> | | SQL Server 認証 | **Windows 認証** |
> | --- | --- | --- |
> | パスワード | **接続文字列に平文で書く**ことになる | **書かない** |
> | 資格情報の管理 | アプリごとに個別 | **[AD](MS_ActiveDirectory)で一元管理** |
> | パスワード ポリシー | SQL Server 側で個別設定 | AD のポリシーが効く |
> | 退職者の無効化 | 見落としやすい | **AD で 1 箇所** |
> | 監査 | SQL Server のログのみ | AD と突合できる |
>
> 「接続文字列にパスワードを書かない」という一点だけでも大きい。\
> 書く場合は [Key Vault](MS_AzureKeyVault)や\
> [.NET config](MS_DotNetConfig)のユーザー シークレットを使い、\
> **リポジトリに入れない**ことが必須である。

#### リソース アクセス ストラテジ

サーバアプリケーション経由でのリソース アクセス ストラテジとしては、\
以下の**双方**のセキュリティ モデルに対応します。

- 「[サーバ信頼セキュリティ モデル](MS_ServerTrustSecurityModel)」
- 「[ベース クライアント セキュリティ モデル](MS_BaseClientSecurityModel)」

#### DBClientがAPサーバーの場合

| モデル | 使われるアカウント |
| --- | --- |
| [サーバ信頼セキュリティ モデル](MS_ServerTrustSecurityModel) | **[Windows サービス](MS_WindowsService)の実行アカウント**（必要に応じて変更・偽装） |
| [ベース クライアント セキュリティ モデル](MS_BaseClientSecurityModel) | **ベース クライアントの実行アカウント**を Windows サービスが偽装 |

詳しくは[サービス・タスク系のアカウント問題](MS_ServiceAndTaskAccountIssues)を参照。

> **補足（ベース クライアント モデルはダブルホップを踏む）**: 後者\
> （エンドユーザーの資格情報で DB に接続する）は、\
> **クライアント → AP サーバー → DB サーバー**という 2 ホップになるため、\
> **[委任](MS_Delegation)の設定が必要**になる。
>
> 設定が無いと「AP サーバーまでは認証されるが、\
> DB 接続で `NT AUTHORITY\ANONYMOUS LOGON` になって失敗する」という\
> 典型的な症状が出る。\
> 対処は[サービス・タスク系のアカウント問題](MS_ServiceAndTaskAccountIssues)の\
> 「ダブルホップ」を参照（RBCD が推奨）。
>
> なお、**接続プールが効かなくなる**（ユーザーごとに別プールになる）ため、\
> 性能面でも不利になる。\
> 「DB 側で行レベルの権限制御をしたい」という強い要件が無い限り、\
> **サーバ信頼モデル + アプリ側で認可**とする方が実務的である。

### ユーザ登録方法

- ログイン（サーバー レベル）とデータベース ユーザー（DB レベル）は**別物**。
- 通常は、ログインを作成 → 各 DB にユーザーをマップ → ロールを付与、の順。

> **補足（最新化：Entra ID 認証と包含データベース）**: 現在は\
> 選択肢が増えている。
>
> | 認証方式 | 対象 |
> | --- | --- |
> | SQL Server 認証 | 従来 |
> | Windows 認証（Kerberos / NTLM） | オンプレの AD 環境 |
> | **Microsoft Entra ID 認証** | **Azure SQL / SQL Server 2022 以降**。クラウド前提 |
> | **マネージド ID** | Azure 上のアプリから**パスワードなし**で接続 |
>
> ```csharp
> // マネージド ID で Azure SQL に接続（パスワード不要）
> "Server=tcp:xxx.database.windows.net;Database=mydb;
>  Authentication=Active Directory Default;"
> ```
>
> [Key Vault](MS_AzureKeyVault)の補足で述べた\
> 「秘密をどこにも置かない」構成が、DB 接続でも実現できる。\
> クラウド移行時に併せて検討したい。
>
> また、**包含データベース ユーザー（Contained Database User）** を使うと、\
> サーバー レベルのログインを作らずに DB 単位で完結できる。\
> 可用性グループでのフェイル オーバー時に\
> 「ログインが移っていない（孤立ユーザー）」という問題を避けられる。

## 参考

- ADO.NETデータプロバイダの接続文字列（`MS_ADONETDataProvider.md`）
- [SQL Server](MS_SQLServer) / [サービス・タスク系のアカウント問題](MS_ServiceAndTaskAccountIssues)

### Microsoft Learn

- 認証モードの選択\
  https://learn.microsoft.com/sql/relational-databases/security/choose-an-authentication-mode

- Microsoft Entra 認証を使用した接続\
  https://learn.microsoft.com/azure/azure-sql/database/authentication-aad-overview

---

Tags: 移行, データアクセス, SQL Server, 認証基盤, セキュリティ
