# .NETアプリをコンテナにデプロイ

- 戻る（[デプロイ](MS_Deploy)）

## 概要

最近、[.NET 5](MS_DotNet5) も発表され、\
開発環境が、.NET Core on WSL（[WSL上での.NET Core開発](MS_DotNetCoreOnWSL)）の\
一本槍になってきたのでノーマークだったが。

## 詳細

[コンテナ技術](MS_ContainerTechnology)も進歩してきて、\
[コンテナのチェーン](MS_ContainerChain)も容易に構築できるようになってきた。

### [コンテナ技術](MS_ContainerTechnology)

### [コンテナのチェーン](MS_ContainerChain)

> **補足（このページが扱う「既存 .NET アプリ」）**: 本ページの参考リンクが\
> **Windows コンテナ**と **ASP.NET MVC の移行**に集中している点が要点である。
>
> ```
> 【.NET Core / .NET のアプリ】
>    Linux コンテナに素直に載る → .NET CoreのDockerコンテナ化 を参照
>
> 【.NET Framework のアプリ（既存資産）】
>    Linux コンテナには載らない
>    → Windows コンテナに「そのまま」載せる（Lift & Shift）
> ```
>
> つまり本ページは、\
> **「コードを書き換えずにコンテナの利点だけ得たい」**場合の選択肢を扱っている。
>
> | | Windows コンテナ | Linux コンテナ |
> | --- | --- | --- |
> | 動かせるもの | **.NET Framework もそのまま** | .NET Core / .NET のみ |
> | イメージ サイズ | **大きい**（数 GB） | 小さい（数百 MB） |
> | ホスト | Windows Server が必要 | 何でも |
> | 起動 | 遅い | 速い |
> | エコシステム | 限定的 | **豊富** |
>
> **Windows コンテナは「移行の踏み台」**として使い、\
> 最終的には .NET 系へ移して Linux コンテナに寄せる、\
> という段階論で捉えるのが実務的である\
> （[.NET 8への移行](MS_MigrationToDotNet8) の「モダナイゼーション・チャンス」の議論と同じ）。
>
> **補足（最新化）**: [Windows Serverコンテナ](MS_WindowsServerContainer) は継続しているが、\
> **[Hyper-V コンテナ](MS_HyperVContainer)（分離モード）**の\
> 用途は限定的になっている。\
> また、Windows コンテナは**ホストとコンテナの OS バージョンの一致**\
> （プロセス分離の場合）という制約があり、運用の自由度が低い点にも注意。

## 参考

### [コンテナ技術](MS_ContainerTechnology)

#### [Linux コンテナ](MS_ContainerTechnology)

#### [Windows コンテナ](MS_ContainerTechnology)

- [Windows Serverコンテナ](MS_WindowsServerContainer)
- [Hyper-V コンテナ](MS_HyperVContainer)

#### [Docker 系](MS_ContainerTechnology)

- Docker（`DNET_Docker.md`）
- Open PaaS（`DNET_OpenPaaS.md`）
- [Docker for Windows](MS_DockerForWindows)
- [Docker Desktop for Windows](MS_DockerDesktopForWindows)

### [Visual Studio](MS_VisualStudio) でのサポート

#### [Visual Studio Tools for Docker](MS_VSToolsForDocker)

#### [Visual Studio Kubernetes Tools](MS_VSKubernetesTools)

#### Visual Studio Code Docker extension（`MS_VSCodeDockerExtension.md`）

### Microsoft Learn

- Windows コンテナーとして既存の .NET アプリを展開する\
  https://learn.microsoft.com/ja-jp/dotnet/architecture/modernize-with-azure-containers/modernize-existing-apps-to-cloud-optimized/deploy-existing-net-apps-as-windows-containers

- Windows コンテナーへの ASP.NET MVC アプリケーションの移行\
  https://learn.microsoft.com/ja-jp/aspnet/mvc/overview/deployment/docker-aspnetmvc

- ASP.NET Core Web アプリ用の Azure ホスティングの推奨事項\
  https://learn.microsoft.com/ja-jp/dotnet/architecture/modern-web-apps-azure/azure-hosting-recommendations-for-asp-net-web-apps

### MSDN magazine

- 従来の .NET アプリを Docker で最新化する\
  https://msdn.microsoft.com/ja-jp/magazine/mt797650
- Docker と Windows Server Containers による .NET アプリの近代化\
  https://msdn.microsoft.com/ja-jp/magazine/mt814415

### [.NET CoreのDockerコンテナ化](MS_DotNetCoreDockerization)

---

Tags: 移行, コンテナ, デプロイ, .NET開発, ASP.NET
