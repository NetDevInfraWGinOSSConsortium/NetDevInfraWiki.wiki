# UWP

- 戻る（[.NET Core](MS_DotNetCore)、[XAML](MS_XAML)、[デスクトップ・アプリ](MS_DesktopApplications)）
  - UWP
  - [Xamarin](MS_Xamarin)
  - [Uno Platform](MS_UnoPlatform)
  - [.NET MAUI](MS_DotNetMAUI)

## 概要

最新の情報では

> 「実質的に互換性維持のために提供される状態へ入り、\
> 代わりに "Windows App SDK" へ開発がシフトして行く。」

と言う事らしい。

> **移行メモ（正式名称）**: UWP = **Universal Windows Platform**。\
> Windows 10（2015）で導入された、Microsoft Store 配布を前提とした\
> アプリ プラットフォーム。

## 詳細

[Windows](MS_Windows)、[Visual Studio](MS_VisualStudio)に\
ロックインされているためか、あまり流行っていないように思う。\
（スマホ（`DNET_Smartphone.md`）はプラットフォームに競争力があるので\
ロックインされていても「已む無し」という感じだが）

- スマホネイティブ（`DNET_SmartphoneNative.md`）のような\
  [Microsoft Store](https://www.microsoft.com/ja-jp/store/b/home) 対応の\
  Windows ネイティブ

- 肝心の [Microsoft Store](https://www.microsoft.com/ja-jp/store/b/home) が\
  あまり流行っていない。

- [ClickOnce](MS_ClickOnce) や [Silverlight](MS_Silverlight)のような\
  サンドボックス環境であるが、
  - クロスブラウザ・クロスプラットフォームではないので、\
    [Silverlight](MS_Silverlight)と言うよりは、[ClickOnce](MS_ClickOnce)に近い。
  - 同様に、サンドボックス外で動作させることが出来る。
    - ≒ ClickOnce の完全信頼
    - ≒ [Silverlight のブラウザ外実行](MS_Silverlight)

- [XAML-based](MS_WPF) アプリであり、\
  技術的に洗練されていると言うメリットもあるが、\
  その他の面でデメリットが多いという話もある。
  - 開発の難易度が高い。
  - HTML-based（HTML/CSS/JavaScript：`DNET_HTMLCSSJavaScript.md`）と比較するとクローズド

- 一応、UWP以外のWindowsのデスクトップ・アプリを\
  [Microsoft Store](https://www.microsoft.com/ja-jp/store/b/home) 対応させる\
  [Desktop Bridge](MS_DesktopBridge)なるものがある模様。

### クロス・プラットフォーム性が無い。

[.NET Core](MS_DotNetCore)上で動くが、Linuxで動くような\
クロス・プラットフォーム性は無い。

- そもそもWindowシステム（≒GUI）のクロス・プラットフォーム化が難しい。
- 余談：[.NET Core](MS_DotNetCore) 3.0 で[Windows Forms](MS_WindowsForms)や\
  [WPF](MS_WPF)がサポートされるらしいがこれもLinuxはサポートしない。

> **移行メモ（正誤）**: 「[.NET Core](MS_DotNetCore) 上で動く」という記述は、\
> **厳密には正しくない**。\
> UWP は長らく **.NET Native**（AOT コンパイル）と\
> **UWP 専用の .NET プロファイル**の上で動いており、\
> `netcoreapp` の [.NET Core](MS_DotNetCore) とは実行基盤が別だった。\
> UWP が本流の .NET ランタイムに乗るのは、\
> **WinUI 3 / Windows App SDK** 以降の話である。
>
> なお「Windows Forms / WPF の .NET Core 対応が Linux をサポートしない」という\
> 指摘はそのとおりで、現在も変わっていない。

### npm ,etc.のNode.js系のツールと競合

- 今後、主流は、ロックインされない、オープンな、\
  「[Visual Studio Code](MS_VisualStudioCode)」+\
  「npm（`DNET_npm.md`） ,etc.のNode.js（JavaScript：`DNET_JavaScript.md`）系のツール」\
  になる可能性がある。

- [Chrome ウェブストア](https://chromewebstore.google.com/)などの方が\
  流行るかもしれない\
  （既にOneNoteのChrome拡張などがリリースされている）。

- 2018年内に高品質なPWA（Progressive Web Apps）（`DNET_PWA.md`）を\
  [Microsoft Store](https://www.microsoft.com/ja-jp/store/b/home) に登録し\
  Edge で利用可能にする計画が発表されている。

- その他、React Native for Windows（`MS_ReactNativeForWindows.md`） や\
  Electron（`DNET_Electron.md`）を、\
  UWPアプリとしてストア登録する事も出来る模様。

### [Windows App SDK](MS_WindowsAppSDK)

Project Reunionを経て、...と言う事らしい。

> **補足（その後の経緯）**: 本ページの見立ては当たった。整理すると次の通り。
>
> | 時期 | 出来事 |
> | --- | --- |
> | 2015 | UWP 登場。「1 つのコードで全 Windows デバイス」を標榜 |
> | 2020 | **Project Reunion** 発表。UWP と Win32 の分断を解消する方針へ |
> | 2021-11 | **Windows App SDK 1.0** リリース（Project Reunion の正式名） |
> | 2021-10 | 「UWP は互換性維持のみ」と実質的に表明 |
> | 現在 | 新規の Windows ネイティブ UI は **WinUI 3 + Windows App SDK** が推奨 |
>
> UWP が伸びなかった主因は、本ページの指摘どおり
> **①Microsoft Store が定着しなかった、②サンドボックス制約が業務用途に厳しかった、\
> ③Win32 資産と断絶していた**の 3 点である。\
> Windows App SDK はこの ③ を解消することを主眼に置いている。
>
> なお、UWP アプリがすぐ動かなくなるわけではない。\
> Windows 11 でも引き続き動作し、セキュリティ修正も提供される。

## 参考

- ユニバーサル Windows プラットフォーム - Wikipedia\
  https://ja.wikipedia.org/wiki/Universal_Windows_Platform

- Microsoft、UWPをこっそりと潜めていく方向を明らかに | TECH+\
  https://news.mynavi.jp/article/20211021-2165558/

### microsoft.com

- ユニバーサル Windows プラットフォーム (UWP) アプリとは | Microsoft Learn\
  https://learn.microsoft.com/windows/uwp/get-started/universal-application-platform-guide

- Windows App SDK | Microsoft Learn\
  https://learn.microsoft.com/windows/apps/windows-app-sdk/

- WinUI | Microsoft Learn\
  https://learn.microsoft.com/windows/apps/winui/

### Build Insider

- UWP（ユニバーサルWindowsプラットフォーム)とは？ UWPアプリ開発の特徴\
  https://www.buildinsider.net/enterprise/uwpapp/01

### ＠IT

- 特集：Windowsフォーム開発者のためのWindows 10 UWPアプリ開発入門：UWPとは何か
  - （前編）http://www.atmarkit.co.jp/ait/articles/1509/29/news020.html
  - （後編）http://www.atmarkit.co.jp/ait/articles/1510/06/news017.html

### 内部リンク

- [WPF/Silverlight](MS_WPFSilverlight)
- [Xamarin](MS_Xamarin)
- [Uno Platform](MS_UnoPlatform)
- [Desktop Bridge](MS_DesktopBridge)

---

Tags: 移行, .NET開発, UIサブシステム, .NET Core, WPF/Silverlight, XAML
