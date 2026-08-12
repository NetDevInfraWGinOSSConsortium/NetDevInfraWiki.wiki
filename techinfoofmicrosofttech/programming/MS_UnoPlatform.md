# Uno Platform

- 戻る（WebAssembly（`MS_WebAssembly.md`）、[XAML](MS_XAML)、[.NETのクロスプラットフォーム対応](MS_DotNetCrossPlatform)）
  - [UWP](MS_UWP)
  - [Xamarin](MS_Xamarin)
  - Uno Platform
  - [.NET MAUI](MS_DotNetMAUI)

## 概要

- [UWP](MS_UWP), [Xamarin](MS_Xamarin), WebAssembly（`MS_WebAssembly.md`）に\
  クロスコンパイルできる系っぽい。

- ただ、ヤり過ぎ感あり、且つ、[XAML based UI](MS_WPFSilverlight)では\
  流行らないと思う。

## 詳細

### 流行

- 流行ってない（バズってない）。2020年3月でようやく存在を認知した。

- [UWP](MS_UWP), [Xamarin](MS_Xamarin), WebAssembly（[Blazor](MS_Blazor)）の\
  どれも流行ってないのに、\
  コレらにクロスコンパイルできるようにすれば流行るのだろうか？

- 流行らない気が...何と言うか、流行らないモノに機能追加を重ねて、\
  後々、気が付くんじゃないだろうか？「...出だしから間違っている。」って。

- 最近、基本的に染め手は悪手だと思っている\
  （スタックを絞る場合を除いて、スタック＆コラボレーション的な文脈で）。
  - ...と云うのも、エコシステムの時代、コラボレーションの芽を摘むから。
  - そもそもプラットフォーム / 言語 云々、言うのが駄目よね。

> **移行メモ（誤字）**: 元ページの「バスってない」は「バズってない」の誤記である。

### 方式

- React と React Native 辺りにインスパイアされている気もする。
  - 画面定義の JSX 部分が [XAML](MS_XAML)で、\
    コードビハインドの JavaScript 部分が [C#](MS_CSharp)。
  - でも、よくよく考えると、[XAML](MS_XAML)と比べたら、React の方が後発ですね。

- クロスコンパイルは、Cordova や Flutter の方式がデファクト
  - ...と思うが、何故、[Xamarin](MS_Xamarin)を挟んでしまったのだろうか？
  - ...と言うか、スマホの範囲だったら、[Xamarin](MS_Xamarin)単体で良くない？

- あと、IDE が [Visual Studio](MS_VisualStudio)にロックインされてしまっている。\
  （Cordova や Flutter は CUI なので、\
  [Visual Studio Code](MS_VisualStudioCode)で開発可能）

- 一方で、マイクロソフトは React Native for Windows（`MS_ReactNativeForWindows.md`）\
  ってのもやってる。

> **補足（最新化：評価を修正すべき点がある）**: 「流行らない」という予測は\
> **全体としては当たっている**（メジャーな選択肢にはなっていない）。\
> ただし、本ページ執筆後に**前提が 2 つ変わった**ので補っておく。
>
> | 元ページの記述 | 現在 |
> | --- | --- |
> | Visual Studio にロックイン | **解消**。`dotnet new unoapp` の CLI と VS Code 拡張（Uno Platform Studio）がある |
> | UWP / Xamarin に依存 | **解消**。[.NET 8](MS_DotNet8) 以降は Uno 自身のランタイム／WinUI 3 の XAML 方言に移行し、Xamarin 依存は無くなった |
>
> また、**Uno は Microsoft 純正が届かない領域を埋めている**という点は\
> 評価してよい。
>
> | | Windows | Android/iOS | macOS | **Linux** | **WebAssembly** |
> | --- | --- | --- | --- | --- | --- |
> | [.NET MAUI](MS_DotNetMAUI) | ○ | ○ | ○ | **×** | × |
> | **Uno Platform** | ○ | ○ | ○ | **○** | **○** |
> | Avalonia UI | ○ | ○ | ○ | ○ | ○ |
>
> 「[Linux デスクトップ + WebAssembly まで 1 コードで」という要件に対して、\
> Microsoft 純正には答えが無い（[.NETのクロスプラットフォーム対応](MS_DotNetCrossPlatform)を参照）。\
> ただし同じ領域には **Avalonia UI** があり、\
> XAML 方言の独自性が低いぶん Avalonia の方が採用例は多い。

### 余談

- 一応、断っておきますが、嫌がらせで言ってんじゃないですから。\
  真摯に予想してるんです（嫌がらせできる程、影響力も無いですからw）。

- M 某社、色々な（、流行らない）、UI サブシステムと、\
  その開発技術を投入してきて開発者を疲弊させるの止めて欲しい。

> **補足（この不満は共有されている）**: この「UI サブシステム乱立への疲弊」は\
> 筆者個人の感想にとどまらず、.NET コミュニティで広く共有された不満である。\
> 実際、Microsoft は [Windows App SDK](MS_WindowsAppSDK)（Project Reunion）で\
> **分断の解消**を掲げるに至った。\
> [デスクトップ・アプリ](MS_DesktopApplications)の一覧が示すとおり、\
> 2012〜2016年に投入された系統はほぼ全滅しており、\
> 本ページの見立ては結果的に妥当であった。

## 参考

- Uno Platform - Home\
  https://platform.uno/

- unoplatform/uno\
  https://github.com/unoplatform/uno

- 「Uno Platform 2.0」が正式公開 ～\
  C#/XAMLのUWPアプリをiOS/Android/WebAssemblyへ移植 - 窓の杜\
  https://forest.watch.impress.co.jp/docs/news/1227439.html

- マイクロソフトのUIサブシステムが流行らない\
  説の源はどの辺なのか？ - OSSコンソーシアム\
  https://www.osscons.jp/jopcgrqrt-537

### Qiita

- Uno Platform のススメ\
  https://qiita.com/tan-y/items/b240252870a4d7aa9d34

- Uno Platform 入門\
  https://qiita.com/chomado/items/9a36d5e1bb41c4f6cef3

### 開発基盤部会 Wiki

- React（`DNET_React.md`）
- ReactNative（`DNET_ReactNative.md`）
- Cordova (PhoneGap)（`DNET_Cordova.md`）
- Flutter（`DNET_Flutter.md`）

---

Tags: 移行, .NET開発, UIサブシステム, WPF/Silverlight, XAML
