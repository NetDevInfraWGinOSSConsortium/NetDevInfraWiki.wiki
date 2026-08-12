# セキュリティ

- 戻る（[TOP](MS_FrontPage)）
  - セキュリティ
  - [認証基盤](MS_AuthenticationInfrastructure)
  - [暗号化アルゴリズム](MS_EncryptionAlgorithms)

## 概要

セキュリティに関する情報リンクを纏めています。

## 暗号

- 暗号化（`MS_Encryption.md`）
- [暗号化アルゴリズム](MS_EncryptionAlgorithms)
- [証明書](MS_Certificate) / [PKI](MS_PKI) / [SSL/TLS](MS_SSLTLS)

## 認証

### [認証基盤](MS_AuthenticationInfrastructure)

#### トークン

- [JWT](MS_JWT)（[JWS](MS_JWS) / [JWE](MS_JWE) / [JWK](MS_JWK) / [JWA](MS_JWA)）
- [SAML](MS_SAML)
- [COSE](MS_COSE)

#### クレーム

- [クレームベース認証](MS_ClaimsBasedAuthentication)
- [OAuth](MS_OAuth) / [OpenID Connect](MS_OpenIDConnect)
- [Financial API (FAPI)](MS_FAPI)

## [Windows](MS_Windows)

### ユーザのオブジェクトへのアクセス許可設定

- [ACL・ACE](MS_ACLandACE)
- [アカウント](MS_Account)
- [UAC](MS_UAC)

### [Active Directory](MS_ActiveDirectory)

- [ドメイン サービス (AD DS)](MS_ADDS)
- [グループ ポリシー](MS_GroupPolicy)

## [.NET開発](MS_DotNetDevelopment)

### 暗号化

- [.NETの署名・暗号化アルゴリズム](MS_DotNetCryptoAlgorithms)
- `*.config` の暗号化（`MS_ConfigEncryption.md`）

### 認証フレームワーク

- [ASP.NET Forms認証](MS_ASPNETFormsAuthentication)
- [ASP.NET Identity](MS_ASPNETIdentity) / [ASP.NET Core Identity](MS_ASPNETCoreIdentity)

### コード・アクセス・セキュリティ（`MS_CodeAccessSecurity.md`）

- .NET4におけるサンドボックス化API（`MS_DotNet4Sandbox.md`）

> **移行メモ（CAS は廃止された）**: **コード アクセス セキュリティ (CAS) は\
> セキュリティ境界としてサポートされない**（.NET Framework 4 以降）。\
> [.NET Core](MS_DotNetCore) 以降には存在しない。\
> 詳細は[ClickOnce](MS_ClickOnce)の「部分信頼」の補足を参照。

## アーキテクチャ

### [リソース アクセス ストラテジ](MS_ResourceAccessStrategy)

- [サーバ信頼セキュリティ モデル](MS_ServerTrustSecurityModel)
- [ベース クライアント セキュリティ モデル](MS_BaseClientSecurityModel)

### Dynamics CRM（`MS_Dynamics.md`）

- CRM セキュリティモデルの作成（`MS_DynamicsSecurityModel.md`）
- CRM 追加のセキュリティ オプション（`MS_DynamicsSecurityOptions.md`）

## Webアプリケーションの脆弱性対策

- [脆弱性対策のポイント](MS_VulnerabilityCountermeasurePoints)
- [CSRF(XSRF)対策の実装方針](MS_CSRFCountermeasures)
- [SameSite属性](MS_SameSiteAttribute)
- [セキュリティ関連のHTTPヘッダ](MS_SecurityHTTPHeaders)
- [CORS](MS_CORS)

> **補足（この索引の使い方）**: 本ページはリンク集だが、\
> セキュリティの検討は**層で分けて考える**と漏れにくい。
>
> | 層 | 主な検討事項 | 参照 |
> | --- | --- | --- |
> | **ネットワーク** | 経路の暗号化、境界防御 | [SSL/TLS](MS_SSLTLS)、[NSG](MS_AzureVirtualNetwork) |
> | **OS / 実行環境** | 実行アカウント、権限の最小化 | [アカウント](MS_Account)、[UAC](MS_UAC)、[サービス・タスク系のアカウント問題](MS_ServiceAndTaskAccountIssues) |
> | **認証・認可** | 誰が・何にアクセスできるか | [認証基盤](MS_AuthenticationInfrastructure)、[OAuth](MS_OAuth) |
> | **アプリケーション** | 入力検証、CSRF / XSS / SQLi | [脆弱性対策のポイント](MS_VulnerabilityCountermeasurePoints) |
> | **データ** | 保管時の暗号化、鍵管理 | [暗号化アルゴリズム](MS_EncryptionAlgorithms)、[Key Vault](MS_AzureKeyVault) |
>
> どこか 1 層でも欠けると、そこが侵入経路になる。\
> **多層防御（Defense in Depth）** が原則である。

> **補足（近年の重点の変化）**: 本ページ執筆時（2017年）と比べ、\
> 重点は次のように移っている。
>
> | 従来 | 現在 |
> | --- | --- |
> | **境界防御**（内側は信頼する） | **ゼロトラスト**（内側も信頼しない） |
> | パスワード + 複雑性ポリシー | **多要素認証 / パスワードレス**（[FIDO](MS_FIDO) / [WebAuthn](MS_WebAuthenticationAPI)） |
> | 秘密は設定ファイルに暗号化して保存 | **[Key Vault](MS_AzureKeyVault) + マネージド ID**（そもそも持たない） |
> | 自前で対策コードを書く | **フレームワークの既定に従う** |
> | － | **サプライ チェーン**（依存パッケージの脆弱性） |
>
> 最後の項目は近年特に重要で、\
> `dotnet list package --vulnerable` や Dependabot による\
> **依存関係の継続的な確認**が実務では欠かせなくなっている。

---

Tags: 移行, セキュリティ
