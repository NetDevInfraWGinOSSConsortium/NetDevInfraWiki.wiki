# TODO（未移行ページ・ファイル名の予約）

移行済みページからリンクされているが、まだ移行していないページの一覧。\
ファイル名は先に決め打ちしてあるので、移行時はこの名前で作成し、リンク元の `` `Xxx.md` `` 表記を Markdown リンク（拡張子なし）に張り替えること。

※ AGENTS.md の改訂により、**重複が無くてもサイト別プレフィックスを必ず付与する**ルールになった。\
　 本ファイルの予約ファイル名も改訂を反映済み（`MS_` / `OTR_` / `DNET_`）。

## techinfoofmicrosofttech

**移行完了**（フェーズ121 時点）。未移行ページ・未取得の添付ファイルは無い。

- ダンプ全 1,296 ページのうち、実コンテンツ 1,192 ページをすべて移行した。
- 残る 104 ページは PukiWiki のカテゴリ ページ・設定ページ・システム ページで、
  GitHub Wiki のページとしては移行対象外である
  （内訳と理由は DONE.md の「techinfoofmicrosofttech の移行完了」を参照）。

以下は、移行の過程で判明した「元 Wiki 側にページの実体が無いリンク」の記録である。

### 元 Wiki 側のリンク切れ（移行対象外）

| 元ページ名 | 状況 |
| --- | --- |
| 新アーキテクチャ設計ガイド補足（アプリケーション・アーキテクチャ） | 3サイトのダンプいずれにも実体なし。移行済みの「初回が遅い！」からのリンクは外した。 |
| nslookupコマンド | 3サイトのダンプいずれにも実体なし（元 Wiki 側でリンクのみ存在）。`DNSサーバ` からのリンクは注記に変更した。 |
| DNSLintコマンド | 同上。`DNSサーバ` からのリンクは注記に変更した。 |
| デプロイ・ツール | 3サイトのダンプいずれにも実体なし（元 Wiki 側でリンクのみ存在）。移行済みの「開発ツール」からのリンクは注記に変更した。 |
| NuGet対応（Open棟梁 Wiki） | opentouryo のダンプに実体なし。移行済みの「NuGet」からのリンクは注記に変更した。 |
| ASP.NETのプロジェクトの種類 | 3サイトのダンプいずれにも実体なし。移行済みの「ビルド」からのリンクは、実際の参照先である「ASP.NETの構成（Webサイト・Webアプリ）」に張り替えた。 |
| Content Security Policy (CSP) | この名称のページは3サイトのダンプいずれにも実体なし（元 Wiki 側でリンクのみ存在）。移行済みの「HTTPセキュリティ・ヘッダ」からのリンクは注記に変更した。なお、別名の `Content-Security-Policy`（ハイフン区切り）は実体があり、フェーズ112 で `MS_ContentSecurityPolicy.md` として移行済み。 |
| OAuth 2.0 Pushed Authorization Requests (PAR) | 3サイトのダンプいずれにも実体なし（元 Wiki 側でリンクのみ存在）。移行済みの「FAPI」「FAPI Part 2」「JWT、OAuth 2.0の拡張仕様」からのリンクは注記に変更し、RFC 9126 を補った。 |
| OAuth 2.0 Rich Authorization Requests (RAR) | 3サイトのダンプいずれにも実体なし（元 Wiki 側でリンクのみ存在）。移行済みの「JWT、OAuth 2.0の拡張仕様」からのリンクは注記に変更し、RFC 9396 を補った。 |
| Win32 | 3サイトのダンプいずれにも実体なし（元 Wiki 側でリンクのみ存在）。移行済みの「UIオートメーション」からのリンクは注記に変更した。 |
| 便利ツール | 3サイトのダンプいずれにも実体なし（元 Wiki 側でリンクのみ存在）。移行済みの「ツール類（インデックス）」からのリンクは注記に変更した。 |

## opentouryo

（未着手）

ただし、techinfoofmicrosofttech 側の移行済みページからリンクされているものがあるため、\
当該サイトの移行を再開する際は、これらのファイル名で作成すること。

| 元ページ名 | 予約ファイル名 | リンク元 |
| --- | --- | --- |
| 例外処理方式 | `OTR_ExceptionHandling.md` | フェーズ89 |
| 開発基盤とは | `OTR_WhatIsDevelopmentInfrastructure.md` | フェーズ93 |
| ランタイム・フレームワーク | `OTR_RuntimeFramework.md` | フェーズ93 |
| プロジェクト・テンプレート | `OTR_ProjectTemplate.md` | フェーズ93 |
| 開発基盤のKPIとKGI | `OTR_DevInfraKPIandKGI.md` | フェーズ93 |
| Jenkins構築 | `OTR_JenkinsSetup.md` | フェーズ93 |

