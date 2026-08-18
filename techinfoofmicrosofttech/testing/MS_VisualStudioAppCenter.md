# Visual Studio App Center

- 戻る（[Visual Studio](MS_VisualStudio)、Azure DevOps（`MS_AzureDevOps.md`））
  - Visual Studio App Center
  - [CI/CD](MS_CICD)

## 概要

Visual Studio App Center (旧 Mobile Center)。

- モバイルアプリ（iOS / Android）およびデスクトップアプリの開発者向け\
  統合クラウドサービス（mBaaS（`DNET_mBaaS.md`） / Mobile DevOps）
- モバイルアプリの開発から運用（DevOps サイクル）に必要な機能\
  （Build/Test/Distribute/Analytics & Diagnostics/CodePush（`MS_CodePush.md`））を\
  ワンストップで提供。
  - 前身となるアプリ配布・クラッシュ解析サービス「HockeyApp」や、\
    Microsoft の「Xamarin Test Cloud」などを統合
  - 2016 年に「Mobile Center」としてプレビュー版が開始。\
    のちに「Visual Studio App Center」へと改称された。
  - しかし、**2025 年 3 月 31 日をもって大半の機能が廃止（サービス終了）**となっている。

> **補足（提供していた機能）**: 廃止済みだが、\
> 何を担っていたサービスかを把握しておくと移行先の判断がしやすい。
>
> | 機能 | 内容 | 現在の代替 |
> |---|---|---|
> | Build | リポジトリ連携でモバイルアプリをビルド | **Azure Pipelines** / GitHub Actions |
> | Test | 実機クラウド上での UI テスト | **BrowserStack**（Microsoft が移行先として案内） |
> | Distribute | ベータ配布・ストア配信 | **App Store Connect / Google Play Console**、Firebase App Distribution |
> | Analytics | 利用状況の分析 | **Application Insights**、Firebase Analytics |
> | Diagnostics | クラッシュ解析 | App Center Diagnostics の後継は Application Insights / Firebase Crashlytics |
> | CodePush | React Native / Cordova のコード配信 | **App Center CodePush は 2024 年に廃止**。後継は Microsoft の OSS 版 CodePush / Expo Updates |
>
> なお、**Analytics と Diagnostics の一部は\
> 2026 年 6 月まで延長されたのち終了**という経緯をたどっている。\
> 既存プロジェクトで App Center SDK が残っている場合は、\
> データ送信先が失われている可能性があるため確認が要る。

> **補足（なぜ廃止されたか）**: 機能が\
> **Azure DevOps / GitHub / Application Insights と重複していた**ことが大きい。\
> Microsoft は現在、
>
> - CI/CD → **GitHub Actions / Azure Pipelines**
> - テレメトリ → **Azure Monitor（Application Insights）**
>
> に集約する方針を採っており、\
> モバイル専用の統合サービスという位置付けが薄れた形である。\
> [.NET MAUI](MS_DotNetMAUI)のような現行のクロスプラットフォーム開発でも、\
> この 2 つを組み合わせるのが標準的な構成になる。

## 参考

- Visual Studio App Center | iOS, Android, Xamarin & React Native\
  https://appcenter.ms
  - Visual Studio App Center | Microsoft Azure\
    https://azure.microsoft.com/ja-jp/products/app-center/

- Visual Studio Mobile Center で iOS アプリをビルドしてみた ｜ Developers.IO\
  https://dev.classmethod.jp/smartphone/visual-studio-mobile-center-ios-app-build/
- 「速報」Visual Studio App Center (旧 Mobile Center) が GA! - くうと徒然なるままに\
  http://kuxumarin.hatenablog.com/

### 関連

- [Visual Studio](MS_VisualStudio) / [CI/CD パイプライン](MS_CICDPipeline)
- [Xamarin](MS_Xamarin) / [.NET MAUI](MS_DotNetMAUI)

---

Tags: 移行, クラウド, Azure, .NET開発
