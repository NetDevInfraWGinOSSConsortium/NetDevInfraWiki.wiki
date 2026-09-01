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
- [デザイン・パターン](MS_DesignPatterns)

### [トラブルシュート](MS_Troubleshooting)

- [あるある](MS_CommonPitfalls)
- 障害関連
  - [障害発生時の分析](MS_FailureAnalysis)
    - [因果関係の分析例](MS_CausalAnalysisExamples)
  - [ダンプの概要](MS_DumpOverview)
  - [ログの収集](MS_LogCollection)（[LogParser](MS_LogParser)）
- 性能関連
  - [初回が遅い！](MS_SlowFirstRequest)
  - [メモリ リーク](MS_MemoryLeak)
  - [OSのフリーズ](MS_OSFreeze)
- ネットワーク
  - [Windowsネットワークの基礎知識、設定・トラブルシュート](MS_WindowsNetworkTroubleshooting)
  - [ネットワークの基礎編](MS_NetworkBasics)
  - [Windowsネットワーク編](MS_WindowsNetworking)
  - [監視・パケット解析編](MS_NetworkMonitoringAndPacketAnalysis)（[Wiresharkの操作方法](MS_WiresharkUsage)）
- ツール
  - [障害対応に使用するツールの一覧](MS_TroubleshootingToolsList)
  - [ダンプ取得に使用するツールの一覧](MS_DumpCollectionToolsList)
- WWWブラウザ
  - [IE、WWWブラウザのいろいろ](MS_WebBrowsers)
  - [WWWブラウザのメモリ・リーク](MS_BrowserMemoryLeak)

### [インフラストラクチャ](MS_Infrastructure)

#### OS

- [Windows](MS_Windows)
  - [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)（[IME](MS_IME)）
    - [ファイルシステム](MS_FileSystem)
      - [ファイル・サイズとディスク使用領域の不一致](MS_FileSizeVsDiskUsage)
      - [ファイルやパスの文字列長と文字コードの問題](MS_PathLengthAndEncoding)
    - [Windowsのライセンス](MS_WindowsLicense)
      - [CAL](MS_CAL) / [サーバ・ライセンス](MS_ServerLicense) / [ライセンス・プログラム](MS_LicensingProgram)
      - [Windowsクライアントのサーバー機能](MS_WindowsClientServerFeatures)
    - [WSUS](MS_WSUS)
    - [Windows 10のパッケージ・マネージャ](MS_WindowsPackageManager)
  - [Windows OSの機能とロール](MS_WindowsOSFeaturesAndRoles)（[機能と役割](MS_FeaturesAndRoles)）
    - [マイクロソフト管理コンソール（MMC）](MS_MMC)
    - [Microsoft Web Platform Installer](MS_WebPlatformInstaller)
  - [Windows 自動パラメタとチューニング](MS_WindowsAutoTuning) / [Windowsの帯域制御](MS_WindowsBandwidthControl)
  - [セーフモードで起動](MS_SafeMode)
  - [シェル](MS_Shell)（[コマンド プロンプト](MS_CMD) / [PowerShell](MS_PowerShell) / [Windows Terminal](MS_WindowsTerminal)）
    - [Windows shell](MS_WindowsShell) / [Windows Explorer](MS_WindowsExplorer)
    - [PowerShell オブジェクトベースのシェル](MS_PowerShellObjectBasedShell)
    - [PowerShell プロバイダとドライブ](MS_PowerShellProvider)
    - [PowerShell Module vs Snapin](MS_PowerShellModuleVsSnapin) / [PowerShell Cmdletの作り方](MS_PowerShellCmdlet)
    - [PowerShellのPS1ファイルの作成と実行](MS_PowerShellPS1File)
    - [PowerShell Core](MS_PowerShellCore) / [PowerShell ISE](MS_PowerShellISE)
    - [PowerShellをリモートコンピューターで実行](MS_PowerShellRemoting)
    - [スクリプティング](MS_Scripting)（[BAT](MS_BAT) / [VBS](MS_VBS) / [WSH](MS_WSH) / [Bash](MS_Bash) / [Python on Windows](MS_PythonOnWindows)）
    - [自作CUI（CLI）の話](MS_BuildingYourOwnCLI)（[Sharprompt](MS_CLISharprompt) / [System.CommandLine](MS_CLISystemCommandLine)）
  - [メモリ管理](MS_MemoryManagement)
  - [ウィンドウ メッセージ](MS_WindowMessage)（[SendMessage](MS_SendMessage) / [PostMessage](MS_PostMessage)）
    - [Windowを前面に出す](MS_BringWindowToFront)
  - [GDI](MS_GDI)
  - [DFS](MS_DFS) / [robocopy](MS_Robocopy)
  - [組み込み系のWindowsを調査](MS_EmbeddedWindows)
    - [Windows CE](MS_WindowsCE) / [Windows Embedded](MS_WindowsEmbedded)
    - [Windows Mobile](MS_WindowsMobile) / [Windows Phone](MS_WindowsPhone)
    - [Windows 10 IoT](MS_Windows10IoT) > [Windows 10 IoT Core](MS_Windows10IoTCore)
    - [.NET Micro Framework](MS_DotNetMicroFramework) / [TinyCLR OS](MS_TinyCLROS)
- [Linux](MS_Linux)
  - [Windows上のLinux](MS_LinuxOnWindows)
  - [Linuxサブシステム](MS_LinuxSubsystem)（[WSL](MS_WSL) > [WSL → WSL2](MS_WSLToWSL2) > [WSLg](MS_WSLg)）
    - [WSLでのWindowsとLinuxの相互運用](MS_WSLInterop) / [WindowsとWSL間の接続](MS_WindowsWSLConnection)
  - [SSH](MS_SSH)
    - [OpenSSH](MS_OpenSSH) / [Tera Term](MS_TeraTerm) / [RLogin](MS_RLogin) / [KiTTY(PuTTY)](MS_KiTTYPuTTY)
    - [PuTTY](MS_PuTTY)
- リモート デスクトップ
  - [リモートデスクトップサービス（旧ターミナルサービス）](MS_RemoteDesktopServices)
    - [リモート デスクトップ ライセンス](MS_RDLicensing) / [リモート デスクトップ ゲートウェイ](MS_RDGateway)
    - [リモート デスクトップ Webアクセス](MS_RDWebAccess) / [リモート デスクトップ接続ブローカー](MS_RDConnectionBroker)
    - [RemoteApp](MS_RemoteApp)
  - [RDP](MS_RDP)
