# .NET config

- 戻る（[.NET開発](MS_DotNetDevelopment)）
  - .NET config
  - .NET Core config（`MS_DotNetCoreConfig.md`）

## 概要

.NET の config = `*.config` だが、\
[.NET Core](MS_DotNetCore)から = `*.json` に変更されている。

> **補足（何が変わったのか）**: 単にファイル形式が変わっただけではなく、\
> **構成の考え方そのものが変わっている**。
>
> | | .NET Framework | [.NET Core](MS_DotNetCore) 以降 |
> | --- | --- | --- |
> | ファイル | `app.config` / `web.config`（XML） | `appsettings.json` |
> | 取得 | `ConfigurationManager.AppSettings["key"]`（静的） | **DI で `IConfiguration` / `IOptions<T>` を注入** |
> | ソース | ファイルのみ | **JSON / 環境変数 / コマンドライン / Key Vault / シークレット**を重ねられる |
> | 環境切替 | `web.Release.config` の変換（XDT） | `appsettings.{Environment}.json` が**自動で上書き** |
> | 型付け | 文字列。自分でキャスト | `Bind()` で **POCO にマップ** |
>
> 特に「複数のソースを優先順位付きで重ねる」\
> （**Configuration Provider** モデル）は\
> コンテナ・[クラウド](MS_Cloud)環境と相性がよく、\
> 「接続文字列だけ環境変数で差し替える」といった運用が自然に書ける。

## 詳細

### 各種 configファイル

#### app.config

- コンソール・アプリや、Desktop アプリの config。
- ビルドによって、`*.exe.config` が生成される。
- `appSettings` や `connectionStrings` などのセクションが含まれる。

> **移行メモ（正誤）**: 元ページの「connectionString」は、\
> 正しくは **`connectionStrings`**（複数形）である。

#### user.config

殆ど使われていない。

- アプリケーション設定を活用するには？［2.0のみ、C#、VB］ - ＠IT\
  https://www.atmarkit.co.jp/fdotnet/dotnettips/558appsettings/appsettings.html

> **補足**: `user.config` は `Properties.Settings` の\
> **ユーザー スコープ**設定の保存先で、\
> `%LOCALAPPDATA%\<会社名>\<アプリ名>_<ハッシュ>\<バージョン>\user.config`\
> に置かれる。\
> パスにバージョンが含まれるため、**アプリを更新すると設定が引き継がれない**\
> という定番の落とし穴がある（`Settings.Upgrade()` を呼ぶ必要がある）。

#### web.config

- [ASP.NET](MS_ASPNET) の Web サイトや Web アプリケーション\
  （`MS_ASPNETSiteVsApp.md`）の config。
- 基本的には、`app.config` より多様なセクションが含まれる。

> **補足（ASP.NET Core でも web.config は残る）**: [ASP.NET Core](MS_ASPNETCore)は\
> `appsettings.json` を使うが、**[IIS](MS_IIS) にデプロイする場合は\
> `web.config` も必要**である。\
> ただし役割が変わっており、中身は\
> **ASP.NET Core Module (ANCM) の設定だけ**になる。
>
> ```xml
> <aspNetCore processPath="dotnet" arguments=".\MyApp.dll"
>             hostingModel="inprocess" />
> ```
>
> アプリケーション設定を `web.config` に書くことはもう無い。

#### machine.config

- ASP.NET 関連の machine.config（ASP.NET config（`MS_ASPNETConfig.md`）内）
- ASP.NET 以外の machine.config

> **補足**: `machine.config` はマシン全体に効くため、\
> **1 台に複数アプリが同居する環境では影響範囲が読めない**。\
> [.NET Core](MS_DotNetCore) 以降にはマシン全体の設定という概念自体が無く、\
> **アプリごとに完結する**（サイド バイ サイド）。\
> これも移行時に楽になる点の一つである。

#### `*.config` の暗号化（`MS_ConfigEncryption.md`）

### その他 config関連

#### IIS config（`MS_IISConfig.md`）

[IIS](MS_IIS) 関連の config ファイルを纏めた。

#### ASP.NET config（`MS_ASPNETConfig.md`）

[ASP.NET](MS_ASPNET) 関連の config ファイルを纏めた。

#### .NET Core config（`MS_DotNetCoreConfig.md`）

[.NET Core](MS_DotNetCore)で変更された、`*.config` ファイル文化について。

#### FaaS config（`MS_FaaSConfig.md`）

FaaS では、どうやって config するのか？的なトピックを纏めた。

> **補足（機密情報の扱い）**: config の話で現在最も重要なのは\
> **「接続文字列やシークレットをファイルに書かない」**という点である。
>
> | 場面 | 手段 |
> | --- | --- |
> | ローカル開発 | **ユーザー シークレット**（`dotnet user-secrets`）。リポジトリ外に保存される |
> | [Azure](MS_Azure) | **Key Vault**（[Key Vault](MS_AzureKeyVault)） + **マネージド ID**（[Azure Managed Identity](MS_AzureManagedIdentity)） |
> | コンテナ | 環境変数 / シークレット マウント |
>
> 特にマネージド ID を使うと\
> **「Key Vault にアクセスするための資格情報」すら不要**になるため、\
> 秘密情報がどこにも書かれない構成にできる。\
> `*.config` の暗号化（DPAPI / RSA）は\
> .NET Framework 時代の解であり、現在は上記が推奨である。

## 参考

- Windows 自動パラメタとチューニング（`MS_WindowsAutoTuning.md`）

- .NET の構成 | Microsoft Learn\
  https://learn.microsoft.com/dotnet/core/extensions/configuration

- ASP.NET Core の構成\
  https://learn.microsoft.com/aspnet/core/fundamentals/configuration/

---

Tags: 移行, .NET開発
