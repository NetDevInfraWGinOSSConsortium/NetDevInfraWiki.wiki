# マイクロソフト系技術情報 Wiki

- [TOP](Home)

## 概要

このWikiは
- マイクロソフト系技術のサポート技術情報を纏めています。
- 「[Open棟梁Project](https://github.com/OpenTouryoProject/)」、「[OSSコンソーシアム 開発基盤部会](https://www.osscons.jp/dotNetDevelopmentInfrastructure/)」によって運営されています。

### 姉妹 Wiki
- [Open 棟梁 Wiki](OTR_FrontPage)
- [開発基盤部会 Wiki](DNET_FrontPage)

## コンテンツ

### [設計のポイント](MS_DesignPoints)

- [アーキテクチャ設計](MS_ArchitectureDesign)
- [高信頼性設計のポイント](MS_HighReliabilityDesignPoints)
- [性能問題のポイント](MS_PerformanceProblemPoints)

### [トラブルシュート](MS_Troubleshooting)

- [あるある](MS_CommonPitfalls)
- 障害関連
  - [障害発生時の分析](MS_FailureAnalysis)
  - [ダンプの概要](MS_DumpOverview)
  - [ログの収集](MS_LogCollection)
- 性能関連
  - [初回が遅い！](MS_SlowFirstRequest)
  - [メモリ リーク](MS_MemoryLeak)
  - [OSのフリーズ](MS_OSFreeze)
- ネットワーク
  - [Windowsネットワークの基礎知識、設定・トラブルシュート](MS_WindowsNetworkTroubleshooting)
  - [ネットワークの基礎編](MS_NetworkBasics)
  - [Windowsネットワーク編](MS_WindowsNetworking)
  - [監視・パケット解析編](MS_NetworkMonitoringAndPacketAnalysis)
- ツール
  - [障害対応に使用するツールの一覧](MS_TroubleshootingToolsList)
  - [ダンプ取得に使用するツールの一覧](MS_DumpCollectionToolsList)

### [インフラストラクチャ](MS_Infrastructure)

#### OS

- [Windows](MS_Windows)
  - [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)
  - [Windows OSの機能とロール](MS_WindowsOSFeaturesAndRoles)
  - [シェル](MS_Shell)（[コマンド プロンプト](MS_CMD) / [PowerShell](MS_PowerShell) / [Windows Terminal](MS_WindowsTerminal)）
    - [スクリプティング](MS_Scripting)（[BAT](MS_BAT) / [VBS](MS_VBS) / [WSH](MS_WSH)）
  - [メモリ管理](MS_MemoryManagement)
- [Linux](MS_Linux)
  - [Windows上のLinux](MS_LinuxOnWindows)

#### [通信技術](MS_CommunicationTechnologies)

- [HTTP](MS_HTTP)
  - [WebAPI](MS_WebAPI)（[REST](MS_REST) / [SOAP](MS_SOAP) / [gRPC](MS_gRPC) / [GraphQL](MS_GraphQL)）
  - [WebAPIの認証](MS_WebAPIAuthentication)
- [TCP, UDP](MS_TCPUDP) / [IPv4, v6](MS_IPv4v6) / [ICMP](MS_ICMP)
- [VPN](MS_VPN) / [メール](MS_Mail) / [FTP](MS_FTP) / [RPC](MS_RPC)
- [IoT関連の通信プロトコル](MS_IoTCommunicationProtocols)

#### アカウントと認証

- [アカウント](MS_Account)（[ローカル](MS_LocalAccount) / [ドメイン](MS_DomainAccount) / [グループ](MS_Group) / [ACL・ACE](MS_ACLandACE)）
- [認証基盤](MS_AuthenticationInfrastructure)
  - [ケルベロス認証](MS_KerberosAuthentication)
  - [クレームベース認証](MS_ClaimsBasedAuthentication)
    - [SAML](MS_SAML) / [JWT](MS_JWT)
    - [OpenID / OAuth / OpenID Connect](MS_OpenIDOAuth)
      - [OAuth](MS_OAuth)（[1.0](MS_OAuth10) / [2.0](MS_OAuth20) / [2.1](MS_OAuth21)）
      - [OAuth PKCE](MS_OAuthPKCE) / [OAuth 2.0 のトークン](MS_OAuth20Tokens) / [OAuth 2.0 拡張](MS_OAuth20Extensions)
      - [OpenID](MS_OpenID) / [OpenID Connect](MS_OpenIDConnect)
  - [FIDO](MS_FIDO) / [生体認証](MS_BiometricAuthentication) / [ワンタイム・パスワード](MS_OneTimePassword)
- [証明書](MS_Certificate) / [PKI](MS_PKI) / [SSL/TLS](MS_SSLTLS)
- [ディレクトリ サービス](MS_DirectoryService)
  - [Active Directory](MS_ActiveDirectory) > [ドメイン サービス (AD DS)](MS_ADDS)
  - [グループ ポリシー](MS_GroupPolicy)
- [Microsoft Entra ID（Azure Active Directory）](MS_AzureActiveDirectory)

#### その他

- [プロダクト](MS_Products)
- [クラウド](MS_Cloud)
- [仮想化アーキテクチャ](MS_VirtualizationArchitecture)
- [バックアップのいろいろ](MS_BackupVariations)
- [ウィルススキャン](MS_VirusScanning)

### [プログラミング](MS_Programming)

- [Visual Basic](MS_VisualBasic)
- [.NET開発](MS_DotNetDevelopment)

#### .NETランタイム

- [.NET Core](MS_DotNetCore)（[.NET 6](MS_DotNet6) / [.NET 8](MS_DotNet8)）
- [.NET Standard](MS_DotNetStandard)
  - [.NET Standardへの移行](MS_MigrationToDotNetStandard)
- [Mono](MS_Mono)
- [ReadyToRun + Tiered Compilation](MS_ReadyToRunAndTieredCompilation)

#### [.NET言語](MS_DotNetLanguages)

- [C Sharp](MS_CSharp)
- [VB.NET](MS_VBNET)（[VB 6.0](MS_VB6) / [VB ⇔ C Sharp 変換](MS_VBToCSharpConversion)）
- [F Sharp](MS_FSharp)
- [VC++](MS_VCPlusPlus)

#### 開発ツール

- [開発ツール](MS_DevelopmentTools)
  - [Visual Studio](MS_VisualStudio)
- [VS系コンテンツ](MS_VisualStudioContents)（技術選定の比較）

#### Webアプリ（UIサブシステム）

- [ASP.NET](MS_ASPNET)
  - [ASP.NET Web Forms](MS_ASPNETWebForms)
  - [ASP.NET MVC](MS_ASPNETMVC)
  - [ASP.NET Web Pages](MS_ASPNETWebPages)
- [ASP.NET Core](MS_ASPNETCore)
  - [ASP.NET Core MVC](MS_ASPNETCoreMVC)
  - [ASP.NET Core Identity](MS_ASPNETCoreIdentity)
  - [ASP.NET Core における 認証](MS_ASPNETCoreAuthentication)
- [SPAとMPA](MS_SPAAndMPA)
  - [Single-page application](MS_SinglePageApplication)
  - [ASP.NET SPA](MS_ASPNETSPA)
  - [Blazor](MS_Blazor)

#### 暗号・配付

- [暗号化アルゴリズム](MS_EncryptionAlgorithms)
  - [.NETの署名・暗号化アルゴリズム](MS_DotNetCryptoAlgorithms)
  - [XML署名・暗号](MS_XMLSignatureEncryption)
  - [BouncyCastle](MS_BouncyCastle)
- [プログラムの配付技術](MS_SoftwareDeploymentTechnology)

### （ソフトウェアの）[テスト](MS_Testing)

- テストのポイント
  - [単体・結合テスト方式](MS_UnitAndIntegrationTestMethods)
  - [使用APIの一覧、関数コールグラフ、単体テストのエビデンス](MS_ApiListCallGraphAndTestEvidence)
  - [負荷テストのポイント](MS_LoadTestingPoints)
  - [脆弱性対策のポイント](MS_VulnerabilityCountermeasurePoints)
  - [Azure上でのテスト](MS_TestingOnAzure)
- 移行関係
  - [異種環境への移行時のテスト・ポリシー](MS_CrossPlatformMigrationTestPolicy)
  - [クラスライブラリのバージョンアップ時のライブラリ利用者側のテスト](MS_LibraryUpgradeConsumerTesting)
- [テスト自動化](MS_TestAutomation)
  - [テスティング・フレームワーク](MS_TestingFrameworks)
  - [UI Automation](MS_UIAutomation)
  - [Apache JMeter](MS_ApacheJMeter)
- [CI/CD](MS_CICD)
  - [CI](MS_CI) / [CD](MS_CD)
  - [CI/CD パイプライン](MS_CICDPipeline)
  - [コンテナのチェーン](MS_ContainerChain)
- [DevOps](MS_DevOps)

### [ドキュメンテーション](MS_Documentation)

- [設計書作成と作業形骸化](MS_DesignDocumentsAndFormalism)
- [リエンジ用途でリバース・ツールを利用](MS_ReverseEngineeringToolsForReengineering)
- [ドキュメンテーション・ツール](MS_DocumentationTools)
  - [Doxygen](MS_Doxygen)

### [移行・マイグレーション](MS_Migration)

- [移行・コンバージョン方式](MS_MigrationAndConversionMethods)
- [各種、技術毎の移行性](MS_MigratabilityByTechnology)
- [移行見積もりの概要](MS_MigrationEstimationOverview)

### [事務とかOfficeとかのトピック](MS_OfficeAndClericalTopics)

- [事務作業系](MS_ClericalWork)
- [Microsoft Office](MS_MicrosoftOffice)
  - [Visual Basic for Applications (VBA)](MS_VBA)
  - [Excel、Excel VBA](MS_ExcelAndExcelVBA)
  - [Access、Access VBA](MS_AccessAndAccessVBA)
- [Copilot](MS_Copilot)
- リモワ・動画関連（[事務とかOfficeとかのトピック](MS_OfficeAndClericalTopics) 内）

### その他

- [ツール類（インデックス）](MS_ToolsIndex)
- [End User Computing (EUC)](MS_EndUserComputing)
- セルフ・サポート
  - [セルフ・サポートのすゝめ](MS_SelfSupportRecommendation)
  - [最小セット開発のすゝめ](MS_MinimalSetDevelopment)
  - [検索サイトで効率的に情報を得る方法](MS_EfficientWebSearch)
  - [問合せ時、入力頂きたい情報](MS_SupportInquiryChecklist)
- [ビジネス・アプリケーション](MS_BusinessApplications)

### [カテゴリ一覧](MS_CategoryList)

---

Tags: 移行, マイクロソフト, サポート技術情報
