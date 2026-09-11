# Flutter - ビルドとデプロイ

- 戻る
  - [Flutter](DNET_Flutter)
  - デプロイ
    - [Androidのデプロイ](DNET_AndroidDeployment)
    - [iOSのデプロイ](DNET_iOSDeployment)

## 概要

- [Flutter](DNET_Flutter) の ビルドとデプロイ
- 項目は[Cordova - ビルドとデプロイ](DNET_CordovaBuildDeploy)と合わせてある。

## ビルド・ツール

### Android（ビルド・ツール）

- [Android](DNET_Android)

Androidの場合、[Android Studio](DNET_AndroidStudio)に同梱されるGradleを使用してビルドする。

### iOS（ビルド・ツール）

- [iOS](DNET_iOS)

iOSの場合、[Xcode](DNET_Xcode)に同梱されるxcodebuildなどを使用してビルドする。

## デバッグ

- 昨今、Cordovaみたいな（[Cordova - ビルドとデプロイ](DNET_CordovaBuildDeploy)の該当節を参照）マニュアル手順じゃないっぽい。
- [Android Studio](DNET_AndroidStudio)や[VS Code](MS_VisualStudioCode)のIDEサポートを活用するっぽい。

### Android（デバッグ）

- [コチラ](DNET_AndroidDeployment)（の該当節）の手順を参考にして、端末側の設定を行う。\
  （Windows側の設定USBドライバのインストールは不要）

- 以下のようにデバイスを認識したら、\
  デバイスを選択肢して、デバッグ実行を行う。

![デバイスを認識](DNET_FlutterBuildDeploy_1.png)

- 参考
  - FlutterをPixel4で実機デバッグする際の手順 - Qiita\
    https://qiita.com/canisterism/items/14caae56665f53921d4c

### iOS（デバッグ）

[Xcode](DNET_Xcode)はビルドにのみ使用するので、IDEサポートを活用する。

- 参考
  - iPhone実機でFlutter開発を進めたい - Qiita\
    https://qiita.com/tocomi/items/34949d64de9677c1e697

## リリース

### Android（リリース）

#### ビルド（リリース）

- [Android Studio](DNET_AndroidStudio)でリリース・ビルドを行う。

- 以下にapk（Android application PacKage）が出力される。

  ```
  %HOMEPATH%\AndroidStudioProjects\(flutter_app)\build\app\outputs\flutter-apk\app-release.apk
  ```

#### 署名

[デバッグ](#デバッグ)と違って、apkファイルへの署名（[Androidのデプロイ](DNET_AndroidDeployment)の該当節を参照）が必要になる。

#### インストール（リリース）

デバッグしない場合は、ダウンロード リンクのサイドローディング（[Androidのデプロイ](DNET_AndroidDeployment)の該当節を参照）でOK。

#### 起動（リリース）

通常通り、アプリを起動する。

### iOS（リリース）

未記載（元 Wiki も見出しのみ）。

## トピック

### 複数インストール

#### Android（複数インストール）

- アプリIDの変更方法
- この値を変更すれば、端末に複数のアプリをインストールできる。
  - 異なるアプリのデバッグ
  - 複数バージョンのデバッグ

#### iOS（複数インストール）

未記載（元 Wiki も見出しのみ）。

### , etc.

Android / iOS ともに元 Wiki では見出しのみ。

## ビルド・エラー

### Android（ビルド・エラー）

未記載（元 Wiki も見出しのみ）。

### iOS（ビルド・エラー）

未記載（元 Wiki も見出しのみ）。

> **正誤**
>
> - 「署名」節のページ内リンク「デバッグ」のアンカ（`#pa7c976e`）は、
>   [Cordova - ビルドとデプロイ](DNET_CordovaBuildDeploy) 側のアンカであり
>   本ページには存在せず元 Wiki 上でリンク切れになっていたため、
>   本ページの「デバッグ」節へのリンクとした。

> **移行メモ**
>
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （「Android」「iOS」）は、GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - 同名の見出し（「Android」「iOS」「ビルド」「インストール」「起動」）が
>   多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [Visual Studio Code](MS_VisualStudioCode) に張り替えた。
> - 本文の無い見出しは、その旨を明示した。

---

Tags: 移行, Flutter, ビルド, デプロイ, Android, iOS, apk, Android Studio, Xcode