- サービス・タスク
  - [Windowsサービス](MS_WindowsService) / [SCM](MS_SCM)
  - [サービス・タスク系のいろいろ](MS_ServiceAndTaskTopics)
  - [サービス・タスク系のアカウント問題](MS_ServiceAndTaskAccountIssues)
- [IIS](MS_IIS)
  - [IISの動作モデル](MS_IISOperationModel) / [IIS config](MS_IISConfig)
  - [アプリケーションプール](MS_ApplicationPool)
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
    - [JSONを送受信するRESTサービスを作成する方法](MS_JSONSendReceiveRestService)（改称の案内）
  - [CBOR](MS_CBOR)（[PeterO.Cbor](MS_PeterOCbor) / [Dahomey.Cbor](MS_DahomeyCbor)）
- [Cookie](MS_Cookie)（[Intelligent Tracking Prevention (ITP)](MS_IntelligentTrackingPrevention)）
- [セキュリティ強化のHTTPヘッダ](MS_SecurityHTTPHeaders)（[Content-Security-Policy](MS_ContentSecurityPolicy)）
- [IoT関連の通信プロトコル](MS_IoTCommunicationProtocols)
- [RabbitMQ](MS_RabbitMQ)（AMQP） / [Mosquitto](MS_Mosquitto)（MQTT）

#### アカウントと認証

- [アカウント](MS_Account)（[ローカル](MS_LocalAccount) / [ドメイン](MS_DomainAccount) / [グループ](MS_Group) / [ACL・ACE](MS_ACLandACE)）
- [認証基盤](MS_AuthenticationInfrastructure)
  - [ケルベロス認証](MS_KerberosAuthentication)
  - [クレームベース認証](MS_ClaimsBasedAuthentication)（[パススルー認証](MS_PassThroughAuthentication)）
    - [SAML](MS_SAML)
    - [JWT](MS_JWT)（[JWS](MS_JWS) / [JWE](MS_JWE) / [JWK](MS_JWK) / [JWA](MS_JWA)）
      - [COSE](MS_COSE)（[CBOR](MS_CBOR)版） / [CWT](MS_CWT)
      - [jose-jwt](MS_JoseJwt)（ライブラリ）
    - [OpenID / OAuth / OpenID Connect](MS_OpenIDOAuth)
      - [OAuth / OpenID Connectによる課題解決](MS_OAuthOIDCProblemSolving)
      - [OAuth](MS_OAuth)（[1.0](MS_OAuth10) / [2.0](MS_OAuth20) / [2.1](MS_OAuth21)）
      - [OAuth PKCE](MS_OAuthPKCE)（[Authorization Code Grant Flow with PKCE](MS_AuthCodeGrantFlowWithPKCE)） / [OAuth 2.0 のトークン](MS_OAuth20Tokens) / [OAuth 2.0 拡張](MS_OAuth20Extensions)
        - [OAuth2.0 Proof of Possession](MS_OAuthPoP)（[mTLS](MS_OAuthMTLS) / [Token Binding](MS_OAuthTokenBinding)）
        - [Resource Indicators for OAuth 2.0](MS_ResourceIndicators)
        - [JWT bearer token authorizationグラント種別](MS_JWTBearerGrant)
        - [Transactional Authorization(XYZ)](MS_TransactionalAuthorization)
        - [OAuth 2.0 Device Flow](MS_OAuthDeviceFlow)（→ [Device Authorization Grant](MS_DeviceAuthorizationGrant)）
      - [OAuth 2.0 セキュリティ関連トピック](MS_OAuthSecurityTopics)
        - [OAuth 2.0 Threat Model and Security Considerations](MS_OAuthThreatModel)
          - 脅威モデル：[Role](MS_OAuthThreatModelRole) / [Flow](MS_OAuthThreatModelFlow) / [Access](MS_OAuthThreatModelAccess)
            - Flow 毎：[Authorization code](MS_OAuthThreatModelAuthCodeFlow) / [Implicit](MS_OAuthThreatModelImplicitFlow) / [ROPC](MS_OAuthThreatModelROPCFlow)
          - セキュリティ考慮事項：[General](MS_OAuthSecurityConsiderationsGeneral) / [Role](MS_OAuthSecurityConsiderationsRole)
        - [OAuth 2.0 Security Best Current Practice](MS_OAuthSecurityBCP)
        - [UserAgentでOAuth2のTokenを取得するベスト・プラクティス](MS_UserAgentOAuthBestPractice)
        - [JWTのコンテキストで何故かSessionとかCookieとか](MS_JWTSessionCookie)
        - [OAuthによる外部ログイン（認証）の研究](MS_OAuthExternalLoginResearch)
      - [OpenID](MS_OpenID) / [OpenID Connect](MS_OpenIDConnect)
        - [IDトークン](MS_OIDCIDToken) / [Requestオブジェクト](MS_OIDCRequestObject)
        - [暗号関連](MS_OIDCCrypto) / [クライアント認証](MS_OIDCClientAuth)
        - [ユーザー属性クレーム関連](MS_OIDCUserInfoClaims)
        - [Discovery](MS_OIDCDiscovery) / [Dynamic Client Registration](MS_OIDCDynamicClientRegistration)
        - [Self-Issued OP](MS_OIDCSelfIssuedOP)
        - [Authentication Context Class Reference](MS_OIDCAuthenticationContextClassReference)
        - [OpenID Connect for Identity Assurance](MS_OIDCIdentityAssurance)
      - 個別仕様
        - [OAuth 2.0 Form Post Response Mode](MS_OAuth20FormPostResponseMode)
        - [OAuth 2.0 Multiple Response Type Encoding Practices](MS_MultipleResponseType)
        - [OAuth 2.0 Token Introspection](MS_TokenIntrospection) / [Token Revocation](MS_TokenRevocation)
        - [OAuth 2.0 for Native Apps](MS_OAuthForNativeApps) / [Device Authorization Grant](MS_DeviceAuthorizationGrant)
        - [OAuth 2.0 for Browser-Based Apps](MS_OAuthForBrowserBasedApps) / [AppAuth](MS_AppAuth)
        - [CIBA](MS_CIBA)
        - [JAR](MS_JAR)（認可リクエストの署名） / [JARM](MS_JARM)（認可レスポンスの署名）
        - [OAuth2.0 DPoP](MS_OAuthDPoP) / [Token Binding](MS_TokenBinding)
      - [Financial API (FAPI)](MS_FAPI)（[Part 1](MS_FAPIPart1) / [Part 2](MS_FAPIPart2)）
  - [FIDO](MS_FIDO) / [生体認証](MS_BiometricAuthentication) / [ワンタイム・パスワード](MS_OneTimePassword)
    - [Web Authentication API](MS_WebAuthenticationAPI)（[旧](MS_WebAuthenticationAPIOld)）
      - [WebAuthnを実装する。](MS_WebAuthnImplementation) / [fido2-net-lib](MS_Fido2NetLib)
      - [2FAのUserExperience](MS_2FAUserExperience) / [PasswordlessのUserExperience](MS_PasswordlessUserExperience)
    - [Microsoft Passport](MS_MicrosoftPassport)
      - [Windows Hello for Business](MS_WindowsHelloForBusiness)
      - [Windows.Security.Credentials](MS_WindowsSecurityCredentials)
