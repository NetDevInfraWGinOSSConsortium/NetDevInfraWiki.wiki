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
  - [アプリケーション・アーキテクチャ](MS_ApplicationArchitecture)
  - [プラットフォーム・アーキテクチャ](MS_PlatformArchitecture)
  - [Azure Well-Architected Framework](MS_AzureWellArchitectedFramework)
  - [クラウド アプリケーション アーキテクチャ ガイド](MS_CloudApplicationArchitectureGuide)
  - [参照アーキテクチャ](MS_ReferenceArchitecture)
- [高信頼性設計のポイント](MS_HighReliabilityDesignPoints)
- [性能問題のポイント](MS_PerformanceProblemPoints)
- [クラウド設計パターン](MS_CloudDesignPatterns)

### [トラブルシュート](MS_Troubleshooting)

- [あるある](MS_CommonPitfalls)
- 障害関連
  - [障害発生時の分析](MS_FailureAnalysis)
    - [因果関係の分析例](MS_CausalAnalysisExamples)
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
- WWWブラウザ
  - [IE、WWWブラウザのいろいろ](MS_WebBrowsers)
  - [WWWブラウザのメモリ・リーク](MS_BrowserMemoryLeak)

### [インフラストラクチャ](MS_Infrastructure)

#### OS

- [Windows](MS_Windows)
  - [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)
  - [Windows OSの機能とロール](MS_WindowsOSFeaturesAndRoles)
  - [シェル](MS_Shell)（[コマンド プロンプト](MS_CMD) / [PowerShell](MS_PowerShell) / [Windows Terminal](MS_WindowsTerminal)）
    - [スクリプティング](MS_Scripting)（[BAT](MS_BAT) / [VBS](MS_VBS) / [WSH](MS_WSH)）
  - [メモリ管理](MS_MemoryManagement)
  - [DFS](MS_DFS) / [robocopy](MS_Robocopy)
- [Linux](MS_Linux)
  - [Windows上のLinux](MS_LinuxOnWindows)
  - [Linuxサブシステム](MS_LinuxSubsystem)（[WSL](MS_WSL) > [WSL → WSL2](MS_WSLToWSL2) > [WSLg](MS_WSLg)）
  - [SSH](MS_SSH)
    - [OpenSSH](MS_OpenSSH) / [Tera Term](MS_TeraTerm) / [RLogin](MS_RLogin) / [KiTTY(PuTTY)](MS_KiTTYPuTTY)
- リモート デスクトップ
  - [リモートデスクトップサービス（旧ターミナルサービス）](MS_RemoteDesktopServices)
    - [リモート デスクトップ ライセンス](MS_RDLicensing) / [リモート デスクトップ ゲートウェイ](MS_RDGateway)
    - [リモート デスクトップ Webアクセス](MS_RDWebAccess) / [リモート デスクトップ接続ブローカー](MS_RDConnectionBroker)
  - [RDP](MS_RDP)
- サービス・タスク
  - [Windowsサービス](MS_WindowsService) / [SCM](MS_SCM)
  - [サービス・タスク系のいろいろ](MS_ServiceAndTaskTopics)
  - [サービス・タスク系のアカウント問題](MS_ServiceAndTaskAccountIssues)
- [IIS](MS_IIS)
  - [IISの動作モデル](MS_IISOperationModel) / [IIS config](MS_IISConfig)
  - [ホストヘッダー](MS_HostHeader) / [ISAPI、HttpPlatformHandler](MS_ISAPIandHttpPlatformHandler)
  - [Web/APの分離](MS_WebAPSeparation)
  - [IIS Express](MS_IISExpress)
  - [IISのパフォーマンス カウンタ](MS_IISPerformanceCounters)
  - [IISバージョンアップ(ASP移行)](MS_IISUpgradeASPMigration)

#### [通信技術](MS_CommunicationTechnologies)

- [HTTP](MS_HTTP)
  - [WebAPI](MS_WebAPI)（[REST](MS_REST) / [SOAP](MS_SOAP) / [gRPC](MS_gRPC) / [GraphQL](MS_GraphQL)）
  - [WebAPIの認証](MS_WebAPIAuthentication)
  - [WCF](MS_WCF)（[WCFのタイムアウト](MS_WCFTimeout)）
