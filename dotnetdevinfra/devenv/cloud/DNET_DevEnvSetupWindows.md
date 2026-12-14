# VM起動後の開発環境のセットアップ（Windows）

- [戻る](DNET_VMSetup)
  - VM起動後の開発環境のセットアップ（Windows）
  - [VM起動後の開発環境のセットアップ（Linux）](DNET_DevEnvSetupLinux)

## 概要

- クラウド環境に依存しないVM起動後のWindows開発環境のセットアップ。
- クライアントOSが利用できない場合、Windows Serverで構築を行う。

## 事前の準備

### 最初にHyper-Vが使えるか確認する。

- [Hyper-V](MS_HyperV)が使えないと、[Docker](#docker)（Docker for Windows）が使えない。

- コンパネの「機能と役割の追加」的な所から\
  「Hyper-V プラットフォーム」オプションが有効化できるかどうかを確認する。

- 参考
  - Windows 10 での Hyper-V の有効化 | Microsoft Docs\
    https://docs.microsoft.com/ja-jp/virtualization/hyper-v-on-windows/quick-start/enable-hyper-v

### VM起動後のWindows設定

#### 日本語化

- 外国語版 Windows 10 を日本語化する\
  https://www.vwnet.jp/Windows/w10/2016092501/OtherLang2jaJP.htm

- ヨコヤマ企画: 英語版Windows Server 2012 R2を日本語化する手順\
  http://yp.g20k.jp/2014/07/windows-server-2012-r2.html

- ~~Windows Azure 仮想マシン上のWindows Server 2012の日本語化は標準手順で OK - 雲のごとく - Site Home - MSDN Blogs~~\
  ~~http://blogs.msdn.com/b/daisukei/archive/2013/08/16/windows-azure-windows-server-2012-ok.aspx~~

※ **最近のWin10では、コンパネからではなく、歯車マークの設定から設定。**

#### Internet Explorer セキュリティ強化の構成

- Windows Server 2012 R2 の IE で\
  「Internet Explorer セキュリティ強化の構成が有効になっています」\
  を無効にする方法: ある SE のつぶやき\
  http://fnya.cocolog-nifty.com/blog/2013/12/windows-server-.html

#### Windows ファイアウォール

Windows ファイアウォールの\
「パブリック プロファイル」\
の既定値で80番は解放されている。

### 各種、ユーティリティのインストール

#### Chrome

https://www.google.co.jp/chrome/

#### サクラエディタ

[言語等に依存しない汎用開発支援ツール](DNET_GeneralDevTools)の該当節を参照。

## インストール

### Git

[Git](DNET_Git)

#### Gitのインストール

[Git](DNET_Git)の「インストール」の該当節を参照。

#### Git周辺ツール

- GUIツール（[Git](DNET_Git)の該当節を参照）
- Diffツール（[Git](DNET_Git)の該当節を参照）

### WSL

[Windows Subsystem for Linux](MS_WSL)

- インストール（[Windows Subsystem for Linux](MS_WSL)の該当節を参照）
- 利用方法（[Windows Subsystem for Linux](MS_WSL)の該当節を参照）

### Docker

[Docker](DNET_Docker)

Windowsの場合は、Docker for Windowsを。

- インストール（[Docker](DNET_Docker)の該当節を参照）
- 利用（試行）（[Docker](DNET_Docker)の該当節を参照）
- [各種RDBMSをDockerコンポーズ化する。](DNET_RDBMSDockerCompose)（ガチ）
- [各種NoSQLをDockerコンポーズ化する。](DNET_NoSQLDockerCompose)（ガチ）

### DBMS

ローカル・インストールを止めて、[Docker（Dockerコンポーズ）](#docker)でも良い。

#### MySQL

[MySQL + Connector/NET](MS_MySQLConnectorNET)

#### PostgreSQL

[PostgreSQL + NpgSql](MS_PostgreSQLNpgsql)

#### Oracle

[Oracle11gXE + ODP.NET Managed Driver](MS_Oracle11gXEODPNET)

#### SQL Server

[SQL Server](MS_SQLServer)

### WWWサーバ

#### IIS

[IIS](MS_IIS)

- 機能と役割の追加から、IIS、.NET、ASP.NETなどを有効化。

- 参考
  - Windows10でIISを（ホームページ）有効化する設定\
    http://www.wannko.net/windows10/iis/iis_00.html

  - Skypeがポート80と443を潰してた件 - プログラムdeタマゴ\
    http://nodamushi.hatenablog.com/entry/20120916/1347815156

#### nginx

[nginx](DNET_nginx)

基本的にコンテナ（[Dockerコンポーズ](DNET_DockerCompose)）から利用。

#### Apache

[Apache](DNET_Apache)

基本的にコンテナ（[Dockerコンポーズ](DNET_DockerCompose)）から利用。

### 統合開発環境 (IDE)

[統合開発環境 (IDE)](DNET_IDE)

#### Visual Studio

- [Visual Studioのローカル・インストール](MS_VisualStudio)

- SDKのインストール\
  既存品のTargetFrameworkをサポートする場合、\
  必要に応じて、SDKをダウンロードしてインストールする。

  - [Nuget使用時に「error MSB3086 ... AL.exe」が発生 - マイクロソフト系技術情報 Wiki](MS_NuGetMSB3086)

  - Download .NET SDKs for Visual Studio\
    https://dotnet.microsoft.com/download/visual-studio-sdks?utm_source=getdotnetsdk&utm_medium=referral

- 周辺環境

  - Framework版

    - IIS Expressで良いが、必要に応じて、[IISを有効化](#iis)する。

    - ASP.NET State Service ( ASP.NET 状態サービス )\
      利用する場合は、このサービスを自動起動にしておく。\
      VMを再起動した後、ASP.NETアプリケーションがエラーになるため。

  - Core版

    - IIS Expressで良いが、必要に応じて、\
      [IISを有効化](#iis)し、追加の構築や設定（[ASP.NET Coreのデプロイ](MS_ASPNETCoreDeployment)の該当節を参照）を行う必要がある。

    - Redisなどの周辺環境（[ASP.NET Coreの分散キャッシュ](MS_ASPNETCoreDistributedCache)を参照）は、\
      コンテナ（[Dockerコンポーズ](DNET_DockerCompose)）上に構築するのが良い。

#### Node.js

[Node.js](DNET_NodeJs)

メインで[Node.js](DNET_NodeJs)系の開発ツールを使用しなくても、\
Additionalに[npm](DNET_npm)系開発ツールを使うこともある。

### Azure関連

#### Azure CLI

[Azure CLI](MS_AzureCLI)

#### Azure Data Studio

[Azure Kubernetes Service (AKS)](MS_AKS)の該当節を参照。

## 参考

### Hyper-V

[Hyper-V](MS_HyperV)

### Microsoft Docs

- チュートリアル - Azure での SQL、IIS、.NET スタックを実行する VM の作成\
  https://docs.microsoft.com/ja-jp/azure/virtual-machines/windows/tutorial-iis-sql

### OSSコンソーシアム

- Zoomの録画をYoutubeにアップロード。

  - 開発基盤部会 第2回 セルフZoom 部会 - YouTube

    - 在宅に適した分散型バージョン管理システム、Gitの利用方法の紹介\
      https://www.youtube.com/watch?v=7XgZRIN_j7A

    - おまけ動画（WSLとDocker Desktopをインストールして使用する）\
      https://www.youtube.com/watch?v=05PigZHSj2Y

- Blogにも掲載

  - 第2回 部会

    - 在宅に適した分散型バージョン管理システム、Gitの利用方法\
      `https://www.osscons.jp/jo5t4453u-537/`

    - おまけ動画（WSLとDocker Desktopをインストールして使用する）\
      `https://www.osscons.jp/jo4be1po3-537/`

  - Git、GitHubの説明で思った、Conflict解消のシナリオも幾つかあるね。\
    `https://www.osscons.jp/jotfhd8w9-537/`

> **移行メモ**
>
> - 元 Wiki の打ち消し線記法（`%%〜%%`）は Markdown の `~~〜~~` に、
>   `&color(red){〜};` は太字に置き換えた。
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所が多数あるが、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [Hyper-V](MS_HyperV) /
>   [Windows Subsystem for Linux](MS_WSL) /
>   [MySQL + Connector/NET](MS_MySQLConnectorNET) /
>   [PostgreSQL + NpgSql](MS_PostgreSQLNpgsql) /
>   [Oracle11gXE + ODP.NET Managed Driver](MS_Oracle11gXEODPNET) /
>   [SQL Server](MS_SQLServer) / [IIS](MS_IIS) /
>   [Visual Studio](MS_VisualStudio) / [MS_NuGetMSB3086](MS_NuGetMSB3086) /
>   [ASP.NET Coreのデプロイ](MS_ASPNETCoreDeployment) /
>   [ASP.NET Coreの分散キャッシュ](MS_ASPNETCoreDistributedCache) /
>   [Azure CLI](MS_AzureCLI) /
>   [Azure Kubernetes Service (AKS)](MS_AKS) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, Windows, 開発環境, VM, Hyper-V, Docker, WSL, Visual Studio, IIS, Azure CLI
