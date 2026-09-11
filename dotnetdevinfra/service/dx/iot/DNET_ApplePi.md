# Apple Pi

- [戻る](DNET_Electronics)

## 概要

- [Raspberry Pi](DNET_RaspberryPi)の拡張ボード
- ハンダ付けや、配線をせずに、\
  [IoT](DNET_IoT)実験用コンピュータの製作が可能。

## 詳細

### 機能と用途

| # | インターフェイス・機能 | 用途 |
| --- | --- | --- |
| 1 | D-Aコンバータ(32ビット，384kHz) | ハイレゾ再生（Winではドライバが未サポート） |
| 2 | 温度/湿度/気圧センサ | 環境測定、IoT実験 |
| 3 | 液晶ディスプレイ(8文字×2行) | 状況インフォメーション |
| 4 | 赤外線リモコン(送受信) | 家電製品などをコントロール |
| 5 | LED出力 (青 * 1, 白 * 2 ) | インジケーター機能の作成 |
| 6 | スイッチ入力 * 6 | 外部スイッチとの連動可能 |

### 配線

| # | パーツ | ポート | アドレス | 機能とのマップ |
| --- | --- | --- | --- | --- |
| 1 | LED1（青） | GPIO 5 | - | LED出力 |
| 2 | LED2（白） | GPIO 6 | - | 〃 |
| 3 | LCD | I2C | 0x3e | 液晶ディスプレイ |
| 4 | BME280 | I2C | 0x76 | 温度/湿度/気圧センサ |
| 5 | 赤外線LED | GPIO 13 | - | 赤外線リモコン(送信) |
| 6 | 赤外線受信モジュール | GPIO 4 | - | 赤外線リモコン(受信) |
| 7 | タクトスイッチ1-6 | GPIO 22 - 27 | - | スイッチ入力 |

- 5分で動作確認。\
  本日発売のRaspberry Pi用 IoT拡張ボードApple Pi ( Linux )\
  ボクにもわかる電子工作 - Yahoo!ブログ\
  https://blogs.yahoo.co.jp/bokunimowakaru/55431206.html

### ハンダ付け

ただ、チップ部品等細かい部品のハンダ付けも必要となる。\
「ハンダ付けに不慣れな方には組立済のご購入をおすすめ致します。」とある。

- トラ技の「Apple Pi」組み立ててみた – ちょこビット\
  http://chocobit.jp/wp/minitec/applepi

以下を見ると、ハンズオンに参加したり、\
組立済みのものを購入するなどの選択肢がありそう。

- 実習・Raspberry Pi 用IoT実験基板"Apple Pi"の組み立て／CQ出版株式会社\
  http://seminar.cqpub.co.jp/ccm/ES16-0092
- 【共立エレショップ】>> IoT実験コンピュータ製作用プリント基板 Apple Pi組立済み基板\
  【基板完成品】: 【開発・計測・ツール】 << 電子部品,半導体,キットの通販\
  http://eleshop.jp/shop/g/gG78312/

## 参考

- Node-REDで利用（[Node-RED](DNET_NodeRED)の該当節を参照）

- .NET Coreで利用
  - On Windows（[Windows 10 IoT Core](MS_Windows10IoTCore)の該当節を参照）
  - On Rasbian（[.NET Core On Rasbian](MS_DotNetCoreOnRaspbian)の該当節を参照）

> **移行メモ**
>
> - 配線表の赤外線LEDのポートが「GPIO1 3」と分かれていたため
>   「GPIO 13」に修正した。
> - 元 Wiki の縦方向セル結合（`|~|`）は GitHub の表では表現できないため
>   「〃」に置き換えた。
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （参考の「Node-REDで利用」「On Windows」「On Rasbian」）は、
>   GitHub Wiki では見出しからアンカが生成されるため、箇条書きにまとめた。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [Windows 10 IoT Core](MS_Windows10IoTCore) /
>   [.NET Core On Rasbian](MS_DotNetCoreOnRaspbian) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, Apple Pi, Raspberry Pi, 拡張ボード, I2C, BME280, LCD, GPIO, 電子工作, IoT