- [TCP, UDP](MS_TCPUDP) / [IPv4, v6](MS_IPv4v6) / [ICMP](MS_ICMP)
- [VPN](MS_VPN) / [メール](MS_Mail) / [RPC](MS_RPC)
- [FTP](MS_FTP)（[クラウド環境にFTPサーバを構築する場合](MS_FTPServerOnCloud)）
- データ形式
  - [JSON](MS_JSON)（[RESTサービス](MS_JSONRestService) / [JSON-RPCサービス](MS_JSONRPCService) / [parseの比較](MS_JSONParseExperiments)）
  - [CBOR](MS_CBOR)（[PeterO.Cbor](MS_PeterOCbor) / [Dahomey.Cbor](MS_DahomeyCbor)）
- [Cookie](MS_Cookie)（[Intelligent Tracking Prevention (ITP)](MS_IntelligentTrackingPrevention)）
- [IoT関連の通信プロトコル](MS_IoTCommunicationProtocols)
- [RabbitMQ](MS_RabbitMQ)（AMQP） / [Mosquitto](MS_Mosquitto)（MQTT）

#### アカウントと認証

- [アカウント](MS_Account)（[ローカル](MS_LocalAccount) / [ドメイン](MS_DomainAccount) / [グループ](MS_Group) / [ACL・ACE](MS_ACLandACE)）
- [認証基盤](MS_AuthenticationInfrastructure)
  - [ケルベロス認証](MS_KerberosAuthentication)
  - [クレームベース認証](MS_ClaimsBasedAuthentication)
    - [SAML](MS_SAML)
    - [JWT](MS_JWT)（[JWS](MS_JWS) / [JWE](MS_JWE) / [JWK](MS_JWK) / [JWA](MS_JWA)）
      - [COSE](MS_COSE)（[CBOR](MS_CBOR)版） / [CWT](MS_CWT)
    - [OpenID / OAuth / OpenID Connect](MS_OpenIDOAuth)
      - [OAuth](MS_OAuth)（[1.0](MS_OAuth10) / [2.0](MS_OAuth20) / [2.1](MS_OAuth21)）
      - [OAuth PKCE](MS_OAuthPKCE) / [OAuth 2.0 のトークン](MS_OAuth20Tokens) / [OAuth 2.0 拡張](MS_OAuth20Extensions)
      - [OpenID](MS_OpenID) / [OpenID Connect](MS_OpenIDConnect)
        - [IDトークン](MS_OIDCIDToken) / [Requestオブジェクト](MS_OIDCRequestObject)
      - 個別仕様
        - [OAuth 2.0 Form Post Response Mode](MS_OAuth20FormPostResponseMode)
        - [OAuth 2.0 Multiple Response Type Encoding Practices](MS_MultipleResponseType)
        - [OAuth 2.0 Token Introspection](MS_TokenIntrospection) / [Token Revocation](MS_TokenRevocation)
        - [OAuth 2.0 for Native Apps](MS_OAuthForNativeApps) / [Device Authorization Grant](MS_DeviceAuthorizationGrant)
        - [CIBA](MS_CIBA)
        - [JAR](MS_JAR)（認可リクエストの署名） / [JARM](MS_JARM)（認可レスポンスの署名）
        - [OAuth2.0 DPoP](MS_OAuthDPoP) / [Token Binding](MS_TokenBinding)
      - [Financial API (FAPI)](MS_FAPI)（[Part 1](MS_FAPIPart1) / [Part 2](MS_FAPIPart2)）
  - [FIDO](MS_FIDO) / [生体認証](MS_BiometricAuthentication) / [ワンタイム・パスワード](MS_OneTimePassword)
    - [Microsoft Passport](MS_MicrosoftPassport)
