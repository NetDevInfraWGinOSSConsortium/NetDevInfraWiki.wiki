# Raspberry Pi

- [戻る](DNET_Electronics)

## 概要

- ARMプロセッサを搭載したシングルボード・コンピュータ
- 教育で利用されることを想定しイギリスのRaspberry Pi財団（後付）によって開発

## 詳細

### Model A, B

#### A

は正方形

- マイナー

- 以下がある。
  - Raspberry PI 1 Model A+
  - Raspberry Pi 3 Model A+

- 購入＆利用は現実的でない。

#### B

は長方形横

### バージョン

現時点で、1-4、ZEROがある。

#### Raspberry Pi 1A+

第1世代のRaspberry Pi。

- CPU
  - シングルコア
  - 低クロック周波数

- メモリ\
  256MB

- IO
  - 標準では、無線LAN、有線LANもない。
  - USBポートも、1つしかない。

#### Raspberry Pi 1B+

- Model B
- メモリが[1A+](#raspberry-pi-1a)の倍の512MBになり、有線LANが付いた。

#### Raspberry Pi 2B

第2世代のRaspberry Pi。

- 性能が大幅アップ
  - CPU：シングルコアからクアッドコア
  - メモリ：500MBから1GB
  - GPU：250MHzから400MHz

- その後すぐにWi-Fi（無線LAN）を積んだ[3B](#raspberry-pi-3b)が発売され、\
  低性能を活かすプロジェクト以外では選ぶ理由は無い。

#### Raspberry Pi 3B

第3世代のRaspberry Pi。

- Wi-Fi（無線LAN）を積んだ3Bが発売
- 2020でも現役バリバリとのこと。

#### Raspberry Pi 3B+

チップセットの性能が向上しただけが主な変更点

#### Raspberry Pi 4B

第4世代のRaspberry Pi。

- CPUの高速化
- メモリー容量を2 / 4 / 8GBから選択可能。
- microHDMIポートを2つ搭載
- USB 3.0ポートの追加
- Bluetooth 5.0対応

#### Raspberry Pi Zero

（元 Wiki では見出しのみで本文が無い。）

### 端子図

#### 26ピン

[Raspberry Pi 1B+](#raspberry-pi-1b)（2014年）以前のボードは、26ピンで構成。

#### 40ピン

- 現在のすべてのRaspberry Piボードに搭載
- [Raspberry Pi Zero および Zero W](#raspberry-pi-zero)では、\
  40ピンだが、ピンヘッダーは未搭載と言う事らしい。

#### 参考（端子図）

- GPIO - Raspberry Pi Documentation\
  https://www.raspberrypi.org/documentation/usage/gpio/README.md
- RPi Low-level peripherals - eLinux.org\
  https://elinux.org/RPi_Low-level_peripherals

## 参考

- Raspberry Pi - Wikipedia\
  https://ja.wikipedia.org/wiki/Raspberry_Pi

- Raspberry Piの各モデルの違いと買い方\
  Pi1 Model A/A+/B/B+、Pi2 Model A/B | ものづくりエクスペリメント\
  http://denshikousaku.net/raspberry-pi-models

- ラズパイのモデルを比較 | ラズパイ好きの日記\
  https://raspberrypi.mongonta.com/howto-choose-raspberrypi/

- Raspberry Piは本当に壊れやすいのか\
  https://zenn.dev/su_/articles/97b9e25d0ae41c

### raspida.com

- Raspberry Pi はどれを買ったらいいの？\
  歴代Modelを簡単に比較してまとめてみました！\
  https://raspida.com/post-2116

- アップデートしたRaspberry Pi 3 model B+ のスペックと機能\
  https://raspida.com/orign-3bplus

- ラズパイ4メモリー8GBモデルの技術的に細かい話\
  https://raspida.com/rpi4b-8gb-technical-story

### itmedia.co.jp

ITmedia NEWS

- 名刺サイズの超小型PC「ラズパイ」で遊ぶ\
  https://www.itmedia.co.jp/news/series/12123/

  - これが“らずキャン△”だ！\
    キャンプ場で役立つ「気温・湿度・気圧センサー」の作り方 (1/3)\
    https://www.itmedia.co.jp/news/articles/1812/15/news019.html

  - ラズパイで作る「気温・湿度・気圧センサー」
    - データを自動記録するためには？ (1/2)\
      https://www.itmedia.co.jp/news/articles/1812/28/news015.html
    - 有機ELディスプレイを取り付け (1/2)\
      https://www.itmedia.co.jp/news/articles/1902/22/news025.html

  - ...

  - ラズパイでスマートスピーカーを作る\
    「アレクサ！あしたの天気は？」
    - 〜ソフトウェア準備編〜\
      https://www.itmedia.co.jp/news/articles/2003/13/news023.html
    - 〜ハードウェア設定編〜\
      https://www.itmedia.co.jp/news/articles/2003/20/news001.html

  - ...

  - ラズパイで気温と湿度を測定、LINEで通知を受け取る
    - 〜前編〜\
      https://www.itmedia.co.jp/news/articles/2009/15/news037.html
    - 〜後編〜\
      https://www.itmedia.co.jp/news/articles/2009/16/news021.html
    - 〜番外編〜\
      https://www.itmedia.co.jp/news/articles/2009/21/news003.html

  - ...

### マイクロソフト系技術情報 Wiki

- [Windows 10 IoT Core on Raspberry Pi](MS_Windows10IoTCore)
- [.NET Core On Rasbian on Raspberry Pi](MS_DotNetCoreOnRaspbian)
- [Mono On Rasbian on Raspberry Pi](MS_MonoOnRaspbian)

> **移行メモ**
>
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （マイクロソフト系技術情報 Wiki 配下）は、GitHub Wiki では
>   見出しからアンカが生成されるため、箇条書きにまとめた。
> - 同名の見出し（「参考」）が複数あり GitHub Wiki でアンカが衝突するため、
>   括弧で文脈を補って一意にした。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [Windows 10 IoT Core](MS_Windows10IoTCore) /
>   [.NET Core On Rasbian](MS_DotNetCoreOnRaspbian) /
>   [Mono On Rasbian](MS_MonoOnRaspbian) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替えた。

---

Tags: 移行, Raspberry Pi, シングルボードコンピュータ, ARM, GPIO, 電子工作, IoT