- [証明書](MS_Certificate) / [PKI](MS_PKI) / [SSL/TLS](MS_SSLTLS)
  - [ASP.NET＋クライアント証明書](MS_ASPNETClientCert)
- [ディレクトリ サービス](MS_DirectoryService)
  - [Active Directory](MS_ActiveDirectory) > [ドメイン サービス (AD DS)](MS_ADDS)
  - [グループ ポリシー](MS_GroupPolicy)
- [Microsoft Entra ID（Azure Active Directory）](MS_AzureActiveDirectory)（[Azure Active Directory](MS_AzureAD)）

#### その他

- [プロダクト](MS_Products)
  - [SharePoint](MS_SharePoint) / [Exchange](MS_Exchange)
  - [SQL Server](MS_SQLServer)
    - [SQL Server のバージョン](MS_SQLServerVersions) / [SQL Server のエディション](MS_SQLServerEditions)（[SQL Server Express](MS_SQLServerExpress)） / [SQL Server のアップグレードと移行](MS_SQLServerUpgradeMigration)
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
      - [SSMS](MS_SSMS) / [SSIS](MS_SSIS) / [SSRS](MS_SSRS)（[ReportViewer](MS_ReportViewer)） / [SSAS](MS_SSAS)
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
      - [Azureの仮想ネットワーク](MS_AzureVirtualNetwork)（[VNETに接続する。](MS_ConnectToVNet)）
        - [Azureのサブネッティング](MS_AzureSubnetting) / [AzureのDNS](MS_AzureDNS)
        - [Azure Bastion](MS_AzureBastion)
      - VNET への接続
        - [Azure ExpressRoute](MS_AzureExpressRoute) / [Azure Peering Service](MS_AzurePeeringService)
        - [仮想ネットワーク ピアリング](MS_AzureVNetPeering)
        - [Azure Private Link](MS_AzurePrivateLink) / [Azure Private Endpoint](MS_AzurePrivateEndpoint)
        - [OA-LANとAzureのVNETの分離](MS_OALANAndAzureVNet)
          - [Azure Virtual Desktop（AVD）](MS_AzureVirtualDesktop)（[Windows Virtual Desktop（WVD）](MS_WindowsVirtualDesktop)）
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
          - [AKSをセキュアに利用する構築デモ](MS_AKSSecureDemo)（[コピペ用](MS_AKSSecureDemoCopy)）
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
        - [Azure HDInsight](MS_AzureHDInsight) / [Azure Databricks](MS_AzureDatabricks)（[チュートリアル](MS_AzureDatabricksTutorial) / [Notebook](MS_AzureDatabricksNotebook)）
        - [Azure Data Factory](MS_AzureDataFactory) / [Azure Stream Analytics](MS_AzureStreamAnalytics) / [Elastic on Azure](MS_ElasticOnAzure)
        - [.NET for Apache Spark](MS_DotNetForApacheSpark)（[チュートリアル](MS_DotNetForApacheSparkTutorial) / [データ接続](MS_DotNetForApacheSparkDataAccess) / [SQL](MS_DotNetForApacheSparkSQL)）
      - [AzureのBI系サービス](MS_AzureBIServices)
        - [Azure Synapse](MS_AzureSynapse) / [Azure Data Explorer](MS_AzureDataExplorer)
        - [Power BI](MS_PowerBI)
      - [AzureのAI系サービス](MS_AzureAIServices)
        - [Azure Machine Learning](MS_AzureMachineLearning)（[チュートリアル](MS_AzureMachineLearningTutorial) / [アルゴリズム・モデル](MS_AzureMachineLearningAlgorithms) / [モデルのデプロイ](MS_AzureMachineLearningDeploy)）
        - [Azure Cognitive Services](MS_AzureCognitiveServices)（[LUIS](MS_AzureLUIS)） / [Microsoft Cognitive Services](MS_MicrosoftCognitiveServices)
        - [Azure Applied AI Services](MS_AzureAppliedAIServices) / [Azure AI インフラストラクチャ](MS_AzureAIInfrastructure)
        - [Azure DSVM / DLVM](MS_AzureDSVM) / [AzureのNotebook](MS_AzureNotebook)
        - [Azure OpenAI Service](MS_AzureOpenAIService)
        - [ML.NET](MS_MLNET) / [Microsoft Bot Framework](MS_BotFramework) / [Bing Search API](MS_BingSearchAPI)
        - 資格：[Azure AI 資格（AI-900）](MS_AzureAI900) / [Azure AI 資格（AI-102）](MS_AzureAI102)（[対策](MS_AzureAI102Prep)）
    - [Azureのメッセージング・サービス](MS_AzureMessagingServices)
      - [Azure Event Hubs](MS_AzureEventHubs)（[チュートリアル](MS_AzureEventHubsTutorial) / [Kafka .NET クライアント](MS_KafkaDotNetClient)）
      - [Azure Event Grid](MS_AzureEventGrid) / [Azure Service Bus](MS_AzureServiceBus)
    - [Microsoft Azure IoT](MS_AzureIoT)
      - [Azure IoT Hub](MS_AzureIoTHub)（[チュートリアル](MS_AzureIoTHubTutorial)） / [Azure IoT Edge](MS_AzureIoTEdge)（[チュートリアル](MS_AzureIoTEdgeTutorial)）
      - [Azure IoT Hub DPS](MS_AzureIoTHubDPS) / [Azure IoT Central](MS_AzureIoTCentral)（[チュートリアル](MS_AzureIoTCentralTutorial)）
      - [Azure Time Series Insights](MS_AzureTimeSeriesInsights)
      - [Azure Digital Twins](MS_AzureDigitalTwins)
      - [Azure Sphere](MS_AzureSphere)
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
    - [Hyper-V 高可用性オプション](MS_HyperVHighAvailability)
      - [Hyper-V ライブ・マイグレーション](MS_HyperVLiveMigration)
    - [Hyper-V NICの推奨構成](MS_HyperVNICConfig)
    - [VHD](MS_VHD)（[VHD boot](MS_VHDBoot)）
  - [System Center](MS_SystemCenter)（[SCVMM 機能一覧](MS_SCVMMFeatures)）
  - [コンテナ技術](MS_ContainerTechnology)
    - [Docker for Windows](MS_DockerForWindows) / [Docker Desktop for Windows](MS_DockerDesktopForWindows)
    - [Rancher Desktop for Windows](MS_RancherDesktop) / [Podman Desktop for Windows](MS_PodmanDesktop)
    - [Windows Serverコンテナ](MS_WindowsServerContainer) / [Hyper-V コンテナ](MS_HyperVContainer)
    - [Nano Server](MS_NanoServer) / [Server Core](MS_ServerCore)
    - [Docker for Windowsのネットワーク設定](MS_DockerForWindowsNetwork)
    - [Visual Studio Tools for Docker](MS_VSToolsForDocker) / [Visual Studio Kubernetes Tools](MS_VSKubernetesTools)
    - [Visual Studio Code Docker extension](MS_VSCodeDockerExtension)
    - [.NET CoreのDockerfile](MS_DotNetCoreDockerfile)
