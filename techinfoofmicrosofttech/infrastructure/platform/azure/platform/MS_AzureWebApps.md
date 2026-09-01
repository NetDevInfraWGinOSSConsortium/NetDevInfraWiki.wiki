# Azure Web Apps

- 戻る（[Azure App Service](MS_AzureAppService)）
  - Azure Web Apps
  - [Azure WebJobs](MS_AzureWebJobs)
  - [Azure API Apps](MS_AzureAPIApps)
  - [Azure Web App for Containers](MS_AzureWebAppForContainers)

## 概要

Web アプリケーション、REST API、およびモバイル バックエンドをホストするためのサービス

## 詳細

### 前提

#### 言語

.NET、.NET Core、Java、Ruby、Node.js、PHP、Python

#### プラットフォーム

Windows または Linux

> **補足（Windows か Linux かで挙動が変わる）**: 同じ App Service でも、\
> OS の選択によって使える機能が異なる。**後から変更できない**ため、\
> 作成時の判断が要る。
>
> | | **Windows** | **Linux** |
> |---|---|---|
> | .NET Framework（4.x） | **動く** | **動かない**（.NET Core / .NET のみ） |
> | **カスタム コンテナ** | 限定的 | **可**（Web App for Containers） |
> | **WebJobs** | **可** | **不可**（Functions や Container Apps で代替） |
> | サイト拡張機能 | 可 | 不可 |
> | 価格 | やや高い | **やや安い** |
>
> **既存の ASP.NET（.NET Framework）アプリを移す**なら Windows、\
> **新規に .NET / Node / Python で作る**なら Linux、\
> というのが素直な判断になる。
>
> なお、`Ruby` は現在サポート対象から外れている。

### 機能

#### セキュリティ

#### 負荷分散

- 自動スケール
- 自動管理

#### DevOps 機能

- 継続的なデプロイ
- パッケージ管理
- ステージング環境
- カスタム ドメイン
- SSL 証明書

> **補足（「ステージング環境」＝デプロイ スロットが最重要機能）**: 一覧の中で、\
> 実務上いちばん効くのが**デプロイ スロット**である。
>
> ```
> 【スロットなし】 本番に上書きデプロイ → 起動待ち（初回が遅い） → 失敗したら戻せない
>
> 【スロットあり】 staging スロットにデプロイ
>                    ↓ ウォームアップ（起動・JIT・キャッシュ）
>                  スワップ（production ⇔ staging を入れ替え）
>                    ↓ 問題があれば
>                  スワップし直す（即座にロールバック）
> ```
>
> スワップは**設定の入れ替え**であり、\
> **再デプロイではないため一瞬で完了する**。\
> これにより、
>
> | 効果 | 内容 |
> |---|---|
> | **ダウンタイムがほぼ無い** | 既に起動済みのインスタンスに切り替わる |
> | **初回リクエストが遅い問題を回避** | スワップ前にウォームアップされる（[初回が遅い！](MS_SlowFirstRequest)） |
> | **即座にロールバックできる** | スワップし直すだけ |
> | Blue-Green / カナリア | トラフィックの一部だけ新スロットに流せる |
>
> 注意点として、**接続文字列やアプリ設定を\
> 「スロット設定」にするかどうか**の指定がある。\
> スロット設定にしないと**スワップ時に一緒に入れ替わってしまう**ため、\
> 本番用の接続文字列が staging に行ってしまう。
>
> なお、デプロイ スロットは **Standard 以上のプラン**で使える。

### 閉域構成

[AppService閉域構成テクニカルリファレンス](MS_AppServiceClosedNetwork)を参照。

## 参考

- Azure Web App で WordPress を手っ取り早く用意する | SIOS Tech. Lab\
  https://tech-lab.sios.jp/archives/11190

### microsoft.com

#### Microsoft Azure

- Web App Service\
  https://azure.microsoft.com/ja-jp/services/app-service/web/

#### Microsoft Docs

- Azure Web Apps のドキュメント - チュートリアル、API リファレンス\
  https://docs.microsoft.com/ja-jp/azure/app-service/
- Web Apps の概要\
  https://docs.microsoft.com/ja-jp/azure/app-service/app-service-web-overview

---

Tags: 移行, クラウド, Azure, .NET開発, OWIN, ASP.NET, ASP.NET MVC
