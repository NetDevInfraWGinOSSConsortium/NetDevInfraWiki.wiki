# ASP.NET Coreの開発

- 戻る（[ASP.NET Core](MS_ASPNETCore)）

## 概要

ASP.NET Core 開発について、ぼちぼち書いて行く。

> **補足（本ページの位置づけ／最新化）**: 本ページは\
> **ASP.NET Core 1.0〜2.0 時代（VS 2015〜2017）の検証記録**である。\
> 手順そのものは現在と大きく異なるため、\
> **「当時どこでつまずいたか」の記録**として読むのが妥当である。
>
> 現在の開始手順は、次の 1 行に集約される。
>
> ```bash
> dotnet new mvc -o MyApp && cd MyApp && dotnet run
> ```
>
> | | 本ページの時代（2016〜2017） | **現在** |
> | --- | --- | --- |
> | 必要なもの | VS 2015/2017 + .NET Core SDK を個別に | **.NET SDK だけ**（VS 任意） |
> | プロジェクト形式 | `project.json` → `.csproj` へ移行の混乱期 | **SDK スタイルに統一** |
> | 起動 | `Startup.cs` の 2 メソッド | **`Program.cs` 1 ファイル**（最小ホスティング） |
> | エディタ | VS 中心 | **VS / VS Code / Rider / CLI** いずれも一級 |
> | 実行 | IIS Express | **Kestrel**（`dotnet run`） |

## 1st Step

Windows + VS2015 で、以下の手順で[ASP.NET Core](MS_ASPNETCore)開発手順をざっくり検証できた。

### 環境

[開発環境を構築](MS_DotNetStandard)

### 実装

#### テンプレート

VS2015 で、[ASP.NET MVC](MS_ASPNETMVC)の認証なしテンプレートを生成する。

#### MVC

次いで、

