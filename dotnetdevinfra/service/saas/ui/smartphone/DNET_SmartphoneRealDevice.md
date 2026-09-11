# スマホの実機開発

- 戻る
  - [スマホネイティブ](DNET_SmartphoneNative)
    - 端末
      - [Android](DNET_Android)
      - [iOS](DNET_iOS)
    - 開発
      - [スマホのエミュレータ](DNET_SmartphoneEmulator)
      - スマホの実機開発（本ページ）

## 概要

- [エミュレータ](DNET_SmartphoneEmulator)との比較

- エミュレータと違い、

  - 動かし易い。
  - 重くない。
  - 選択肢が少ない。

  > と悩みドコロは少なそう。

## 詳細

### Android

- Android（[Androidのデバッグ](DNET_AndroidDebugging)の該当節を参照）

### iOS

- iOS（[iOSのデバッグ](DNET_iOSDebugging)の該当節を参照）

### ポイント

以下の様なポイントがある模様。

#### 実機確認

- 早期に実機での動作確認ができる。
- ただし、ラインナップに難がある。

- サービス

  - 実機検証用スマホ・モバイルデバイスレンタル\
    現地まで行くか、実機を配送してもらう必要がある。

  - クラウド実機テストサービス\
    クラウド実機はセンサ利用など難しい面がある

  > などがあるらしい。

#### ネットワーク構成

- Wi-Fiルータを用意して、ローカルPCとスマホを接続し、\
  Wi-FiルータのDHCPで、ローカルPC割り当てられたIPを\
  スマホのHTTPのアドレスに指定してアクセスする。

- Wi-Fiルータが無ければ、WindowsのモバイルホットスポットでもOKだが、\
  モバイルホットスポットを提供しているPCとの通信はできない。

## 参考

- 実機検証用スマホ・モバイルデバイスレンタル\
  https://www.ktai-labo.com/?gclid=CjwKCAjw27jnBRBuEiwAdjQXDD_pUuIsvs5ixZdquz0WwOpl9LC9gAAJ73PQ7K1im77TXccYcxbVxBoCqOgQAvD_BwE

- まだ実機検証してるの？クラウド上でテストできる\
  「モバオぺ」がすごい | 東京上野のWeb制作会社LIG\
  https://liginc.co.jp/406644

> **移行メモ**
>
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （「Android」「iOS」）は、GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 「戻る」の並びにある「スマホの実機開発」は自ページのため、その旨を補った。

---

Tags: 移行, スマホ, 実機開発, Android, iOS, 実機検証, クラウド実機テスト, Wi-Fi
