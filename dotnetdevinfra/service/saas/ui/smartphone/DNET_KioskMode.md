# 専用端末化

- [戻る](DNET_SmartphoneNative)
  - [Android](DNET_Android)
  - [iOS](DNET_iOS)

## 概要

- Android / iOS / Windowsで実現可能。
- ただし，OSバージョン縛りがあるので(特にAndroidは)要注意。

## Android

### 画面の固定

Android 5.0から追加された「画面の固定」機能を使えばアクティブなアプリを限定できる。

- 画面の固定化 - Qiita\
  http://qiita.com/calciolife/items/db9edd5f873f81ce64aa
- Android 5.0 Lollipop の新機能である、\
  「画面の固定」を使ってみた | Lonely Mobiler\
  http://loumo.jp/wp/archive/20141122172013/
- Android 5.0（Lollipop）の機能紹介 :\
  「画面の固定」を有効にすれば使えるアプリを一つに限定できる | juggly.cn\
  http://juggly.cn/archives/131329.html

### フルスクリーン

- JavaScriptプログラミング講座【フルスクリーンについて】\
  http://hakuhin.jp/js/fullscreen.html#FULLSCREEN_01

#### 問題

- HTMLコンテンツの場合、\
  Androidのブラウザのフルスクリーンモードは解除できるので、\
  フルスクリーンモードの解除後に、URL変更などができてしまい、\
  端末を色々と弄られてしまう可能性がある。

- コレに対応するには、[WebView](DNET_WebView)で\
  スマホネイティブアプリを作成するという方法がある。

## iOS

### Single App Mode

iOS6から追加された「Single App Mode」が使える。

- iOS6の最大の追加機能！？ シングルアプリモードがすごい！\
  http://matome.naver.jp/odai/2134814499673911401

#### アクセスガイド

なお、iOSのシングルアプリモードは、\
アクセスガイドで、上下エリアの操作を無効化できるようで、\
HTMLコンテンツでもブラウザのフルスクリーンモードの解除を抑止できる。

- シングルアプリモード x Compulocks がiPad を専用端末に！\
  http://www.japan21.co.jp/2015-07-28-%E3%82%B7%E3%83%B3%E3%82%B0%E3%83%AB%E3%82%A2%E3%83%97%E3%83%AA%E3%83%A2%E3%83%BC%E3%83%89-x-compulocks-%E3%81%8C%E5%B1%95%E7%A4%BA%E4%BC%9A%E3%81%A7%E3%81%AEipad%E5%88%A9%E7%94%A8%E3%82%92/

- iOS6 アクセスガイドについて調べてみた ｜ Developers.IO\
  http://dev.classmethod.jp/smartphone/iphone/accessguide-summary/

## Windows

### KIOSKモード

- 簡単！GoogleChromeのKIOSKモードで簡易デジタルサイネージ | EASY REVIEW\
  http://blogs.fc-taka.net/blog/post-1195/

- Mozilla Re-Mix: FirefoxをKioskモードで起動することができるアドオン「R-Kiosk」\
  http://mozilla-remix.seesaa.net/article/115247701.html

> **補足**：iOS の「Single App Mode」は本来 MDM / Apple Configurator で
> 端末を監視モードにして適用する機能で、単体端末で手軽に使える
> 「アクセスガイド」（Guided Access）とは別の機能である。
> 本文はこの 2 つを続けて説明しているが、設定手順は異なる。

---

Tags: 移行, 専用端末化, キオスクモード, Android, iOS, 画面の固定, Single App Mode, アクセスガイド, WebView
