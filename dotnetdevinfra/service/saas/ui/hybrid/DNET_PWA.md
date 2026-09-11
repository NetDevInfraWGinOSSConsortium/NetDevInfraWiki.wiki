# PWA（Progressive Web Apps）

- 戻る（[ハイブリッドアプリ](DNET_HybridApp)）

## 概要

- ネイティブアプリとWebアプリの中間のようなアプリ

  - オフラインで使えて、

  - 位置情報、プッシュ通知が利用可能。\
    （[ネイティブのプッシュ通知](DNET_PushNotification)とは異なる）

- 今後、Web View に wrap したダケの\
  SPA（[(MV*) UIフレームワーク](DNET_MVStarUIFramework)）はPWA化されてゆく可能性が高い。

### 特徴

特徴は大きく分けて四つ。

#### 高速な表示

貧弱なネットワーク環境でも使用できる

- WebAPI
- [Service Worker](#service-worker)によるキャッシュ機能

#### インテグレーション

- インストール
- ホームに追加

#### 信頼性

ネットワークに依存しない作り

- [Service Worker](#service-worker)によるオフライン機能

#### エンゲージメント性

JS ライブラリが提供される。

- ログイン（パスワード・マネージャと連動）
- プッシュ通知（[ネイティブのプッシュ通知](DNET_PushNotification)とは異なる）
- 支払い（Google Payなどストアの支払い機能による）

### メリット

#### 提供者側

基本的に、ネイティブより利用率が上がる。

- 基本的にWebなので

  - コンテンツを検索エンジンで見つけることができ、
  - URLでアプリやコンテンツを共有できる。

- [ネイティブ](DNET_SmartphoneNative)・[ハイブリッド](DNET_HybridApp)的側面を持つが、

  - すべてのデバイスで使え、

    - 古いWebブラウザでも基本的な機能は使用でき、
    - 最新Webブラウザではフル機能が使用できる

  - 多くのユーザーに使ってもらえ、
  - 表示が速いので直帰率が下がり、
  - プッシュ通知が使え開封率も高い。

#### 利用者側

- ストアからのインストールと比べすぐに使えるようになる。
- ホーム画面にインストールしてアプリのように使える
- 表示が速いので閲覧時のストレスがない

### 問題

#### ストア登録

- アプリストアへの登録は別途必要
- ただし、アップデート・リリース審査は不要

#### プラットフォーム

- iOSではPWAで実装できる機能の一部が未対応
- Windowsは、Chromeでサポート
- Androidでも、ブラウザによる。\
  （主なブラウザだとSafariが未対応）

### 事例

#### SUUMO

https://suumo.jp/

#### Twitter(Light)

...。

#### 日経電子版

https://r.nikkei.com/

## 詳細

### 技術面

#### アーキテクチャ or プラットフォーム

- アーキテクチャではなくプラットフォーム。
- Cordova（[Cordova (PhoneGap)](DNET_Cordova)）の側（皮）ネイティブに似ている。

- ただし、ネイティブ・アクセスはCordovaより限られる。\
  （ブラウザ側に公開されているネイティブ・アクセスのみ利用可能）

  - CSS3 (GPUを使用)
  - WebAssembly
  - WebVR (VR デバイスのセンサーと連動)
  - Web Payments (独自決済を簡単に作れる)
  - [Web Authentication](MS_WebAuthenticationAPI) (指紋認証や顔認証)

#### アーキテクチャ面

HTML5アプリをホストする。以下の両方に対応。

- SPA（[(MV*) UIフレームワーク](DNET_MVStarUIFramework)） (Single Page Application)
- MPA (Multiple Page Application)

#### インストール

- インストールできるが、必須ではない。
- アプリストアにアクセスする必要がない。\
  （Google、Apple、Microsoftの各Storeに乗るように勧められている）

#### ネイティブ・アクセス

[ネイティブ](DNET_SmartphoneNative)・[ハイブリッド](DNET_HybridApp)より制限される。

- キャッシュ利用
- 位置情報
- プッシュ通知（[ネイティブのプッシュ通知](DNET_PushNotification)とは異なる）

### コンポーネント

#### Web Application Manifest

- [ClickOnce](MS_ClickOnce)にもあったManifest的なもの（ただし、XMLではなくJSON）。
- Webサイトのヘッダに以下があれば、PWAを利用可能。

```html
<link rel="manifest" href="/manifest.json">
```

#### Service Worker

- オフライン機能を実現するキャッシュ機能を提供するコンポーネント

  - キャッシュリストのリクエストのレスポンスをキャッシュ
  - キャッシュリストのリクエストをハンドリングしキャッシュを返す。

- プッシュ通知\
  ページがアクティブでない場合（離脱しているユーザ）にも通知が可能。

- バックグラウンド同期\
  キューのようなもので、ネットワークが接続された後に、処理される。

- Service Worker のサポート状況

  - メジャーなブラウザであれば全て使える。
  - 今年、iOS の Safari と Microsoft の Edge が PWA に対応

※ ネットワークの品質が低い環境では、Web ページの表示に\
　　Service Worker を使うだけでも十分メリットがある。

## 参考

- プログレッシブウェブアプリ | MDN\
  https://developer.mozilla.org/ja/docs/Web/Progressive_web_apps

- Google I/O：プログレッシブウェブアプリ (PWA) の機能と成果 | Growth Hack Journal\
  https://growthhackjournal.com/google-io-whats-going-on-with-progressive-web-apps/

- 「改めまして、Progressive Web Appsと申します」\
  ── Web UXの新たな基準を考える | HTML5Experts.jp\
  https://html5experts.jp/uskay/25391/

- 徹底解説！\
  なぜ今PWA（プログレッシブウェブアプリ）\
  が注目されているのか？ | モナカプレス\
  https://press.monaca.io/bryan/1912

- 【PWA導入成功事例9選】PWAとネイティブアプリは何が違う？\
  MMU | アプリ開発・アプリ制作メディア\
  https://yapp.li/magazine/3175/

### Microsoft Store

- Microsoft、年内に「Progressive Web Apps」（PWA）をアプリストアに追加へ - ITmedia NEWS\
  http://www.itmedia.co.jp/news/articles/1802/08/news067.html

- Progressive Web Appの第一波がMicrosoft Storeに到着 | ソフトアンテナブログ\
  https://www.softantenna.com/wp/windows/progressive-web-app-microsoft-store/

### microsoft.com

- PWA と Windows 10\
  https://developer.microsoft.com/ja-jp/windows/pwa

- Microsoft Docs

  - Progressive Web Apps on Windows - Microsoft Edge Development\
    https://docs.microsoft.com/ja-jp/microsoft-edge/progressive-web-apps

> 移行メモ
>
> - 「ホーム画面インストールして」は「ホーム画面にインストールして」、
>   「各Storeに乗るように推められている」は「勧められている」に正した。
>
> - 「プラットフォーム」の「Androidでも、ブラウザによる。（主なブラウザだとSafariが未対応）」は、
>   Safari が Android のブラウザではないため記述として整合しないが、
>   著者の意図（当時 Safari が未対応だったこと）を測りかねるため原文のまま残した。
>
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   リンクは、移行済みの `MS_WebAuthenticationAPI` / `MS_ClickOnce` に張り替えた。

---

Tags: 移行, PWA, Progressive Web Apps, Service Worker, ハイブリッドアプリ, SPA, オフライン
