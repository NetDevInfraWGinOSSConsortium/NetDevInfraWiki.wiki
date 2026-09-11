# Wio Node

- [戻る](DNET_Wio)
  - Wio Node（本ページ）
  - [Wio LTE](DNET_WioLTE)
  - [Wio Terminal](DNET_WioTerminal)
  - [Grove System](DNET_GroveSystem)

## 概要

- 中国のメーカー「Seeed Studio」が開発
- 視覚的な設定と制御が可能。

### 用途

- ESP8266という小型マイコンボードの試作システム
- 搭載マイコンを[Arduino化](#arduino化)させ、プログラミング制御できる。

### 搭載

- ESP-WROOM-02（小型Wi-Fiモジュール）
- [Grove](DNET_GroveSystem)センサーが二つ繋げられて、Wi-Fiで通信できる。
  - Grove によってビルディング・ブロック・アプローチを実現。
  - REST APIでデータをやり取りするサーバとして動作。

### 特徴

- 総務省の工事設計認証（技適）取得済み
- 低価格（1,000円程度）
- 軽量、コンパクト、シンプル

## 詳細

### Wio Link

スマホアプリ（Wio Link）を使用して、

- 視覚的な設定が可能。
- OTA(Over The Air)ファームウェアアップデートが可能。

### REST

- REST APIで値の取得・制御を行える。
- HTTPだけでなく、HTTPSに対応している。

### IFTTT

- [IFTTT](DNET_IFTTT)

[IFTTT](DNET_IFTTT)に対応。

### 認証

- [Wio Link](#wio-link)でTokenを見て、RESTの引数に指定する感じ。
- 恐らく、[Wio Link](#wio-link)で[Add your device]した時に、\
  [Wio Link](#wio-link)とWio Node間で認証している（要確認）。

## 参考

### Qiita

#### hira3

- はじめての Wio Node - 設定からNode-REDで制御まで\
  http://qiita.com/hira3/items/8d34335479380dd313d9
- 【IoT】Wio Node（Arduino）と MQTT で Pub/Sub しました\
  https://qiita.com/hira3/items/1bbe31af625d51f91835

#### Wio Nodeを試してみた。

http://qiita.com/tamaki/items/6935d55dc6a7ea642f00

- Wio Node - スイッチサイエンス\
  https://www.switch-science.com/catalog/2799/
- Grove Wio Node :マイコン関連 秋月電子通商 電子部品 ネット通販\
  http://akizukidenshi.com/catalog/g/gM-10631/
- コネクタを挿すだけで電子工作！\
  GROVEシステムのセンサ・アクチュエータのまとめ - Over&Out その後\
  http://d.hatena.ne.jp/shu223/20140415/1398297071
- たった3ステップ、5分の操作でIoTアプリを開発できる「Wio Link」 | fabcross\
  https://fabcross.jp/news/2015/12/20151207_wio_link.html
  - Wio Link - 3 Steps. 5 Minutes. Build Your IoT Applications! by Seeed — Kickstarter\
    https://www.kickstarter.com/projects/seeed/wio-link-3-steps-5-minutes-build-your-iot-applicat

### その他

- Wio NodeではじめるIoT | 関西おうちハック\
  http://mikotolv5.sakura.ne.jp/ouchi/2016/05/28/wio-node%E3%81%A7%E3%81%AF%E3%81%98%E3%82%81%E3%82%8Biot/

- 【JavaScript Robotics】WioNodeとREST APIで\
  ロボットアームを操作する。 - ポンダッドの日記\
  https://pondad.net/iot/2016/10/22/wio-node-raspberry-pi.html

- みんなで同時に操作できる！Wio Nodeを使って\
  自作のソーシャルIoTラジコンを作ろう | 電子工作部\
  https://liginc.co.jp/290031

- マインクラフトのTNTを現実世界から爆発させてみる\
  （Wio Nodeを使います） - ぐるなびをちょっと良くするエンジニアブログ\
  http://developers.gnavi.co.jp/entry/wionode-minecraft

#### Arduino化

- [Arduino](DNET_ArduinoWiringSketches)

- asanoqm/Wio-NodeをArduinoとしてプログラミングする : Recipe\
  https://fabble.cc/asanoqm/wioxnodexarduinoo

- Wio Node を Arduino として使うときのメモ - Qiita\
  https://qiita.com/binzume/items/e0c0234668992ef42f9a

- Wio NodeをArduinoとして動作させる - もやしの備忘録\
  http://dev-moyashi.hatenablog.com/entry/2016/09/08/185933

> **移行メモ**
>
> - 「戻る」の並びにある「Wio Node」は自ページのため、その旨を補った。
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （「IFTTT」「Arduino化」）は、GitHub Wiki では見出しからアンカが
>   生成されるため、見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替えた。
> - リンク先が未移行のページは、移行先のファイル名を
>   `` `DNET_○○.md` `` の形で示し TODO.md に登録した。

---

Tags: 移行, Wio Node, Seeed Studio, ESP8266, Grove, IoT, REST API, IFTTT, Arduino
