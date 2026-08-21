# NuGet

- 戻る（[開発ツール](MS_DevelopmentTools)、[ビルドスクリプト](MS_BuildScript)、\
  [プログラムの配付技術](MS_SoftwareDeploymentTechnology)、\
  Windows 10のパッケージ・マネージャ（`MS_WindowsPackageManager.md`）、\
  [ASP.NET の Modernization](MS_ASPNETModernization)）
  - [NuGet を使用したパッケージ管理](MS_NuGetPackageManagement)
  - [NuGetパッケージの開発と公開](MS_NuGetPackageDevelopment)
  - [NuGetプライベート・リポジトリ](MS_NuGetPrivateRepository)
  - [NuGetパッケージのデバッグ](MS_NuGetPackageDebugging)
  - [NuGetパッケージのプレリリース版](MS_NuGetPrerelease)

## 概要

- .NET 向けのパッケージ管理システム。
- https://www.nuget.org/

### 背景

- 昨今の技術の複雑化により、GAC では 1 台の PC に複数の環境を構築・共存させることが\
  難しくなってきた。

- そこで、NuGet では、パッケージ管理システムにより、
  - Web からダウンロードしたパッケージをローカルの packages フォルダに格納するようにした。
  - これにより、１台の PC に複数の環境を共存させることが、以前と比べて容易になった。

- Visual Studio のバージョン
  - Visual Studio 2010 以前に NuGet を使用する場合は、\
    個別に Visual Studio に追加インストールする必要があった。
  - Visual Studio 2012 以降では、NuGet も Visual Studio に同梱されるようになった。

> **補足（GAC からの脱却という文脈）**: この「背景」は、\
> [.NET Framework](MS_DotNetFramework) の**マシン共有型の配置**からの\
> 転換を述べたものである。
>
> ```
> 【GAC】       マシンに 1 つ。全アプリが共有
>                → 「A は v1、B は v2 が必要」で詰む
>
> 【NuGet】     アプリごとに packages フォルダへ
>                → アプリ単位でバージョンを選べる
> ```
>
> この発想は [.NET Core](MS_DotNetCore) 以降さらに徹底され、\
> **GAC そのものが廃止**された。\
> [.NETバージョンアップ](MS_DotNetVersionUpgrade) の\
> 「同居の可否」の議論と一続きの話である。

### サイト

