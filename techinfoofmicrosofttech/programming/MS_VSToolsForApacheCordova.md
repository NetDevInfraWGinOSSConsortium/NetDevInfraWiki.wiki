# Visual Studio Tools for Apache Cordova

- 戻る（[Visual Studio＋Apache Cordova](MS_VSApacheCordova)）
  - Visual Studio Tools for Apache Cordova
  - [Cordova Tools Extension](MS_CordovaToolsExtension)

## 概要

- Android、iOS そして Windows アプリの開発に対応
- Cordova CLI をブラックボックス化しているが、Cordova CLI に追随できていない。
- ≒ メンテナンス・フェーズ（[Cordova Tools Extension](MS_CordovaToolsExtension) に\
  移行すべき）。

> **補足（その後：完全に廃止された）**: 「メンテナンス・フェーズ」という\
> 見立ては正しく、**製品自体が提供終了**となった。
>
> ```
> 【廃止までの経緯】★
>    2015  Visual Studio 2015 に標準バンドル
>    2017  VS 2017 でも提供（ワークロードとして選択）
>    2019  【VS 2019 では提供されない】★
>          → Microsoft は
>            「VS Code + Cordova Tools を使え」と案内
>    2020  taco.visualstudio.com（公式サイト）が閉鎖
>
> 【廃止の理由（本ページの指摘どおり）】
>    ・「Cordova CLI をブラックボックス化しているが、
>      Cordova CLI に追随できていない」★
>      → これがまさに致命傷になった
>      → ラッパーは【本体の進化に追随し続ける義務】を負う
>      → 追随できなくなった時点で
>        「使いにくい古い CLI」になってしまう
>
> 【一般化できる教訓】★
>    ・ツールが下位レイヤを隠す場合、
>      【隠したものを保守し続ける覚悟】が要る
>    ・隠さない設計（薄いラッパー、素の CLI も見える）なら
>      本体が進化しても壊れにくい
>      → [開発支援ツール](MS_DevelopmentSupportTools) の
>        「ツールはエンジニアリングを補完する」議論と同じ
> ```

## インストール

### 概要

- Visual Studio 2015 から Visual Studio 本体のインストーラーに標準バンドル

- デフォルトでは組み込まれないため、インストール時に、\
  [HTML/JavaScript (Apache Cordova) xxxx] チェックボックスを ON にする。

- Node.js や Java JDK、Android SDK、エミュレータなど同時にインストールされる。

### 問題

幾つかのプロダクトはインストールされるが、以下の問題がある。

- 必要なディスク容量が多い。

- Visual Studio Emulator for Android\
  （Androidのデバッグ（`DNET_AndroidDebugging.md`）の該当節を参照）の制限がある。

- バージョンが古い

```
C:\Users\xxxx>node -v
v0.12.2
C:\Users\xxxx>npm -v
2.7.4
```

- エラーが起きる

```
C:\Users\xxxx>cordova -v
C:\Users\xxxx\AppData\Roaming\npm\node_modules\cordova\node_modules\cordova-lib\node_modules\init-package-json\node_modules\read-package-json\node_modules\json-parse-better-errors\index.js:9
SyntaxError: Use of const in strict mode.
```

- ユーザー環境変数の設定などは別途行う必要がある。

> **補足（このエラーの意味）**: 記録されているエラーは、\
> **「同梱ツールの古さ」がどう表面化するか**の典型例である。
>
> ```
> 【SyntaxError: Use of const in strict mode.】★
>    ・Node.js 【v0.12】は
>      strict モード外での const / let をサポートしない
>      （ES6 対応が不完全な世代）
>    ・一方、後から npm install した
>      新しいパッケージ（json-parse-better-errors 等）は
>      【ES6 構文で書かれている】
>    → 【古いランタイム × 新しい依存パッケージ】
>      という組み合わせで構文エラーになる
>
> 【なぜ起きたか】
>    ・VS が同梱した Node.js は
>      インストール時点で固定される
>    ・npm のパッケージは【常に最新が降ってくる】
>    → 時間が経つほど乖離が広がる ★
>
> 【回避策（当時）】
>    ・別途、新しい Node.js を入れて
>      【PATH の優先順位を変える】
>    ・VS の設定で
>      「グローバルの Node.js / Cordova CLI を使う」に切り替える
>
> 【現在の一般解】★
>    ・【nvm-windows / fnm】で Node のバージョンを切り替える
>    ・プロジェクトに【.nvmrc】を置いて版を固定する
>    ・package.json の engines で要求版を明示する
>    ・【コンテナ】でビルド環境ごと固定する ★★
>      → 「同梱ツールが古い」問題が原理的に起きない
> ```

