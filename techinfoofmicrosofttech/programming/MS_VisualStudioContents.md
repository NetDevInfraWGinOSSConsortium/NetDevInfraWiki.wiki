# VS系コンテンツ

- 戻る（アプリケーション・アーキテクチャ（`MS_ApplicationArchitecture.md`））
  - VS系コンテンツ
  - [Visual Studio](MS_VisualStudio)
  - [SPAとMPA](MS_SPAAndMPA)

## 概要

- 最近、色々と開発技術が多様化してきて、技術選定をするのが大変になりましたね。
- しかし、自プロジェクトの特性に適合する技術を採用する。と言うのが基本になります。

※ 本ページの「VS」は Visual Studio ではなく、**versus** の略号的な意味で使用しています。

> **補足**: 紛らわしいが、[Visual Studio](MS_VisualStudio) の話ではなく\
> 「**技術選定のための対比（A vs B）を集めたインデックス**」である。

## 詳細

### 従来型UI

UI 系 Subsystem & Framework は、下記の開発ツールに組み込まれることもある。

#### [Windows Form vs WPF](MS_WindowsFormsVsWPF)

デスクトップ・アプリ系

- 画面の定義には、
  - デザイナを使用するタイプ（[Windows Forms](MS_WindowsForms)など）
  - マークアップ言語を使用するタイプ（[WPF](MS_WPF), [UWP](MS_UWP)など）

  > がある。

- マークアップ型には、XAML 型 / HTML5 型がある。
- マークアップ型は、**XAML 型が衰退し、HTML5 型が隆盛**しつつある。

> **補足（その後の帰結）**: 「XAML 型が衰退」という観測は、\
> Web / モバイルの文脈では概ねその通りになった。\
> ただし XAML 自体は **[.NET MAUI](MS_DotNetMAUI)**と\
> **WinUI 3 / Windows App SDK** に引き継がれており、消えてはいない。
>
> Windows デスクトップの現在の選択肢は次の通り。
>
> | 技術 | 状況 |
> | --- | --- |
> | Windows Forms | .NET 8 でも動く。**保守は容易**だが新規は選びにくい |
> | WPF | 同上。XAML 資産があるならこちら |
> | **WinUI 3 / Windows App SDK** | Microsoft の推す新方式（UWP の後継） |
> | **.NET MAUI** | クロスプラットフォーム（Win / Mac / iOS / Android） |
> | **[Blazor](MS_Blazor) Hybrid** | HTML5 型。Web の資産を活かせる |
>
> [UWP](MS_UWP)は**新規開発非推奨**である。

#### [ASP.NET Web Forms vs ASP.NET MVC](MS_ASPNETWebForms)（[ASP.NET Web Forms vs ASP.NET MVC](MS_ASPNETWebFormsVsMVC)）

従来型の Web アプリ（JSF 方式と MVC 方式）の比較。

### Frontend系UI

- [従来型のWebアプリ vs SPA（Single-page Application）](MS_SPAAndMPA)\
  — 従来型の Web アプリと SPA の比較。
- ネイティブ vs SPA（Single-page Application）（`MS_NativeVsSPA.md`）\
  — （スマホ）ネイティブ・アプリと SPA の比較。
- ネイティブ vs クロスプラットフォーム（`MS_NativeVsCrossPlatform.md`）\
  — （スマホ）ネイティブ・アプリとクロスプラットフォーム・アプリの比較。

### 開発ツール

- IDE vs RAD vs EUC vs Template & Package（開発支援ツールの種類: `MS_DevelopmentSupportToolTypes.md`）
- ADO.NET vs ORM (Entity Framework, Dapper)（`MS_ADONETVsORM.md`）
- SVN vs Git vs TFS（`MS_SVNVsGitVsTFS.md`）

### その他

- [ASP.NET Forms認証 vs ASP.NET Identity](MS_FormsAuthVsASPNETIdentity)

> **補足（技術選定の観点）**: この種の「A vs B」は、\
> **どちらが優れているか**ではなく\
> **どの制約下でどちらが適合するか**で判断するのが要点である。\
> 判断材料としては次が実務的に効く。
>
> | 観点 | 問い |
> | --- | --- |
> | **要員** | 既存メンバーが書けるか。採用できるか |
> | **寿命** | そのシステムは何年動くか。技術のサポート期限は足りるか |
> | **既存資産** | 移行元との連続性があるか |
> | **運用** | 誰がどう更新し続けるか |
> | **撤退可能性** | 選択を誤ったとき、乗り換えられるか |
>
> 特に**寿命**は見落とされやすい。\
> [.NET Core](MS_DotNetCore) 系はバージョンごとにサポート期限があるため、\
> 「システムの寿命 > 技術のサポート期限」なら**更改計画が前提**になる。

## 参考

### 様々なSPAフレームワーク

[Single-page application](MS_SinglePageApplication)は、\
[ASP.NET SPA](MS_ASPNETSPA)以外の JavaScript 系のモノが良く進化した。

- (MV*) UIフレームワーク - 開発基盤部会 Wiki\
  https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?%28MV%2A%29%20UI%E3%83%95%E3%83%AC%E3%83%BC%E3%83%A0%E3%83%AF%E3%83%BC%E3%82%AF

### 開発基盤部会 Wiki

- GO/NOGO判定用事例データベース\
  https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?GO%2FNOGO%E5%88%A4%E5%AE%9A%E7%94%A8%E4%BA%8B%E4%BE%8B%E3%83%87%E3%83%BC%E3%82%BF%E3%83%99%E3%83%BC%E3%82%B9

---

Tags: 移行, .NET開発, 設計
