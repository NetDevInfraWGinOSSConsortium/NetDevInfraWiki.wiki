# Xamarin

- 戻る（[Mono](MS_Mono)、[XAML](MS_XAML)、.NETとスマホ（`MS_DotNetAndSmartphone.md`））
  - [UWP](MS_UWP)
  - Xamarin
  - [Uno Platform](MS_UnoPlatform)
  - [.NET MAUI](MS_DotNetMAUI)

## 概要

- 各種ネイティブ・アプリの開発が可能な SDK や IDE の開発ツール群の総称

- もともと、
  - Xamarin Studio（`MS_XamarinStudio.md`）で開発可能だったが、
  - 2016年2月、Microsoft に買収され、\
    [Visual Studio](MS_VisualStudio)に無償で同梱された。

> **移行メモ（出自）**: Xamarin は [Mono](MS_Mono) の開発者\
> Miguel de Icaza らが設立した会社の名前でもある。\
> Mono（.NET のクロスプラットフォーム実装）を土台に、\
> iOS / Android のネイティブ API を .NET から叩けるようにしたのが Xamarin である。\
> つまり「[Mono](MS_Mono) の商用化」が出発点にある。

## 詳細

- [UWPと同様の理由](MS_UWP)で、あまり流行っていないように思う。

- 今後、主流は、「[Visual Studio Code](MS_VisualStudioCode)」+\
  「npm（`DNET_npm.md`） ,etc.の Node.js（JavaScript：`DNET_JavaScript.md`）系のツール」\
  になる可能性がある。

- 2020年 現在の\
  「ネイティブUI型 or 独自レンダラ型のクロスプラットフォーム開発ツール\
  （`DNET_CrossPlatformDevTools.md`）」のトレンドは、
  - Xamarin が落ちて、Flutter（`DNET_Flutter.md`）と\
    React Native（`DNET_ReactNative.md`）の2強になっている。
  - Flutter の言語は、Java と似た文法を採用した\
    AltJS の Dart（JavaScript：`DNET_JavaScript.md`）

> ※ ≒ 予想したとおり。

### Xamarin Studio（`MS_XamarinStudio.md`）

開発環境の変遷

### Xamarin Native

Android や iOS の API を .NET 向けにラップしている。

#### Xamarin.Platform名

- 各Platform向けのUIサブシステムを用いて開発。

- UIのコード共通化は出来ない。
  - 「各PlatformのAPIの.NETラッパクラス」は提供されるが、
  - UIサブシステムが異なるので、APIが異なる。

| 名称 | 対象 |
| --- | --- |
| Xamarin.iOS | iOS（旧 MonoTouch） |
| Xamarin.Android | Android（旧 Mono for Android） |
| Xamarin.Mac | macOS |

### [Xamarin.Forms](MS_XamarinForms)

UIサブシステムを

- XAML化（すると、流行らなくなる）

- React Native（`DNET_ReactNative.md`）と同じアプローチで、\
  共通の画面定義体から、各種プラットフォーム向けの画面を生成

している。

> **補足（最新化：Xamarin は終了した）**: 本ページの「落ちている」という\
> 見立ては、その後**サポート終了という形で決着**した。
>
> | 時期 | 出来事 |
> | --- | --- |
> | 2016-02 | Microsoft が Xamarin を買収。Visual Studio に同梱・無償化 |
> | 2022-05 | **[.NET MAUI](MS_DotNetMAUI)** が正式リリース（Xamarin.Forms の後継） |
> | **2024-05-01** | **Xamarin のサポートが終了**（Xamarin.Forms / Xamarin.iOS / Xamarin.Android すべて） |
>
> 現在、.NET でモバイルを狙う場合の選択肢は\
> **[.NET MAUI](MS_DotNetMAUI) 一択**（あるいは .NET を離れて\
> Flutter / React Native）となっている。\
> 既存の Xamarin アプリは .NET MAUI への移行が必要である\
> （名前空間の置換で済む部分も多いが、カスタム レンダラーは\
> ハンドラーへの書き直しが要る）。

## 参考

### Wikipedia

- Xamarin\
  https://ja.wikipedia.org/wiki/Xamarin

### Microsoft Learn

- Xamarin から .NET MAUI へのアップグレード\
  https://learn.microsoft.com/dotnet/maui/migration/

- Xamarin support policy（サポート終了の告知）\
  https://dotnet.microsoft.com/platform/support/policy/xamarin

### Build Insider

- インサイドXamarin\
  https://www.buildinsider.net/mobile/insidexamarin

### Qiita

- Xamarin(ザマリン) とはなんぞや\
  https://qiita.com/amay077/items/38ee79b3e3e88cf751b9

- Xamarin 最近どうよ？\
  https://qiita.com/amay077/items/399002a02c1abf9d620b

### 開発基盤部会 Wiki

- Flutter（`DNET_Flutter.md`）
- ReactNative（`DNET_ReactNative.md`）

### COCOA

COCOA は、Xamarin で開発されている。

- COCOAの運用保守の難点について - Togetter\
  https://togetter.com/li/1664407

---

Tags: 移行, .NET開発, Mono, UIサブシステム, WPF/Silverlight, XAML
