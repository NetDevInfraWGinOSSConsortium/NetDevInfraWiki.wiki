# Windows App SDK

- 戻る（[デスクトップ・アプリ](MS_DesktopApplications)）
  - Windows App SDK（WinUI 3）
  - [UWP](MS_UWP)
  - [Windows Forms](MS_WindowsForms) / [WPF](MS_WPF)

## 概要

- ≒ WinUI 3
- Windows 10 以降の SDK から切り離された、\
  新しい、ネイティブ UI プラットフォーム コンポーネント

## 詳細

長らく、存在すら知りませんでした。

### Project Reunion

- [UWP](MS_UWP)と Win32（[Windows Forms](MS_WindowsForms), [WPF](MS_WPF)）の\
  再統合を目指すプロジェクト。

- 経緯を調べると、WinUI 2 → WinUI 3 の変更を行ったプロジェクトと言える。

> **補足（「再統合」が意味するもの）**: Windows のアプリ開発は\
> **Win32 系と WinRT/UWP 系に分断**されていた。
>
> | | Win32 系 | UWP 系 |
> | --- | --- | --- |
> | UI | [Windows Forms](MS_WindowsForms) / [WPF](MS_WPF) | UWP XAML |
> | API | Win32 API / .NET Framework | WinRT API |
> | 配布 | 任意（EXE / MSI / [ClickOnce](MS_ClickOnce)） | Microsoft Store（MSIX） |
> | 制約 | ほぼ無い | サンドボックス |
>
> **「新しい OS 機能は WinRT 側にしか来ないが、\
> 業務アプリは Win32 側にある」** という状態が長く続き、\
> これが開発者の不満の中心にあった。
>
> Project Reunion は、この **「新しい API を Win32 アプリからも使えるようにする」**\
> ことを主眼としており、\
> [UWP](MS_UWP)を捨てて Win32 に寄せた、というのが実態である。

### Windows UI ライブラリ (WinUI)

ネイティブ ユーザー エクスペリエンス (UX) フレームワーク

- Windows の最新機能を提供する。
- [Windows デスクトップ](MS_DesktopApplications)と [UWP](MS_UWP) の\
  両方のアプリに対応する。

#### WinUI 2

- 基本的には、[UWP](MS_UWP)で利用できるライブラリ。

- WinUI 1 が、存在したのか？どのようなものか？不明だが、初出のモノは、\
  ライフサイクルの関係上、Windows SDK から NuGet へ、\
  切り離しを図ったモノだったらしい。

- **XAML Islands** によって新規または既存の\
  [デスクトップ・アプリ](MS_DesktopApplications)にも組み込むことができる。
  - XAML Islands とは、
    - 当該機能を[デスクトップ・アプリ](MS_DesktopApplications)で\
      利用可能にする機能で、
    - `ElementHost`（[Windows Forms](MS_WindowsForms) → [WPF](MS_WPF)）や\
      [`WindowsFormsHost`](MS_WPFFeatures)（[WPF](MS_WPF) → [Windows Forms](MS_WindowsForms)）\
      のように、
    - ホスト・コントロール経由で [UWP](MS_UWP)のコントロールをホストする。
  - ココでの[デスクトップ・アプリ](MS_DesktopApplications)とは、\
    [Windows Forms](MS_WindowsForms), [WPF](MS_WPF)等を指す。

> **移行メモ（補足）**: 「WinUI 1 が存在したのか不明」とあるが、\
> **WinUI 1.0 は存在する**。2018年に\
> `Microsoft.UI.Xaml` として NuGet 配布が始まったものがそれで、\
> 記述にあるとおり「Windows SDK から切り離して NuGet 化した」ものである。\
> ほどなく WinUI 2.0 に更新されたため、1.x を目にする機会はほぼ無い。

> **補足（XAML Islands の制約）**: XAML Islands は\
> [WPFの機能](MS_WPFFeatures)で述べた **エアスペース問題**を\
> そのまま抱えている（ホストされた領域に WPF 要素を重ねられない）。\
> また、現在 **XAML Islands は Windows App SDK 1.x では\
> サポート対象外**（WinUI 3 の Islands として再設計中）であり、\
> 「既存 WPF アプリに部分的に新 UI を混ぜる」という用途は\
> 依然として素直に実現できない。

#### WinUI 3

- Windows App SDK に取り込まれた Project Reunion の成果。

- [UWP](MS_UWP) API を Win32（[Windows Forms](MS_WindowsForms), [WPF](MS_WPF)）\
  アプリで使用できるようにするもの。

- WinUI 2 では [UWP](MS_UWP)前提だったが、\
  [UWP](MS_UWP)がメンテナンス・フェーズに入ったことで、\
  この様に（[UWP](MS_UWP)経由ではなく、直接の利用が可能なように）\
  変更されたと推測。

> **補足（推測は当たっている・現在の状況）**: この推測は正しく、\
> **WinUI 3 は UWP から切り離され、Win32 プロセス上で動作する**。
>
> | | WinUI 2 | **WinUI 3** |
> | --- | --- | --- |
> | ホスト | UWP アプリ | **Win32 アプリ** |
> | 名前空間 | `Windows.UI.Xaml` | **`Microsoft.UI.Xaml`** |
> | 配布 | Store（MSIX） | MSIX / **アンパッケージ配布も可** |
> | ランタイム | UWP プロファイル | **本流の .NET**（`net8.0-windows10.x`） |
>
> 現在の評価としては、
>
> - **利点**: Windows 11 の最新デザイン（Mica / Fluent）が使える。\
>   本流の .NET に載っている。
> - **課題**: [WPF](MS_WPF)と比べて**成熟度が低い**\
>   （デザイナが無い、サードパーティ コントロールが少ない、\
>   一部 API が未実装）。
>
> **業務アプリを今すぐ全面的に WinUI 3 で作る**のは、\
> 参考リンクにある「5 分でブチ切れた話」が示すとおり、\
> まだ相応の覚悟が要る。\
> 枯れた [WPF](MS_WPF) を選ぶ判断も依然として合理的である。

## 参考

- MicrosoftのWinUI 3はUWPを捨ててWin32に集中 - ソフトアンテナブログ\
  https://softantenna.com/wp/windows/winui3-focus-win32/

- Project Reunion改め、Windows App SDK - はつねの日記\
  https://hatsune.hatenablog.jp/entry/2021/09/21/225459

- WinUI3 を触ってみた結果＞５分でブチ切れた話し - torum\
  https://torum.hatenablog.com/entry/2021/06/30/220456

- WinUI 3 の
  - いいところ https://zenn.dev/shinta0806/articles/winui3-advantages
  - 悪いところ https://zenn.dev/shinta0806/articles/winui3-disadvantages

### 窓の杜

- 「Project Reunion」の正式名称は「Windows App SDK」に ～v0.8が一般公開\
  https://forest.watch.impress.co.jp/docs/news/1334345.html

### InfoQ

- Project Reunionを使用して、MicrosoftはWin32とUWP APIの統合を試みる\
  https://www.infoq.com/jp/news/2020/10/microsoft-project-reunion/

### Microsoft Learn

- Windows App SDK\
  https://learn.microsoft.com/windows/apps/windows-app-sdk/

- Windows UI ライブラリ (WinUI)\
  https://learn.microsoft.com/windows/apps/winui/

---

Tags: 移行, .NET開発, UIサブシステム, Windows Forms
