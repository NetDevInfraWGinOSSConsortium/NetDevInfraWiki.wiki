# Windows 10 IoT

- 戻る（[IoT](MS_IoT)、[組み込み系のWindowsを調査](MS_EmbeddedWindows)）
  - Windows 10 IoT
  - [Windows 10 IoT Core](MS_Windows10IoTCore)
  - Windows Embedded（`MS_WindowsEmbedded.md`） → Windows Mobile（`MS_WindowsMobile.md`） → Windows Phone（`MS_WindowsPhone.md`）

## 概要

2015 年の Windows 10 のリリースに合わせて、\
Windows 10 カーネルで動作する組込 OS 製品は\
Windows Embedded（`MS_WindowsEmbedded.md`） → Windows 10 IoT と呼ばれることになった。

## 詳細

Windows 10 IoT には以下の 3 つの OS がある。

### Windows 10 IoT for Enterprise

旧「[Windows 10 IoT for industry devices](#windows-10-iot-for-industry-devices)」から名称変更された。

### Windows 10 IoT for Mobile Enterprise

- 旧「[Windows 10 IoT for mobile devices](#windows-10-iot-for-mobile-devices)」から名称変更されたが、
- ビル・ゲイツも Android を使用していると報じられるなど、Windows 10 Mobile による巻き返しは失敗
- 2019 年 12 月 10 日をもって Windows 10 Mobile のサポートを終了することが発表された。

  - ASCII.jp：末岡洋子の海外モバイルビジネス最新情勢\
    Windows 10 Mobileは撤退？Microsoftのモバイル戦略とAndroidを使うビル・ゲイツ\
    http://ascii.jp/elem/000/001/566/1566623/

  - Windows 10 Mobileの終わりとMicrosoftの生きる道 - ITmedia PC USER\
    http://www.itmedia.co.jp/pcuser/articles/1710/12/news040.html

  - 【Infostand海外ITトピックス】「Windows 10 Mobile」が終了へ モバイル戦略で苦闘するMicrosoft - クラウド Watch\
    https://cloud.watch.impress.co.jp/docs/column/infostand/1086190.html

  - NuAns NEO [Windows 10 Mobile]の今後について | トリニティ株式会社\
    http://trinity.jp/blog/2018/02/nuans_neo_windows_10_mobile.html

### Windows 10 IoT Core

- [Windows 10 IoT Core](MS_Windows10IoTCore)

- 256 MB RAM, 2GB ストレージ、x86 または、ARM
  - 組み込み向け用途、シンプルな実行環境
  - IoT 用途、小型ボードコンピューター向け OS
  - ユニバーサル Windows プラットフォーム（[UWP](MS_UWP)）アプリのみ
  - マイクロソフト製のメイン画面（headed）、もしくはシェル無し（headless）

- 無料：Microsoft、Windows 10を今夏に発売へ ～小型IoTデバイスへは無償提供 - PC Watch\
  http://pc.watch.impress.co.jp/docs/news/20150318_693252.html

> **補足（3 つの OS のその後）**: 本ページ記述後、状況は大きく変わっている。
>
> | 本ページの表記 | 現況 |
> | --- | --- |
> | Windows 10 IoT for Enterprise | **Windows IoT Enterprise** として継続。LTSC 版が中心（Windows 11 IoT Enterprise LTSC も提供） |
> | Windows 10 IoT for Mobile Enterprise | **提供終了**（Windows 10 Mobile のサポート終了に伴う） |
> | [Windows 10 IoT Core](MS_Windows10IoTCore) | **新規開発は終息**。Windows 10 IoT Core は 2019 LTSC が最後で、後継の Windows 11 IoT Core は提供されていない |
>
> つまり、現在も残っているのは実質**IoT Enterprise の系列のみ**である。\
> 著者が本ページで「巻き返しは失敗」と記した Mobile 系だけでなく、\
> **小型ボード向けの Core 系も終息した**点が大きい。
>
> Raspberry Pi のような小型ボードで .NET を動かす用途は、\
> 現在は **Linux（Raspberry Pi OS）+ .NET** が現実的な選択肢になる\
> （→ [.NET On Rasbian](MS_DotNetOnRaspbian)、\
> [.NET Core On Rasbian](MS_DotNetCoreOnRaspbian)）。\
> [Mono On Rasbian](MS_MonoOnRaspbian) が\
> 「[Windows 10 IoT Core](MS_Windows10IoTCore) で実装したコードを移植してみたい」\
> と述べているのは、まさにこの流れにあたる。

## 旧情報

以前は以下の様な名称だった。

### Windows 10 IoT for industry devices

- ハイスペックな環境で x86 端末で動作する。
- 1 GB RAM, 16 GB ストレージ、x86/x64
  - デスクトップシェルを搭載
  - デスクトップアプリ（Win32、.NET、WPF）も動作

### Windows 10 IoT for mobile devices

- 512 MB RAM, 4 GB ストレージ、ARM
  - 組み込み向け用途の Windows
  - 業務用のハンディターミナル向け OS
  - シェル（モダンシェル）が必要で、複数のアプリも使いたい。

## 参考

- Microsoft Windows 10 IoT - Wikipedia\
  https://ja.wikipedia.org/wiki/Microsoft_Windows_10_IoT

- Windows 10 IoTとは何ですか？ | アヴネット株式会社\
  https://www.avnet.co.jp/maker/Microsoft/technical/Windows10IoT/Win10IoT_Intro01.aspx

- 鈴木淳也の「Windowsフロントライン」：「Windows 10 IoT」とはどのようなOSなのか？ (1/3) - ITmedia PC USER\
  http://www.itmedia.co.jp/pcuser/articles/1505/30/news016.html

### IoT

- 小型組込み機器でも、Windows 10 - Windows 10 for IoT Devices解説\
  http://download.microsoft.com/download/E/B/4/EB41BB72-7447-4B42-8E16-9C520CF3A16D/WIN-016_satoshim_hirosho_final.pdf

### Mobile

- Windows 10 Mobileが終わっても、モバイル市場でMSの存在感が増す理由 - ITmedia Mobile\
  http://www.itmedia.co.jp/mobile/articles/1710/24/news112.html

### 本 Wiki 内

- [IoT](MS_IoT)
- [組み込み系のWindowsを調査](MS_EmbeddedWindows)
- [Windows 10 IoT Core](MS_Windows10IoTCore)
- [.NET On Rasbian](MS_DotNetOnRaspbian)

---

Tags: インフラストラクチャ, Windows, IoT
