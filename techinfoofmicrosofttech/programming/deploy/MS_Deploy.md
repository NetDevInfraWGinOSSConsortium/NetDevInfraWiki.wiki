# デプロイ

- 戻る（[.NET開発](MS_DotNetDevelopment)）

## 概要

デプロイ系のトピック纏め。

> **補足（このページの構成）**: 「デプロイ」と一口に言っても、\
> **層が違う話が混在している**。本ページの子ページを層で整理すると\
> 次のようになる。
>
> ```
> 【ビルド／パッケージング】
>   [MSBuild]      … どうビルドするか
>   [NuGet]        … 依存をどう解決し、どう配布するか
>   [プリコンパイル] … 事前コンパイルで起動を速くする
>
> 【配付の方式】
>   [プログラムの配付技術]  … MSI / ClickOnce / xcopy …
>
> 【アプリ種別ごとの配置】
>   [ASP.NETの配置]         … Web Deploy
>   [.NETアプリをコンテナにデプロイ] … コンテナ
> ```
>
> [.NET Core](MS_DotNetCore) 系については\
> [.NET Coreのデプロイ](MS_DotNetCoreDeployment)（FDD / SCD）が\
> 対応する内容になる。

## 詳細

### [NuGet](MS_NuGet)

### [MSBuild](MS_MSBuild)

### [プリコンパイル](MS_Precompile)

### [プログラムの配付技術](MS_SoftwareDeploymentTechnology)

### [ASP.NETの配置（Web Deploy・Web Deployパッケージ）](MS_ASPNETDeployment)

### [.NETアプリをコンテナにデプロイ](MS_DeployDotNetAppToContainer)

---

Tags: 移行, デプロイ, .NET開発
