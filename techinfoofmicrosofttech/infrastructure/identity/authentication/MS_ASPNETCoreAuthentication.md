# ASP.NET Core における 認証

- 戻る（ASP.NET Core（`MS_ASPNETCore.md`）、[認証基盤](MS_AuthenticationInfrastructure)）
  - ASP.NET Core における 認証
  - [ASP.NET Forms認証](MS_ASPNETFormsAuthentication)
  - [ASP.NET Identity](MS_ASPNETIdentity)
  - [ASP.NET Core Identity](MS_ASPNETCoreIdentity)

## 概要

ASP.NET Core における 認証についてまとめた。

> **補足（全体像）**: ASP.NET Core の認証は\
> 「**認証ハンドラ（スキーム）を登録し、どれを使うか選ぶ**」という\
> 一貫した仕組みになっている。ASP.NET（.NET Framework）の\
> 「`<authentication mode="Forms">`」のような\
> **排他的なモード指定ではない**点が最大の違いである。
>
> ```csharp
> builder.Services.AddAuthentication(CookieAuthenticationDefaults.AuthenticationScheme)
>     .AddCookie()                       // ブラウザ向け
>     .AddJwtBearer("Bearer", o => {})   // API 向け
>     .AddOpenIdConnect("oidc", o => {});// 外部 IdP
>
> app.UseAuthentication();   // ← 順序が重要
> app.UseAuthorization();
> ```
>
> **`UseAuthentication()` は `UseAuthorization()` より前**、\
> かつ両方とも `UseRouting()` の後、`MapXxx()` の前に置く。\
> 順序を誤ると「401 にならず匿名で素通りする」等の不可解な挙動になる。

## 詳細

### CookieAuthentication

#### 概要

MVC5（ASP.NET MVC（`MS_ASPNETMVC.md`））,\
MVC6（ASP.NET Core MVC（`MS_ASPNETCoreMVC.md`））の両方で\
[ASP.NET Forms認証](MS_ASPNETFormsAuthentication)の代替となる、\
CookieAuthentication ミドルウェアを使用可能。

> **補足（Forms 認証との対応）**: 設定項目は概ね次のように対応する。
>
> | ASP.NET Forms 認証 | ASP.NET Core Cookie 認証 |
> | --- | --- |
> | `<forms loginUrl="...">` | `options.LoginPath` |
> | `<forms timeout="30">` | `options.ExpireTimeSpan` |
> | `slidingExpiration="true"` | `options.SlidingExpiration`（既定 true） |
> | `<forms name=".ASPXAUTH">` | `options.Cookie.Name` |
> | `protection="All"`（machineKey） | **Data Protection API**（後述） |
> | `requireSSL="true"` | `options.Cookie.SecurePolicy` |
> | （なし） | `options.Cookie.SameSite` |
>
> **鍵の扱いが根本的に違う**点に注意する。\
> Forms 認証は `machineKey` を `web.config` に書いて共有したが、\
> ASP.NET Core は **Data Protection API** が鍵リングを管理する。
>
> 既定では鍵はローカル ディスク（またはユーザー プロファイル）に\
> 保存されるため、**Web ファーム / コンテナでは共有設定が必須**である。\
> これを忘れると「たまにログアウトする」「再デプロイで全員ログアウト」\
> という症状になる。
>
> ```csharp
> builder.Services.AddDataProtection()
>     .PersistKeysToAzureBlobStorage(blobUri, credential)   // 共有ストア
>     .ProtectKeysWithAzureKeyVault(keyUri, credential)
>     .SetApplicationName("MyApp");   // ← 共有するアプリで同じ名前にする
> ```
>
> `SetApplicationName` は、[ASP.NET でSessionCookie、Cookie認証Ticketを共有する方法](MS_ASPNETCookieSharing)\
> の `machineKey` 共有に相当する役割を持つ。

#### 参考

