# Windows Phone

- 戻る（[組み込み系のWindowsを調査](MS_EmbeddedWindows)）
  - [Windows CE](MS_WindowsCE)
  - [Windows Embedded](MS_WindowsEmbedded)
  - [Windows Mobile](MS_WindowsMobile)
  - Windows Phone
  - [Windows 10 IoT](MS_Windows10IoT)

## 概要

- Android や iOS と、スマホ市場のシェア争いを行った Windows OS
- スマホ市場のシェアは、2017 年には 0.1% となり、\
  [Windows 10 Mobile による巻き返しをはかったが失敗](MS_Windows10IoT)。

## 詳細

### Windows Phone 7

- 主にエンタープライズやビジネス向け\
  [Windows Mobile](MS_WindowsMobile)とは対照的に、\
  一般消費者向けとして新たに一から作られたモバイル用 OS。

- [Windows Mobile](MS_WindowsMobile)との互換性はない。
  - クラウドとの親和性を重視したつくり。
  - インターフェイスやアーキテクチャを一新

#### Windows Phone 7.5

#### Windows Phone 7.8

> **移行メモ（空の見出し）**: 7.5 / 7.8 の 2 つは、\
> 元ページでも見出しのみで本文が無い。原文のまま残す。

> **補足（互換性を捨てた代償）**: 「一から作られた」「互換性はない」という\
> 判断は UI としては評価されたが、\
> **[Windows Mobile](MS_WindowsMobile)向けの業務アプリ資産が\
> すべて動かなくなる**ことを意味し、法人顧客を手放す結果になった。\
> さらに 7 → 8 でカーネルを [Windows CE](MS_WindowsCE) から\
> NT へ入れ替えた際に **7.x 端末が 8 へアップグレードできず**\
> （7.8 という中間バージョンでお茶を濁した）、\
> 短期間に二度、利用者と開発者の資産を切り捨てたことになる。

### Windows Phone 8

- ベースカーネルを [Windows CE](MS_WindowsCE) から\
  [Windows NT](MS_WindowsLineageAndVersions)へ変更

- プラットフォームの一元化
  - Windows Phone 向けの Windows ランタイム (WinPRT) への対応\
    ストアアプリのソースコードを Windows Phone と\
    [Windows 8](MS_WindowsLineageAndVersions)で共有化
  - Xbox One アプリや Xamarin による iOS/Android/Mac アプリとのコードの共有
  - ユニバーサル Windows プラットフォーム (UWP) および\
    関連移植技術（Windows Bridge）

#### Windows Phone 8.1

「ユニバーサル Windows アプリ」に対応

## 参考

- 久々登場の Windows Phone だが、素人は買ってはいけない - 日経トレンディネット\
  http://trendy.nikkeibp.co.jp/article/column/20150619/1065295/

- 「Windows Phone の終焉」とマイクロソフトが\
  スマホ時代に描く未来 | Forbes JAPAN（フォーブス ジャパン）\
  https://forbesjapan.com/articles/detail/17033

- ギズモード・ジャパン
  - 2 年も Windows Phone の新モデルを出してない Microsoft… 次の一手とは？\
    https://www.gizmodo.jp/2017/05/what-the-next-windows-phone.html
  - 「Windows Phone」は事実上終了した模様。Windows 部門リーダーが明かす\
    https://www.gizmodo.jp/2017/10/winodows-phone-is-dead.html

> **補足（その後どうなったか）**: Windows 10 Mobile は\
> **2019 年 12 月にサポート終了**し、モバイル OS 事業は完全に撤退した。\
> その後マイクロソフトは\
> **他社 OS の上で自社サービスを動かす**方針に転換しており、\
> Android 版 Office / Outlook / Edge、Surface Duo（Android 搭載）、\
> Windows Subsystem for Android（こちらも 2025 年に終了）が\
> その流れにあたる。\
> UWP も現在は新規開発の推奨対象ではなく、\
> Windows App SDK（WinUI 3）が後継となっている。

### Wikipedia

- Windows Phone\
  https://ja.wikipedia.org/wiki/Windows_Phone

### 本 Wiki 内

- [組み込み系のWindowsを調査](MS_EmbeddedWindows)
- [Windows Mobile](MS_WindowsMobile) / [Windows 10 IoT](MS_Windows10IoT)
- [Windowsの系統とバージョン](MS_WindowsLineageAndVersions)

---

Tags: インフラストラクチャ, Windows, IoT, モバイル系開発