- Controller 部分に、[以下のデータアクセス](#データアクセス)を実装し、
- Model（ViewModel）にデータを詰め、
- View で Model（ViewModel）データを表示する。

#### データアクセス

- 以下の内、[Dapper](MS_Dapper) + [SQL Server](MS_SQLServer) のスタックを選択した。

  - .NET Coreで幾つかのデータベースアクセスを試してみる（SQL Server編） - Qiita\
    http://qiita.com/zaburo/items/0a215f4d9fad0aa0b8ef
  - ASP.NET Core(Dapper)でMySQLを使う - Qiita\
    http://qiita.com/zaburo/items/239612ab632bcb5ab18c

- [Dapper](MS_Dapper)については、以下、NuGet からインストール可能。

  - NuGet Gallery | Dapper dot net 1.50.2\
    https://www.nuget.org/packages/Dapper/

> **補足（現在のテンプレートと構成）**: `dotnet new` の主なテンプレートを\
> 整理しておく。**用途に応じて選ぶ**のが現在の入口である。
>
> | テンプレート | 内容 |
> | --- | --- |
> | **`web`** | 空の Web アプリ（最小構成） |
> | **`webapi`** | **Web API**（最小 API または Controller） |
> | **`mvc`** | MVC（Controller + View） |
> | `razor` / `webapp` | Razor Pages |
> | **`blazor`** | Blazor Web App（.NET 8 で統合） |
> | `mvc -au Individual` | **ASP.NET Core Identity 付き**（認証あり） |
>
> ```bash
> dotnet new list                  # 一覧
> dotnet new mvc -au Individual    # 認証付き MVC
> dotnet new webapi -o Api --use-controllers
> ```
>
> **データ アクセス**も選択肢が整理された\
> （[ADO.NET vs ORM](MS_ADONETVsORM)）。
>
> | 用途 | 現在の第一候補 |
> | --- | --- |
> | 汎用 O/R マッピング | **[EF Core](MS_EntityFrameworkCore)** |
> | 軽量・SQL を自分で書く | **[Dapper](MS_Dapper)** |
> | SQL Server のドライバー | **`Microsoft.Data.SqlClient`**（`System.Data.SqlClient` は非推奨） |
>
> 本ページが挙げる `System.Data.SqlClient` 系の記事は\
> **ドライバーが置き換わっている**点に注意する。

## 2st Step

以下を参考に、ASP.NET Core 2.0 を実装してみる。

- [.NET Core SDK をインストール](MS_DotNetStandard)

- [しばやん雑記](#しばやん雑記)

### [IIS 上で動作させる。](MS_ASPNETCoreDeployment)

### [Linux の Web サーバ上で動作させる。](MS_ASPNETCoreDeployment)

### [WSL で開発してみる。](MS_WSL)

> **移行メモ（表記）**: 原文の見出し「2st Step」「3st Step」は\
> **2nd / 3rd** の誤りだが、原文の節構造を保つため見出し名はそのままとした。

## 3st Step

### [ASP.NET Coreへの移行](MS_MigrationToASPNETCore)

### Visual Studio Code による開発（[CSharp for Visual Studio Code](MS_CSharpForVSCode)）

> **補足（現在の開発サイクル）**: 本ページが「Step」として\
> 段階的に検証している内容は、現在は次のように定型化している。
>
> ```bash
> # ① 作る
> dotnet new webapi -o Api && cd Api
>
> # ② 開発中は自動リビルド・自動リロード
> dotnet watch run
>
> # ③ テスト
> dotnet test
>
> # ④ 発行（[ASP.NET Coreのデプロイ](MS_ASPNETCoreDeployment)）
> dotnet publish -c Release -o ./publish
> ```
>
> **`dotnet watch`** はファイル変更を検知して\
> ホット リロード（可能な範囲でプロセスを再起動せずに反映）するため、\
> 本ページの時代より開発の反復が大幅に速くなっている。
>
> **開発時の構成**については\
> [.NET Core config](MS_DotNetCoreConfig) と\
> **ユーザー シークレット**（接続文字列をリポジトリに置かない仕組み）を参照。
>
> ```bash
> dotnet user-secrets init
> dotnet user-secrets set "ConnectionStrings:Default" "Server=...;"
> ```
>
> 複数サービスをまとめて起動・観測したい場合は\
> [.NET Aspire](MS_DotNetAspire) も選択肢になる。

## 参考

- ONE-RUN - プログラミング、ブログ、制作物 > コード > ASP.NET Core\
  https://st40.xyz/one-run/3/54/

- Google Cloud Platform Japan 公式ブログ: ASP.NET Core アプリを GCP にデプロイする 4 つの方法\
  https://cloudplatform-jp.googleblog.com/2017/10/4-ways-you-can-deploy-an-ASP.NET-Core-app-to-GCP.html

### Microsoft Learn

- ASP.NET Core の概要\
  https://learn.microsoft.com/ja-jp/aspnet/core/

  - ASP.NET Core の基礎
    - ASP.NET Core の基礎の概要\
      https://learn.microsoft.com/ja-jp/aspnet/core/fundamentals/
    - 最小 API の概要\
      https://learn.microsoft.com/ja-jp/aspnet/core/fundamentals/minimal-apis/overview

  - ホスティングと配置
    - IIS を使用した Windows での ASP.NET Core のホスト\
      https://learn.microsoft.com/ja-jp/aspnet/core/host-and-deploy/iis/
    - Nginx 搭載の Linux で ASP.NET Core をホストする\
      https://learn.microsoft.com/ja-jp/aspnet/core/host-and-deploy/linux-nginx

  - `dotnet watch` によるホット リロード\
    https://learn.microsoft.com/ja-jp/aspnet/core/test/hot-reload

### Qiita

- ASP.NET_Coreに関するn件の投稿\
  https://qiita.com/tags/ASP.NET_Core
  - Visual Studio 2017 による ASP.NET Core アプリの Docker コンテナーの利用 - Qiita\
    https://qiita.com/hiromasa-masuda/items/e1a58ad8dce0ea68bb91

### kent_ocean

- Visual Studio 2015 で ASP.Net Core アプリ の開発環境を整えるまで\
  http://qiita.com/kent_ocean/items/830017ac221344e1fb1e
- .NET Core で ウェブサーバ Kestrel を使ってウェブアプリを作ってみるテスト\
  http://qiita.com/kent_ocean/items/5f2e791623763a97a9e0
- ASP.NET Core で作る MVC Web アプリケーション (フォーム認証付き)\
  http://qiita.com/kent_ocean/items/8c58261d722638ecc225

### creativewebjp

- ASP.NET Core アプリを Ubuntu サーバーで公開\
  http://qiita.com/creativewebjp/items/48ede6a3f920ba26ff59
- ASP.NET Core アプリを Linux サーバーで公開 - クリエイティブWeb\
  https://creativeweb.jp/code/aspdotnetcore-linux

### CodeZine

- 「いよいよ登場「ASP.NET Core 1.0」 マルチプラットフォームな.NETとは？」連載一覧\
  https://codezine.jp/article/corner/674
  - ASP.NET Coreの概要を理解してセットアップしよう\
    https://codezine.jp/article/detail/9681
  - ASP.NET Coreアプリケーションをビルドして起動してみよう\
    https://codezine.jp/article/detail/9747
  - ASP.NET Coreの雛形コードを見てみよう\
    https://codezine.jp/article/detail/9778

### とあるコンサルタントのつぶやき

- Hello World, ASP.NET Core 1.0!\
  https://blogs.msdn.microsoft.com/nakama/2016/07/07/aspnetcore10/
  - Part 1. ASP.NET Core 1.0 ことはじめ\
    https://blogs.msdn.microsoft.com/nakama/2016/07/07/aspnetcore10-part1/
  - Part 2. Entity Framework Core 1.0 の基本的な使い方\
    https://blogs.msdn.microsoft.com/nakama/2016/07/07/aspnetcore10-part2/
  - Part 3. ASP.NET MVC Core 1.0 の基本的な使い方\
    https://blogs.msdn.microsoft.com/nakama/2016/07/07/aspnetcore10-part3/
  - Part 4. ページレイアウトの構造化\
    https://blogs.msdn.microsoft.com/nakama/2016/07/07/aspnetcore10-part4/
  - Part 5. ASP.NET Web API を使った SPA 型 Web アプリ開発\
    https://blogs.msdn.microsoft.com/nakama/2016/07/07/aspnetcore10-part5/
  - Part 6. ASP.NET MVC Coreによるデータ更新アプリ\
    https://blogs.msdn.microsoft.com/nakama/2016/07/07/aspnetcore10-part6/
  - Part 7. ASP.NET Web API による SPA 型データ更新アプリ\
    https://blogs.msdn.microsoft.com/nakama/2016/07/07/aspnetcore10-part7/
  - 完成したコード（サンプルデータベース入り）\
    https://1drv.ms/u/s!AqgkcXajfc8dg_YLKXtfUBRTWIdXow

### しばやん雑記

- Visual Studio 2017 Update 3 (15.3) と ASP.NET Core 2.0 などがやっとリリース\
  http://blog.shibayan.jp/entry/20170815/1502731412
- ASP.NET Core MVC を使ってアプリケーションを書いた際に悩んだポイント\
  http://blog.shibayan.jp/entry/20170927/1506518636
- ASP.NET Core 2.0×App Service on Linux // Speaker Deck\
  https://speakerdeck.com/shibayan/asp-dot-net-core-2-dot-0-x-app-service-on-linux

---

Tags: 移行, .NET開発, .NET Core, ASP.NET, ASP.NET MVC