- [冗長化アーキテクチャ](MS_RedundancyArchitecture)
  - [NLB](MS_NLB) / [MSCS/WSFC](MS_MSCSWSFC)
  - [NLB？MSCS/WSFC？](MS_NLBvsMSCSWSFC)
  - [Application Request Routing (ARR)](MS_ARR)（L7 負荷分散）
  - [ローリング・アップグレード](MS_RollingUpgrade)
- [バックアップのいろいろ](MS_BackupVariations)
  - [Windows Server のバックアップ](MS_WindowsServerBackup)
  - [SharePoint のバックアップ](MS_SharePointBackup)
  - [SQL Server のバックアップ](MS_SQLServerBackup)
- [ウィルススキャン](MS_VirusScanning)

### [プログラミング](MS_Programming)

- [リーダブルコード](MS_ReadableCode)

- [Visual Basic](MS_VisualBasic)
- [.NET開発](MS_DotNetDevelopment)

#### .NETランタイム

- [.NET Framework](MS_DotNetFramework)
- [.NET Core](MS_DotNetCore)（[.NET 5](MS_DotNet5) / [.NET 6](MS_DotNet6) / [.NET 8](MS_DotNet8)）
  - [.NET Coreの開発](MS_DotNetCoreDevelopment) / [.NET Coreのデプロイ](MS_DotNetCoreDeployment)
    - [WSL上での.NET Core開発](MS_DotNetCoreOnWSL)
  - [.NET CoreのDockerコンテナ化](MS_DotNetCoreDockerization) / [.NETアプリをコンテナにデプロイ](MS_DeployDotNetAppToContainer)
  - [dotnetコマンド](MS_DotNetCommand)
- [.NETのクロスプラットフォーム対応](MS_DotNetCrossPlatform)
- [.NET 10](MS_DotNet10)
- [.NET Standard](MS_DotNetStandard)
- 移行
  - [.NET Standardへの移行](MS_MigrationToDotNetStandard)
  - [.NET Coreへの移行](MS_MigrationToDotNetCore) / [.NET 5への移行](MS_MigrationToDotNet5)
    - [Windows Desktop Packsへの移行](MS_MigrationToWindowsDesktopPacks)
  - [.NET 6への移行](MS_MigrationToDotNet6) / [.NET 8への移行](MS_MigrationToDotNet8) / [.NET 10への移行](MS_MigrationToDotNet10)
  - [.NETバージョンアップ](MS_DotNetVersionUpgrade)
  - [64bit対応](MS_Support64bit)
- [Mono](MS_Mono)
- [ReadyToRun + Tiered Compilation](MS_ReadyToRunAndTieredCompilation)

#### [.NET言語](MS_DotNetLanguages)

- [C Sharp](MS_CSharp)（[C Sharpオンライン・エディター](MS_CSharpOnlineEditor)）
- [VB.NET](MS_VBNET)（[VB 6.0](MS_VB6) / [VB ⇔ C Sharp 変換](MS_VBToCSharpConversion)）
  - [VB6.0からVB（.NET）へのコンバージョン](MS_VB6ToVBNETConversion)
    - [VB6→VB.NET移行 FAQ](MS_VB6ToVBNETFAQ)
- [F Sharp](MS_FSharp)
- [VC++](MS_VCPlusPlus)

#### 開発ツール

- [開発ツール](MS_DevelopmentTools)
  - [Visual Studio](MS_VisualStudio)
  - [Visual Studio Code](MS_VisualStudioCode)
    - [CSharp for Visual Studio Code](MS_CSharpForVSCode) / [Python for Visual Studio Code](MS_PythonForVSCode)
    - [OmniSharp](MS_OmniSharp)
  - [Windows App Development CLI（winapp CLI）](MS_WinAppCLI)
    - [Dart・Flutter for Visual Studio Code](MS_DartFlutterForVSCode)
  - [Sharp Develop](MS_SharpDevelop) / [Mono Develop](MS_MonoDevelop) / [Xamarin Studio](MS_XamarinStudio)
  - [Visual Studio for Mac](MS_VisualStudioForMac) / [Express関連](MS_VisualStudioExpress)
  - [Visual Studio＋Apache Cordova](MS_VSApacheCordova) / [Visual Studio＋Monaca](MS_VSMonaca)
    - [Visual Studio Tools for Apache Cordova](MS_VSToolsForApacheCordova) / [Cordova Tools Extension](MS_CordovaToolsExtension)
  - [Visual Studio Kubernetes Tools](MS_VSKubernetesTools)
  - [GitHub Copilot Coding Agent](MS_GitHubCopilotCodingAgent)
  - [SVN vs Git vs TFS](MS_SVNvsGitvsTFS)
- [開発支援ツール](MS_DevelopmentSupportTools)
  - [開発支援ツールの種類](MS_DevelopmentSupportToolTypes) / [開発支援ツールの自動生成方式](MS_DevSupportToolCodeGen)
  - [フレームワークの機能について。](MS_FrameworkFeatures)
    - [マルチプル・イベントとマルチキャスト・イベント](MS_MultipleAndMulticastEvents)
- [VS系コンテンツ](MS_VisualStudioContents)（技術選定の比較）
  - [ネイティブ vs SPA](MS_NativeVsSPA) / [ネイティブ vs クロスプラットフォーム](MS_NativeVsCrossPlatform)