## 開発

### プロジェクト・テンプレートの選択

- メニュー ---> ファイル ---> 新規作成 ---> プロジェクト
- テンプレート ---> JavaScript ---> Apache Cordova Apps\
  から、[空のアプリ(Apache Cordova)] を選択する。

### プロジェクトのデバッグ実行

- 標準のツールバーにある、デバッグ ---> Android ---> Ripple - Nexus (Galaxy) を押下。
- Ripple エミュレーター通信用にファイアウォール設定変更ダイアログでこれを許可。
- Google Chrome 上の Ripple エミュレーターでアプリケーションが実行される。

- 補足
  - その他のエミュレータや、実機を使用してデバッグするには\
    Androidのデバッグ（`DNET_AndroidDebugging.md`）を参照。
  - なお、VS2017 からは、VS2017 で定義したエミュレーターイメージのみに対応。\
    （AVD Manager で定義したエミュレーターイメージへのデプロイは対応していない）。

> **補足（Ripple エミュレーターについて）**: 説明なく出てくるため補っておく。
>
> ```
> 【Apache Ripple】★
>    ・Chrome 上で動く【Cordova アプリのシミュレータ】
>      → 実機やエミュレータを起動せずに
>        ブラウザ内で動作確認できる
>      → デバイス サイズ、GPS、加速度センサ等を
>        擬似的に設定できる
>    ・実体は Chrome 拡張／Node のサーバ
>
>    ・【2015年に Apache Incubator を退出（retired）】★
>      → 以降、開発は行われていない
>      → 新しい Chrome では動作しない
>
> 【現在の代替】★
>    ・Chrome DevTools の【デバイス モード】
>      → レスポンシブ確認は標準機能で足りる
>    ・【cordova-simulate】（Cordova Tools 拡張が使用）
>      → プラグイン API のモックまで行える ★
>    ・実機の【リモート デバッグ】
>      → Android: chrome://inspect
>      → iOS: Safari の Web インスペクタ
>      → 【最も確実】。現在はこれが基本 ★
> ```

### Cordovaプラグインの追加

- GUI でインストール可能。
- config.xml ファイルをダブルクリックすると、コンフィギュレーションデザイナーが\
  開くので、ソコで設定\
  （[プラグイン] タブ ---> [コア] タブ ---> プラグイン選択 ---> [追加] をクリック）。
- config.xml ファイルを直接編集しなければならないこともある\
  （バージョン情報を変更する場合など）。

### デプロイ

#### Android

[Visual Studio＋Apache Cordova](MS_VSApacheCordova) の該当節を参照。

#### iOS

[Visual Studio＋Apache Cordova](MS_VSApacheCordova) の該当節を参照。

付属の vs-mda-remote を Mac OS X 上にインストールしてリモートデバッグ可能。

- Visual Studio Tools for Apache Cordova と Mac 用リモート エージェント – Visual Studio 日本チーム Blog\
  https://blogs.msdn.microsoft.com/visualstudio_jpn/2015/01/12/visual-studio-tools-for-apache-cordova-mac/

> **補足（`vs-mda-remote` という発想）**: この「リモート エージェント」方式は、\
> **現在も形を変えて生きている**。
>
> ```
> 【なぜ必要か】★
>    ・iOS アプリのビルド・署名には
>      【Xcode（＝ macOS）が必須】
>    ・Windows の Visual Studio からは直接できない
>    → Mac 側にエージェントを常駐させ、
>      ソースを転送してビルドさせ、
>      結果を受け取る
>
> 【同じ発想の後継】
>    ・【Pair to Mac】（Xamarin / .NET MAUI）★
>      → 現在も使われている
>      → Windows の VS から Mac に SSH で接続し、
>        ビルドと実機デプロイを行う
>    ・【クラウド ビルド】★★
>      → GitHub Actions の macOS ランナー
>      → Codemagic / Bitrise / Xcode Cloud
>      → 【Mac を自前で持たなくてよい】
>      → 現在の主流
>
> 【変わっていないこと】
>    ・Apple のツールチェーンが
>      【macOS でしか動かない】という制約 ★
>    → クロスプラットフォーム開発における
>      恒久的な制約であり、
>      本ページ執筆時から一貫している
> ```

## 参考

### microsoft.com

- Visual Studio と Cordova で広がる可能性 - Visual Studio\
  https://www.microsoft.com/ja-jp/dev/campaign/vs-cordova.aspx