- [証明書](MS_Certificate) / [PKI](MS_PKI) / [SSL/TLS](MS_SSLTLS)
- [ディレクトリ サービス](MS_DirectoryService)
  - [Active Directory](MS_ActiveDirectory) > [ドメイン サービス (AD DS)](MS_ADDS)
  - [グループ ポリシー](MS_GroupPolicy)
- [Microsoft Entra ID（Azure Active Directory）](MS_AzureActiveDirectory)

#### その他

- [プロダクト](MS_Products)
  - [SQL Server](MS_SQLServer)
    - [SQL Server のバージョン](MS_SQLServerVersions) / [SQL Server のエディション](MS_SQLServerEditions) / [SQL Server のアップグレードと移行](MS_SQLServerUpgradeMigration)
    - 構成・設定
      - [SQL Server の基本的な設定](MS_SQLServerBasicSettings) / [SQL Server での設定取得方法](MS_SQLServerSettingsRetrieval)
      - [SQL Server の認証](MS_SQLServerAuthentication) / [SQL Server の照合順序](MS_SQLServerCollation)
      - [RAID](MS_RAID) / [SQL Server のファイルの配置](MS_SQLServerFileLayout) / [SQL Server のファイル・グループ](MS_SQLServerFileGroup) / [SQL Server パーティション分割](MS_SQLServerPartitioning)
      - [メモリ最適化データベースエンジン](MS_InMemoryOLTP) / [バッファー プール拡張](MS_BufferPoolExtension)
    - 運用
      - [SQL Server の管理](MS_SQLServerManagement) / [SQL Server データ圧縮](MS_SQLServerCompression)
      - [データ ファイルの圧縮と拡張](MS_DataFileShrinkAndGrow) / [インデックスの再構築・デフラグ](MS_IndexRebuildAndDefrag)
      - [SQL Server のバックアップ](MS_SQLServerBackup) / [SQL Server の障害復旧](MS_SQLServerDisasterRecovery)
      - [SQL Server のクラスタリング](MS_SQLServerClustering) / [SQL Server のレプリケーション](MS_SQLServerReplication) / [SQL Server リンクサーバ機能](MS_SQLServerLinkedServer) / [Elastic Scale, Elastic Database Pool](MS_ElasticScaleAndPool)
    - クエリ
      - [SQL Server のインデックス](MS_SQLServerIndex) / [SQL Server のオプティマイザ](MS_SQLServerOptimizer) / [実行プランのグラフィカル表示](MS_SQLExecutionPlan)
      - [SQL Server のトリガ](MS_SQLServerTrigger) / [SQL Server のコネクションとセッション](MS_SQLServerConnectionSession)
    - ツール
      - [SSMS](MS_SSMS) / [SSIS](MS_SSIS) / [SSRS](MS_SSRS) / [SSAS](MS_SSAS)
    - [SQL Server 問題の分析方法](MS_SQLServerProblemAnalysis)
      - [SQL Server のログ](MS_SQLServerLog)
      - [SQLプロファイラ（SQLトレース）](MS_SQLProfiler)
      - [DBMSのロック・分離戦略と同時実行制御](MS_DBMSLockingAndIsolation)
      - [SQL Server でのロック・タイムアウト](MS_SQLServerLockTimeout) / [SQL Server のロックのエスカレーション](MS_SQLServerLockEscalation) / [SQL Server でのデッドロック](MS_SQLServerDeadlock)
      - [SQL Server 大量データ処理時の性能問題](MS_SQLServerBulkDataPerformance) / [SQL Server アドホック クエリ問題の監視](MS_SQLServerAdHocQueryMonitoring) / [SQL Server 結合方式の問題を監視する](MS_SQLServerJoinMethodMonitoring)