- ASP.NET Core Identity なしの Cookie 認証を使用する | Microsoft Learn\
  https://learn.microsoft.com/aspnet/core/security/authentication/cookie

- Example for how to configure CookieAuthentication in ASP.NET Core 2 Preview · Issue #1219 · aspnet/Security\
  https://github.com/aspnet/Security/issues/1219

- Using Cookie Authentication without ASP.NET Core Identity in ASP.NET Core 2.0 - iAspNetCore\
  http://www.iaspnetcore.com/Blog/BlogPost/599ec233a4895a1388125572/using-cookie-authentication-without-aspnet-core-identity-in-aspnet-core-20

- 以下は既に古い。
  - ASP.NET Core MVC 1.0 で Cookie を使ったユーザー認証を独自に実装する - しばやん雑記\
    http://blog.shibayan.jp/entry/20160517/1463476453

### [ASP.NET Core Identity](MS_ASPNETCoreIdentity)

- 認証は [OAuth](MS_OpenIDOAuth) 2.0 の IdP / STS として、アプリから分離したほうがイイ。
- ASP.NET Core MVC 用には、[ASP.NET Core Identity](MS_ASPNETCoreIdentity)がある。

> **補足（この判断は正しい）**: 「認証は分離する」という方針は、\
> 現在ますます妥当になっている。理由は次の通り。
>
> - **アプリが増えると認証を作り込む場所が増える**（漏れが出る）
> - **条件付きアクセス・多要素・パスキー**といった要件が\
>   アプリ側に染み出すと手に負えない
> - **監査・ログ・失効**を一箇所に集められる
>
> 実装の選択肢は次の通り。
>
> | 選択 | 向く場面 |
> | --- | --- |
> | [Microsoft Entra ID](MS_AzureActiveDirectory) / Entra External ID | 組織 / B2C。運用を任せられる |
> | Keycloak / [Community STS](MS_ASPNETIdentityCommunitySTS)（OpenIddict 等） | オンプレ・自前運用が要る |
> | ASP.NET Core Identity を各アプリに埋め込む | 単一アプリで完結する小規模系 |
>
> なお、**アプリ側は「OIDC の RP になる」だけ**にしておくと、\
> IdP を後から差し替えられる。

### Cookie と Bearer の使い分け

> **補足**: 実務で最も判断を要するのがここである。
>
> | 対象 | スキーム | 理由 |
> | --- | --- | --- |
> | サーバー レンダリングの Web | **Cookie** | CSRF 対策（`SameSite` + アンチフォージェリ トークン）と併用 |
> | 同一サイトの SPA | **Cookie**（BFF パターン） | XSS でトークンを盗まれない |
> | ネイティブ / 別ドメインの SPA | **Bearer（[JWT](MS_JWT)）** | Cookie が使えない |
> | サーバー間 | **Bearer**（Client Credentials） | ユーザ コンテキストが無い |
>
> 「SPA だから [JWT](MS_JWT) を `localStorage` に置く」は\
> **XSS 一発で全部盗まれる**ため、現在は推奨されない。\
> 同一サイトなら **BFF（Backend for Frontend）で Cookie に閉じ込める**\
> のが OAuth 2.0 for Browser-Based Apps の推奨である。
>
> 複数スキームを併存させる場合は、\
> **エンドポイントごとに使うスキームを明示する**。
>
> ```csharp
> [Authorize(AuthenticationSchemes = "Bearer")]
> public class ApiController : ControllerBase { }
> ```

## 参考

- Microsoft Learn
  - ASP.NET Core での認証\
    https://learn.microsoft.com/aspnet/core/security/authentication/
  - ASP.NET Core での承認\
    https://learn.microsoft.com/aspnet/core/security/authorization/
  - ASP.NET Core Data Protection の概要\
    https://learn.microsoft.com/aspnet/core/security/data-protection/introduction

---

Tags: 移行, プログラミング, .NET開発, .NET Core, ASP.NET, ASP.NET MVC, 認証基盤
