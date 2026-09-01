# Windows Mobile

- 戻る（[組み込み系のWindowsを調査](MS_EmbeddedWindows)）
  - [Windows CE](MS_WindowsCE)
  - [Windows Embedded](MS_WindowsEmbedded)
  - Windows Mobile
  - [Windows Phone](MS_WindowsPhone)
  - [Windows 10 IoT](MS_Windows10IoT)

## 概要

- [Windows CE](MS_WindowsCE)、[Windows Embedded](MS_WindowsEmbedded)ベース
- 後継は [Windows Phone](MS_WindowsPhone) →\
  [Windows 10 Mobile](MS_Windows10IoT)

## 詳細

### バージョン

#### Windows Mobile 2003

[Windows CE 4.2](MS_WindowsCE)ベース

- 新しい入力方式
- 無線 LAN や Bluetooth の機能強化
- 画像ビューワ「Pictures」等の標準搭載

#### Windows Mobile 2003 SE

[Windows CE 4.21](MS_WindowsCE)ベース

- 内蔵キーボードに対応
- VGA(640x480, 480x640) の高解像度ディスプレイ
- 画面の縦向き・横向きの切り替え
- 無線 LAN（WPA）にネイティブ対応

#### Windows Mobile 5.0

[Windows CE 5.0](MS_WindowsCE)ベース

- 不揮発性メモリ
- インターフェイス
- PowerPoint Mobile 標準搭載
- 各ソフトウェアのバージョンアップ

> **補足（不揮発性メモリ化の意味）**: Windows Mobile 5.0 の\
> 「不揮発性メモリ」は、それまで **RAM に置いていたユーザー データを\
> フラッシュ メモリに移した**という変更である。\
> 5.0 より前は、バッテリーが完全に切れると\
> **端末内のデータが全部消える**という、\
> 今では考えにくい仕様だった。

#### Windows Mobile 6

[Windows CE 5.2](MS_WindowsCE)ベース

- Windows Vista に準じたインターフェイス
- Internet Explorer Mobile で JavaScript や DHTML, XHTML がサポート
- Outlook Mobile では HTML メールの表示が可能になった
- Windows Live を標準搭載し、一部の PC 向けサービスが利用できるようになった。

#### Windows Mobile 6.1

[Windows CE 5.2](MS_WindowsCE)ベース

- SCMDM（Microsoft System Center Mobile Device Manager）と同時に発表
- Internet Explorer Mobile のページのズーム機能
- パフォーマンス向上、バッテリー使用量の改善

#### Windows Mobile 6.5

[Windows CE 5.2](MS_WindowsCE)ベース

- タッチ操作を強く意識した UI 変更
- Windows Marketplace for Mobile にアプリが標準搭載
  - 6.0 や 6.1 でも同アプリケーションのインストールは可能
  - Microsoft My Phone（アドレス帳やスケジュールの同期）
  - ... が、わずか 3 年後の 2012 年 5 月 17 日にサービス終了

- このバージョンが発売されて間もなく、\
  次期モバイル OS の [Windows Phone](MS_WindowsPhone) が発表された。

> **補足（6.5 が間に合わなかった）**: 6.5 の「タッチ操作を強く意識した\
> UI 変更」は、2007 年の iPhone に対する応急処置的な改修だった。\
> ベースは依然として **スタイラス前提の [Windows CE](MS_WindowsCE) 5.2**\
> のままで、指操作向けに設計され直したわけではない。\
> 結果として中途半端な仕上がりとなり、\
> 一から作り直した [Windows Phone](MS_WindowsPhone) 7 の発表\
> （6.5 発売のわずか数か月後）につながった。

### エディション

#### タッチパネル非搭載スマホ

スマートフォンを対象

#### タッチパネル搭載スマホ

[Pocket PC（PDA）](MS_WindowsEmbedded)機能を持つスマートフォンを対象

#### 通話機能なし PDA

[Pocket PC（PDA）](MS_WindowsEmbedded)を対象

#### 車載情報システムを対象

Windows Mobile for Automotive

## 参考

### Wikipedia

- Windows Mobile\
  https://ja.wikipedia.org/wiki/Windows_Mobile

### 本 Wiki 内

- [組み込み系のWindowsを調査](MS_EmbeddedWindows)
- [Windows CE](MS_WindowsCE) / [Windows Embedded](MS_WindowsEmbedded)
- [Windows Phone](MS_WindowsPhone) / [Windows 10 IoT](MS_Windows10IoT)

---

Tags: インフラストラクチャ, Windows, IoT, モバイル系開発
