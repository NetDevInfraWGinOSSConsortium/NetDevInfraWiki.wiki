# ASP.NET

- 戻る（[.NET開発](MS_DotNetDevelopment)）
  - ASP.NET
  - [ASP.NET Core](MS_ASPNETCore)
  - [SPAとMPA](MS_SPAAndMPA)

## 概要

ASP.NET 関係のトピックを纏めています。

> **補足（系譜の整理）**: 「ASP.NET」は 20 年以上使われている名前で、\
> 指すものが文脈で変わる。最初に整理しておくと迷わない。
>
> | 名称 | ランタイム | 状況 |
> | --- | --- | --- |
> | **ASP**（Active Server Pages） | IIS | 1996 年。VBScript。廃止 |
> | **ASP.NET**（Web Forms / MVC / Web API） | .NET Framework（`System.Web`） | Windows 専用。**メンテナンスのみ** |
> | **ASP.NET Core** | .NET（旧 .NET Core） | クロスプラットフォーム。**現行** |
>
> 本ページは主に**.NET Framework 上の ASP.NET**を扱う。\
> 新規開発は [ASP.NET Core](MS_ASPNETCore) を参照。

## トピック一覧

### Web UI Technology

- ASP.NET Web Forms vs ASP.NET MVC（`MS_ASPNETWebFormsVsMVC.md`）

#### ASP.NET にしかない

- [ASP.NET Web Forms](MS_ASPNETWebForms)
- [ASP.NET Forms認証](MS_ASPNETFormsAuthentication)

#### ASP.NET, [ASP.NET Core](MS_ASPNETCore) の両方にある

- [ASP.NET MVC](MS_ASPNETMVC)
- [ASP.NET Web API](MS_ASPNETWebAPI)
- [ASP.NET SPA](MS_ASPNETSPA)
- [ASP.NET Identity](MS_ASPNETIdentity)
- [ASP.NET SignalR](MS_ASPNETSignalR)

#### [ASP.NET Core](MS_ASPNETCore) にしかない

- [ASP.NET Web Pages](MS_ASPNETWebPages)
- CookieAuthentication ミドルウェア（[ASP.NET Forms認証](MS_ASPNETFormsAuthentication) / [ASP.NET Core における 認証](MS_ASPNETCoreAuthentication)）

> **移行メモ**: 「ASP.NET Core にしかない」に [ASP.NET Web Pages](MS_ASPNETWebPages) が\
> 挙げられているが、正確ではない。\
> **ASP.NET Web Pages（WebMatrix 時代の Razor v1/v2）は .NET Framework 上に存在した**。\
> ASP.NET Core 固有なのは、その後継である **Razor Pages** の方である。
>
> 同様に **Blazor**（[Blazor](MS_Blazor)）も ASP.NET Core 固有だが、\
> 元ページ作成時点では未登場のため、この一覧には無い。

### 構成

- ASP.NET config（`MS_ASPNETConfig.md`）
- [ASP.NETで考慮すべきタイムアウト値](MS_ASPNETTimeoutValues)
- ASP.NETの構成（Webサイト・Webアプリ）（`MS_ASPNETSiteVsApp.md`）
- IIS、ASP.NETでのHTTPメソッドの制御（`MS_HTTPMethodControl.md`）

### 配置

- ASP.NETの配置（Web Deploy・Web Deployパッケージ）（`MS_ASPNETDeployment.md`）
- [ASP.NET でSessionCookie、Cookie認証Ticketを共有する方法](MS_ASPNETCookieSharing)
- ASP.NET でのアセンブリ DLL 読み込み（`MS_ASPNETAssemblyLoading.md`）

### 認証

- [ASP.NET Forms認証](MS_ASPNETFormsAuthentication)
- [ASP.NET Identity](MS_ASPNETIdentity)
- [ASP.NET Forms認証 vs ASP.NET Identity](MS_FormsAuthVsASPNETIdentity)

### 方式

- ASP.NETの状態管理方式（`MS_ASPNETStateManagement.md`）
  - ASP.NET Session（`MS_ASPNETSession.md`）
  - ASP.NET ViewState（`MS_ASPNETViewState.md`）
- ASP.NET の 国際化対応（`MS_ASPNETI18N.md`）

### [通信技術](MS_CommunicationTechnologies)

- [ASP.NET Web Service](MS_ASPNETWebService)
- WCF（`MS_WCF.md`）(Windows Communication Foundation)
- [ASP.NET Web API](MS_ASPNETWebAPI)

> **補足（最新化）**: この 3 つは世代が異なり、**現行は Web API 系だけ**である。
>
> | | 位置づけ |
> | --- | --- |
> | ASP.NET Web Service（`.asmx`） | [SOAP](MS_SOAP) 時代の遺産。新規採用しない |
> | WCF | SOAP / TCP / MSMQ 等の統合フレームワーク。**.NET Core 以降に移植されず**、サーバー側の後継は OSS の **CoreWCF** |
> | ASP.NET Web API | [REST](MS_REST) 志向。ASP.NET Core MVC に統合され現行 |

### OWIN（`MS_OWIN.md`）

- [ASP.NET Identity](MS_ASPNETIdentity)
- [ASP.NET SignalR](MS_ASPNETSignalR)
- [ASP.NET Web API](MS_ASPNETWebAPI)
- [ASP.NET Core](MS_ASPNETCore)

> **補足**: OWIN（Open Web Interface for .NET）は\
> 「**Web アプリを IIS から切り離す**」ための仕様で、\
> Microsoft の実装が Katana Project。\
> [ASP.NET Core](MS_ASPNETCore) のミドルウェア パイプラインは\
> この思想を引き継いで作り直されたものにあたる。

### その他

- ASP.NET の Modernization（`MS_ASPNETModernization.md`）
- ASP.NETとSSRSの連携と認証（`MS_ASPNETAndSSRS.md`）
- HttpApplication（Global.asax）、HttpModule、HttpHandler（`MS_HttpApplicationModuleHandler.md`）

> **補足（ASP.NET Core への対応物）**: 旧 ASP.NET の拡張ポイントは、\
> ASP.NET Core では**ミドルウェア**に一本化された。
>
> | ASP.NET（.NET Framework） | ASP.NET Core |
> | --- | --- |
> | `HttpModule` | **ミドルウェア**（`app.Use(...)`） |
> | `HttpHandler` | **ミドルウェア** / エンドポイント ルーティング |
> | `Global.asax` | `Program.cs`（旧 `Startup.cs`） |
> | `web.config` | `appsettings.json` ＋ 構成プロバイダ |
> | `System.Web.HttpContext`（静的） | `HttpContext`（DI で受け取る） |
>
> 移行時に最も詰まるのが **`HttpContext.Current`（静的アクセス）**である。\
> ASP.NET Core には存在しないため、\
> `IHttpContextAccessor` を注入する形に書き換える必要がある。

## 参考

- ASP.NET 入門の書 - Qiita\
  https://qiita.com/okkunokkun18/items/1a9b936216bd2458ec08

- 改めて「"One ASP.NET" って何？」を書いてみる\
  ASP.NET Advent Calendar 2 日目 – THE TRUTH IS OUT THERE\
  https://blogs.msdn.microsoft.com/chack/2013/12/01/one-asp-net-asp-net-advent-calendar-2/

- [SPAとMPA](MS_SPAAndMPA)

---

Tags: 移行, .NET開発, ASP.NET
