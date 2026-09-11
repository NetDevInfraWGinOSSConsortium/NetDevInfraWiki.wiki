# SaaS設計のポイント

- 戻る（[サービス](DNET_Service)）
  - SaaS設計のポイント
  - [DXのポイント](DNET_DXPoints)

## 概要

SaaS設計のポイントを纏めている。

## セキュリティ

### 認証基盤

- [認証基盤](DNET_AuthenticationInfrastructure)

先ずはサインアップさせないと何もできない。

### ゼロトラスト

- [ゼロトラスト](DNET_ZeroTrust)

ゼロトラストなる概念の追加。

## インフラ

### VM

#### [クラウド](DNET_Cloud)

#### VPS

実はVPSも良いのではないかと思っている。

- Windows Serverが使えるVPSサービスを比較 | VPS-FAN\
  http://vps-fan.com/windows_server/
  - VPSサービス仕様 WindowsServerオプション：レンタルサーバー ABLENETのVPS\
    エイブルネット・ホスティングの仮想専用サーバー 転送量無制限\
    https://www.ablenet.jp/vps/spec/op_win.html
  - さくらのVPS for Windows Server\
    http://solution.sakura.ad.jp/windows_vps/

### Web

#### [Apache vs nginx](DNET_ApacheVsNginx)

- [Apache](DNET_Apache)
- [nginx](DNET_nginx)

#### SSL