- [クラウド](MS_Cloud)
  - [メガクラウドサービス](MS_MegaCloudServices) / [クラウド利用時の注意事項](MS_CloudUsageConsiderations)
  - [Azure](MS_Azure)
    - 導入・環境構築
      - [Azureの評価環境を入手する](MS_AzureTrialEnvironment)
      - [AzureのPoC環境を契約する](MS_AzurePoCContract) / [AzureのPoC環境を構築する](MS_AzurePoCSetup)
      - [Azure上に素早く環境を構築する](MS_AzureQuickSetup)
      - [Azureによる基盤開発法](MS_AzureInfraDevelopment)
      - [Azureの課金](MS_AzureBilling)
      - [AzADのテナント作成方法](MS_AzureADTenantCreation)
      - [Azure Subscriptionの管理@エンプラ](MS_AzureSubscriptionMgmt)（[手順](MS_AzureSubscriptionMgmtSteps)）
    - 管理・運用
      - [Azure Virtual Data Center](MS_AzureVDC)（リファレンス・アーキテクチャ）
        - [FgCF (Financial-grade Cloud Fundamentals)](MS_FgCF)
        - [Azure Well-Architected Framework - Security](MS_AzureWAFSecurity)
      - [Azureの管理ポータルとARM API](MS_AzurePortalAndARMAPI)
      - [Azureのシェル](MS_AzureShell)（[Cloud Shell](MS_AzureCloudShell) / [PowerShell](MS_AzurePowerShell) / [CLI](MS_AzureCLI)）
      - [IaC (Infrastructure as Code)](MS_IaC)（[Azure Resource Manager テンプレート](MS_ARMTemplate)）
      - [Azureの監視と管理](MS_AzureMonitoring)
      - [Azureのクォータ](MS_AzureQuota)
      - ガバナンス・セキュリティ
        - [Azure Policy](MS_AzurePolicy) / [Azure Security Center](MS_AzureSecurityCenter)
        - [Azure Sentinel](MS_AzureSentinel)（SIEM）
        - [Azure Blueprints](MS_AzureBlueprints)（非推奨）
        - [Azure AD Privileged Identity Management (PIM)](MS_AzureADPIM)
        - [Azure Active Directory 条件付きアクセス](MS_AzureConditionalAccess)（[構成方法](MS_AzADConditionalAccess)）
      - 監視
        - [Azure Monitor](MS_AzureMonitor)
          - [Log Analytics](MS_LogAnalytics)（[KQL](MS_KQL)） / [Application Insights](MS_ApplicationInsights)
          - [Azure Alerts](MS_AzureAlerts) / [Azure Portal Dashboard](MS_AzurePortalDashboard)
    - 可用性・障害対策
      - [Azureの高可用性設計](MS_AzureHighAvailability)
      - [Azureの冗長化](MS_AzureRedundancy) / [Azureの障害復旧](MS_AzureDisasterRecovery)
        - [VM復元ポイント](MS_VMRestorePoint) / [Azure Backup](MS_AzureBackup) / [Azure Site Recovery](MS_AzureSiteRecovery)
      - [AzureのDDoS対策](MS_AzureDDoSProtection)
        - [Azure Front Door（AFD）](MS_AzureFrontDoor)（エッジ） / [Azure DDoS Protection](MS_AzureDDoSProtectionService)（DC）
      - [Azure上でのリトライ設計・実装](MS_AzureRetryDesign)
    - ネットワーク
      - [Azureの仮想ネットワーク](MS_AzureVirtualNetwork)
        - [Azureのサブネッティング](MS_AzureSubnetting) / [AzureのDNS](MS_AzureDNS)
        - [Azure Bastion](MS_AzureBastion)
      - VNET への接続
        - [Azure ExpressRoute](MS_AzureExpressRoute) / [Azure Peering Service](MS_AzurePeeringService)
        - [仮想ネットワーク ピアリング](MS_AzureVNetPeering)
        - [Azure Private Link](MS_AzurePrivateLink) / [Azure Private Endpoint](MS_AzurePrivateEndpoint)
        - [OA-LANとAzureのVNETの分離](MS_OALANAndAzureVNet)
          - [Azure Virtual Desktop（AVD）](MS_AzureVirtualDesktop)
      - 経路の制御
        - [AzureのGW / LB的なモノ。](MS_AzureGatewayAndLB)（インバウンド）
          - [Azure Load Balancer](MS_AzureLoadBalancer)（L4） / [Azure Application Gateway](MS_AzureApplicationGateway)（L7・WAF）
          - [Azure Traffic Manager](MS_AzureTrafficManager)（DNS） / [AzureのCDN](MS_AzureCDN)
        - [Azureのプロキシ的なモノ。](MS_AzureProxy)（アウトバウンド）
          - [Azure Firewall](MS_AzureFirewall) / [Azure Service Endpoint](MS_AzureServiceEndpoint)
        - [Network Security Group (NSG)](MS_AzureNSG)
        - [Azureのアウトバウンド設計](MS_AzureOutboundDesign)
    - IaaS
      - [Azureの仮想マシン](MS_AzureVirtualMachine)
      - [Azureのストレージ](MS_AzureStorage)（[ディスク ストレージ](MS_AzureDiskStorage)） / [Key Vault](MS_AzureKeyVault)
    - [AzureのPaaS](MS_AzurePaaS)
      - [Azure App Service](MS_AzureAppService)
        - [Azure Web Apps](MS_AzureWebApps) / [Azure API Apps](MS_AzureAPIApps)
        - [AppService閉域構成テクニカルリファレンス](MS_AppServiceClosedNetwork)
      - [Azure WebJobs](MS_AzureWebJobs) / [Azure Functions](MS_AzureFunctions)
      - [Azure SQL Database](MS_AzureSQLDatabase)（[プライベート化](MS_AzureSQLDatabasePrivate)）
      - [Azure Kubernetes Service (AKS)](MS_AKS) / [Azure Red Hat OpenShift](MS_AzureRedHatOpenShift)
        - [AKSをセキュアに利用するためのテクニカルリファレンス](MS_AKSSecureReference)
          - [プライベートAKSクラスタを作成する。](MS_PrivateAKSCluster)
          - [ACR（コンテナ・レジストリ）をプライベート化する。](MS_AKSPrivateACR)
          - [AKSのアウトバウンドをAzure Firewallで制限する。](MS_AKSOutboundFirewall)
        - [AKSクラスタ作成・操作に必要な権限](MS_AKSClusterPermissions)
        - [AKS Master APIにAzAD認証を統合する。](MS_AKSMasterAPIAzAD) / [AKSユーザ・アプリからのリソース・アクセス](MS_AKSResourceAccess)
        - [AKSのバージョン、サポート、基盤保守について。](MS_AKSVersionSupport)
        - [Azure Kubernetes Service ワークショップ](MS_AKSWorkshop)
      - [Azure Container Instances (ACI)](MS_AzureContainerInstances) / [Azure Web App for Containers](MS_AzureWebAppForContainers)
      - コンテナ・レジストリ
        - [Azure Container Registry](MS_AzureContainerRegistry) / [Microsoft Container Registry](MS_MicrosoftContainerRegistry)
      - [Azure API Management](MS_AzureAPIManagement)
    - データ・分析
      - [Azureのデータ・ストア](MS_AzureDataStore)
        - [Azure Data Lake](MS_AzureDataLake) / [Azure Cosmos DB](MS_AzureCosmosDB)
      - [Azureのストリーム処理テクノロジ](MS_AzureStreamProcessing) / [Azureのビッグデータ処理テクノロジ](MS_AzureBigDataProcessing)
        - [Azure HDInsight](MS_AzureHDInsight) / [Azure Databricks](MS_AzureDatabricks)（[Notebook](MS_AzureDatabricksNotebook)）
        - [Azure Data Factory](MS_AzureDataFactory) / [Azure Stream Analytics](MS_AzureStreamAnalytics) / [Elastic on Azure](MS_ElasticOnAzure)
        - [.NET for Apache Spark](MS_DotNetForApacheSpark)
      - [AzureのBI系サービス](MS_AzureBIServices)
        - [Azure Synapse](MS_AzureSynapse) / [Azure Data Explorer](MS_AzureDataExplorer)
        - [Power BI](MS_PowerBI)
      - [AzureのAI系サービス](MS_AzureAIServices)
        - [Azure Machine Learning](MS_AzureMachineLearning) / [Azure Cognitive Services](MS_AzureCognitiveServices)
        - [ML.NET](MS_MLNET) / [Microsoft Bot Framework](MS_BotFramework) / [Bing Search API](MS_BingSearchAPI)
    - [Azureのメッセージング・サービス](MS_AzureMessagingServices)
      - [Azure Event Hubs](MS_AzureEventHubs)
      - [Azure Event Grid](MS_AzureEventGrid) / [Azure Service Bus](MS_AzureServiceBus)
    - [Microsoft Azure IoT](MS_AzureIoT)
      - [Azure IoT Hub](MS_AzureIoTHub) / [Azure IoT Edge](MS_AzureIoTEdge)
      - [Azure IoT Hub DPS](MS_AzureIoTHubDPS) / [Azure IoT Central](MS_AzureIoTCentral)（[チュートリアル](MS_AzureIoTCentralTutorial)）
      - [Azure Time Series Insights](MS_AzureTimeSeriesInsights)
      - [Azure Digital Twins](MS_AzureDigitalTwins)
    - [Azure DevOps](MS_AzureDevOps)（[Azure Dev Spaces](MS_AzureDevSpaces)）
    - その他
      - [Azure Stack](MS_AzureStack)（オンプレミス / エッジ）
      - [Azure Media Services](MS_AzureMediaServices)（提供終了）
      - [Azure Managed ID](MS_AzureManagedID)
  - [Microsoft Entra ID（Azure Active Directory）](MS_AzureActiveDirectory)