## dotnetdevelopmentinfrastructure

数フェーズ移行を実施したが、低性能のLLMで実施した結果、精度が低かったため一度、ロールバックした。

### 他サイトから参照される未移行ページ

techinfoofmicrosofttech 側の移行済みページからリンクされているもの。\
当該サイトの移行を再開する際は、これらのファイル名で作成すること。

| 元ページ名 | 予約ファイル名 | リンク元 |
| --- | --- | --- |
| ECMAScript | `DNET_ECMAScript.md` | [`MS_WebAuthenticationAPI.md`](MS_WebAuthenticationAPI) |
| QRコード | `DNET_QRCode.md` | [`MS_ASPNETCoreIdentity.md`](MS_ASPNETCoreIdentity) |
| STPマーケティング | `DNET_STPMarketing.md` | [`MS_ASPNETIdentityCommunitySTS.md`](MS_ASPNETIdentityCommunitySTS) |
| Sign in with Apple | `DNET_SignInWithApple.md` | [`MS_ASPNETIdentityExternalLogin.md`](MS_ASPNETIdentityExternalLogin) |
| ハイブリッドアプリ | `DNET_HybridApp.md` | フェーズ34 |
| PWA（Progressive Web Apps） | `DNET_PWA.md` | フェーズ34 |
| プッシュ通知 | `DNET_PushNotification.md` | フェーズ44 |
| Dockerコマンド | `DNET_DockerCommand.md` | フェーズ45 |
| Dockerファイル | `DNET_Dockerfile.md` | フェーズ45 |
| Dockerコンポーズ | `DNET_DockerCompose.md` | フェーズ45 |
| Dockerレジストリ | `DNET_DockerRegistry.md` | フェーズ45 |
| 電子工作 | `DNET_Electronics.md` | フェーズ45 |
| IoT | `DNET_IoT.md` | フェーズ45 |
| SC：脅威 | `DNET_SecurityThreats.md` | フェーズ46 |
| 脆弱性対策のポイント | `OTR_VulnerabilityCountermeasurePoints.md` | フェーズ46 |
| React | `DNET_React.md` | フェーズ41 |
| CDN（Content Delivery Network） | `DNET_CDN.md` | フェーズ88 |
| WebAssembly | `DNET_WebAssembly.md` | フェーズ88 |
| HTML5 JavaScript API | `DNET_HTML5JavaScriptAPI.md` | フェーズ88 |
| Python | `DNET_Python.md` | フェーズ87 |
| Unity | `DNET_Unity.md` | フェーズ88 |
| iOS (APNs) | `DNET_iOSAPNs.md` | フェーズ88 |
| Android (FCM) | `DNET_AndroidFCM.md` | フェーズ88 |
| ファイルのアップロード | `OTR_FileUpload.md` | フェーズ86 |
| ファイルのダウンロード | `OTR_FileDownload.md` | フェーズ86 |
| ログ出力方式 (lon4net) | `OTR_LoggingLog4net.md` | フェーズ87 |
| ログ出力方式 (NLog) | `OTR_LoggingNLog.md` | フェーズ87 |
| Node.js | `DNET_NodeJs.md` | フェーズ85 |
| Redux | `DNET_Redux.md` | フェーズ85 |
| webpack | `DNET_Webpack.md` | フェーズ85 |
| Reactのファースト・ステップ | `DNET_ReactFirstStep.md` | フェーズ85 |
| Reactのセカンド・ステップ | `DNET_ReactSecondStep.md` | フェーズ85 |
| Cordova (PhoneGap) | `DNET_Cordova.md` | フェーズ41 |
| .NET Core on Linuxのポイント | `DNET_DotNetCoreOnLinux.md` | フェーズ42 |
| 高信頼性設計のポイント | `OTR_HighReliabilityDesignPoints.md` | フェーズ43 |
| スマホ | `DNET_Smartphone.md` | フェーズ38 |
| スマホネイティブ | `DNET_SmartphoneNative.md` | フェーズ38 |
| HTML/CSS/JavaScript | `DNET_HTMLCSSJavaScript.md` | フェーズ38 |
| npm | `DNET_npm.md` | フェーズ38 |
| JavaScript | `DNET_JavaScript.md` | フェーズ38 |
| Electron | `DNET_Electron.md` | フェーズ38 |
| ASP.NET Coreをコンテナ化する際の設定ポリシー | `DNET_ASPNETCoreContainerPolicy.md` | フェーズ74 |
| ASP.NET Coreをスクラッチでコンテナ化する際の手順 | `DNET_ASPNETCoreContainerSteps.md` | フェーズ74・75 |
| ASP.NET Coreのインストールとデプロイ | `DNET_ASPNETCoreInstallDeploy.md` | フェーズ74 |
| .NET Coreのインストールとデプロイ | `DNET_DotNetCoreInstallDeploy.md` | フェーズ74 |
| Docker対応 | `OTR_DockerSupport.md` | フェーズ74 |
| 依存性反転原則 | `DNET_DependencyInversionPrinciple.md` | フェーズ77 |
| NuGet導入、NuGet登録 | `OTR_NuGetIntroduction.md` | フェーズ78 |
| Open棟梁のバージョン番号付与ポリシー | `OTR_VersioningPolicy.md` | フェーズ78 |
| .NET Core版の初期化処理 | `OTR_DotNetCoreInitialization.md` | フェーズ74 |
| 部会メモ（2025年） | `OTR_MeetingMemo2025.md` | フェーズ74 |
| Flutter | `DNET_Flutter.md` | フェーズ38 |
| ReactNative | `DNET_ReactNative.md` | フェーズ38 |
| クロスプラットフォーム開発ツール | `DNET_CrossPlatformDevTools.md` | フェーズ38 |
| Drawbridge | `DNET_Drawbridge.md` | フェーズ39 |
| Docker | `DNET_Docker.md` | フェーズ39 |
| Open PaaS | `DNET_OpenPaaS.md` | フェーズ39 |
| ビッグデータ | `DNET_BigData.md` | フェーズ40 |
| nginx | `DNET_nginx.md` | フェーズ40 |
| 区間偽装のサンプル | `OTR_IntervalImpersonationSample.md` | フェーズ39 |
| Apache | `DNET_Apache.md` | フェーズ49 |
| Apache Kafka | `DNET_ApacheKafka.md` | フェーズ48 |
| Kubernetes | `DNET_Kubernetes.md` | フェーズ48 |
| Helm Charts | `DNET_HelmCharts.md` | フェーズ48 |
| Kompose | `DNET_Kompose.md` | フェーズ48 |
| Compose on Kubernetes | `DNET_ComposeOnKubernetes.md` | フェーズ48 |
| OSSのライセンス | `DNET_OSSLicense.md` | フェーズ49 |
| 動的パラメタライズド・クエリ | `OTR_DynamicParameterizedQuery.md` | フェーズ50 |
| ビジネス インテリジェンス（BI） | `DNET_BusinessIntelligence.md` | フェーズ55 |
| Apache NiFi | `DNET_ApacheNiFi.md` | フェーズ54 |
| Apache Hive | `DNET_ApacheHive.md` | フェーズ54 |
| 分散処理 | `DNET_DistributedProcessing.md` | フェーズ54 |
| NoSQL | `DNET_NoSQL.md` | フェーズ54 |
| 言語等に依存しない汎用開発支援ツール | `DNET_GeneralDevTools.md` | フェーズ54 |
| Java有償化について調べてみた。 | `DNET_JavaLicensing.md` | フェーズ54 |
| セキュリティ脆弱性対策ツール | `DNET_OSSSecurityTools.md` | フェーズ57 |
| クラウドの自動化ツール | `DNET_CloudAutomationTools.md` | フェーズ56 |
| GitLab | `DNET_GitLab.md` | フェーズ56 |
| mBaaS | `DNET_mBaaS.md` | フェーズ56 |
| PMP：計画 - リスク | `DNET_PMPPlanningRisk.md` | フェーズ65 |
| SC：脅威 - DoS攻撃 | `DNET_SecurityThreatsDoS.md` | フェーズ65 |
| サーバレス・アーキテクチャ | `DNET_Serverless.md` | フェーズ67 |
| ゼロトラスト | `DNET_ZeroTrust.md` | フェーズ68 |
| SC：対策技術 - 防御・侵入検知 | `DNET_SecurityCountermeasureDefense.md` | フェーズ68 |
| SC（セキュリティ管理／ISMS） | `DNET_SecurityManagement.md` | フェーズ68 |
| SM（サービス管理／ITIL） | `DNET_ServiceManagement.md` | フェーズ68 |
| WWWブラウザのセッション等を別にする。 | `DNET_BrowserSessionSeparation.md` | フェーズ69 |
| コンテナの標準仕様 | `DNET_ContainerStandards.md` | フェーズ69 |
| 人工知能（AI） | `DNET_AI.md` | フェーズ71-73 |
| 機械学習（machine learning） | `DNET_MachineLearning.md` | フェーズ71-73 |
| 深層学習（deep learning） | `DNET_DeepLearning.md` | フェーズ71-73 |
| Apache Spark | `DNET_ApacheSpark.md` | フェーズ71-73 |
| Spark SQL | `DNET_SparkSQL.md` | フェーズ71-73 |
| Spark MLlib | `DNET_SparkMLlib.md` | フェーズ71-73 |
| Spark Structured Streaming | `DNET_SparkStructuredStreaming.md` | フェーズ71-73 |
| PySpark | `DNET_PySpark.md` | フェーズ71-73 |
| Hadoop | `DNET_Hadoop.md` | フェーズ71-73 |
| scikit-learn | `DNET_ScikitLearn.md` | フェーズ71-73 |
| MongoDB | `DNET_MongoDB.md` | フェーズ71-73 |
| Cassandra | `DNET_Cassandra.md` | フェーズ71-73 |
| Elasticsearch | `DNET_Elasticsearch.md` | フェーズ71-73 |
| NoSQL - 時系列型 | `DNET_NoSQLTimeSeries.md` | フェーズ71-73 |
| 統合開発環境 (IDE) | `DNET_IDE.md` | フェーズ71-73 |
| チャット | `DNET_Chat.md` | フェーズ71-73 |
| ユースケース検証（DX系） | `DNET_UseCaseVerificationDX.md` | フェーズ71-73 |
| VM起動後の開発環境のセットアップ（Windows） | `DNET_DevEnvSetupWindows.md` | フェーズ90 |
| VM起動後の開発環境のセットアップ（Linux） | `DNET_DevEnvSetupLinux.md` | フェーズ90 |
| Androidのデバッグ | `DNET_AndroidDebugging.md` | フェーズ90 |
| Androidのデプロイ | `DNET_AndroidDeployment.md` | フェーズ90 |
| iOSのデバッグ | `DNET_iOSDebugging.md` | フェーズ90 |
| iOSのデプロイ | `DNET_iOSDeployment.md` | フェーズ90 |
| HTML | `DNET_HTML.md` | フェーズ90 |
| CSS | `DNET_CSS.md` | フェーズ90 |
| Content-Security-Policy | `DNET_ContentSecurityPolicy.md` | フェーズ90 |
| Flutterのファースト・ステップ２ | `DNET_FlutterFirstStep2.md` | フェーズ90 |
| Apple Pi | `DNET_ApplePi.md` | フェーズ91 |
| Arduino Wiring sketches | `DNET_ArduinoWiringSketches.md` | フェーズ91 |
| Raspberry Pi | `DNET_RaspberryPi.md` | フェーズ91 |
| OpenCV | `DNET_OpenCV.md` | フェーズ91 |
| OpenShift | `DNET_OpenShift.md` | フェーズ91 |
| Cloud Foundry | `DNET_CloudFoundry.md` | フェーズ91 |
| ノーコード・ローコード | `DNET_NoCodeLowCode.md` | フェーズ91 |
| オリジナル・コンテンツ（イキナリLLMコーディング・エージェント） | `DNET_LLMCodingAgent.md` | フェーズ91 |
| 生成AIを活用した設計書のブレークダウン | `DNET_DesignDocBreakdownWithAI.md` | フェーズ91 |
| Master Vibe Coding with AI Coding Agents：Claude Code... | `DNET_MasterVibeCoding.md` | フェーズ91 |
| オレオレ・フレームワーク | `DNET_OreOreFramework.md` | フェーズ93 |
| 技術 | `DNET_Technology.md` | フェーズ93 |
| Git | `DNET_Git.md` | フェーズ93 |
| GitHub | `DNET_GitHub.md` | フェーズ93 |
| Kaggle - Competitions - Getting Started | `DNET_KaggleGettingStarted.md` | フェーズ93 |
| Kitematic | `DNET_Kitematic.md` | フェーズ94 |
| nginxでASP.NET Coreをホストする | `DNET_NginxHostASPNETCore.md` | フェーズ94 |
| vi | `DNET_Vi.md` | フェーズ94 |
| Android Studio | `DNET_AndroidStudio.md` | フェーズ94 |
| Xcode | `DNET_Xcode.md` | フェーズ94 |
| GTK+ | `DNET_GTKPlus.md` | フェーズ94 |
| Glade Interface Designer | `DNET_GladeInterfaceDesigner.md` | フェーズ94 |
| Dry (Don't repeat yourself) | `DNET_DRY.md` | フェーズ106 |
| eKYC（electronic Know Your Customer） | `DNET_eKYC.md` | フェーズ109 |
| JupyterLab | `DNET_JupyterLab.md` | フェーズ112 |
| nc (netcat) コマンド | `DNET_NcCommand.md` | フェーズ112 |
| ニューラルネットワーク | `DNET_NeuralNetwork.md` | フェーズ112 |
| AIプロジェクトのマネジメント | `DNET_AIProjectManagement.md` | フェーズ112 |
| データマイニング（DM）- DataSet | `DNET_DataMiningDataSet.md` | フェーズ112 |
| Gitの基本 | `DNET_GitBasics.md` | フェーズ115 |
| Github - フロー関連 | `DNET_GithubFlow.md` | フェーズ115 |
| MCP（Model Context Protocol） | `DNET_MCP.md` | フェーズ120 |