- [Let's Encrypt](DNET_LetsEncrypt)

- SSLサーバ証明書の料金比較と選び方総まとめ | ServerKurabe\
  http://serverkurabe.com/ssl-matome/

### DBMS

#### SaaS

[クラウド](DNET_Cloud)の該当節を参照。

#### OSS-DB

- [OSS-DB](DNET_OSSDB)

### Network

#### DNS

- [Dynamic DO!.jp](DNET_DynamicDOjp)（public）
- クラウド・サービスなどで提供される。
  - public
  - private

#### VPN

クラウド・サービスなどで提供される。

#### プロキシ

クラウド・サービスなどで提供される。

### 配信

#### HTTPキャッシュのコントロール

- [HTTPキャッシュのコントロール](DNET_HTTPCacheControl)

#### [CDN（Content Delivery Network）](DNET_CDN)

## UIサブシステム

### 業務系

- エントリ画面やグラフ表示画面はASP.NET Web Formsでも良かったが、
- [.NET Core](DNET_DotNetCoreInstallDeploy)に移行されないのでメンテナンス・フェーズとなった。

### デザイン重視

#### UI/UX

- [UI/UX](DNET_UIUX)

#### MVC、SPA

デザイン重視のコンテンツ部分は\
ASP.NET Core MVC（[ASP.NET Coreのインストールとデプロイ](DNET_ASPNETCoreInstallDeploy)）、[React](DNET_React)など。

### 性能・操作性重視

性能・操作性を重視する場合、ポストバックではなく、WebAPIにより処理する、\
Single-page application開発用の [(MV*) UIフレームワーク](DNET_MVStarUIFramework)がある。

### スマホ / タブレット

#### レスポンシブデザイン

[スマホネイティブ](DNET_SmartphoneNative)を覚えるのが大変なので、\
[HTML/CSS/JavaScript](DNET_HTMLCSSJavaScript)のレスポンシブデザイン\
（[Bootstrap](DNET_Bootstrap)の該当節を参照）で開発したいケースも多い。

#### [スマホネイティブ](DNET_SmartphoneNative)

- HTML/CSS/JavaScript の操作性やグラフィックを上回る。

- フロントエンド多様化の中、サービスのデリバリーのために無視できなくなってきている。

#### [ハイブリッドアプリ](DNET_HybridApp)

- マルチプラットフォームをターゲットとしたアプリケーション。

- HTML/CSS/JavaScript とスマホネイティブを組み合せて開発する。

- 皮（側？）ネイティブと呼ばれるスマホネイティブの中に、\
  [WebView](DNET_WebView)を使用して HTML/CSS/JavaScript をロードして機能する。

- 自作の皮（側？）ネイティブだけではなく
  - Cordova (PhoneGap)
  - Monaca

  > などのプロダクトも使用できる（いずれも [ハイブリッドアプリ](DNET_HybridApp)の該当節を参照）。

#### [クロスプラットフォーム開発ツール](DNET_CrossPlatformDevTools)

- ハイブリッドアプリ以外のクロスプラットフォーム開発ツールも複数登場してきている。
- ハイブリッドアプリと比べ、ネイティブ・アクセス性と性能が良い。

### [スマホ](DNET_Smartphone)

- プラットフォーム
- 機能
- 開発

> いずれも [スマホ](DNET_Smartphone)の該当節を参照。

### タブレット

#### 画面サイズ

- 4：3（16：10）が主流

  - よく使うメディアサイズとデバイスの縦横比\
    〜なぜiPadは4：3なのか | 楽しく生きたいです\
    http://fun.hypoes.com/2014/06/ipad43.html

- 本SaaSはTablet横置きになる。
  - 16（横）：10（縦）に合わせて
  - 16（横）：9（縦）の場合、横を％指定のレスポンシブで広げて対応。

#### [専用端末化](DNET_KioskMode)

### 参考

- [VS系コンテンツ](MS_VisualStudioContents)（マイクロソフト系技術情報 Wiki）\
  > 詳細 > UI系 Subsystem & Framework

## マルチテナント対応

### データ

#### 分割キー

- 店舗やユーザなどのIDでデータを水平分割する。
- フレームワークがそれ様にできてないとキツイ@ASP.NET Identity。

#### テーブル分割

SQLも変更になるし、あまりやらなそう。

#### スキーマ分割

- DBスキーマを増やしていくパターン。

- Oracleでは、CDB/PDBがサポートされた。
  - 土台となっている1個のコンテナ・データベース (CDB) に、
  - 複数（最大252個）の仮想的なプラガブル・データベース （PDB）。

#### コンテナ化

コンテナ化したいが運用できる？\
（DBなどの永続化モノはコンテナ化しないのがベターユースっぽい）

- Docker・k8sでデータベースを実運用 | ユニコーンリサーチ\
  https://unicorn.limited/jp/item/703

### カスタマイズ

#### 定義

- システム共通
  - 定義ファイル
    - *.config
    - XML
    - ,etc.

- ユーザ個別
  - [属性テーブル](#属性テーブル)に持たせる。
  - スキーマ・レスの非構造化データを使用

#### 属性テーブル

- テナント毎のカスタマイズがある場合は、
  - 属性マスタ・テーブル
  - 属性情報テーブル

  > を利用する。

- 参考
  - マルチテナント・アーキテクチャ - ＠IT\
    https://www.atmarkit.co.jp/fdotnet/bookpreview/azureoverview_0301/azureoverview_0301_01.html

#### プログラム

- 動作のカスタマイズは定義で行うようにする。
- マルチテナント時のプログラム追加をどうするか？

### 参考

- マルチテナント データ アーキテクチャ\
  https://msdn.microsoft.com/ja-jp/library/aa479086.aspx

- 知られざる「マルチテナントアーキテクチャ」
  - （1）～SaaSはみんな同じではない？ － Publickey\
    http://www.publickey1.jp/blog/09/1saas.html
  - （2）～スケーラビリティのカギは組織ID － Publickey\
    http://www.publickey1.jp/blog/09/2id.html
  - （3）～スキーマとメタデータの謎 － Publickey\
    http://www.publickey1.jp/blog/09/3_2.html

## 外部サービス

### [パッケージ管理システム](DNET_PackageManagementSystem)

### オンライン決済サービス

- [オンライン決済サービス](DNET_OnlinePaymentService)

### 通知プロバイダ

- [通知プロバイダ](DNET_NotificationProvider)

### チャット

- [チャット](DNET_Chat)

## [要素技術](DNET_ElementalTechnologies)

- 画像・音声
- データ
- 解析
- ブロックチェーン

> いずれも [要素技術](DNET_ElementalTechnologies)の該当節を参照。

## その他の技術

- [その他の技術](DNET_OtherTechnologies)

### [QRコード](DNET_QRCode)

### [ノーコード・ローコード](DNET_NoCodeLowCode)

## 活用

### OSS

[連携OSS確認項目](DNET_OSSIntegrationChecklist)を参照。

### [mBaaS](DNET_mBaaS)

### SaaS活用

- [SaaS活用](DNET_SaaSUtilization)

### SaaS Boost

#### AWS SaaS Boost

- [AWS SaaS Boost](DNET_AWSSaaSBoost)

#### 他のも出てきそうやね。

## その他

### [サーバレス・アーキテクチャ](DNET_Serverless)

### マルチサイド・プラットフォーム

- [マルチサイド・プラットフォーム](DNET_MultiSidedPlatform)
---

Tags: 移行, サービス, SaaS, 設計, 開発基盤
