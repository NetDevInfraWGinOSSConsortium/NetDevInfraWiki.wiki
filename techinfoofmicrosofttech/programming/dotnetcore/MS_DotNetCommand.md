# dotnetコマンド

- 戻る
  - [.NET Core](MS_DotNetCore)
  - [.NET Standard](MS_DotNetStandard)

## 概要

[.NET Core](MS_DotNetCore) の dotnet コマンドを使い倒す。

> **補足（dotnet コマンドの立ち位置）**: `dotnet` は\
> **SDK と実行ホストを兼ねた単一の入口**である。
>
> ```
> dotnet new     … テンプレートからプロジェクトを作る
> dotnet restore … 依存パッケージを取得（NuGet）
> dotnet build   … ビルド（内部で MSBuild を呼ぶ）
> dotnet test    … テスト実行
> dotnet publish … 発行（配置用の成果物を作る）
> dotnet run     … ビルドして実行（開発時）
> dotnet App.dll … 発行済みアプリの実行（本番時）
> ```
>
> [Visual Studio](MS_VisualStudio) に依存せずに\
> **同じことが CLI で完結する**ことが、\
> クロスプラットフォーム化と CI/CD の前提になっている。

## 詳細

### 情報

#### 基本情報

```
$ dotnet --info
.NET Command Line Tools (2.0.0)

Product Information:
 Version:            2.0.0
 Commit SHA-1 hash:  cdcd1928c9

Runtime Environment:
 OS Name:     ubuntu
 OS Version:  16.04
 OS Platform: Linux
 RID:         ubuntu.16.04-x64
 Base Path:   /usr/share/dotnet/sdk/2.0.0/

Microsoft .NET Core Shared Framework Host

  Version  : 2.0.0
  Build    : e8b8861ac7faf042c87a5c2f9f2d04c98b69f28d
```

> **補足**: `dotnet --info` は**インストール済みの SDK とランタイムの\
> 一覧**も表示する（現在の版）。\
> 「ビルドは通るのに実行できない」といった問題の切り分けで最初に見る。
>
> ```bash
> dotnet --list-sdks       # SDK の一覧
> dotnet --list-runtimes   # ランタイムの一覧
> ```
>
> なお、**どの SDK を使うか**は `global.json` で固定できる\
> （後述のテンプレート一覧にも `globaljson` がある）。\
> チーム内で SDK のバージョンを揃えたい場合に使う。

#### テンプレート

現時点でサポートされているテンプレートを知ることが出来る。

```
>dotnet new --help
Templates                                         Short Name               Language          Tags
----------------------------------------------------------------------------------------------------------------------------------
Console Application                               console                  [C#], F#, VB      Common/Console
Class library                                     classlib                 [C#], F#, VB      Common/Library
WPF Application                                   wpf                      [C#]              Common/WPF
WPF Class library                                 wpflib                   [C#]              Common/WPF
WPF Custom Control Library                        wpfcustomcontrollib      [C#]              Common/WPF
WPF User Control Library                          wpfusercontrollib        [C#]              Common/WPF
Windows Forms (WinForms) Application              winforms                 [C#]              Common/WinForms
Windows Forms (WinForms) Class library            winformslib              [C#]              Common/WinForms
Worker Service                                    worker                   [C#]              Common/Worker/Web
Unit Test Project                                 mstest                   [C#], F#, VB      Test/MSTest
NUnit 3 Test Project                              nunit                    [C#], F#, VB      Test/NUnit
NUnit 3 Test Item                                 nunit-test               [C#], F#, VB      Test/NUnit
xUnit Test Project                                xunit                    [C#], F#, VB      Test/xUnit
Razor Component                                   razorcomponent           [C#]              Web/ASP.NET
Razor Page                                        page                     [C#]              Web/ASP.NET
MVC ViewImports                                   viewimports              [C#]              Web/ASP.NET
MVC ViewStart                                     viewstart                [C#]              Web/ASP.NET
Blazor Server App                                 blazorserver             [C#]              Web/Blazor
ASP.NET Core Empty                                web                      [C#], F#          Web/Empty
ASP.NET Core Web App (Model-View-Controller)      mvc                      [C#], F#          Web/MVC
ASP.NET Core Web App                              webapp                   [C#]              Web/MVC/Razor Pages
ASP.NET Core with Angular                         angular                  [C#]              Web/MVC/SPA
ASP.NET Core with React.js                        react                    [C#]              Web/MVC/SPA
ASP.NET Core with React.js and Redux              reactredux               [C#]              Web/MVC/SPA
Razor Class Library                               razorclasslib            [C#]              Web/Razor/Library/Razor Class Library
ASP.NET Core Web API                              webapi                   [C#], F#          Web/WebAPI
ASP.NET Core gRPC Service                         grpc                     [C#]              Web/gRPC
dotnet gitignore file                             gitignore                                  Config
global.json file                                  globaljson                                 Config
NuGet Config                                      nugetconfig                                Config
Dotnet local tool manifest file                   tool-manifest                              Config
Web Config                                        webconfig                                  Config
Solution File                                     sln                                        Solution
Protocol Buffer File                              proto                                      Web/gRPC

Examples:
    dotnet new mvc --auth Individual
    dotnet new webconfig
    dotnet new --help
```