- [仮想化アーキテクチャ](MS_VirtualizationArchitecture)
  - [Hyper-V](MS_HyperV)（[ネットワークの仮想化](MS_HyperVNetworkVirtualization)）
    - [Hyper-V 機能一覧](MS_HyperVFeatures)
    - [Hyper-V バックアップ](MS_HyperVBackup)
    - [VHD](MS_VHD)
  - [コンテナ技術](MS_ContainerTechnology)
    - [Docker for Windows](MS_DockerForWindows) / [Docker Desktop for Windows](MS_DockerDesktopForWindows)
    - [Rancher Desktop for Windows](MS_RancherDesktop) / [Podman Desktop for Windows](MS_PodmanDesktop)
    - [Windows Serverコンテナ](MS_WindowsServerContainer) / [Hyper-V コンテナ](MS_HyperVContainer)
- [冗長化アーキテクチャ](MS_RedundancyArchitecture)
  - [NLB](MS_NLB) / [MSCS/WSFC](MS_MSCSWSFC)
  - [NLB？MSCS/WSFC？](MS_NLBvsMSCSWSFC)
  - [Application Request Routing (ARR)](MS_ARR)（L7 負荷分散）
- [バックアップのいろいろ](MS_BackupVariations)
  - [Windows Server のバックアップ](MS_WindowsServerBackup)
  - [SharePoint のバックアップ](MS_SharePointBackup)
  - [SQL Server のバックアップ](MS_SQLServerBackup)
