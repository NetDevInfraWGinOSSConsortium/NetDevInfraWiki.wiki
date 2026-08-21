# ASP.NET Core SPAテンプレート

- 戻る（[ASP.NET SPA](MS_ASPNETSPA)、[ASP.NET Core](MS_ASPNETCore)）
  - [Web Essentials](MS_WebEssentials)
  - ASP.NET Core SPAテンプレート
  - [.esproj（JavaScript・TypeScriptプロジェクトシステム）](MS_ESProj)

## 概要

- [Visual Studio](MS_VisualStudio) 2017 の .NET Framework 側の\
  [SPA](MS_ASPNETSPA)のテンプレートと比べると、\
  [ASP.NET Core](MS_ASPNETCore)の[SPA](MS_ASPNETSPA)テンプレートは、\
  [npm](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?npm),\
  [webpack](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?webpack),\
  [TypeScript](MS_TypeScript)などが導入され大きく進化している。

- 今後、主流は、「[Visual Studio Code](MS_VisualStudioCode)」+\
  「[npm](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?npm) ,etc. の\
  [Node.js](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?JavaScript)系のツール」\
  になる可能性があるが、以下の[ASP.NET Core](MS_ASPNETCore)の\
  [SPA](MS_ASPNETSPA)テンプレートの下調べを行った。

- 現時点では、[Visual Studio](MS_VisualStudio)と統合させないほうが良さそうではある。

> **補足（原文の見立ては的中した）**: 「Visual Studio と統合させない方が良い」\
> という原文の結論は、**その後の Microsoft 自身の方針転換と一致**した。
>
> | 時期 | ASP.NET Core の SPA テンプレート |
> | --- | --- |
> | 2.0〜2.2 | **JavaScript Services**（`SpaServices` / `NodeServices`）で深く統合 |
> | 3.0〜5.0 | `Microsoft.AspNetCore.SpaServices.Extensions` に簡素化 |
> | 2019 | **`SpaServices` / `NodeServices` の廃止が告知**（後述） |
> | **.NET 6 以降** | **`dotnet new angular` / `react` は\
> フロントエンドを別プロセスで動かす**構成に |
> | **.NET 8 以降** | **`dotnet new react` 等を削除**。\
> **Visual Studio の「JavaScript/TypeScript プロジェクト（`.esproj`）」で\
> フロントとバックを別プロジェクトにする**方式へ |
>
> つまり、**「1 つのプロジェクトに SPA と ASP.NET Core を同居させる」**\
> というモデル自体が公式に取り下げられ、\
> 原文が推す**「分離する」**方式が現在の標準になっている。

## テンプレート

### [Visual Studio](MS_VisualStudio)標準テンプレート

#### [ASP.NET Core Angularテンプレート](MS_ASPNETCoreAngularTemplate)

#### [ASP.NET Core React.jsテンプレート](MS_ASPNETCoreReactTemplate)

#### [ASP.NET Core React+Reduxテンプレート](MS_ASPNETCoreReactReduxTemplate)

#### ASP.NET Core Vue.jsテンプレート

.NET Core SDK 2.0.x であれば、dotnet new vue で生成可能。

- Vue.jsを使用したASP.NET Coreのテンプレートを用意する - つばろぐ\
  http://tsubalog.hatenablog.com/entry/2018/01/05/070000

> **補足（現在のテンプレート事情／最新化）**: `dotnet new` から\
> **SPA テンプレートはほぼ姿を消した**。
>
> | テンプレート | 現況 |
> | --- | --- |
> | `dotnet new angular` | **.NET 8 で削除** |
> | `dotnet new react` | **.NET 8 で削除** |
> | `dotnet new reactredux` | .NET 6 で削除 |
> | `dotnet new vue` | **公式には存在しない**（コミュニティ製） |
> | **Visual Studio の「React and ASP.NET Core」等** | **現行**（`.esproj` を使う 2 プロジェクト構成） |
>
> **現在の推奨は次の 2 通り**である。
>
> ```
> 【A】完全に分離する（最も一般的）
>    frontend/   … npm create vite@latest 等で作る。独立して開発・ビルド
>    backend/    … dotnet new webapi
>      → CORS または前段のリバース プロキシで繋ぐ
>      → CI/CD も別々に組める
>
> 【B】Visual Studio の「JavaScript プロジェクト（.esproj）」で束ねる
>    MySolution.sln
>      ├ MyApp.Client (.esproj)   … Vite / npm を VS が起動
>      └ MyApp.Server (.csproj)   … ASP.NET Core
>      → F5 で両方起動。プロキシ設定も雛形が入る
> ```
>
> **A が主流**で、原文の主張（分離すべき）そのものである。\
> B は「Visual Studio で完結させたい」場合の折衷案にあたる。
>
> なお、**C# だけで SPA を書きたい**場合は\
> [Blazor](MS_Blazor)（WebAssembly / Server / .NET 8 の統合モデル）が\
> 別の選択肢として用意されている。

### カスタム・テンプレート

#### [Visual Studio](MS_VisualStudio)を使用する。

