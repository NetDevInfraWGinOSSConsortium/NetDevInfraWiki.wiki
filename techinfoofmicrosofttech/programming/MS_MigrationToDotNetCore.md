# .NET Coreへの移行

- 戻る（[移行・マイグレーション](MS_Migration) > [各種、技術毎の移行性](MS_MigratabilityByTechnology) > [.NETのクロスプラットフォーム対応](MS_DotNetCrossPlatform)、[.NET Core](MS_DotNetCore)）
  - .NET Coreへの移行
  - [.NET 5への移行](MS_MigrationToDotNet5)
  - [.NET Standardへの移行](MS_MigrationToDotNetStandard)
  - [ASP.NET Coreへの移行](MS_MigrationToASPNETCore)

## 概要

※ 対象は、[.NET Core](MS_DotNetCore) 2.0。

- 下記の「移行元 / 移行先」（[.NETのクロスプラットフォーム対応](MS_DotNetCrossPlatform)）の、\
  「[.NET Core](MS_DotNetCore)」移行ノウハウをサマリする。
- 「[.NET Standardへの移行](MS_MigrationToDotNetStandard)」とホボ ≒ だった。

> **補足（.NET Standard との使い分け）**: 「ホボ ≒」と書かれているとおり\
> 作業は似ているが、**成果物の性質が違う**。
>
> | | `netstandard2.0` | `netcoreapp` / `net8.0` |
> | --- | --- | --- |
> | 種別 | **ライブラリ**専用（実行できない） | ライブラリ **+ 実行可能アプリ** |
> | .NET Framework から参照 | **できる** | できない |
> | 使える API | 共通部分のみ | **全部** |
>
> 実務上は「**ライブラリはまず `netstandard2.0`、\
> EXE / Web は `netcoreapp`（現在は `net8.0`）**」という切り分けになる。\
> 移行の順序については[ASP.NET Coreへの移行](MS_MigrationToASPNETCore)の\
> 「移行の定石」も参照。

## 詳細

### 準備

#### 移行性評価の実施

[.NET Standardへの移行](MS_MigrationToDotNetStandard)を参照。

#### 移行先プロジェクトを準備する。

- 不要なファイルを削除する。
  - `*.config`
  - `Properties\AssemblyInfo.cs`

- 必要なファイルを追加する。
  - `appsettings.json`（.NET Core config（`MS_DotNetCoreConfig.md`））\
    `app.config` の `appSettings` セクションを JSON 化

※ 参考: [.NET config](MS_DotNetConfig)

> **移行メモ（`AssemblyInfo.cs` を消す理由）**: SDK スタイルの\
> プロジェクトでは、`AssemblyVersion` 等の属性が\
> **`.csproj` の内容からビルド時に自動生成される**。\
> 手書きの `AssemblyInfo.cs` を残すと\
> 「属性が重複して定義されています」というコンパイル エラーになる。
>
> 自動生成を止めたい場合は次を指定する。
>
> ```xml
> <GenerateAssemblyInfo>false</GenerateAssemblyInfo>
> ```

#### Projectファイルを準備する。

- 以下のような Project ファイルを準備する。\
  （既存の Project ファイルの中身を以下で置き換えればイイ）

  ```xml
  <Project Sdk="Microsoft.NET.Sdk">
    <PropertyGroup>
      <OutputType>Exe</OutputType>
      <TargetFramework>netcoreapp2.0</TargetFramework>
    </PropertyGroup>
  </Project>
  ```

- [.NET Core](MS_DotNetCore)では、配下の Source ファイルが自動で追加される。\
  必要に応じて、ファイルやフォルダの除外設定を行う。\
  ※ `netstandard` や `netcore` では、\
  除外されるファイルやフォルダだけが Project ファイルに明記される。

> **補足（この「置き換える」作業は自動化できる）**: 手で書き換えなくても、\
> **`try-convert`**（現在は .NET Upgrade Assistant に統合）で\
> 旧形式 → SDK スタイルへ機械的に変換できる。
>
> ```text
> dotnet tool install -g upgrade-assistant
> upgrade-assistant upgrade <対象.csproj>
> ```
>
> `packages.config` → `PackageReference` の変換も含めて処理されるため、\
> 手作業より確実である。

