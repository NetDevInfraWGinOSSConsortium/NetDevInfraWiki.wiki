# .NET開発

- [戻る](MS_FrontPage) > [プログラミング](Programming)
  - [Visual Basic](VisualBasic)
  - .NET開発
  - [.NET言語](DotNetLanguages)

※ 元 Wiki の「戻る」は `その他、開発の色々`（`MiscDevelopmentTopics.md`）。

## 概要

.NET開発に関する情報リンクを纏めています。

## .NETランタイム

### .NET Framework

- .NET Frameworkのバージョンアップ移行（.NETバージョンアップ: `DotNetVersionUpgrade.md`）
- [その他の.NET 移行・マイグレーション](#移行マイグレーション--各種技術毎の移行性)

### その他の.NET

- .NET Standard（`DotNetStandard.md`）
- .NET Core（`DotNetCore.md`）
- Mono（`Mono.md`）

> **補足（最新化）**: .NET Core は .NET 5 以降「.NET」に統合され、
> .NET Framework は 4.8.1 が最終版（新機能追加なし、OS 同梱でサポート継続）。
> .NET Standard も .NET 5 以降は新バージョンが出ておらず、
> 新規開発では net8.0 / net10.0 などのターゲットを直接指定するのが標準。
> Mono は現在 .NET のランタイムの一実装（WebAssembly 等）として取り込まれている。

## 開発ツール

（`DevelopmentTools.md`）

- IDE（開発ツール: `DevelopmentTools.md`）
- ビルド・ツール（開発ツール: `DevelopmentTools.md`）
- 構成管理ツール（開発ツール: `DevelopmentTools.md`）
- CIツール（開発ツール: `DevelopmentTools.md`）

## [.NET言語](DotNetLanguages)

- C#（[.NET言語](DotNetLanguages)）
- VB（[.NET言語](DotNetLanguages)）
- C++/CLI（[.NET言語](DotNetLanguages)）
- その他（[.NET言語](DotNetLanguages)）

## 基準関係

- パッケージ名と名前空間の違い（`PackageNameVsNamespace.md`）
- VSソリューション プロジェクトの構成検討（`VSSolutionStructure.md`）

## 技術的区分

### 基礎

- ログ出力（.NETのログ: `DotNetLogging.md`）
- .NET config（`DotNetConfig.md`）
- 数値の計算方法（`NumericCalculation.md`）
- セキュリティ（`Security.md`）
- アセンブリ（.NETアセンブリ: `DotNetAssembly.md`）
- デプロイ（`Deploy.md`）
- データアクセス（データアクセスのいろいろ: `DataAccessVariations.md`）
- リソースファイル（`ResourceFiles.md`）

### 高度

- [通信技術](CommunicationTechnologies)
- 非同期処理（`AsynchronousProcessing.md`）
- .NET の Serialize（`DotNetSerialize.md`）
- .NET の Reflection（`DotNetReflection.md`）
- 動的言語ランタイム (DLR)（`DLR.md`）

### LINQ

（`LINQ.md`）

- ラムダ式って（`LambdaExpressions.md`）
- 式木（Expression Tree）（`ExpressionTree.md`）

### 小技

- 列挙型(Enum)の定義（`EnumDefinition.md`）＋ビット演算とToString()の高速化
- 各種パスを取得する方法（`GettingVariousPaths.md`）
  - アプリケーションの様々なパスを取得する方法（`GettingApplicationPaths.md`）
  - Webサイトのパスを取得する方法（`GettingWebSitePaths.md`）
- マネージドコードとアンマネージドコードのブリッジ（`ManagedUnmanagedBridge.md`）
- 自作CUI（CLI）の話（`BuildingYourOwnCLI.md`）

### UI系 Subsystem & Framework

#### Webアプリ

- SPAとMPA（`SPAAndMPA.md`）
- MPA
  - ASP.NET（`ASPNET.md`）
    - ASP.NET Web Forms（`ASPNETWebForms.md`）
    - ASP.NET MVC（`ASPNETMVC.md`）
- SPA（Single-page application: `SinglePageApplication.md`）
  - ASP.NET SPA（`ASPNETSPA.md`）
  - Blazor（`Blazor.md`）

#### デスクトップ・アプリ

（`DesktopApplications.md`）

- Windows Forms（`WindowsForms.md`）
- XAML based UI（WPF/Silverlight: `WPFSilverlight.md`）
  - WPF（`WPF.md`）
  - UWP（`UWP.md`）

#### クロスプラットフォーム

- XAML based UI（WPF/Silverlight: `WPFSilverlight.md`）
  - ~~Silverlight~~（サポート終了）
  - Xamarin（`Xamarin.md`）
- Blazor（`Blazor.md`）

> **補足（最新化）**: Xamarin は 2024年5月にサポート終了し、後継は **.NET MAUI**。
> UWP も新規開発は非推奨で、後継は **Windows App SDK / WinUI 3**。

#### シンクライアント

所謂一つのWebアプリ、ASP.NET XXX系。（ASP.NET: `ASPNET.md`）

#### UIコンポーネントベースのアプローチ

- ASP.NET Web Forms（`ASPNETWebForms.md`）
- Windows Forms（`WindowsForms.md`）
- カスタム・コントロール
  - .NETコントロールのカスタマイズ方法（`DotNetControlCustomization.md`）

## 案件的区分

### 業務系

- 帳票出力（`ReportOutput.md`）

### [移行・マイグレーション](Migration) > 各種、技術毎の移行性

各種、技術毎の移行性（`MigratabilityByTechnology.md`）

- VB6.0からVB（.NET）へのコンバージョン（`VB6ToVBNETConversion.md`）
- .NETバージョンアップ（`DotNetVersionUpgrade.md`）
- ASP.NET の Modernization（`ASPNETModernization.md`）
- .NETのクロスプラットフォーム対応（`DotNetCrossPlatform.md`）

### P&P系

フレームワーク、ミドルウェア、アプリケーションなどのプロダクト

- 拡張メソッド（`ExtensionMethods.md`）
- クロスDB対応（`CrossDBSupport.md`）
- 国際化対応項目（`InternationalizationItems.md`）
  - カルチャ（`Culture.md`）
  - リソースファイル（`ResourceFiles.md`）
  - 文字コード（`CharacterEncoding.md`）
- デザイン・パターン（`DesignPatterns.md`）
- [アーキテクチャ設計](ArchitectureDesign)
- クラウド系開発（`CloudDevelopment.md`）

## DX系

### IoT

（`IoT.md`）

- 組込系Windows（IoT: `IoT.md`）
- 組込系Linux（IoT: `IoT.md`）
- 組込系ファームウェア（IoT: `IoT.md`）
- Microsoft Azure IoT（IoT: `IoT.md`）
- IoT関連の通信プロトコル（`IoTCommunicationProtocols.md`）
- , etc.
- 参考：[開発基盤部会 Wiki > IoT](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?IoT)

### ビッグデータ

- .NET for Apache Spark（`DotNetForApacheSpark.md`）
- Azure Databricks（`AzureDatabricks.md`）
- , etc.
- 参考：[開発基盤部会 Wiki > ビッグデータ](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?%E3%83%93%E3%83%83%E3%82%B0%E3%83%87%E3%83%BC%E3%82%BF)

### 人工知能（AI）

- ML.NET（`MLNET.md`）
- Azure Cognitive Services（`AzureCognitiveServices.md`）
- Azure Machine Learning（`AzureMachineLearning.md`）
- , etc.
- 参考：[開発基盤部会 Wiki > 人工知能（AI）](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?%E4%BA%BA%E5%B7%A5%E7%9F%A5%E8%83%BD%EF%BC%88AI%EF%BC%89)

> **補足（最新化）**: Azure Cognitive Services は 2023年に **Azure AI サービス** へ名称変更。
> 生成 AI 系は Azure OpenAI Service / Azure AI Foundry が中心で、
> .NET からは Microsoft.Extensions.AI や Semantic Kernel が利用される。

### 障害対応

- .NETのメモリ・リーク（`DotNetMemoryLeak.md`）

---

Tags: プログラミング, .NET開発
