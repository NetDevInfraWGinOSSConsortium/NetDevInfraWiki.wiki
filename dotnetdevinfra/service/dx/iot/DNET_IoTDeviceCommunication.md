# IoTデバイスの通信

- [戻る](DNET_IoT)

## 概要

色々ある。

- プロバイダはググれば出てくる。
- 比較表もググれば出てくると思う。
- IoTゲートウェイ（[IoT](DNET_IoT)の該当節を参照）経由でインターネットに接続される。

## 詳細

### プロトコル

- プロトコル（[IoT](DNET_IoT)の該当節を参照）

### エリア・ネットワーク

近距離の無線規格

#### Wi-Fi

未記載（元 Wiki も見出しのみ）。

#### Bluetooth

- Bluetooth（[高度午前 - コンピューター・システム - コンピュータ](DNET_AdvancedAMComputer)の該当節）

#### Zigbee

- Zigbee（[高度午前 - コンピューター・システム - コンピュータ](DNET_AdvancedAMComputer)の該当節）

#### その他

- Z-Wave
- Wi-SUN

### 広域ネットワーク

#### 3G, 4G, LTE

長距離に対応している無線規格

#### LPWA通信規格

- 概要

  - LPWA (Low Power, Wide Area)\
    LPWAN (Low-Power Wide-Area Network)

  - Bluetoothなどの近距離無線（～数十m程度）\
    では満たせないカバレッジの無線アクセスの分類。\
    低消費電力、低ビットレート、広域カバレッジが特徴。

- 種類
  - SIGFOX
  - LoRaWAN
  - NB-IoT
  - LTE Cat-M1
  - Wi-Fi HaLow

## 参考

- 4. IoT の要素技術\
  http://www.digitalfukuoka.jp/uploads/topic_detail/file/298/4.IoT_____.pdf

- LPWA (無線) - Wikipedia\
  https://ja.wikipedia.org/wiki/LPWA_(%E7%84%A1%E7%B7%9A)

> **移行メモ**
>
> - 元 Wiki では見出しそのものが他ページ・他ページのアンカへのリンクに
>   なっていた箇所（「プロトコル」「Bluetooth」「Zigbee」）は、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 本文の無い見出し（「Wi-Fi」）は、その旨を明示した。
> - リンク先が未移行のページは、移行先のファイル名を
>   `` `DNET_○○.md` `` の形で示し TODO.md に登録した。

---

Tags: 移行, IoT, 無線規格, Bluetooth, Zigbee, LPWA, SIGFOX, LoRaWAN, NB-IoT, LTE Cat-M1
