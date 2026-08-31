# PowerShell Core

- [TOP](MS_FrontPage) > [シェル](MS_Shell) > [PowerShell](MS_PowerShell)
  - PowerShell Core
  - [PowerShell ISE](MS_PowerShellISE)

## 概要

- OSS でクロスプラットフォームの PowerShell
- モダンライフサイクルポリシーを採用
- ランタイムに [.NET Core](MS_DotNetCore) を採用

## 詳細

（元ページ未記載）

> **補足（名称の変遷と現在地）**: 「PowerShell Core」という呼称は\
> **6.x 系での名称**で、現在は使われていない。
>
> | | Windows PowerShell | PowerShell Core | PowerShell |
> | --- | --- | --- | --- |
> | バージョン | ～ 5.1 | 6.x | **7.x 以降** |
> | 実行ファイル | `powershell.exe` | `pwsh.exe` | `pwsh.exe` |
> | ランタイム | [.NET Framework](MS_DotNetFramework) | [.NET Core](MS_DotNetCore) | .NET |
> | 対応 OS | Windows のみ | Windows / Linux / macOS | 同左 |
> | 開発 | **機能追加は終了**（Windows 同梱） | 終息 | 継続 |
>
> **7.0 で "Core" が外れた**のは、[.NET Core](MS_DotNetCore) が\
> .NET 5 で "Core" を外したのと同じ流れである\
> （→ [.NET Coreバージョンアップ](MS_DotNetCoreUpgrade)）。
>
> 重要なのは、**Windows PowerShell 5.1 と PowerShell 7 は別物で、\
> 同一マシンに共存する**という点。\
> 5.1 は Windows に同梱され続け、7 は別途インストールする。

> **補足（移行時の非互換）**: [シェル（スクリプト）の移行](MS_ShellScriptMigration)でも\
> 触れたとおり、5.1 で書いたスクリプトが 7 でそのまま動くとは限らない。\
> 実務で当たりやすいものを挙げておく。
>
> - **`Get-WmiObject` が削除された**\
>   → `Get-CimInstance` に置き換える\
>   （→ [サーバ更改（バージョン・アップ移行）](MS_ServerReplacement)）。
> - **[PSSnapin](MS_PowerShellModuleVsSnapin) が廃止された**\
>   → 古い製品の管理コマンドが読み込めない。
> - **既定のエンコーディングが UTF-8（BOM なし）になった**\
>   → 5.1 は BOM 付き UTF-16 や Shift_JIS だったため、\
>   ファイル出力の文字化けとして顕在化しやすい。
> - **一部の Windows 専用モジュールが動かない**\
>   → 互換性のため `Import-Module -UseWindowsPowerShell` で\
>   5.1 側にプロキシして呼び出せる（`WindowsCompatibility`）。
> - **[PowerShell ISE](MS_PowerShellISE) は 7 に付属しない**\
>   → 編集環境は [Visual Studio Code](MS_VisualStudioCode) へ移る。
>
> 逆に言えば、**Windows 専用の運用スクリプトを 5.1 のまま使い続ける**判断も\
> 現実的である。Windows PowerShell 5.1 は\
> OS のライフサイクルに従ってサポートされるため、\
> [VB6の保守](MS_VB6Maintenance) の VB6 ランタイムと似た位置づけにある。

> **補足（クロスプラットフォームであることの意味）**: Linux / macOS でも動くため、
>
> - **[コンテナ](MS_ContainerTechnology)の中で使える**\
>   （`mcr.microsoft.com/powershell` イメージが提供されている）
> - **CI / CD のスクリプトを OS 共通にできる**\
>   （[GitHub Actions](MS_GitHubActions) の `shell: pwsh` など）
> - **Azure の管理（Az モジュール）をどの OS からでも行える**
>
> といった使い方ができる。\
> ただし、Linux 上では [レジストリ](MS_RegistrySettings) や\
> [COM](MS_COM)、WMI といった Windows 固有の機能は当然使えない。

## 参考

- PowerShell Core：Dev Basics／Keyword - ＠IT\
  http://www.atmarkit.co.jp/ait/articles/1801/16/news026.html

- Windowsユーザーに贈るLinux超入門(38) | マイナビニュース
  - WindowsもLinuxもPowerShell 7、入り組んだPowerShell事情を整理\
    https://news.mynavi.jp/article/liunx_win-38/

- PowerShell Core 6 の入門メモ - Qiita\
  https://qiita.com/rubytomato@github/items/988885d3e9860239ab88

- 「PowerShell Core」をざっくり理解する。 | 4thsight.xyz\
  https://4thsight.xyz/8638

- PowerShell CoreからPowerShell 7に至る道\
  https://www.slideshare.net/stknohg/powershell-corepowershell-7

### IT Search+ - マイナビニュース

PowerShell Core入門 - 基本コマンドの使い方｜連載一覧｜開発ソフトウェア｜解説/事例記事\
https://news.mynavi.jp/itsearch/series/devsoft/powershell_core_-.html

### PowerShell | Microsoft Docs

- PowerShell スクリプト\
  https://docs.microsoft.com/ja-jp/powershell/scripting/overview

- への PowerShell Core のインストール
  - Windows\
    https://docs.microsoft.com/ja-jp/powershell/scripting/install/installing-powershell-on-windows
  - Linux\
    https://docs.microsoft.com/ja-jp/powershell/scripting/install/installing-powershell-on-linux
  - macOS\
    https://docs.microsoft.com/ja-jp/powershell/scripting/install/installing-powershell-on-macos
  - ARM\
    https://docs.microsoft.com/ja-jp/powershell/scripting/install/powershell-core-on-arm

> **移行メモ**: 上記インストール手順の URL は、\
> 製品名から "Core" が外れたことに伴い\
> `installing-powershell-core-on-*` から `installing-powershell-on-*` に\
> 変更されているため、現在の URL に修正した（ARM 版を除く）。

> **補足（現在のインストール方法）**: Windows では、\
> [winget](MS_WindowsPackageManager) から導入するのが簡単である。
>
> ```
> winget install Microsoft.PowerShell
> ```

### 本 Wiki 内

- [PowerShell](MS_PowerShell)
- [PowerShell ISE](MS_PowerShellISE)
- [PowerShell Module vs Snapin](MS_PowerShellModuleVsSnapin)
- [シェル（スクリプト）の移行](MS_ShellScriptMigration)
- [.NET Core](MS_DotNetCore)

---

Tags: シェル, インフラストラクチャ, Windows, クラウド, Azure