> **補足（最新化）**: テンプレートの一覧は SDK の版によって変わる。\
> 現在の主な差分は次のとおり。
>
> | 変化 | 内容 |
> | --- | --- |
> | **一覧の表示** | `dotnet new --help` → **`dotnet new list`** |
> | **SPA テンプレート** | `angular` / `react` / `reactredux` は**削除**（原文の [.NET 6への移行](MS_MigrationToDotNet6) が「非推奨」としていたとおり） |
> | **Blazor** | `blazorserver` / `blazorwasm` → **`blazor`** に統合（レンダリング モードを選ぶ方式） |
> | 追加 | `.NET Aspire` 関連（`aspire-*`）、`webapiaot` など |
>
> `--auth Individual` のような**オプション**もテンプレートごとに違い、\
> `dotnet new mvc --help` で確認できる。

#### , etc.

### ビルド・デプロイ

#### ビルド

以下の様に使用している。

```
dotnet msbuild /p:Configuration=%BUILD_CONFIG% -v:d ".\xxxx.sln"
```

- 参考
  - https://github.com/OpenTouryoProject/OpenTouryo/blob/develop/root/programs/CS/2_Build_NuGet_netstd20.bat
  - https://github.com/OpenTouryoProject/OpenTouryo/blob/develop/root/programs/CS/z_Common.bat

> **補足（`dotnet build` との違い）**: `dotnet build` は\
> 内部で MSBuild を呼ぶ**ラッパー**であり、\
> **暗黙に `restore` を実行する**などの気配りが入っている。
>
> ```bash
> dotnet build -c Release              # 通常はこちら
> dotnet msbuild /p:... /t:...         # MSBuild のターゲットを直接指定したいとき
> ```
>
> 原文が `dotnet msbuild` を使っているのは、\
> **ターゲットやプロパティを細かく制御する**ためと解される。\
> `-v:d`（詳細ログ）は**ビルドが落ちる原因を追う**ときに有用。\
> 詳細は [MSBuild](MS_MSBuild) を参照。

#### デプロイ

- 以下のエラーが発生する場合、

```
Error:
  An assembly specified in the application dependencies manifest (hogehoge.deps.json) was not found:
```

- 以下の [SCD 設定](MS_DotNetCoreDeployment)で発行する。

```bash
$ dotnet publish -c Release -r XXXX --self-contained
```

  - XXXX は、RuntimeIdentifiers（RID 値）。
  - RuntimeIdentifiers に何を設定すべきか？は以下のコマンドから確認できる。

```
$ cat /etc/os-release
NAME="Ubuntu"
VERSION="16.04.3 LTS (Xenial Xerus)"
ID=ubuntu
ID_LIKE=debian
PRETTY_NAME="Ubuntu 16.04.3 LTS"
VERSION_ID="16.04"
HOME_URL="http://www.ubuntu.com/"
SUPPORT_URL="http://help.ubuntu.com/"
BUG_REPORT_URL="http://bugs.launchpad.net/ubuntu/"
VERSION_CODENAME=xenial
UBUNTU_CODENAME=xenial
```