- ビルドとパッケージ
  - [.NETコンパイラ](MS_DotNetCompiler) / [MSBuild](MS_MSBuild)（[error MSB4019](MS_MSBuildMSB4019)）
  - [NuGet](MS_NuGet)
    - [NuGet を使用したパッケージ管理](MS_NuGetPackageManagement)（[依存関係が増えすぎる問題](MS_NuGetDependencyBloat)）
    - [NuGetパッケージの開発と公開](MS_NuGetPackageDevelopment) / [プライベート・リポジトリ](MS_NuGetPrivateRepository)
    - [NuGetパッケージのデバッグ](MS_NuGetPackageDebugging) / [プレリリース版](MS_NuGetPrerelease)
  - [VSソリューション プロジェクトの構成検討](MS_VSSolutionStructure)
  - [パッケージ名と名前空間の違い](MS_PackageNameVsNamespace)
  - [ビルド環境と開発環境のソースファイルパスを一致させる（PDB）。](MS_PDBSourcePath)
  - [.NET Aspire](MS_DotNetAspire)
  - ビルド エラー集
    - NuGet 系: [MSB3086](MS_NuGetMSB3086) / [MSB4036](MS_NuGetMSB4036) / [MSB3247](MS_NuGetMSB3247) / [higher version](MS_NuGetHigherVersion) / [CS0246](MS_NuGetCS0246) / [NU1605](MS_NuGetNU1605)
    - MSBuild 系: [CS0012](MS_MSBuildCS0012) / [CS1519](MS_MSBuildCS1519) / [MSB4019](MS_MSBuildMSB4019) / [DefineConstants](MS_MSBuildDefineConstants) / [mark of the web](MS_MSBuildMarkOfTheWeb)
- [アセンブリ](MS_Assembly)（[.NETアセンブリ](MS_DotNetAssembly) / [バージョン情報](MS_DotNetAssemblyVersion)）
  - [ターゲット フレームワークのバージョン](MS_TargetFrameworkVersion)（[targetFrameworkの確認方法](MS_DotNetAssemblyTargetFramework)）
  - [アプリケーション ドメイン](MS_ApplicationDomain)
- [デプロイ](MS_Deploy)（[プリコンパイル](MS_Precompile)）
- [.NET config](MS_DotNetConfig)（[.NET Core config](MS_DotNetCoreConfig)）
- [データアクセスのいろいろ](MS_DataAccessTopics)
  - 基本
    - [SQL](MS_SQL)（[再帰クエリ](MS_RecursiveQuery)） / [ストアド プロシージャ](MS_StoredProcedure)
    - [ADO.NET](MS_ADONET)（[DataAdapter](MS_DataAdapter) / [TableAdapter](MS_TableAdapter)）
    - [データプロバイダ](MS_DataProvider)
      - [ADO.NETデータプロバイダ](MS_ADONETDataProvider)（[接続文字列](MS_ADONETConnectionString)） / [ADO.NET以外のデータプロバイダ](MS_NonADONETDataProvider)
        - [MySQL + Connector/NET](MS_MySQLConnectorNET)
  - O/R マッピング
    - [LINQ](MS_LINQ)
    - [Entity Framework](MS_EntityFramework)（[EF Core](MS_EntityFrameworkCore) / [懸念](MS_EntityFrameworkConcerns) / [調査](MS_EntityFrameworkResearch)）
    - [Dapper](MS_Dapper) / [AutoMapper](MS_AutoMapper)
    - [ADO.NET vs ORM (Entity Framework, Dapper)](MS_ADONETVsORM)
  - トランザクション
    - [MS-DTC](MS_MSDTC) / [TransactionScope](MS_TransactionScope)
  - [大量データの処理方式](MS_LargeDataProcessing)
    - [(1) バイト・ストリーム](MS_LargeDataProcessing1) / [(2) メモリとステートメント性能](MS_LargeDataProcessing2) / [(3) データストア](MS_LargeDataProcessing3)
    - [.NETでバッチは書けるか？](MS_DotNetBatch)
  - [データ連携](MS_DataIntegration) / [クロスDB対応](MS_CrossDBSupport)
  - 環境構築
    - [Oracle11gXE + ODP.NET Managed Driver](MS_Oracle11gXEODPNET) / [PostgreSQL + NpgSql](MS_PostgreSQLNpgsql)
- [クラウド系開発](MS_CloudDevelopment)
- [IoT](MS_IoT)
  - [.NET On Rasbian](MS_DotNetOnRaspbian)
    - [Mono On Rasbian](MS_MonoOnRaspbian) / [.NET Core On Rasbian](MS_DotNetCoreOnRaspbian)
- .NETの言語機能・基盤ライブラリ
  - [ラムダ式って](MS_LambdaExpression) / [式木（Expression Tree）](MS_ExpressionTree) / [拡張メソッド](MS_ExtensionMethods)
  - [列挙型(Enum)の定義](MS_EnumDefinition)
  - [.NET の Reflection](MS_DotNetReflection) / [System.Reflection.Emit](MS_SystemReflectionEmit) / [動的言語ランタイム (DLR)](MS_DLR)
  - [.NET の Serialize](MS_DotNetSerialize)
- [IoC、AOP → DI → 依存性反転原則](MS_IoCAOPDI)
  - [IoC](MS_IoC) / [AOP](MS_AOP) / [依存性反転原則](MS_DependencyInversionPrinciple)
  - [DI](MS_DI)（[.NET Core における DI](MS_DotNetCoreDI) / [ASP.NET Core における DI](MS_ASPNETCoreDI)）
- [国際化対応項目](MS_InternationalizationItems)
  - [カルチャ](MS_Culture) / [リソースファイル](MS_ResourceFiles) / [文字コード](MS_CharacterEncoding)
    - [エンコーディング](MS_Encoding) / [文字のチェック方式](MS_CharacterValidation)
    - [JIS文字･漢字コード](MS_JISCharacterCode)（[JIS2004関連](MS_JIS2004)） / [Windowsの外字](MS_WindowsGaiji)
    - [アプリケーションのUnicode化](MS_ApplicationUnicodeMigration)
  - [ASP.NET の 国際化対応](MS_ASPNETI18N)（[Web Forms](MS_ASPNETWebFormsI18N) / [MVC](MS_ASPNETMVCI18N)）
  - [Windows Formsの国際化対応](MS_WindowsFormsGlobalization)
- [各種パスを取得する方法](MS_GettingVariousPaths)
  - [アプリケーションの様々なパスを取得する方法](MS_GettingApplicationPaths) / [Webサイトのパスを取得する方法](MS_GettingWebSitePaths)
