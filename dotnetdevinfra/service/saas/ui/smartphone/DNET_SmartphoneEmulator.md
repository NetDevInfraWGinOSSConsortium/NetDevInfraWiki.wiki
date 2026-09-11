# スマホのエミュレータ

- 戻る
  - [スマホネイティブ](DNET_SmartphoneNative)
    - 端末
      - [Android](DNET_Android)
      - [iOS](DNET_iOS)
    - 開発
      - スマホのエミュレータ（本ページ）
      - [スマホの実機開発](DNET_SmartphoneRealDevice)

## 概要

エミュレーターは結構大変。

- 動かない。

- 重い
  - サイズ
  - 消費リソース

- 選択肢が多い
  - iOS
    - エミュレータが（公式には）無い
  - Androidは、
    - Google純正
    - Microsoft提供（Hyper-V）

[実機開発](DNET_SmartphoneRealDevice)も検討する。

## 詳細

### Android

- Android（[Androidのデバッグ](DNET_AndroidDebugging)の該当節を参照）

### iOS

- iOS（[iOSのデバッグ](DNET_iOSDebugging)の該当節を参照）

### その他

#### オススメではないが、

- windowsで動くandroid及びiosエミュレーターと使い方まとめ+α\
  https://matome.naver.jp/odai/2146891975159729901

#### Reflector

- [Android](DNET_Android)/[iOS](DNET_iOS)の実機の画面を Windows に表示できる。
- Wi-Fi を経由して Windowsと、Android/iOS実機が繋がる。

- 参考
  - Reflector\
    http://www.airsquirrels.com/reflector/
  - Reflectorとairplayで超簡単！iPhone画面をwindowsパソコンに表示する方法 | モノガク\
    https://www.af5.jp/webtips/reflector-airplay.php

## 参考

未記載（元 Wiki も見出しのみ）。

> **補足**：本文中の Microsoft 提供の Android エミュレータ
> （Visual Studio Emulator for Android）は提供が終了しており、
> 現在は Android Studio 同梱の Android Emulator が標準である。

> **移行メモ**
>
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （「Android」「iOS」）は、GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 「戻る」の並びにある「スマホのエミュレータ」は自ページのため、その旨を補った。
> - 本文の無い見出し（末尾の「参考」）は、その旨を明示した。

---

Tags: 移行, スマホ, エミュレータ, Android, iOS, Reflector, 実機開発
