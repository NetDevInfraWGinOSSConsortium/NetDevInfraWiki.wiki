# .NET 6への移行

- 戻る
  - [移行・マイグレーション](MS_Migration) > [各種、技術毎の移行性](MS_MigratabilityByTechnology) > [.NETのクロスプラットフォーム対応](MS_DotNetCrossPlatform)
  - [.NET Core](MS_DotNetCore) > [.NET 5](MS_DotNet5) > [.NET 6](MS_DotNet6) > [.NET 8](MS_DotNet8) > [.NET 10](MS_DotNet10)
    - [.NET Coreへの移行](MS_MigrationToDotNetCore)
    - [.NET 5への移行](MS_MigrationToDotNet5)
    - .NET 6への移行
    - [.NET 8への移行](MS_MigrationToDotNet8)
    - [.NET 10への移行](MS_MigrationToDotNet10)

## 概要

.NET 6（.NET として最初の長期サポート（LTS）版）が\
リリースされたので、下に移行情報をサマリしてみた。

> **補足**: 「.NET として最初の LTS 版」は\
> **.NET 6 については正しい**（`.NET Core` から `.NET` へ改称された系列で最初の LTS）。\
> 同じ文が [.NET 8への移行](MS_MigrationToDotNet8)、\
> [.NET 10への移行](MS_MigrationToDotNet10) にも書かれているが、\
> そちらは当てはまらないため、各ページで訂正している。

## 詳細

| # | 対象 | 評価 | 備考 |
| --- | --- | --- | --- |
| 1 | Console | 非常に高い | app.config の appsettings.json 化と、その初期化コードを足す程度で移行作業が完了した。 |
| 2 | [Windows Forms](MS_WindowsForms) | 非常に高い | ただし、UI コンポーネント等に互換性があることが前提となる。 |
| 3 | [WPF](MS_WPF) | 非常に高い | ただし、UI コンポーネント等に互換性があることが前提となる。 |
| 4 | [ASP.NET Web Forms](MS_ASPNETWebForms) | － | Core 版は存在せず。 |
| 5 | [ASP.NET Core MVC](MS_ASPNETCoreMVC) | 中程度 | Console と同様の変更に加え、「脱 System.Web による API 変更」、「新しい DI による構成方法の変更」、「要求処理パイプラインの変更」、「認証周りの API の変更」など、技術的な難易度は少々高いが、コード変更（ポーティング）の手数はそれほど多くならない。 |
| 6 | ASP.NET Core WebAPI | 高い | 技術的には、CORS の構成方法が異なっている以外、前述の MVC と大差はないが、WebAPI は MVC と比べて UI レイヤ ≒ API の I/F 変更の多いフレームワーク レイヤが薄いので、移行の難易度は MVC ほど高くない。また、[WebApiCompatShim](MS_ASPNETCoreMVC) を使用すると .NET Framework と同じスタイルでインターフェイスを記述できるので移行性は更に高まる。 |
| 7 | ASP.NET Core SPA（[ASP.NET Core SPAテンプレート](MS_ASPNETCoreSPATemplate)） | 対象外 | 非推奨（Visual Studio ＋ React のスタックの情報より、任意エディタ ＋ CLI ツールのスタックの情報の方がインターネット上の情報が多数ある。） |

> **移行メモ（原文の表について）**: 原文はセル結合（`~`）で\
> 「非常に高い」「ただし、UI コンポーネント等に…」を 2〜3 行にまたがらせていたが、\
> GitHub Wiki の表はセル結合に対応しないため、**同じ値を展開**した。

> **補足（この評価表が示すもの）**: 移行の難易度が\
> **「Windows 固有の基盤にどれだけ依存しているか」** で決まる、\
> という構図が読み取れる。
>
> ```
> 【易しい】Console / WinForms / WPF
>            → ランタイムを差し替えるだけ。UI は Windows のまま
>
> 【中程度】ASP.NET Core MVC / WebAPI
>            → System.Web（IIS 前提の基盤）から離れる必要がある
>
> 【不可】  ASP.NET Web Forms
>            → 移行先が存在しない
> ```
>
> **`System.Web` からの脱却**が Web 系の移行の本体である。\
> `HttpContext.Current`、`Server.MapPath`、`Session`、`ViewState` といった\
> **どこからでも触れるグローバルな仕組み**が、\
> ASP.NET Core では **DI で明示的に注入する**形に変わっている。\
> このため「手数は多くないが、考え方の変更が要る」という\
> 原文の評価になる。
>
> **補足（WebApiCompatShim について）**: 現在は\
> **提供されていない**（ASP.NET Core 3.0 で廃止）。\
> `ApiController` 互換のスタイルで書けた移行支援パッケージだったが、\
> 現在は素直に ASP.NET Core のコントローラーへ書き換えることになる。

> **補足（Web Forms の移行先）**: 原文が「Core 版は存在せず」と\
> 切り捨てているとおり、**ASP.NET Web Forms に直接の移行先は無い**。\
> 現実的な選択肢は次のいずれかになる。
>
> | 方針 | 内容 |
> | --- | --- |
> | **残す** | .NET Framework 4.8 のまま維持（[.NET Framework](MS_DotNetFramework) 参照） |
> | **Blazor へ** | イベント駆動・コンポーネント指向という点で発想が近い |
> | MVC / Razor Pages へ | Web の標準的な作りに寄せる（実質作り直し） |
> | SPA ＋ WebAPI へ | フロントを分離する（最も大きな変更） |
>
> **Blazor Server** は「サーバー側でイベントを処理し、\
> 差分だけを画面に反映する」という点が Web Forms のポストバックに似ており、\
> 移行先として案内されることが多い。\
> ただし ViewState や Web Forms のコントロールがそのまま使えるわけではなく、\
> **UI は作り直しになる**点は変わらない。