- [.NETのログ](MS_DotNetLogging)（[log4net](MS_ApacheLog4net) / [NLog](MS_NLog)）
- [数値の計算方法](MS_NumericCalculation) / [帳票出力](MS_ReportOutput)
- [アップロード・ダウンロード](MS_UploadAndDownload)（[アップロード](MS_UploadTopics) / [ダウンロード](MS_DownloadTopics)）
- [プロセス間通信](MS_InterProcessCommunication) / [C10k problem](MS_C10kProblem)
- [コンポーネント技術](MS_ComponentTechnology)
  - [DLL](MS_DLL) / [COM](MS_COM) / [DLL/COMユーザ](MS_DLLandCOMUser)
  - [マーシャリング](MS_Marshaling)（[STA](MS_STA) / [MTA](MS_MTA)）
- [DLL作成手順](MS_DLLCreationSteps) / [アンマネージドコードのクロスプラットフォーム化](MS_UnmanagedCodeCrossPlatform)
- [*.configの暗号化](MS_ConfigEncryption) / [FaaS config](MS_FaaSConfig)
- [逆コンパイル・難読化](MS_DecompileAndObfuscation)
- [JavaScript](MS_JavaScript)（[TypeScript](MS_TypeScript)）
- [その他、開発の色々](MS_MiscDevelopmentTopics)
  - [非同期処理](MS_AsynchronousProcessing)
    - [async/await](MS_AsyncAwait) / [Reactive Extensions（Rx）](MS_ReactiveExtensions)
  - [正規表現](MS_RegularExpression)
  - [Grid](MS_Grid)（[ヘッダ固定方法](MS_GridHeaderFix) / [GridViewとjQGrid](MS_GridViewAndjQGrid)）
  - [IME制御](MS_IMEControl) / [CDN（Content Delivery Network）](MS_CDN)
  - [マネージドコードとアンマネージドコードのブリッジ](MS_ManagedUnmanagedBridge)
  - [技術文書中での Shall / Should / May](MS_ShallShouldMay)

#### モバイル系開発

- [モバイル系開発](MS_MobileDevelopment)
  - [ネイティブ vs ハイブリッド](MS_NativeVsHybrid) / [ネイティブ vs SPA](MS_NativeVsSPA) / [ネイティブ vs クロスプラットフォーム](MS_NativeVsCrossPlatform)
  - [.NETとスマホ](MS_DotNetAndSmartphone)（[CodePush](MS_CodePush)） / [WebAssembly](MS_WebAssembly)

#### [デスクトップ・アプリ](MS_DesktopApplications)（UIサブシステム）

- [Windows Forms](MS_WindowsForms)（[Chart コントロール](MS_ChartControl)）
- [WPF/Silverlight](MS_WPFSilverlight)（XAML based UI）
  - [WPF](MS_WPF)（[WPFの機能](MS_WPFFeatures)） / [Silverlight](MS_Silverlight) / [XAML](MS_XAML)
  - [Windows Form vs WPF](MS_WindowsFormsVsWPF)
  - [WPFのアーキテクチャ](MS_WPFArchitecture) / [WPFのコントロール](MS_WPFControls)
  - [XAMLの書き方（１）](MS_XAMLWriting1) / [XAMLの書き方（２）](MS_XAMLWriting2)
- [Windowsストアアプリ](MS_WindowsStoreApp) / [UWP](MS_UWP)
  - [Windows App SDK](MS_WindowsAppSDK)（WinUI 3） / [Desktop Bridge](MS_DesktopBridge)
- [Xamarin](MS_Xamarin)（[Xamarin.Forms](MS_XamarinForms)） / [Uno Platform](MS_UnoPlatform) / [.NET MAUI](MS_DotNetMAUI)
- [React Native for Windows](MS_ReactNativeForWindows)
- [Gtk Sharp](MS_GtkSharp)
- [COM](MS_COM)
- コントロールのカスタマイズ
  - [.NETコントロールのカスタマイズ方法](MS_DotNetControlCustomization)
  - [VSデザイナの問題](MS_VSDesignerProblem)
  - [コンストラクタで子コントロール追加すると二重追加される件](MS_DoubleAddedControls)
  - [Control.Invoke、.BeginInvoke](MS_ControlInvoke)

#### Webアプリ（UIサブシステム）

- [ASP.NET](MS_ASPNET)
  - [ASP.NET Web Forms](MS_ASPNETWebForms)（[イベント発生順](MS_ASPNETWebFormsEventOrder)）
  - [ASP.NET MVC](MS_ASPNETMVC)（[用語](MS_ASPNETMVCTerms) / [利用方法](MS_ASPNETMVCUsage)）
  - [ASP.NET Web Pages](MS_ASPNETWebPages)
  - 構成・配置
    - [ASP.NET config](MS_ASPNETConfig) / [ASP.NETの構成（Webサイト・Webアプリ）](MS_ASPNETSiteVsApp)
    - [ASP.NETの配置（Web Deploy・Web Deployパッケージ）](MS_ASPNETDeployment)
    - [ASP.NET でのアセンブリ DLL 読み込み](MS_ASPNETAssemblyLoading)
  - パイプライン
    - [HttpApplication（Global.asax）、HttpModule、HttpHandler](MS_HttpApplicationModuleHandler)
    - [IIS、ASP.NETでのHTTPメソッドの制御](MS_HTTPMethodControl)
    - [部分描画とJavaScript](MS_PartialRenderingAndJavaScript)
  - [ASP.NET の RouteConfig](MS_ASPNETRouteConfig) / [BundleConfig](MS_ASPNETBundleConfig)
  - [ASP.NET の Modernization](MS_ASPNETModernization)
    - [Web Forms](MS_ASPNETWebFormsModernization) / [MVC](MS_ASPNETMVCModernization) / [OWIN化手順](MS_OWINMigrationSteps)
    - [プロジェクト・テンプレートの変遷](MS_ASPNETTemplateHistory)
  - [*.aspx.designer.cs(vb)を生成する方法](MS_ASPXDesignerGeneration)
  - [ASP.NET MVCのWebGrid](MS_ASPNETMVCWebGrid) / [ASP.NET MVCでDataTableを使用する。](MS_ASPNETMVCDataTable)
  - [ASP.NETとSSRSの連携と認証](MS_ASPNETAndSSRS)
