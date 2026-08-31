# Mono On Rasbian

- 戻る（[Mono](MS_Mono)、[.NET On Rasbian](MS_DotNetOnRaspbian)）
  - Mono On Rasbian
  - [.NET Core On Rasbian](MS_DotNetCoreOnRaspbian)

## 概要

- CUI と、特に、GUI のサポートがポイント。
- [Windows 10 IoT Core](MS_Windows10IoTCore) で実装したコードを移植してみたい。

## 詳細

以下を参照すると、

2 パターンの方法があるらしい。

恐らく、

- [前者](#net-fx-のバイナリを-mono-で実行する)はナンチャッテ
- [後者](#gtk-sharp-を使用して様々なランタイムで実行する)が本域

と思われる。

### .NET Fx のバイナリを Mono で実行する。

[Mono](MS_Mono) は、ピュア .NET のバイナリを動作させることができる。

- 参考
  - Use C# and .NET to develop your own GUI apps for the Raspberry Pi\
    https://tutorials-raspberrypi.com/write-raspberry-pi-gui-apps-c-sharp-dot-net/
  - [Raspberry PiでWindows .NETのアプリケーションを動かす | 株式会社エフイー](http://www.fecorp.co.jp/raspberry-pi%e3%81%a7windows-net%e3%81%ae%e3%82%a2%e3%83%97%e3%83%aa%e3%82%b1%e3%83%bc%e3%82%b7%e3%83%a7%e3%83%b3%e3%82%92%e5%8b%95%e3%81%8b%e3%81%99/)
  - [なべひろBlog](#なべひろblog)

> **補足（著者が「ナンチャッテ」と評した理由）**: この方法は、\
> Windows でビルドした [.NET Framework](MS_DotNetFramework) の `.exe` を\
> そのまま Raspberry Pi へ持ち込んで `mono app.exe` で動かすもの。\
> 手軽だが、
>
> - **Windows Forms は Mono 上では見た目・挙動が完全には一致しない**\
>   （Mono の Windows Forms 実装は不完全なまま開発が止まっている）
> - **P/Invoke で Win32 API を呼んでいると動かない**
> - **[レジストリ](MS_RegistrySettings)やドライブ レターへの依存も動かない**
>
> ため、「ビルドし直さずに動く」ように見えて、\
> [移行・コンバージョン方式](MS_MigrationAndConversionMethods)で言えば\
> **ポーティング移行**の手直しが必要になることが多い。\
> 著者の「ナンチャッテ」という評価は妥当である。

### Gtk Sharp を使用して様々なランタイムで実行する。

[Gtk Sharp](MS_GtkSharp) を使って、\
[Mono](MS_Mono) or [.NET Framework](MS_DotNetFramework) or [.NET Core](MS_DotNetCore) プロジェクトを作成することもできる。

- 参考
  - [常陸国の電算オタク](#常陸国の電算オタク)
  - [qiita.com/tana_](#tana_)

> **補足（こちらが「本域」である理由）**: [Gtk Sharp](MS_GtkSharp) は\
> **Linux ネイティブの GUI ツールキット（GTK）のバインディング**なので、\
> Raspberry Pi 上で素直に動く。\
> Windows Forms のように「Windows の見た目を Linux で再現しようとする」\
> 無理がない点が、前者との決定的な違いになる。
>
> ただし、**Windows 側で書いたコードをそのまま持ってくることはできず**、\
> UI は書き直しになる。つまり、
>
> | | 手軽さ | 移植後の安定性 |
> | --- | --- | --- |
> | [.NET Fx バイナリを Mono で](#net-fx-のバイナリを-mono-で実行する) | 高い | 低い |
> | [Gtk Sharp](#gtk-sharp-を使用して様々なランタイムで実行する) | 低い（UI 書き直し） | 高い |
>
> というトレードオフになる。

> **補足（現在の選択肢）**: [.NET On Rasbian](MS_DotNetOnRaspbian) でも触れたとおり、\
> **Mono は .NET に統合された**ため、現在この用途で Mono を選ぶ理由は乏しい。\
> Raspberry Pi 上で .NET の GUI アプリを作るなら、
>
> - **Avalonia UI** — XAML ベース。WPF に近い書き方ができ、\
>   Linux ARM でも動作する。移植先として現在最も現実的。
> - **[Gtk Sharp](MS_GtkSharp)（GtkSharp / Gir.Core）** — 本ページの方向の後継。
>
> のいずれかになる。\
> 著者が意図した「[Windows 10 IoT Core](MS_Windows10IoTCore) で実装したコード\
> （[UWP](MS_UWP) / XAML）を移植する」という目的には、\
> **XAML 系の Avalonia UI が最も近い**。

## 参考

### なべひろBlog

- Raspberry Pi 3でC#アプリを動かしてみる。
  - 何故？編\
    https://nabe-hiro.hatenablog.com/entry/2020/02/10/114542
  - 構想編\
    https://nabe-hiro.hatenablog.com/entry/2020/03/03/150128
  - セットアップ編
    - その1\
      https://nabe-hiro.hatenablog.com/entry/2020/03/04/175809
    - その2\
      https://nabe-hiro.hatenablog.com/entry/2020/03/05/134722
    - その3\
      https://nabe-hiro.hatenablog.com/entry/2020/03/06/103144
  - プログラム編\
    https://nabe-hiro.hatenablog.com/entry/2020/03/09/140534

- nabehiro22/RaspberryPi_CS\
  https://github.com/nabehiro22/RaspberryPi_CS

### 常陸国の電算オタク

- .NET Core と [Gtk Sharp](MS_GtkSharp) で GUI アプリを作ってみる
  - ［GUI作成］\
    https://geeksinhitachiprovince.hatenablog.com/entry/2019/01/21/184101
  - ［SDLでオーディオ］\
    https://geeksinhitachiprovince.hatenablog.com/entry/2019/01/23/144201

### Qiita

- Raspberry PiでC#を実行してみた（monoをいれてみた）\
  https://qiita.com/msp0310/items/4762011063a3bee38d36

#### tana_

- お手軽Raspberry Pi Guiアプリ開発
  - 入門\
    https://qiita.com/tana_/items/a5e72aa30053a54e931f
  - 初級　前編\
    https://qiita.com/tana_/items/1b6ab825ae27e4173b29
  - 初級　後編\
    https://qiita.com/tana_/items/8f6d563fd43289983fa3
  - パーツサンプル集\
    https://qiita.com/tana_/items/8f6d563fd43289983fa3

- Raspberry Pi C#でLチカ\
  https://qiita.com/tana_/items/f24c861827179811f912

> **移行メモ**: 上記「初級　後編」と「パーツサンプル集」は、\
> 元ページで同一の URL が記載されていた（いずれか一方が誤りと思われる）。\
> どちらが正しいか判断できないため、元の記載のまま残す。

### 本 Wiki 内

- [Mono](MS_Mono)
- [.NET On Rasbian](MS_DotNetOnRaspbian)
- [.NET Core On Rasbian](MS_DotNetCoreOnRaspbian)
- [Gtk Sharp](MS_GtkSharp)
- [Windows 10 IoT Core](MS_Windows10IoTCore)

---

Tags: インフラストラクチャ, IoT, Linux, .NET開発, Mono
