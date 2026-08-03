# Web Account Manager API

- 戻る（Windows Hello for Business（`MS_WindowsHello.md`）、[Microsoft Azure Active Directory](MS_AzureActiveDirectory)）
  - Web Account Manager API
  - [FIDO](MS_FIDO)

## 概要

- 複数のアカウント
  - Microsoft アカウント
  - [Active Directory](MS_ActiveDirectory) アカウント
  - [Azure Active Directory](MS_AzureActiveDirectory) アカウント

  を対象とする、

  - Windows 10 / Windows Phone 10 の Platform SDK に含まれる
  - Active Directory Authentication Library（ADAL）の後継

  モジュール。

- 面倒な認証の手続きを
  - **Web Account Manager**（サービス）
  - **Web Account Manager Provider**（ビルトインされたコンポーネント）

  に任せ、簡単な操作のみでアプリケーションを構築できる。

## 詳細

> **補足**: WAM の意義は「**OS にサインイン済みのアカウントを再利用できる**」点にある。
>
> - アプリごとにブラウザを開いて再ログインさせる必要が無い（SSO）
> - **トークンとリフレッシュ トークンを OS 側が保護して保持**する\
>   アプリのプロセス内やファイルに置かないため、盗まれにくい
> - **デバイスに紐づいたトークン**（PRT: Primary Refresh Token）を使えるため、
>   [条件付きアクセス](MS_AzureADConditionalAccess) の
>   「準拠済みデバイスのみ許可」といった条件を満たせる

> **補足（最新化・重要）**: 記述にある **ADAL は 2022 年 12 月にサポート終了**した。
> WAM は「ADAL の後継」というより、
> 現在は **MSAL のブローカー（認証ブローカー）** として位置付けられている。
>
> | 世代 | 使うもの |
> | --- | --- |
> | 旧 | ADAL / WAM を直接呼ぶ（UWP の `WebAuthenticationCoreManager`） |
> | **現在** | **MSAL** を使い、**ブローカー経由を有効化**する |
>
> .NET のデスクトップ アプリでは、次のように書く。
>
> ```csharp
> var app = PublicClientApplicationBuilder.Create(clientId)
>     .WithAuthority(AzureCloudInstance.AzurePublic, tenantId)
>     .WithBroker(new BrokerOptions(BrokerOptions.OperatingSystems.Windows))
>     .Build();
> ```
>
> アプリが直接 WAM の API を叩く必要はなく、
> **MSAL が内部で WAM を呼ぶ**。
> 新規実装では `Microsoft.Identity.Client`（MSAL.NET）を使うこと。

## 参考

- [Microsoft Azure Active Directory](MS_AzureActiveDirectory)
- [Azure Active Directory 条件付きアクセス](MS_AzureADConditionalAccess)
- [OpenID / OAuth / OpenID Connect](MS_OpenIDOAuth)
- [トークン](MS_Token)
- [Web アカウント マネージャー - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows/uwp/security/web-account-manager)
- [MSAL.NET でのブローカーの使用 - Microsoft Learn](https://learn.microsoft.com/ja-jp/entra/msal/dotnet/acquiring-tokens/desktop-mobile/wam)

---

Tags: 認証基盤