- [ASP.NET Core](MS_ASPNETCore)
  - [ASP.NET Core MVC](MS_ASPNETCoreMVC)
  - [ASP.NET Core Identity](MS_ASPNETCoreIdentity)
  - [ASP.NET Core における 認証](MS_ASPNETCoreAuthentication)
  - [ASP.NET Coreの開発](MS_ASPNETCoreDevelopment) / [デプロイ](MS_ASPNETCoreDeployment) / [Webサーバ](MS_ASPNETCoreWebServer)
  - [ASP.NET CoreのSession利用方法](MS_ASPNETCoreSession)（[分散キャッシュ](MS_ASPNETCoreDistributedCache) / [データ保護](MS_ASPNETCoreDataProtection)）
  - [ASP.NET Core SPAテンプレート](MS_ASPNETCoreSPATemplate)
    - [Angular](MS_ASPNETCoreAngularTemplate) / [React.js](MS_ASPNETCoreReactTemplate) / [React+Redux](MS_ASPNETCoreReactReduxTemplate)
    - [JavaScript Services](MS_JavaScriptServices)（[Node Services](MS_NodeServices) / [Spa Services](MS_SpaServices)）
    - [Visual Studio CodeによるSPA開発](MS_VSCodeSPADevelopment)
    - [Web Essentials](MS_WebEssentials) / [.esproj](MS_ESProj)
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

- [暗号化](MS_Encryption)
- [暗号化アルゴリズム](MS_EncryptionAlgorithms)
  - [RFC4949 Internet Security Glossary, Version 2](MS_RFC4949)
  - [.NETの署名・暗号化アルゴリズム](MS_DotNetCryptoAlgorithms)
  - [XML署名・暗号](MS_XMLSignatureEncryption)
  - [BouncyCastle](MS_BouncyCastle)
- [プログラムの配付技術](MS_SoftwareDeploymentTechnology)
  - [ClickOnce](MS_ClickOnce) / [XBAP](MS_XBAP)
  - [クイック実行形式（C2R）](MS_ClickToRun)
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
    - [XSS対策の実装方針](MS_XSSCountermeasures) / [SQLインジェクション対策の実装方針](MS_SQLInjectionCountermeasures)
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
    - [ビルドスクリプト](MS_BuildScript)
  - [Jenkins](MS_Jenkins)（[Jenkins構築手順](MS_JenkinsSetup)） / [GitLab](MS_GitLab)
  - [構成管理ツール](MS_ConfigurationManagementTools)
    - [SVN vs Git vs TFS](MS_SVNvsGitvsTFS)
    - [Git](MS_Git) / [OSSホスティング・サービス](MS_OSSHostingService)（[GitBucket](MS_GitBucket)）
    - [GitHub](MS_GitHub)（[GitHub Actions](MS_GitHubActions) / [GitHub CLI](MS_GitHubCLI)）
      - [GitHub Copilot](MS_GitHubCopilot) / [GitHub Copilot CLI](MS_GitHubCopilotCLI)
      - [GitHub 資格](MS_GitHubCertification)
        - [GitHub Foundations](MS_GitHubFoundations)
          - [学習ガイドPDF](MS_GitHubFoundationsStudyGuide) / [トレーニング](MS_GitHubFoundationsTraining) / [ハンズオン](MS_GitHubFoundationsHandsOn)
          - [MS Learn Collections](MS_GitHubFoundationsMSLearn) / [LinkedIn](MS_GitHubFoundationsLinkedIn) / [模擬試験](MS_GitHubFoundationsPracticeExam)
        - [GitHub資格Copilot](MS_GitHubCertCopilot)
          - [学習ガイドPDF](MS_GitHubCopilotStudyGuide) / [MS Learn Collections](MS_GitHubCopilotMSLearn) / [模擬試験](MS_GitHubCopilotPracticeExam)
  - [Visual Studio App Center](MS_VisualStudioAppCenter)
  - [クラウド・インフラ自動化](MS_CloudInfraAutomation)
- [DevOps](MS_DevOps)

### [ドキュメンテーション](MS_Documentation)

- [設計書作成と作業形骸化](MS_DesignDocumentsAndFormalism)
- [リエンジ用途でリバース・ツールを利用](MS_ReverseEngineeringToolsForReengineering)
- [自習書シリーズとステップ バイ ステップ評価ガイド](MS_SelfStudyGuides)
- [ドキュメンテーション・ツール](MS_DocumentationTools)
  - [Doxygen](MS_Doxygen)

### [移行・マイグレーション](MS_Migration)

- [移行・コンバージョン方式](MS_MigrationAndConversionMethods)
- [各種、技術毎の移行性](MS_MigratabilityByTechnology)
- [移行見積もりの概要](MS_MigrationEstimationOverview)
  - [移行性評価作業の作業内容](MS_MigratabilityAssessmentTasks)
  - [移行時のテスト工程の工数](MS_MigrationTestEffort)
- プラットフォーム・サーバ
  - [Windows, IE移行](MS_WindowsAndIEMigration)（[IEバージョンアップ情報](MS_IEUpgradeInfo)）
  - [サーバ更改（バージョン・アップ移行）](MS_ServerReplacement)
  - [OSバージョンアップ時のプロダクトの対応](MS_OSUpgradeProductSupport)
  - [サポート切れOSの延命処置](MS_EOLOSWorkaround)
  - [シェル（スクリプト）の移行](MS_ShellScriptMigration)
- 仮想化・ターミナルサービス
  - [P2V](MS_P2V) / [ターミナルサービス系への移行](MS_MigrationToTerminalServices)
- プロダクト別
  - [VB6の保守](MS_VB6Maintenance) / [VC++バージョンアップ](MS_VCPlusPlusUpgrade)
  - [VBA移行](MS_VBAMigration)（[Accessバージョンアップ](MS_AccessUpgrade)）
  - [.NET Coreバージョンアップ](MS_DotNetCoreUpgrade)

### [事務とかOfficeとかのトピック](MS_OfficeAndClericalTopics)

- [事務作業系](MS_ClericalWork)
  - [リモート・デスクトップ接続を許可する。](MS_AllowRemoteDesktop)
  - [リモート操作におけるキーストローク](MS_RemoteKeystrokes)
  - [タスクスケジューラで「shutdown」する。](MS_TaskSchedulerShutdown)
- [Microsoft Office](MS_MicrosoftOffice)
  - [Office 365（Microsoft 365）](MS_Office365)
    - [Microsoft Teams](MS_MicrosoftTeams) / [Microsoft Forms](MS_MicrosoftForms)
    - [Microsoft Exchange Online](MS_ExchangeOnline) / [Microsoft SharePoint Online](MS_SharePointOnline)
    - [Microsoft Power Automate](MS_PowerAutomate)
  - [Visual Basic for Applications (VBA)](MS_VBA)
  - [Office サーバー サイド オートメーション](MS_OfficeServerSideAutomation)
  - [Excel、Excel VBA](MS_ExcelAndExcelVBA)
    - [Excel VBA](MS_ExcelVBA) / [Excelアドイン](MS_ExcelAddIn)
    - [Excelをフロントエンドとして使う](MS_ExcelAsFrontend)
    - [Excel数式と関数](MS_ExcelFormulasAndFunctions) / [Excel ピボット・テーブル、ピボット・グラフ](MS_ExcelPivotTable)
  - [Access、Access VBA](MS_AccessAndAccessVBA)
  - [Office Script](MS_OfficeScript)
  - [VBAは何故、最強EUCツールなのか？](MS_WhyVBAIsTheBestEUCTool)