- [ウィルススキャン](MS_VirusScanning)

### [プログラミング](MS_Programming)

- [Visual Basic](MS_VisualBasic)
- [.NET開発](MS_DotNetDevelopment)

#### .NETランタイム

- [.NET Core](MS_DotNetCore)（[.NET 5](MS_DotNet5) / [.NET 6](MS_DotNet6) / [.NET 8](MS_DotNet8)）
- [.NETのクロスプラットフォーム対応](MS_DotNetCrossPlatform)
- [.NET 10](MS_DotNet10)
- [.NET Standard](MS_DotNetStandard)
- 移行
  - [.NET Standardへの移行](MS_MigrationToDotNetStandard)
  - [.NET Coreへの移行](MS_MigrationToDotNetCore) / [.NET 5への移行](MS_MigrationToDotNet5)
  - [64bit対応](MS_Support64bit)
- [Mono](MS_Mono)
- [ReadyToRun + Tiered Compilation](MS_ReadyToRunAndTieredCompilation)

#### [.NET言語](MS_DotNetLanguages)

- [C Sharp](MS_CSharp)
- [VB.NET](MS_VBNET)（[VB 6.0](MS_VB6) / [VB ⇔ C Sharp 変換](MS_VBToCSharpConversion)）
  - [VB6.0からVB（.NET）へのコンバージョン](MS_VB6ToVBNETConversion)