#### Project_Readme.html

- 手順

  - 1: 最初にビルドする

  - 2: 初級ガイドを実行する\
    http://go.microsoft.com/fwlink/?LinkId=760737

  - 3: Android ビルドと iOS ビルドを構成する
    - Android ビルドのガイド\
      http://go.microsoft.com/fwlink/?LinkId=760746
    - iOS リモート ビルド セットアップ ガイド\
      http://go.microsoft.com/fwlink/?LinkId=760745

  - 4: アプリを Azure に接続する\
    http://go.microsoft.com/fwlink/?LinkID=533127

- クイック スタート
  - 初級ガイドの基本に戻る\
    http://go.microsoft.com/fwlink/?LinkId=760737
  - Ionic でネイティブ UI を構築する\
    http://go.microsoft.com/fwlink/?LinkId=760739
  - アプリで Typescript を使用する\
    http://go.microsoft.com/fwlink/?LinkId=760741
  - Web アプリをモバイルに移動する\
    http://go.microsoft.com/fwlink/?LinkId=760740

- Mobile Services を追加する
  - クラウド バックエンドを追加する\
    https://azure.microsoft.com/ja-jp/documentation/articles/app-service-mobile-cordova-get-started/
  - ユーザーへのプッシュ通知\
    https://azure.microsoft.com/ja-jp/documentation/articles/app-service-mobile-cordova-get-started-push/
  - ログイン認証を追加する\
    https://azure.microsoft.com/ja-jp/documentation/articles/app-service-mobile-cordova-get-started-users/

- プラットフォーム ガイド
  - iOS\
    http://go.microsoft.com/fwlink/?LinkId=760745
  - Android\
    http://go.microsoft.com/fwlink/?LinkId=760746
  - Windows\
    http://go.microsoft.com/fwlink/?LinkId=760747

- ドキュメント
  - Apache Cordova のツール\
    http://go.microsoft.com/fwlink/?LinkId=760742
  - Apache Cordova プロジェクト\
    http://go.microsoft.com/fwlink/?LinkId=760748
  - 最新のリリース ノート\
    http://go.microsoft.com/fwlink/?LinkId=760744
  - StackOverflow の VS Cordova\
    http://go.microsoft.com/fwlink/?LinkId=760743

#### msdn.microsoft.com

- Visual Studio Tools for Apache Cordova の使用を開始する\
  https://msdn.microsoft.com/ja-jp/library/dn771545.aspx

- Visual Studio Tools for Apache Cordova のインストール\
  https://msdn.microsoft.com/ja-jp/library/dn757054.aspx
  - Visual Studio Tools for Apache Cordova を構成する\
    https://msdn.microsoft.com/ja-jp/library/dn771551.aspx

- Visual Studio Tools for Apache Cordova を使用した初めてのアプリの作成\
  https://msdn.microsoft.com/ja-jp/library/dn757057.aspx

- Visual Studio Tools for Apache Cordova でビルドされたアプリの構成\
  https://msdn.microsoft.com/ja-jp/library/dn757053.aspx

- Visual Studio Tools for Apache Cordova でビルドされたアプリのプラグインの管理\
  https://msdn.microsoft.com/ja-jp/library/dn757051.aspx

- Visual Studio Tools for Apache Cordova でビルドされたアプリの配置および実行\
  https://msdn.microsoft.com/ja-jp/library/dn757049.aspx
  - Android での Apache Cordova アプリの実行\
    https://msdn.microsoft.com/ja-jp/library/dn757059.aspx
  - iOS での Apache Cordova アプリの実行\
    https://msdn.microsoft.com/ja-jp/library/dn757056.aspx
  - Windows での Apache Cordova アプリの実行\
    https://msdn.microsoft.com/ja-jp/library/dn771547.aspx
  - Windows Phone での Apache Cordova アプリの実行\
    https://msdn.microsoft.com/ja-jp/library/dn757055.aspx
  - Apache Ripple シミュレーターでの Apache Cordova アプリの実行\
    https://msdn.microsoft.com/ja-jp/library/dn757052.aspx

- Visual Studio Tools for Apache Cordova でビルドされたアプリのデバッグ\
  https://msdn.microsoft.com/ja-jp/library/dn757061.aspx

- Visual Studio Tools for Apache Cordova でビルドしたアプリへの接続済みサービスの追加\
  https://msdn.microsoft.com/ja-jp/library/dn771546.aspx

- Visual Studio Tools for Apache Cordova でビルドされたアプリのパッケージ化\
  https://msdn.microsoft.com/ja-jp/library/dn757048.aspx

