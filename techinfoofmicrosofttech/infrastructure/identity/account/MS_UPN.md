# UPN

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [アカウント](MS_Account) > [ドメイン アカウント](MS_DomainAccount)
  - UPN

## 概要

ユーザー プリンシパル名（UPN : User Principal Name）

- [Active Directory](MS_ActiveDirectory)ドメインでユーザーを一意に識別するアカウント表記。
- アカウント表記の形式は「ユーザー名@FQDNドメイン名」。
  - ユーザー名：ユーザー・ログオン名
  - FQDNドメイン名：FQDN形式のドメイン名\
    （ユーザー・アカウント情報が存在するドメインのドット表記のドメインDNS名）

## 詳細

> **補足**: 元 Wiki は概要のみ。実務上のポイントを補うと、

- 見た目はメールアドレスと同じだが、**別の属性**（AD の `userPrincipalName`）。\
  値が一致している必要はないが、運用上は揃えることが多い。
- [ドメイン アカウント](MS_DomainAccount)の「ダウンレベル ログオン名」（`DOMAIN\user`）と違い、\
  **フォレスト全体で一意**である必要がある。
- **UPN サフィックス**は、既定ではドメインの DNS 名だが、\
  AD の「ドメインと信頼関係」で代替サフィックスを追加できる。\
  内部ドメインが `corp.contoso.local` でも、UPN を `@contoso.com` にできる。
- Microsoft Entra ID（旧 Azure AD）と同期する場合、\
  **UPN サフィックスが検証済みの公開ドメインでないと** `.onmicrosoft.com` に置き換わる。\
  `.local` のような非ルーティング ドメインを使っている環境では、\
  同期前に代替 UPN サフィックスの設定が必要になる。

## 参考

- [ユーザー名の形式 - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows/win32/secauthn/user-name-formats)
- [UPN サフィックスの追加 - Microsoft Learn](https://learn.microsoft.com/ja-jp/entra/identity/hybrid/connect/plan-connect-userprincipalname)

---

Tags: セキュリティ, アカウント, Windows, Active Directory