- [F Sharp](MS_FSharp)
- [VC++](MS_VCPlusPlus)

#### 開発ツール

- [開発ツール](MS_DevelopmentTools)
  - [Visual Studio](MS_VisualStudio)
  - [Visual Studio Code](MS_VisualStudioCode)
- [VS系コンテンツ](MS_VisualStudioContents)（技術選定の比較）
- [.NET config](MS_DotNetConfig)（[.NET Core config](MS_DotNetCoreConfig)）
- [データアクセスのいろいろ](MS_DataAccessTopics)
  - 基本
    - [SQL](MS_SQL)（[再帰クエリ](MS_RecursiveQuery)） / [ストアド プロシージャ](MS_StoredProcedure)
    - [ADO.NET](MS_ADONET)（[DataAdapter](MS_DataAdapter) / [TableAdapter](MS_TableAdapter)）
    - [データプロバイダ](MS_DataProvider)
      - [ADO.NETデータプロバイダ](MS_ADONETDataProvider)（[接続文字列](MS_ADONETConnectionString)） / [ADO.NET以外のデータプロバイダ](MS_NonADONETDataProvider)
  - O/R マッピング
    - [LINQ](MS_LINQ)
    - [Entity Framework](MS_EntityFramework)（[EF Core](MS_EntityFrameworkCore) / [懸念](MS_EntityFrameworkConcerns) / [調査](MS_EntityFrameworkResearch)）
    - [Dapper](MS_Dapper) / [AutoMapper](MS_AutoMapper)
    - [ADO.NET vs ORM (Entity Framework, Dapper)](MS_ADONETVsORM)
  - トランザクション
    - [MS-DTC](MS_MSDTC) / [TransactionScope](MS_TransactionScope)
  - [大量データの処理方式](MS_LargeDataProcessing)
    - [(1) バイト・ストリーム](MS_LargeDataProcessing1) / [(2) メモリとステートメント性能](MS_LargeDataProcessing2) / [(3) データストア](MS_LargeDataProcessing3)
  - [データ連携](MS_DataIntegration) / [クロスDB対応](MS_CrossDBSupport)
  - 環境構築
    - [Oracle11gXE + ODP.NET Managed Driver](MS_Oracle11gXEODPNET) / [PostgreSQL + NpgSql](MS_PostgreSQLNpgsql)
- [クラウド系開発](MS_CloudDevelopment)
- [IoT](MS_IoT)
- [その他、開発の色々](MS_MiscDevelopmentTopics)
  - [非同期処理](MS_AsynchronousProcessing)
  - [マネージドコードとアンマネージドコードのブリッジ](MS_ManagedUnmanagedBridge)
  - [技術文書中での Shall / Should / May](MS_ShallShouldMay)

#### [デスクトップ・アプリ](MS_DesktopApplications)（UIサブシステム）

- [Windows Forms](MS_WindowsForms)
- [WPF/Silverlight](MS_WPFSilverlight)（XAML based UI）
  - [WPF](MS_WPF)（[WPFの機能](MS_WPFFeatures)） / [Silverlight](MS_Silverlight) / [XAML](MS_XAML)
  - [Windows Form vs WPF](MS_WindowsFormsVsWPF)
- [Windowsストアアプリ](MS_WindowsStoreApp) / [UWP](MS_UWP)
  - [Windows App SDK](MS_WindowsAppSDK)（WinUI 3） / [Desktop Bridge](MS_DesktopBridge)
- [Xamarin](MS_Xamarin)（[Xamarin.Forms](MS_XamarinForms)） / [Uno Platform](MS_UnoPlatform) / [.NET MAUI](MS_DotNetMAUI)
- [COM](MS_COM)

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
- [ASP.NET Web Forms vs ASP.NET MVC](MS_ASPNETWebFormsVsMVC)
- [ASP.NETの状態管理方式](MS_ASPNETStateManagement)
  - [ASP.NET Session](MS_ASPNETSession) / [ASP.NET ViewState](MS_ASPNETViewState)