- Visual Studio Tools for Apache Cordova でビルドされたアプリの公開\
  https://msdn.microsoft.com/ja-jp/library/dn771554.aspx

- ネイティブ Cordova プロジェクトへのアクセス\
  https://msdn.microsoft.com/ja-jp/library/dn771553.aspx

- Visual Studio Tools for Apache Cordova のサンプル、チュートリアル、およびビデオ\
  https://msdn.microsoft.com/ja-jp/library/dn848421.aspx
  - Apache Cordova 5 を使用する (github)
  - Cordova 5 のセキュリティの概要 (github)
  - Cordova プロジェクトで Gulp を使用する (github)
  - チーム/継続的な統合環境で Cordova アプリを構築する
  - Cordova アプリケーションのパッケージ化と発行 (github)
  - クラウドで iOS をビルドし、シミュレートする
  - Parallels を使用して iOS 用 Cordova アプリケーションをビルドする
  - Parallels を使用する OS X 上での Android エミュレーターの実行
  - O365 探索サービスと Files API を使用した Cordova サンプル アプリ
  - O365 Outlook サービスおよび Ionic を使用して Cordova アプリケーションを作成する
  - Cordova プロジェクトを PhoneGap プロジェクトに変換する
  - ヒント、テクニック、および問題の回避策 (github)
  - 既知の問題 (github)
  - ビデオ チュートリアル: サード パーティのツールとの相互運用
  - ビデオ チュートリアル: Visual Studio Diagnostic Tools for Cordova

#### support.microsoft.com

- File disappears from project after you save it in Visual Studio 2015 in Windows 10 version 1709\
  https://support.microsoft.com/en-us/help/4089821/files-disappear-from-project-after-saving-in-visual-studio-2015

### ＠IT

- Insider.NET > 業務アプリInsider > 連載\
  Visual Studio＋Apache Cordovaで始めるiOS／Androidアプリ開発 - ＠IT\
  http://www.atmarkit.co.jp/ait/subtop/features/dotnet/app/vscordova_index.html
  - 第1回 Apache Cordovaでできること（2016/03/15）\
    http://www.atmarkit.co.jp/ait/articles/1603/15/news042.html
  - 第2回 Apache Cordovaでリソースやライブラリを活用しよう（2016/03/29）\
    http://www.atmarkit.co.jp/ait/articles/1603/29/news032.html
  - 第3回：Apache Cordovaでプラグインを使ってみよう（2016/05/20）\
    http://www.atmarkit.co.jp/ait/articles/1603/29/news032.html

> **移行メモ（リンクの重複）**: ＠IT の連載の第 2 回と第 3 回が\
> **同一の URL**（`1603/29/news032.html`）になっている。\
> 第 3 回（2016/05/20 公開）の URL としては誤りと思われるが、\
> 正しい URL を特定できないため移行元のまま残した。

### その他

- Visual Studio 2015で進化するCordovaアプリ開発環境：CodeZine（コードジン）
  - https://codezine.jp/article/detail/8912
  - https://codezine.jp/article/detail/8912?p=2
  - https://codezine.jp/article/detail/8912?p=3

- 「Visual Studio+Cordova」は、なぜクロスプラットフォーム\
  でのアプリ開発に適しているのか？｜CodeIQ MAGAZINE\
  https://codeiq.jp/magazine/2015/06/24809/

- Visual Studio 2013 を使った楽ちんCordovaプログラミング | HTML5Experts.jp\
  https://html5experts.jp/osamum_ms/7941/

- Visual Studio 2015 を使用した Cordova アプリの開発\
  https://www.slideshare.net/osamum/visual-studio-2015-cordova

> **移行メモ（リンク切れ）**: 本ページの参考リンクは\
> **大半が到達しない**と考えられる。
>
> - `msdn.microsoft.com` … Microsoft Learn へ統合（VS TACO の記事は\
>   製品廃止に伴い削除されたものが多い）
> - `blogs.msdn.microsoft.com` … 2019〜2020 年にアーカイブへ移行
> - `microsoft.com/ja-jp/dev/campaign/vs-cordova.aspx` … **キャンペーン ページは撤去**
> - `go.microsoft.com/fwlink/?LinkId=...` … リダイレクト先が失われている
> - `azure.microsoft.com/documentation/articles/...` … 現在の Learn の URL 体系と異なる
> - `codeiq.jp` … **CodeIQ は 2018 年にサービス終了**
>
> 記録として残す。

---

Tags: 移行, .NET開発, モバイル系開発
