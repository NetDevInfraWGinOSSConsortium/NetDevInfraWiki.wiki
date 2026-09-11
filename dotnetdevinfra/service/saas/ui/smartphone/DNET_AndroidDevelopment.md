# Android開発

- [戻る](DNET_Android)

## 概要

SaaS開発で調べた[スマホネイティブ](DNET_SmartphoneNative)/[Android](DNET_Android)の開発についてのメモ。

## IDE

[統合開発環境 (IDE)](DNET_IDE)

- [Android Studio](DNET_AndroidStudio)
- [IntelliJ IDEA](DNET_IntelliJIDEA)
- [Eclipse](DNET_Eclipse)

## 環境設定等

### Android Studio

色々な[IDE](#ide)があるが、デファクトをチョイス。\
（[Android Studio](DNET_AndroidStudio)の該当節を参照）

### Android SDK

#### SDK Platforms

- Android n.n.ｎ (xxxx)

  - Android SDK Platforms nn\
    開発に必要となるライブラリやツール一式

  - Sources for Android nn\
    Android側のソースファイル一式、デバッグなどであると便利

  - Google APIs\
    Google PlayなどのAPIサービスを利用する場合は必要

  - Google APIs xxxx System Image\
    APIサービスをエミュレータで利用する場合のシステムイメージ

#### SDK Tools

- 必須

  - Android SDK Build-Tools nn\
    Androidアプリケーションを開発する上で必要となるビルドツール一式。

  - Android SDK Platform-Tools nn\
    Androidの開発・デバッグを行う上で必要となるツール一式

  - Android SDK Tools nn.n.n\
    AndroidのSDK管理、開発・デバッグを行う上で必要となるツール一式

- 任意

  - Google USB Driver\
    作成したアプリを実際のAndroid端末上にインストールして実行するため、\
    Android端末とPCを接続し、PCにAndroid端末を認識させる。

  - HAXM installer\
    Androidのエミュレータを高速にする。

  - Support Repository\
    Android Support Repository\
    古いプラットフォーム上で新しい API を使用できるようになる。\
    Google Support Repository\
    Google Play Servicesを利用する場合に導入

- , etc.

#### 各種 設定

[Android Studio](DNET_AndroidStudio)のインストール手順に記載

### デバッグ

[Androidのデバッグ](DNET_AndroidDebugging)の該当節を参照。

以下から選択可能。

- エミュレータ
- 実機

## 参考

- [Androidのデバッグ](DNET_AndroidDebugging)
- [Androidのデプロイ](DNET_AndroidDeployment)
- [Android (FCM)](DNET_AndroidFCM)（[プッシュ通知](DNET_PushNotification)）

> **移行メモ**
>
> - 「HAXMA installer」は Intel HAXM（Hardware Accelerated Execution Manager）の
>   インストーラを指すため「HAXM installer」に修正した。
> - 元 Wiki では見出しそのものが他ページへのリンクになっていたが、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, Android, スマホネイティブ, Android Studio, Android SDK, IDE, デバッグ