#### ProjectをVisual Studioから開く。

Project ファイルをダブルクリックするか、空のソリューションに追加する。

#### Projectの初期設定を行う。

```xml
<PropertyGroup>
  <TargetFramework>netstandard2.0</TargetFramework>
  <AssemblyName>XXXX</AssemblyName>
  <RootNamespace>YYYY</RootNamespace>
</PropertyGroup>
```

### ポーティング移行

#### 移行対象ファイルを選別する。

- 「[.NET Standard](MS_MigrationToDotNetStandard)」とホボ ≒。
- クラス・メソッドの有/無については、\
  [.NET API Browser](https://learn.microsoft.com/dotnet/api/)を使用すると良い。

#### 必要に応じて、NuGetパッケージを追加する。

「[.NET Standard](MS_MigrationToDotNetStandard)」とホボ ≒。

#### 必要に応じて、ポーティング移行する。

「[.NET Standard](MS_MigrationToDotNetStandard)」とホボ ≒。

### Windows Desktop Packsへの移行（`MS_MigrationToWindowsDesktopPacks.md`）

## その他

### NuGet

[.NET Standardへの移行](MS_MigrationToDotNetStandard)を参照。

### 型付データセット

サポートの予定はない模様。

- Port xsd.exe to .NET Core · Issue #8647 · dotnet/corefx\
  https://github.com/dotnet/corefx/issues/8647

> **補足（現在も未サポート）**: **型付き `DataSet`（`xsd.exe` 生成）は\
> [.NET Core](MS_DotNetCore) 以降でもデザイナ・生成ツールが提供されていない**。\
> `DataSet` / `DataTable` クラス自体は使えるが、\
> Visual Studio の「データセット デザイナ」は .NET Framework 専用のままである。
>
> 移行時の現実的な選択は次の 3 つ。
>
> | 方針 | 内容 |
> | --- | --- |
> | **生成済みコードを持ち込む** | `.Designer.cs` をそのまま `netstandard2.0` プロジェクトに移す（動くことが多い） |
> | **POCO + ORM に置き換える** | Entity Framework Core / Dapper へ。**推奨** |
> | .NET Framework に据え置く | 移行対象から外す |

### 互換性、相互運用性

- Reflection の互換性（.NET の Reflection：`MS_DotNetReflection.md`）
- Serialize の相互運用性（.NET の Serialize：`MS_DotNetSerialize.md`）

> **補足（移行で最も詰まるのはシリアライズ）**: [.NET 5](MS_DotNet5)以降、\
> **`BinaryFormatter` は既定で無効化**され、\
> **.NET 9 でアセンブリごと削除**された。
>
> | 旧 | 新 |
> | --- | --- |
> | `BinaryFormatter` | **使用不可**。`System.Text.Json` / MessagePack / protobuf へ |
> | `SoapFormatter` | 削除済み |
> | `XmlSerializer` | **利用可**（現役） |
> | `DataContractSerializer` | 利用可 |
> | `JavaScriptSerializer` | `System.Text.Json` へ |
>
> セッション状態やキャッシュを `BinaryFormatter` で永続化している\
> 既存システムは、**移行時にデータ形式の変換が必要**になる。\
> 見積もりで見落としやすい最大のポイントである。

## 参考

- .NET Coreへの移植 | ++C++; // 未確認飛行 C ブログ\
  http://ufcpp.net/blog/2016/2/porting-to-net-core/

### 内部リンク

- [.NET Standardへの移行](MS_MigrationToDotNetStandard)
- [ASP.NET Coreへの移行](MS_MigrationToASPNETCore)
- .NET Coreバージョンアップ（`MS_DotNetCoreUpgrade.md`）
- [マネージドコードとアンマネージドコードのブリッジ](MS_ManagedUnmanagedBridge)

### microsoft.com

- .NET Framework から .NET への移植 | Microsoft Learn\
  https://learn.microsoft.com/dotnet/core/porting/

- .NET Upgrade Assistant\
  https://learn.microsoft.com/dotnet/core/porting/upgrade-assistant-overview

- .NET API Browser\
  https://learn.microsoft.com/dotnet/api/

---

Tags: 移行, .NET開発, .NET Core