- 以下の２つのサイトがある。

  - [nuget.org](https://www.nuget.org/)
    - NuGet を使用してインストールできるパッケージ (NuGet パッケージ) が多数公開されている。
    - 自作ライブラリのパッケージ (NuGet パッケージ) を作成して、公開することもできる。

  - [symbolsource.org](https://www.symbolsource.org/)
    - 「シンボル サーバー」と「ソース サーバー」\
      （[ビルド環境と開発環境のソースファイルパスを一致させる（PDB）。](MS_PDBSourcePath)）の\
      機能を提供している。
    - これにより、自作の NuGet パッケージのデバッグ・シンボルとソース・ファイルを公開できる。

- サイトの概要
  - 双方とも、マイクロソフトが直接運営しているサイトではなく、\
    非営利団体のオープンソース コミュニティによって運営されている。

  - 使用許諾
    - nuget.org の使用許諾\
      NuGet Gallery | Terms and Conditions\
      https://www.nuget.org/policies/Terms

    - symbolsource.org の使用許諾\
      Terms of Service | SymbolSource.org\
      https://www.symbolsource.org/Public/Home/TermsOfService

> **補足（最新化）**: シンボルの公開先は現在\
> **nuget.org 自身のシンボル サーバー**が標準である\
> （**`.snupkg`** 形式のシンボル パッケージを nuget.org に push する）。\
> symbolsource.org を使う必要は無くなった。
>
> さらに **Source Link** を使えば、\
> **シンボル パッケージすら不要**で GitHub 等のソースへ直接たどれる\
> （PDB にソースの URL を埋め込む方式）。\
> 詳細は\
> [ビルド環境と開発環境のソースファイルパスを一致させる（PDB）。](MS_PDBSourcePath) を参照。

## 詳細

### NuGet を使うメリット

#### 一連のパッケージ管理が簡便になる。

- 古いパッケージの参照設定を解除
- 古いパッケージを削除
- 新しいパッケージに更新
- 新しいパッケージを参照設定に追加

#### パッケージの依存関係の定義と維持

パッケージの依存関係を定義でき、既定では依存関係が壊れるような\
パッケージの更新・削除はできず、パッケージ間の関連をキレイに保つことができる。

### NuGet で配布・インストールできる、主なパッケージの種類

#### .NET アセンブリ (*.dll)

ASP.NET MVC や、[Entity Framework](MS_EntityFramework) など

#### JavaScript や、CSS などのライブラリ

jQuery や、jQuery の各種プラグインなど

> **補足（最新化）**: **JavaScript / CSS を NuGet で配るのは現在は非推奨**である。\
> フロントエンドの資産は **npm**（および `libman`）で管理するのが標準になった。
>
> ```
> 【かつて】NuGet で jQuery を入れる → Scripts フォルダに展開される
> 【現在】  npm / LibMan / CDN で取得する
> ```
>
> [ASP.NET Core](MS_ASPNETCore) 以降、\
> フロントエンドとバックエンドのパッケージ管理は\
> **明確に分離**されている。

### NuGet で使用するファイル／フォルダ

#### 各プロジェクトに含まれる packages.config

- 当該プロジェクトにインストールされている NuGet パッケージが記述される
- Visual Studio 2017 以降は、Project ファイルに統合された PackageReference を使用できる\
  （[NuGet を使用したパッケージ管理](MS_NuGetPackageManagement)）。

#### ソリューションフォルダ直下の packages フォルダ

- プロジェクトにインストールした NuGet パッケージ本体が格納される
- Visual Studio 2017 以降は、PackageReference を使用すると、\
  packages フォルダは生成されなくなる\
  （[NuGet を使用したパッケージ管理](MS_NuGetPackageManagement)）。

> **補足（PackageReference が既定になった意味）**: この 2 つの方式の違いは、\
> 移行やトラブルシュートで頻繁に効いてくる。
>
> | | packages.config（旧） | **PackageReference（現在の既定）** |
> | --- | --- | --- |
> | 記述場所 | 専用の XML ファイル | **`.csproj` の中** |
> | 依存関係 | **すべてを平坦に列挙**（推移的依存も書かれる） | **直接依存だけ書く**（推移的依存は自動解決） |
> | 実体の置き場 | ソリューション配下の `packages\` | **グローバル パッケージ フォルダ**（`~\.nuget\packages`） |
> | リポジトリの汚れ | packages フォルダが混入しやすい | **混入しない** |
> | 復元 | `nuget restore` | **`dotnet restore`**（ビルド時に暗黙実行） |
>
> 特に**「直接依存だけ書けばよい」**のが大きく、\
> パッケージ更新時に推移的依存を手で追う必要が無くなった。
>
> なお、**`.NET Core` 系のプロジェクトは PackageReference のみ**であり、\
> packages.config は [.NET Framework](MS_DotNetFramework) 時代の\
> 旧形式プロジェクトに限られる。\
> [.NET Coreへの移行](MS_MigrationToDotNetCore) では、\
> この変換が最初の作業になる。

## トラブルシュート

### NuGet 使用時

- [Nuget 使用時に「warning MSB3247 Found conflicts between different versions of the same dependent assembly.」が発生](MS_NuGetMSB3247)

- Nuget 使用時に「warning NU1701 Package 'xxxxx' was restored using 'yyyyy' instead of the project target framework 'zzzzz'...」が発生（[NuGet を使用したパッケージ管理](MS_NuGetPackageManagement)）

- [Nuget 使用時に「error MSB3086 Task could not find AL.exe」が発生](MS_NuGetMSB3086)

- [Nuget 使用時に「error MSB4036 'GetReferenceNearestTargetFrameworkTask' task was not found.」が発生](MS_NuGetMSB4036)

- [Nuget 使用時に「which has a higher version X than the version Y in the current target framework...」が発生](MS_NuGetHigherVersion)

- [PackageReference に切り替え後のビルドで「error CS0246 The type or namespace name ...」が発生](MS_NuGetCS0246)

- [dotnet コマンドのビルドで「error NU1605 Detected package downgrade」が発生](MS_NuGetNU1605)

> **補足（これらのエラーの共通の原因）**: 一覧のエラーは、\
> 大半が**同じ根を持つ**。
>
> ```
> 「同じアセンブリの、違うバージョンが要求されている」
>       │
>       ├ ビルド時に検出   → MSB3247（バインディング競合）
>       ├ 復元時に検出     → NU1605（ダウングレード）、NU1701（TFM 不一致）
>       └ 実行時に発覚     → FileLoadException
> ```
>
> [.NET Framework](MS_DotNetFramework) では\
> **`bindingRedirect`**（app.config / web.config）で\
> 「どのバージョンに寄せるか」を明示して解決していた。\
> [.NET Core](MS_DotNetCore) 系では**自動的に最も高いバージョンに寄る**ため、\
> この種のエラーは大幅に減っている。
>
> `NU1605`（ダウングレード）は、\
> **推移的依存が要求する版より低い版を直接参照している**ときに出る。\
> 直接参照の版を上げるのが正しい対処。

### ビルド時（[MSBuild](MS_MSBuild)）

## 参考

### Open棟梁 Wiki

> **移行メモ（リンク切れ）**: 原文はここから Open棟梁 Wiki の\n> 「NuGet対応」ページを参照していたが、**元 Wiki 側に実体が存在しない**\n> （ダンプにも該当ページが無い）ため、リンクを外した。

### マイクロソフト系技術情報 Wiki

- [NuGet を使用したパッケージ管理](MS_NuGetPackageManagement)
- [NuGetパッケージの開発と公開](MS_NuGetPackageDevelopment)
- [NuGetプライベート・リポジトリ](MS_NuGetPrivateRepository)
- [NuGetパッケージのデバッグ](MS_NuGetPackageDebugging)
- [NuGetパッケージのプレリリース版](MS_NuGetPrerelease)
- [ASP.NET の Modernization](MS_ASPNETModernization)

### Microsoft Learn

- NuGet のドキュメント\
  https://learn.microsoft.com/ja-jp/nuget/
- PackageReference によるパッケージ参照\
  https://learn.microsoft.com/ja-jp/nuget/consume-packages/package-references-in-project-files

---

Tags: 移行, .NET開発, デプロイ, NuGet