> **補足（deps.json とは何か）**: 発行時に生成される\
> **依存関係のマニフェスト**で、「どのアセンブリを、どこから読むか」を\
> ランタイムに指示するファイルである。
>
> ```
> App.dll              … アプリ本体
> App.deps.json        … 依存の一覧（これが実行時に読まれる）
> App.runtimeconfig.json … どのランタイムで動かすか
> ```
>
> 原文のエラーは、**deps.json が要求するアセンブリが\
> 実行環境に無い**ときに出る。典型的には、
>
> - ネイティブ依存（プラットフォーム固有の `.so` / `.dll`）が足りない、
> - FDD で発行したが、RID 固有のアセットが解決できない、
>
> という状況。SCD にすると**すべて同梱される**ため解決する、\
> というのが原文の対処である。
>
> **補足（最新化）**: RID の指定は現在\
> **`ubuntu.16.04-x64` のようなディストリビューション固有の値は非推奨**で、\
> **`linux-x64`** のような簡素な RID を使う\
> （`/etc/os-release` を見る必要は基本的に無くなった）。
>
> ```bash
> dotnet publish -c Release -r linux-x64 --self-contained true
> ```

#### , etc.

### 実行

#### 通常実行

#### トレース実行

- システムコールをトレースして原因を特定する。

```bash
$ strace -o log.txt dotnet XXXX.dll
```

- 原因の特定\
  ログ・ファイルから以下を発見。
  - カレント・ディレクトリが違っていてファイルを読み込めなかった。

```
open("SHA256RSA.pfx", O_RDONLY)         = -1 ENOENT (No such file or directory)
```

  - bcrypt.dll ファイルが読み込めなかったもよう。

```
open("/usr/lib/bcrypt.dll.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
・・・
open("/usr/lib/libbcrypt.dll", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```

> **補足（この 2 つの発見が示すこと）**: `strace` で見つかった原因は、\
> いずれも **Windows 前提のコードが Linux で破綻する**典型例である。
>
> | 症状 | 原因 |
> | --- | --- |
> | `SHA256RSA.pfx` が見つからない | **相対パスがカレント ディレクトリ依存**。実行方法で変わる |
> | `bcrypt.dll` を探しに行く | **Windows の暗号 API (CNG) を P/Invoke している** |
>
> 前者は [.NET CoreのDockerコンテナ化](MS_DotNetCoreDockerization) の\
> 「カレント・ディレクトリを変更する」と同じ問題で、\
> `AppContext.BaseDirectory` を基準にするのが正解。
>
> 後者は**Windows 固有の実装が残っている**ことを示す。\
> .NET Core では `System.Security.Cryptography` が\
> OS ごとに実装を切り替える（Linux では OpenSSL）ため、\
> **クロスプラットフォームな API を使えば起きない**。
>
> `strace`（Linux）で「何のファイルを開こうとして失敗したか」を見る、\
> という切り分け手法自体が有用で、\
> **例外メッセージだけでは分からない原因**にたどり着ける。
>
> なお、現在は **`dotnet-trace` / `dotnet-dump` / `dotnet-counters`**\
> といった .NET 専用の診断ツールが用意されており、\
> マネージド側の問題はこちらの方が追いやすい。

#### , etc.

## 参考

### 内部リンク

#### [.NET Coreの開発](MS_DotNetCoreDevelopment)

#### [.NET Coreのデプロイ](MS_DotNetCoreDeployment)

#### [WSL上での.NET Core開発](MS_DotNetCoreOnWSL)（[WSL](MS_WSL)）

### 参考

#### deps.json

- Deep-dive into .NET Core primitives: deps.json, runtimeconfig.json, and dll's\
  https://natemcmaster.com/blog/2017/12/21/netcore-primitives/
- asp.net > core > コンソールアプリを WindowsServer で動作エラー\
  https://qiita.com/sugasaki/items/3b9c16f3d62ffcf60227

#### RID

- .NET のランタイム識別子 (RID) のカタログ\
  https://learn.microsoft.com/ja-jp/dotnet/core/rid-catalog
- Linux OS のバージョンを調べる方法 - Qiita\
  https://qiita.com/spite400k/items/96dfd0d4340afc35a22e

### Microsoft Learn

- .NET CLI の概要\
  https://learn.microsoft.com/ja-jp/dotnet/core/tools/
- dotnet new\
  https://learn.microsoft.com/ja-jp/dotnet/core/tools/dotnet-new
- .NET 診断ツール\
  https://learn.microsoft.com/ja-jp/dotnet/core/diagnostics/

---

Tags: 移行, .NET開発, .NET Core
