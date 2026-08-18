# テスティング・フレームワーク

- 戻る（[テスト](MS_Testing)、[CI](MS_CI)、[テスト自動化](MS_TestAutomation)）
  - テスティング・フレームワーク
  - [UIオートメーション](MS_UIAutomation)

## 概要

テスティング・フレームワークは

- UIテスト自動化
- レグレッション・テスト（リグレッション・テスト）
- [TDD（テスト駆動開発）](https://ja.wikipedia.org/wiki/%E3%83%86%E3%82%B9%E3%83%88%E9%A7%86%E5%8B%95%E9%96%8B%E7%99%BA)

などで使用される。

各ツールの説明と適合するシナリオについて分析する。

## xUnit系ツール

.NET開発のJUnitに対応するテスティング・フレームワークには、\
[NUnit](MS_NUnit)やVisual Studio の単体テスト機能がある。\
ただし、DJUnit、DBUnit相当のフレームワークは存在しない。

なお、これらの機能は、

> Visual Studio 2005では、Team Developer、Team Tester以上

のEditionでしか利用できなかったが、

- Visual Studio 2010では、Professional以上
- Visual Studio 2012では、Premium以上

で利用可能になっている。

> **補足（最新化）**: Visual Studio 2015 以降、Ultimate / Premium という
> エディション区分は廃止され Community / Professional / Enterprise になった。
> 単体テスト機能は無償の Community でも利用できる。
> フレームワークとしては、現在 **MSTest（v2 / v3）・NUnit 3.x・xUnit.net** の 3 つが
> `dotnet test` から等しく利用できる標準的な選択肢。

### 画面系

以下のUIテスト自動化が可能なxUnit系ツールも存在するが、\
画面からテストする分、使い方が複雑になり、使い難くなっていると思われる。

- NUnitAsp - ASP.NET unit testing
- NUnitForms - An NUnit extension for testing Windows Forms applications.
- なお、ASP.NET MVCでは、\
  コントローラのアクションを実行するための\
  テストコードを書けば良いため単体テストが容易になった。\
  なお、使用するツールとしては、以下のデファクトのツールを使用できる。
  - [NUnit](MS_NUnit)
  - Visual Studio単体テスト機能

※ NUnitAsp / NUnitForms はいずれも開発が停止している。
現行の ASP.NET Core では `WebApplicationFactory`（Microsoft.AspNetCore.Mvc.Testing）による
インプロセスの統合テストが標準的。

### 機能の変遷

#### VS2008

- [特集：Visual Studio 2008単体テスト機能徹底活用（前編）Visual Studio 2008単体テスト機能のすべて - ＠IT](http://www.atmarkit.co.jp/ait/articles/0811/14/news137.html)
  - Visual Studio 2008では、Professional Editionでも使用できる。

#### VS2010

- [Visual Studioで作る単体テスト、基本のき（VS2010向け改訂版）：CodeZine](https://codezine.jp/article/detail/5826)
  - Visual Studio 2010では、Professional Editionでも使用できる。

#### VS2012

- 第 1 回 Visual Studio 2012 による単体テスト（Visual Studio 2012 自習書シリーズ）
- [Visual Studio 2012で「単体テストの作成」機能が無くなったけど良い感じ](https://d.hatena.ne.jp/aoki1210/20120915/p1)
- [単体テストの作り方がVisualStudio 2012から変わった](http://pgnote.net/?p=1680)
  - 機能が変わって、Visual Studio 2012では、Premium Edition以上で使用できる。
  - 「単体テストの作成」機能が無くなったのは、テストファーストで無い為と言われている。

## その他のツール

### 自動UIテスト

[UIオートメーション](MS_UIAutomation)を参照。

### カバレッジ率

C0、C1、RC0、マージツールなどのカバレッジ機能がある。（[単体・結合テスト方式](MS_UnitAndIntegrationTestMethods)）

#### OpenCover

カバレッジ率を収集するツール。（[OpenCover](MS_OpenCover)）

#### ReportGenerator

上記（テスト結果、カバレッジ率）のレポート生成ツール。

#### DevPartner Studio

カバレッジ分析の機能を持つ。

> **補足（最新化）**: OpenCover は 2019年にメンテナンス終了。
> 現行は **coverlet**（`dotnet test --collect:"XPlat Code Coverage"`）が標準で、
> レポート生成には ReportGenerator を引き続き併用できる。
> DevPartner Studio は販売終了。

### 静的コード解析

#### Visual Studio

- Visual Studio のコード分析機能は [FxCop](#fxcop) と同じ機能を提供。
- 2010まではUltimate Edition、2012以降はProfessional Editionで利用可。
- 参考
  - .NET Framework、Native (C と C++)、SQL
    - [Visual Studioのコード分析機能を利用してコードの品質を上げよう：CodeZine](https://codezine.jp/article/detail/8403)
    - [コード分析を使用したマネージ コードの品質の分析](https://learn.microsoft.com/ja-jp/visualstudio/code-quality/)
  - JavaScript
    - [オプション]、[テキスト エディター]、[JavaScript]、[IntelliSense]

      > 例えば、JavaScriptの比較に対して "==" ---> "===" などのワーニングを出したりする。
    - [ESLint support Visual studio 2017](https://stackoverflow.com/questions/44249111/eslint-support-visual-studio-2017)

#### StyleCop

C#のコーディング内容をチェックする。（[StyleCop](MS_StyleCop)）

※ 元の StyleCop は開発終了。現行は Roslyn ベースの **StyleCop.Analyzers**（NuGet）。

#### FxCop

Microsoftの

> 「クラス ライブラリ開発のデザインガイドライン」

に基づいてビルド出力のアセンブリを分析する。（[FxCop](MS_FxCop)）

※ FxCop（アセンブリ解析）は非推奨。現行は **.NET アナライザー**（Roslyn ベースのソース解析）が
SDK に同梱され、`<EnableNETAnalyzers>` で有効化する。

#### DevPartner Studio

静的ソースコード解析の機能を持つ。

#### dotTEST

静的コード解析の機能を持つ（Jtestの.NET版）。

## 参考

- [xUnit - Wikipedia](https://ja.wikipedia.org/wiki/XUnit)

---

Tags: テスト, デバッグ, .NET開発, ツール類, CI
