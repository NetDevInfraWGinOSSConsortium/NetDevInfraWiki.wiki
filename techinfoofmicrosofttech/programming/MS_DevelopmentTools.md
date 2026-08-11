# 開発ツール

- 戻る（[.NET開発](MS_DotNetDevelopment)）
  - 開発ツール
  - [Visual Studio](MS_VisualStudio)
  - [ツール類（インデックス）](MS_ToolsIndex)

## 概要

開発ツールについての情報を纏めています。

## 詳細

### IDE

- [Visual Studio](MS_VisualStudio)
- OmniSharp（`MS_OmniSharp.md`）
- Sharp Develop（`MS_SharpDevelop.md`）
- Mono Develop（`MS_MonoDevelop.md`）
- Xamarin Studio（`MS_XamarinStudio.md`）
- Express関連（`MS_VisualStudioExpress.md`）

> **補足（最新化）**: この一覧は 2018 年頃の状況で、\
> **現在も現役なのは Visual Studio と OmniSharp 系だけ**である。
>
> | ツール | 現在 |
> | --- | --- |
> | Visual Studio | 現役（2022 / 17.x） |
> | **Visual Studio Code** | **事実上の主役**。C# Dev Kit 拡張で .NET 開発が可能 |
> | OmniSharp | VS Code の C# 拡張の基盤だったが、**現在は Roslyn ベースの LSP に置換中** |
> | SharpDevelop | **開発終了**（2016 年頃） |
> | MonoDevelop / Xamarin Studio | **開発終了**（Visual Studio for Mac に統合 → その VS for Mac も **2024 年 8 月に終了**） |
> | Visual Studio Express | **廃止**（2017 以降なし。Community 版が後継） |
> | JetBrains Rider | 有力な選択肢として定着 |
>
> 現在の実質的な選択肢は\
> **Visual Studio / VS Code / Rider** の 3 つである。

### ビルド・ツール

- [Visual Studio](MS_VisualStudio)
- NuGet（`MS_NuGet.md`）/ MSBuild（`MS_MSBuild.md`）
- コンパイラ（.NETコンパイラ: `MS_DotNetCompiler.md`）

> **補足**: 現在は **`dotnet` CLI**（dotnetコマンド（`MS_DotNetCommand.md`））が\
> 統一の入口になっており、`dotnet build` / `dotnet test` / `dotnet publish` が\
> 内部で MSBuild を呼ぶ構造になっている。\
> CI では IDE に依存せず CLI を使うのが基本である\
> （[CI/CD](MS_CICD)を参照）。

### 構成管理ツール

構成管理ツール（`MS_ConfigurationManagementTools.md`）

- Git（Global Information Tracker）
- SVN（Subversion）
- VSS（Visual SourceSafe）
- TFS（Team Foundation Server）

> **補足（最新化）**: **VSS は 2017 年にサポート終了**、\
> **TFS は Azure DevOps Server に改称**（オンプレ版）、\
> クラウド版は **Azure DevOps Services**。\
> 現在の新規プロジェクトは実質 **Git 一択**である\
> （GitHub / Azure Repos / GitLab のいずれか）。

### CI関連

- [CIツール](MS_CI)
- [CIサービス](MS_CI)
- .NET Aspire（`MS_DotNetAspire.md`）

> **補足**: **.NET Aspire** は CI ツールではなく、\
> 「**クラウド ネイティブなアプリの構成・オーケストレーション**」を\
> 担う .NET 8 以降のスタック。\
> 複数サービス（API・DB・Redis 等）をまとめてローカル起動し、\
> ダッシュボードで観測できるようにする。分類としては\
> 開発・実行環境の構築寄りである。

### デプロイ・ツール

デプロイ・ツール（`MS_DeploymentTools.md`）

### 開発支援ツール

- 開発支援ツール（`MS_DevelopmentSupportTools.md`）
- 開発支援ツールの種類（`MS_DevelopmentSupportToolTypes.md`）
- 開発支援ツールの自動生成方式（`MS_DevSupportToolCodeGen.md`）

### [End User Computing (EUC)](MS_EndUserComputing)

- Visual Basic for Applications (VBA)（[End User Computing (EUC)](MS_EndUserComputing)）
- Microsoft Power Platform（[End User Computing (EUC)](MS_EndUserComputing)）

### その他

- [テスト・ツール](MS_Testing)
- [ドキュメンテーション・ツール](MS_DocumentationTools)
- フレームワークの機能について。（`MS_FrameworkFeatures.md`）

> **補足（AI コーディング支援）**: 元ページ作成後に定着した分類として、\
> **AI コーディング支援ツール**がある。
>
> | ツール | 形態 |
> | --- | --- |
> | **GitHub Copilot** | VS / VS Code / Rider の拡張。補完・チャット・エージェント |
> | **Claude Code** | CLI / IDE 拡張。リポジトリ全体を対象にした作業 |
> | Visual Studio IntelliCode | VS 標準の補完強化 |
>
> 詳細は [Copilot](MS_Copilot) を参照。

## 参考

- [ツール類（インデックス）](MS_ToolsIndex)
- [Visual Studio](MS_VisualStudio)
- [VS系コンテンツ](MS_VisualStudioContents)（技術選定の比較）

---

Tags: 移行, .NET開発, ツール類