前述の[Visual Studio 標準テンプレート](#visual-studio標準テンプレート)を\
カスタマイズすれば良い。

#### [Visual Studio](MS_VisualStudio)を使用しない。

色々検討した結果、

- [SPA](MS_SinglePageApplication)（フロントエンド）を、
- [ASP.NET Core](MS_ASPNETCore)（バックエンド）の

プロジェクトと結合させない方がイイと言う結論に至った。\
（案の定、[JavaScript Services](MS_JavaScriptServices)も、廃止になったもよう。）

- 理由
  - この理由は、例えば、\
    [create-react-app](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?React)で、\
    生成した場合、\
    依存関係（Webpack、Babel、ESLint など）が隠蔽されイイ感じになるため。

  - これ（フロントエンド）を、バックエンドのプロジェクトと結合する場合は、\
    必要に応じて、\
    npm run eject でコレらの依存関係を取り出してカスタマイズする必要がある（と思われる）。
    - aspnet/[JavaScriptServices](MS_JavaScriptServices) > Issue #997\
      New Create React App-based template\
      https://github.com/aspnet/JavaScriptServices/issues/997

  - しかし、フロントエンドの専門性が高いので、\
    ココはバイリンガルにしない方が最適であると考える。

    - 習得コストが高いためバイリンガルは困難。\
      ・フロントエンド・エンジニアがバックエンドを追加で覚える。\
      ・バックエンド・エンジニアがフロントエンドを追加で覚える。

    - （[Cordova＋React](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Cordova%20%28PhoneGap%29)など）\
      フロントエンドに限定すれば、\
      組み合わせの情報は、割と見つかることがあるがバックエンドは...。

- 移行
  - [Visual Studio 標準テンプレート](#visual-studio標準テンプレート)がなかなか良くできている。

  - こちらは、[TypeScript](MS_TypeScript)を使用しているため、\
    必要に応じて移行が必要になる。
    - [コチラ](MS_TypeScript)を参考にして任意の ECMAScript バージョンにコンパイル可能。
    - 以下のコマンドでイイ感じにコンパイルで変換できた。

```
tsc --noImplicitUseStrict --target es2015
```

  - これを、[create-react-app](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?React)で\
    生成した project に組み込んだらイイ感じになる。\
    ただし、JSX の部分が、React.createElement に変換されるので、\
    ここは元コードを使用する。

- 組合せ\
  SPA の MV* と Cordova (PhoneGap) を組み合わせる。

  - Cordova (PhoneGap) - .NET 開発基盤部会 Wiki\
    https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Cordova%20%28PhoneGap%29

> **補足（分離した場合の繋ぎ方）**: 原文の結論に沿って分離する場合、\
> **開発時と本番で繋ぎ方が変わる**点が実務上の要点になる。
>
> ```
> 【開発時】フロントの開発サーバ（Vite / webpack-dev-server）を使う
>    ブラウザ → localhost:5173（Vite）
>                 └ /api/* だけを localhost:5001（ASP.NET Core）へプロキシ
>      → ホット リロードが効く。CORS も不要
>
> 【本番】ビルド済みの静的ファイルを配信する
>    (a) ASP.NET Core の wwwroot に配置して同一オリジンで配信
>    (b) CDN / 静的ホスティングに置き、API だけ ASP.NET Core（要 CORS）
> ```
>
> ```js
> // vite.config.js（開発時のプロキシ）
> export default {
>   server: {
>     proxy: { '/api': { target: 'https://localhost:5001', secure: false } }
>   }
> }
> ```
>
> ```csharp
> // (a) SPA を同一オリジンで配信する場合
> app.UseDefaultFiles();
> app.UseStaticFiles();
> app.MapControllers();
> app.MapFallbackToFile("index.html");   // クライアント側ルーティングに委ねる
> ```
>
> **`MapFallbackToFile` が要点**で、\
> これが無いと SPA のディープ リンク（`/users/1` を直接開く）が 404 になる。
>
> **(a) を選べば CORS も認証 Cookie の問題も起きない**ため、\
> 「プロジェクトは分けるが、配信は同一オリジン」\
> という構成が実務では扱いやすい。

> **補足（`npm run eject` は現在ほぼ不要）**: 原文が触れている\
> `create-react-app` の `eject` は、\
> **CRA 自体が非推奨**（React 公式のドキュメントから削除）となったため、\
> 現在は前提が変わっている。
>
> | 用途 | 現在の第一候補 |
> | --- | --- |
> | React の雛形 | **Vite**（`npm create vite@latest`） |
> | フルスタック React | Next.js |
> | Angular | **Angular CLI**（`ng new`） |
> | Vue | **Vite**（`npm create vue@latest`） |
>
> Vite は設定ファイル（`vite.config.js`）が最初から見えるため、\
> **`eject` に相当する操作が不要**である。

## 参考

### [JavaScript Services](MS_JavaScriptServices)

案の定、廃止とのこと。

### [Visual Studio CodeによるSPA開発](MS_VSCodeSPADevelopment)

コレから MS 界隈でもデファクト化していく見込み。

> **補足**: この見立ても的中しており、\
> **フロントエンド開発は [Visual Studio Code](MS_VisualStudioCode) が事実上の標準**\
> になった。ASP.NET Core 側も VS Code + **C# Dev Kit** で開発できるため、\
> 「フロントは VS Code、バックエンドは Visual Studio」という\
> 使い分けをする必要も薄れている。

### CodeZine（コードジン）

#### ASP.NET Core 2.0でSPAテンプレートを使おう

- 【前編】 (1/2)\
  https://codezine.jp/article/detail/10599
- 【後編】 (1/2)\
  https://codezine.jp/article/detail/10618

### Microsoft Learn

- ASP.NET Core での SPA の開発\
  https://learn.microsoft.com/ja-jp/aspnet/core/client-side/spa/intro
- Visual Studio での JavaScript と TypeScript\
  https://learn.microsoft.com/ja-jp/visualstudio/javascript/
- ASP.NET Core Blazor\
  https://learn.microsoft.com/ja-jp/aspnet/core/blazor/

---

Tags: 移行, .NET開発, .NET Core, ASP.NET, ASP.NET Web API, ASP.NET SPA, JavaScript