- [OWIN](MS_OWIN)
- [ASP.NET Coreへの移行](MS_MigrationToASPNETCore)

#### 暗号・配付

- [暗号化アルゴリズム](MS_EncryptionAlgorithms)
  - [.NETの署名・暗号化アルゴリズム](MS_DotNetCryptoAlgorithms)
  - [XML署名・暗号](MS_XMLSignatureEncryption)
  - [BouncyCastle](MS_BouncyCastle)
- [プログラムの配付技術](MS_SoftwareDeploymentTechnology)
  - [ClickOnce](MS_ClickOnce) / [XBAP](MS_XBAP)
  - [Microsoft Windows Installer](MS_WindowsInstaller)

### （ソフトウェアの）[テスト](MS_Testing)

- テストのポイント
  - [単体・結合テスト方式](MS_UnitAndIntegrationTestMethods)
  - [使用APIの一覧、関数コールグラフ、単体テストのエビデンス](MS_ApiListCallGraphAndTestEvidence)
  - [負荷テストのポイント](MS_LoadTestingPoints)
  - [脆弱性対策のポイント](MS_VulnerabilityCountermeasurePoints)
    - [ネットワーク脆弱性対策](MS_NetworkVulnerabilityCountermeasures)
    - [Webアプリケーション脆弱性対策](MS_WebAppVulnerabilityCountermeasures)
    - [CSRF(XSRF)対策の実装方針](MS_CSRFCountermeasures)
  - [Azure上でのテスト](MS_TestingOnAzure)
- 移行関係
  - [異種環境への移行時のテスト・ポリシー](MS_CrossPlatformMigrationTestPolicy)
  - [クラスライブラリのバージョンアップ時のライブラリ利用者側のテスト](MS_LibraryUpgradeConsumerTesting)
- [テスト自動化](MS_TestAutomation)
  - [テスティング・フレームワーク](MS_TestingFrameworks)
    - [NUnit](MS_NUnit) / [OpenCover](MS_OpenCover)
    - [StyleCop](MS_StyleCop) / [FxCop](MS_FxCop)
  - [UI Automation](MS_UIAutomation)
  - [Apache JMeter](MS_ApacheJMeter)
    - [Jmeter用語](MS_JMeterTerminology)
    - [Jmeterのインストール](MS_JMeterInstallation)
    - [JmeterによるWebアプリの負荷テスト](MS_JMeterWebAppLoadTest)
    - [Jmeterによる3層C/Sの負荷テスト](MS_JMeter3TierLoadTest)
    - [Jmeterによる可変値の追跡](MS_JMeterVariableTracking)
    - [Jmeterの正規表現](MS_JMeterRegex)
    - [Jmeterの結果のレポーティング](MS_JMeterReporting)
- [CI/CD](MS_CICD)
  - [CI](MS_CI) / [CD](MS_CD)
  - [CI/CD パイプライン](MS_CICDPipeline)
  - [コンテナのチェーン](MS_ContainerChain)
  - [ビルド](MS_Build)
  - [Jenkins](MS_Jenkins) / [GitLab](MS_GitLab)
  - [SVN vs Git vs TFS](MS_SVNvsGitvsTFS)
  - [Visual Studio App Center](MS_VisualStudioAppCenter)
  - [クラウド・インフラ自動化](MS_CloudInfraAutomation)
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
  - [Office 365（Microsoft 365）](MS_Office365)
  - [Visual Basic for Applications (VBA)](MS_VBA)
  - [Office サーバー サイド オートメーション](MS_OfficeServerSideAutomation)
  - [Excel、Excel VBA](MS_ExcelAndExcelVBA)
  - [Access、Access VBA](MS_AccessAndAccessVBA)
- [Copilot](MS_Copilot)
- リモワ・動画関連（[事務とかOfficeとかのトピック](MS_OfficeAndClericalTopics) 内）

### その他

- [セキュリティ（インデックス）](MS_Security)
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
