# Windows Embedded

- 戻る（[組み込み系のWindowsを調査](MS_EmbeddedWindows)）
  - [Windows CE](MS_WindowsCE)
  - Windows Embedded
  - [Windows Mobile](MS_WindowsMobile)
  - [Windows Phone](MS_WindowsPhone)
  - [Windows 10 IoT](MS_Windows10IoT)

## 概要

- 1996 年に [Windows CE](MS_WindowsCE) をリリースして以来、\
  組み込み機器を対象とした製品が増加、
- 2008 年 4 月に Windows Embedded ファミリーとして製品体系と名称が整理された。

## 詳細

レンジ

### Enterprise

- フットプリントが問題とならない製品で使用される。
- RTOS としてビルドすることもできる。
- サードパーティ製品を組み込む。
- CPU は、x86 または x64 のみ対応。

### Standard

- [Windows NT 系](MS_WindowsLineageAndVersions)を基にしている。
  - Windows NT 4.0 Embedded\
    Windows NT 4.0 ベース
  - Windows XP Embedded\
    Windows XP ベース
  - Windows Embedded Standard 2009\
    Windows XP ベース（Windows XP SP3）
  - Windows Embedded Standard 7\
    Windows 7 ベース
  - Windows Embedded 8 Standard\
    Windows 8 ベース

- シンクライアントや POS の端末を対象
- CPU は、x86 または x64 のみ対応。

#### Windows Embedded POSReady

以下を POS 端末向けにビルドしたもの

- Windows XP Embedded
- Windows Embedded Standard 2009

#### Windows Embedded Industry

上記「Windows Embedded POSReady」の後継

> **補足（現在の名称は IoT Enterprise）**: Standard / Industry 系の系譜は、\
> Windows 10 以降 **Windows 10/11 IoT Enterprise** に統合された\
> （[Windows 10 IoT](MS_Windows10IoT)を参照）。\
> 現在も POS 端末・産業用機器・シンクライアントで広く使われており、\
> **LTSC（長期サービス チャネル）で 10 年サポート**が付く点が\
> 通常のデスクトップ版との一番の違いである。

### Compact

- ハードウェア リソースが限られている小型デバイスで使用
- RTOS としてネイティブで機能をカーネルに統合
- CPU は、ARM、MIPS、SuperH、x86 に対応

#### Windows Embedded Handheld

ハンドヘルドコンピュータ（PDA）用

- PDA とは、通話機能を含むが、一般的な携帯電話として機能しない端末
- PDA の終息に伴い携帯電話用の [Windows Mobile](MS_WindowsMobile) の\
  提供を始めた。

> **移行メモ（誤字）**: 元ページの「提供を**初めた**」は\
> 「**始めた**」の誤りと解して修正した。

#### Windows Embedded Automotive

車載情報システム用（Windows Automotive）

- 自動車や鉄道車両のモニタ装置
- カーナビゲーションシステム
- 車内案内表示装置など

> **移行メモ（文末）**: 元ページの「車内案内表示装置**などの**」は\
> 文が途中で切れているため「など」で結んだ。

#### Windows Embedded NavReady

PND（小型カーナビ）に特化したもの。

> **補足（車載系は Android に置き換わった）**: Windows Automotive /\
> NavReady はいずれも終息し、現在の車載インフォテインメント（IVI）は\
> **Android Automotive OS** と **QNX** が主流である。\
> マイクロソフトは OS の提供から\
> **Azure 側（コネクテッド カー向けのクラウド サービス）** へ\
> 軸足を移している。

## 参考

- Windows Embedded - Wikipedia\
  https://ja.wikipedia.org/wiki/Windows_Embedded

- 本 Wiki 内
  - [組み込み系のWindowsを調査](MS_EmbeddedWindows)
  - [Windows CE](MS_WindowsCE) / [Windows Mobile](MS_WindowsMobile)
  - [Windows 10 IoT](MS_Windows10IoT)
  - [Windowsの系統とバージョン](MS_WindowsLineageAndVersions)

---

Tags: インフラストラクチャ, Windows, IoT, モバイル系開発