- [Copilot](MS_Copilot)
- リモワ・動画関連（[事務とかOfficeとかのトピック](MS_OfficeAndClericalTopics) 内）

### その他

- [セキュリティ（インデックス）](MS_Security)
  - [コード・アクセス・セキュリティ](MS_CodeAccessSecurity)
  - [.NET4におけるサンドボックス化API](MS_DotNet4Sandbox)
- [ツール類（インデックス）](MS_ToolsIndex)（[PowerToys](MS_PowerToys) / [Test Studio](MS_TestStudio)）
- [書きかけのページ](MS_DraftPages)（元 Wiki の編集状況の記録）
- [Microsoft Partner Network](MS_MicrosoftPartnerNetwork)
  - [コンピテンシー](MS_MPNCompetency) / [アクション パック](MS_MPNActionPack)
  - [マイクロソフト認定資格プログラム](MS_MicrosoftCertification)
- [End User Computing (EUC)](MS_EndUserComputing)
  - [RPA (Robotic Process Automation)](MS_RPA)
  - [Microsoft Power Platform](MS_PowerPlatform)
    - [Power Apps](MS_PowerApps) / [Power BI](MS_PowerBI) / [Microsoft Power Automate](MS_PowerAutomate)
- セルフ・サポート
  - [セルフ・サポートのすゝめ](MS_SelfSupportRecommendation)
  - [最小セット開発のすゝめ](MS_MinimalSetDevelopment)
  - [検索サイトで効率的に情報を得る方法](MS_EfficientWebSearch)
  - [問合せ時、入力頂きたい情報](MS_SupportInquiryChecklist)
- [ビジネス・アプリケーション](MS_BusinessApplications)
  - [Dynamics](MS_Dynamics)
    - [Dynamics CRM](MS_DynamicsCRM) / [Dynamics AX](MS_DynamicsAX)
    - [Dynamicsのカスタマイズ](MS_DynamicsCustomization)
      - [CRMのカスタマイズ](MS_CRMCustomization) / [Dynamics AX開発（AOT）](MS_DynamicsAXAOT)
        - [CRM エンティティのカスタマイズ](MS_CRMEntityCustomization) / [CRM フィールドのカスタマイズ](MS_CRMFieldCustomization)
        - [CRM 関連付けの管理](MS_CRMRelationshipManagement) / [CRM フォームのカスタマイズ](MS_CRMFormCustomization)
        - [CRM ビューのカスタマイズ](MS_CRMViewCustomization) / [CRM グラフのカスタマイズ](MS_CRMChartCustomization)
        - [CRM ダッシュボードのカスタマイズ](MS_CRMDashboardCustomization) / [CRM 業務プロセス フロー](MS_CRMBusinessProcessFlow)
      - [CRM セキュリティモデルの作成](MS_CRMSecurityModel) / [CRM 追加のセキュリティ オプション](MS_CRMAdditionalSecurityOptions)
      - [CRM 業務ルールの構成](MS_CRMBusinessRules)
    - Dynamics CRM の構成
      - [マーケティング・モジュール](MS_CRMMarketingModule)
      - [営業モジュール](MS_CRMSalesModule)
        - [営業管理](MS_CRMSalesManagement) / [潜在顧客の管理](MS_CRMLeadManagement)
        - [営業案件の管理](MS_CRMOpportunityManagement) / [製品カタログ](MS_CRMProductCatalog)
        - [受注処理](MS_CRMOrderProcessing)
        - [営業の指標と目標](MS_CRMSalesGoals) / [営業分析](MS_CRMSalesAnalytics)
      - [サービス・モジュール](MS_CRMServiceModule)
        - [顧客サービス](MS_CRMCustomerService) / [サポート案件](MS_CRMCase)
        - [サポート情報](MS_CRMKnowledgeBase) / [キューの管理](MS_CRMQueueManagement)
        - [契約](MS_CRMContract) / [サービス・スケジュール設定](MS_CRMServiceScheduling)
        - [サービスの指標と目標](MS_CRMServiceGoals) / [サービス分析](MS_CRMServiceAnalytics)
      - [共通的なレコード](MS_CRMCommonRecords) / [共通的な機能](MS_CRMCommonFeatures)
        - [主キー フィールド](MS_CRMPrimaryKeyField) / [顧客エンティティ](MS_CRMCustomerEntity) / [活動エンティティ](MS_CRMActivityEntity)
    - Dynamics CRM の導入
      - [Dynamics CRM Online](MS_DynamicsCRMOnline)
      - [CRMのシステム要件と必須テクノロジ](MS_CRMSystemRequirements)
        - [CRMのサーバ要件](MS_CRMServerRequirements) / [CRMのクライアント要件](MS_CRMClientRequirements)
        - [CRMのサポート・テクノロジ](MS_CRMSupportingTechnologies) / [CRMのエディションとライセンス](MS_CRMEditionsAndLicensing)
      - [CRMのインストールと構成](MS_CRMInstallation)
        - [CRMのサーバ機能](MS_CRMServerRoles) / [CRMAppPool](MS_CRMAppPool)
        - [CRMレポート拡張機能のインストール](MS_CRMReportingExtensions) / [CRMの高可用性オプション](MS_CRMHighAvailability)
        - [CRMインターネット展開用の構成（IFD）](MS_CRMIFD)
      - [CRMのアップグレード（2011→2013）](MS_CRMUpgrade2011To2013)
    - Dynamics CRM の運用
      - [CRMの展開マネージャを使用した管理](MS_CRMDeploymentManager) / [CRMの展開の管理とトラブルシューティング](MS_CRMDeploymentManagement)
      - [CRMの電子メールの管理](MS_CRMEmailManagement)
        - [CRM E-mail Router](MS_CRMEmailRouter) / [CRM サーバー側同期](MS_CRMServerSideSync)
        - [Outlook用Microsoft Dynamics CRM](MS_OutlookForDynamicsCRM)

### [カテゴリ一覧](MS_CategoryList)

---

Tags: 移行, マイクロソフト, サポート技術情報