## 参考

- .NET Framework → .NET 6 モダナイズの初めの一歩\
  「移行計画（手間やコストの見積もり）」の作成に\
  便利なツール：.NET 6 移行入門（3） - ＠IT\
  https://atmarkit.itmedia.co.jp/ait/articles/2203/25/news003.html

### Microsoft Learn

- .NET 6 での破壊的変更\
  https://learn.microsoft.com/ja-jp/dotnet/core/compatibility/6.0

### OSSC

#### Blog

- .NET が Linux 上でも動作する。\
  .NET Core 移行と Open 棟梁の .NET Core 対応情報 (2018/04)\
  `https://www.osscons.jp/jovxsnjzb-537/`

- .NET Core2.0 移行の移行性に関する報告 (2018/05)\
  `https://www.osscons.jp/jofbwaon0-537/`

- ASP.NET Core の Linux 開発環境に\
  ついての考察(WSL or Docker) (2018/05)\
  `https://www.osscons.jp/jotmuz8dq-537/`

- ASP.NET Core のフロントエンド\
  開発環境に関する考察 (2018/06)\
  `https://www.osscons.jp/jol7cqgyj-537/`

- .NET の暗号ライブラリが進化\
  している件について。(2018/11)\
  `https://www.osscons.jp/jo0xhcron-537/`

- 汎用認証サイト ASP.NET Core 版の\
  実装が完了しました。(2019/01)\
  `https://www.osscons.jp/jo4cm3lif-537/`

- そう言えば、.NET 5 がアナウンス\
  されていましたね。（2019/05）\
  `https://www.osscons.jp/jo74jm34c-537/`

- Visual Studio や .NET のバージョンアップの度に\
  苦しむ Startup クラス修正問題 (2019/09)\
  `https://www.osscons.jp/jo7bdq086-537/`

- .NET Core 3 DesktopPack への移行対応\
  をしてみた（Open 棟梁）。（2019/11）\
  `https://www.osscons.jp/jo0d1tu6a-537/`

- 「Open 棟梁」を .NET Core 3.0 から、\
  .NET Core 3.1 へアップグレードしてみる。（2020/06）\
  `https://www.osscons.jp/jov00r1c7-537/`

#### 当該 Wiki

- [dotnetコマンド](MS_DotNetCommand)

- [.NET Standard](MS_DotNetStandard) > [.NET Standardへの移行](MS_MigrationToDotNetStandard)

- [.NET Core](MS_DotNetCore)
  - [.NET Coreの開発](MS_DotNetCoreDevelopment)
  - [.NET Coreのデプロイ](MS_DotNetCoreDeployment)
  - [.NET Coreへの移行](MS_MigrationToDotNetCore)

- [ASP.NET Core](MS_ASPNETCore)
  - [ASP.NET Coreの開発](MS_ASPNETCoreDevelopment)
  - [ASP.NET Coreのデプロイ](MS_ASPNETCoreDeployment)
  - [ASP.NET CoreのWebサーバ](MS_ASPNETCoreWebServer)
  - [ASP.NET Coreへの移行](MS_MigrationToASPNETCore)

  - フレームワーク
    - [ASP.NET Core MVC](MS_ASPNETCoreMVC)
    - ~~ASP.NET Core Web API~~
    - [ASP.NET Web Pages](MS_ASPNETWebPages)

  - [ASP.NET Core における 認証](MS_ASPNETCoreAuthentication)
    - [ASP.NET Core Identity](MS_ASPNETCoreIdentity)
    - [ASP.NET Identity の Community STS](MS_ASPNETIdentityCommunitySTS)

- [.NET Core config](MS_DotNetCoreConfig)
  - [ASP.NET Coreのデータ保護](MS_ASPNETCoreDataProtection)
  - [ASP.NET CoreのSession利用方法](MS_ASPNETCoreSession) > [ASP.NET Coreの分散キャッシュ](MS_ASPNETCoreDistributedCache)
  - [.NET Core における DI](MS_DotNetCoreDI) > [ASP.NET Core における DI](MS_ASPNETCoreDI)

- On Linux
  - [WSL上での.NET Core開発](MS_DotNetCoreOnWSL)
  - [.NET CoreのDockerfile](MS_DotNetCoreDockerfile)
  - [.NET CoreのDockerコンテナ化](MS_DotNetCoreDockerization)

- [Windows Desktop Packsへの移行](MS_MigrationToWindowsDesktopPacks)

- [.NET Coreバージョンアップ](MS_DotNetCoreUpgrade)

#### 開発基盤部会 Wiki

- [.NET Core on Linux](DNET_DotNetCoreOnLinuxOverview)
  - [.NET Core on Linuxのポイント](DNET_DotNetCoreOnLinux)
  - [.NET Coreのインストールとデプロイ](DNET_DotNetCoreInstallDeploy)
  - [ASP.NET Coreのインストールとデプロイ](DNET_ASPNETCoreInstallDeploy)
    - [nginxでASP.NET Coreをホストする](DNET_NginxHostASPNETCore)

---

Tags: 移行, .NET開発, .NET Core
