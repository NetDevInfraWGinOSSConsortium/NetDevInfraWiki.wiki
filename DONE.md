# DONE（移行済みページ）

元 Wiki のページ名と、移行先 Markdown ファイルの対応表。\
「元の更新日」は PukiWiki ダンプ（`_dump/`）上のページ更新日時で、更新チェック時の基準にする。

## 添付ファイルの命名規則

| 種別 | 命名 | 例 |
| --- | --- | --- |
| 図 | `<移行先ファイル名>_<連番>.<拡張子>` | `Doxygen_1.png` |
| 図以外の添付（ZIP等） | `<移行先ファイル名>_<元の添付ファイル名>` | `Doxygen_doxygen.zip` |

- 図以外の添付は元ファイル名を保つ（連番は振らない）。
- 同一ファイルが複数ページに添付されている場合は 1 つだけ配置し、他ページからはそれを参照する。
  GitHub Wiki はファイル名で解決するため、パスの相違は問題にならない。

## サイト別プレフィックスについて（ルール改訂）

AGENTS.md の改訂により、**名称の重複が無くてもサイト別プレフィックスを必ず付与する**
ルールになった。

| サイト | プレフィックス | 配置フォルダ |
| --- | --- | --- |
| techinfoofmicrosofttech | `MS_` | `techinfoofmicrosofttech/` |
| opentouryo | `OTR_` | `opentouryo/` |
| dotnetdevelopmentinfrastructure | `DNET_` | `dotnetdevinfra/` |

- 本表以下の各フェーズの「移行先ファイル」は、この改訂を反映済み（全ページが `MS_` 付き）。
- 添付ファイル（図・ZIP 等）も、命名の基準となる `*.md` 名に追随して `MS_` 付きに改名した。
- 各フェーズに残る「※ …に同名ページが存在するため `MS_` プレフィックスを付与」という注記は、
  **改訂前の、衝突時のみ付与していた時期の記録**である。実際に衝突していた事実の記録として残す。
- ルート直下の `Home.md` / `DONE.md` / `TODO.md` はサイト コンテンツではないため、
  プレフィックスを付けない。

## フォルダ階層について

各フェーズの「配置先」は**移行を行った時点**の記録である。\
その後、人手による階層化（`git mv`）でフォルダが再編されている場合があるため、\
**現在の所在はフェーズ表からは判断できない**。

GitHub Wiki はファイル名で解決し、リンクにパスを使用しないため、\
フォルダを移動しても**リンクの張り替えは不要**である（AGENTS.md）。\
移動時に必要なのは「**添付ファイルを対応する `*.md` と同じフォルダへ一緒に動かす**」ことだけである。

### infrastructure/identity/ の分割（2026-08-04）

肥大化（md 92 + 添付 34）したため、以下の 6 つに分割した。

| フォルダ | md | 内容 |
| --- | --- | --- |
| `account/` | 19 | Windows のアカウント・グループ・権限（SAM、ローカル／ドメイン アカウント、gMSA、ACL、委任 等） |
| `activedirectory/` | 25 | Active Directory 本体と各サーバー ロール（AD DS / LDS / CS / FS / RMS）、グループ ポリシー、Kerberos、LDAP |
| `authentication/` | 9 | 認証手段そのもの（FIDO 系、生体認証、ワンタイム・パスワード、LoA、Forms 認証、WAM） |
| `federation/` | 14 | 認証結果の受け渡し（クレームベース認証、SAML、OIDC / OAuth、JWT、トークン、STS、SCIM） |
| `certificate/` | 10 | 証明書・PKI（証明書、CRL、CTL、PKCS、PKI、PMI、SSL/TLS、OpenSSL、IIS の SSL 設定） |
| `azuread/` | 11 | Microsoft Entra ID（Azure AD）と Azure の認可（B2B / B2C / 条件付きアクセス / RBAC / マネージド ID 等） |

- 「**どう本人確認するか**」（`authentication/`）と
  「**認証結果をどう渡すか**」（`federation/`）を分けている点が要点。

- 以下は認証・ID の話ではないため、`identity/` の外へ移した。

| ファイル | 移動先 |
| --- | --- |
| `MS_EncryptionAlgorithms.md`（＋図 5 点） | `programming/` |
| `MS_DotNetCryptoAlgorithms.md` | `programming/` |
| `MS_BouncyCastle.md` | `programming/` |
| `MS_SoftwareDeploymentTechnology.md` | `programming/` |

## techinfoofmicrosofttech

ダンプ: `_dump/techinfoofmicrosofttech_20260729`（全 1296 ページ）

### フェーズ1（10ページ）

| 元ページ名 | 移行先 | 元の更新日 |
| --- | --- | --- |
| FrontPage | [`techinfoofmicrosofttech/MS_FrontPage.md`](MS_FrontPage) | 2024-05-28 |
| 設計のポイント | [`techinfoofmicrosofttech/MS_DesignPoints.md`](MS_DesignPoints) | 2020-03-20 |
| トラブルシュート | [`techinfoofmicrosofttech/MS_Troubleshooting.md`](MS_Troubleshooting) | 2020-04-13 |
| インフラストラクチャ | [`techinfoofmicrosofttech/MS_Infrastructure.md`](MS_Infrastructure) | 2019-05-09 |
| プログラミング | [`techinfoofmicrosofttech/MS_Programming.md`](MS_Programming) | 2020-03-14 |
| テスト | [`techinfoofmicrosofttech/MS_Testing.md`](MS_Testing) | 2021-02-17 |
| ドキュメンテーション | [`techinfoofmicrosofttech/MS_Documentation.md`](MS_Documentation) | 2022-02-17 |
| 移行・マイグレーション | [`techinfoofmicrosofttech/MS_Migration.md`](MS_Migration) | 2026-07-05 |
| 事務とかOfficeとかのトピック | [`techinfoofmicrosofttech/MS_OfficeAndClericalTopics.md`](MS_OfficeAndClericalTopics) | 2021-06-11 |
| カテゴリ一覧 | [`techinfoofmicrosofttech/MS_CategoryList.md`](MS_CategoryList) | 2020-11-27 |

### フェーズ2（10ページ）

| 元ページ名 | 移行先 | 元の更新日 | 図 |
| --- | --- | --- | --- |
| アーキテクチャ設計 | [`techinfoofmicrosofttech/MS_ArchitectureDesign.md`](MS_ArchitectureDesign) | 2021-02-09 | － |
| 高信頼性設計のポイント | [`techinfoofmicrosofttech/MS_HighReliabilityDesignPoints.md`](MS_HighReliabilityDesignPoints) | 2020-03-20 | `HighReliabilityDesignPoints_1..6.png` |
| 性能問題のポイント | [`techinfoofmicrosofttech/MS_PerformanceProblemPoints.md`](MS_PerformanceProblemPoints) | 2026-03-29 | － |
| あるある | [`techinfoofmicrosofttech/MS_CommonPitfalls.md`](MS_CommonPitfalls) | 2024-07-26 | － |
| 障害発生時の分析 | [`techinfoofmicrosofttech/MS_FailureAnalysis.md`](MS_FailureAnalysis) | 2020-04-13 | － |
| 初回が遅い！ | [`techinfoofmicrosofttech/MS_SlowFirstRequest.md`](MS_SlowFirstRequest) | 2025-06-26 | － ※添付 `pingWebApp.vbs` は本文にコード ブロックで取込 |
| Windowsネットワークの基礎知識、設定・トラブルシュート | [`techinfoofmicrosofttech/MS_WindowsNetworkTroubleshooting.md`](MS_WindowsNetworkTroubleshooting) | 2019-10-27 | － |
| ネットワークの基礎編 | [`techinfoofmicrosofttech/MS_NetworkBasics.md`](MS_NetworkBasics) | 2021-06-23 | `NetworkBasics_1..16.png` |
| Windowsネットワーク編 | [`techinfoofmicrosofttech/MS_WindowsNetworking.md`](MS_WindowsNetworking) | 2017-05-04 | `WindowsNetworking_1..3.png` |
| 監視・パケット解析編 | [`techinfoofmicrosofttech/MS_NetworkMonitoringAndPacketAnalysis.md`](MS_NetworkMonitoringAndPacketAnalysis) | 2020-10-12 | `NetworkMonitoringAndPacketAnalysis_1..9.png` |

※ フェーズ1・2 の一部は、その後の人手の階層化により
`techinfoofmicrosofttech/designpoints/` `techinfoofmicrosofttech/troubleshooting/` へ移動済み。
GitHub Wiki はファイル名で解決するため、リンクの張り替えは不要。

### フェーズ3（10ページ・図なし）

| 元ページ名 | 移行先 | 元の更新日 |
| --- | --- | --- |
| Windows | [`techinfoofmicrosofttech/MS_Windows.md`](MS_Windows) | 2022-02-24 |
| Linux | [`techinfoofmicrosofttech/MS_Linux.md`](MS_Linux) ※1 | 2025-09-18 |
| 通信技術 | [`techinfoofmicrosofttech/MS_CommunicationTechnologies.md`](MS_CommunicationTechnologies) | 2020-03-13 |
| プロダクト | [`techinfoofmicrosofttech/MS_Products.md`](MS_Products) | 2024-12-17 |
| クラウド | [`techinfoofmicrosofttech/MS_Cloud.md`](MS_Cloud) ※1 | 2020-10-20 |
| バックアップのいろいろ | [`techinfoofmicrosofttech/MS_BackupVariations.md`](MS_BackupVariations) | 2024-12-21 |
| ウィルススキャン | [`techinfoofmicrosofttech/MS_VirusScanning.md`](MS_VirusScanning) | 2020-10-20 |
| Visual Basic | [`techinfoofmicrosofttech/MS_VisualBasic.md`](MS_VisualBasic) | 2025-04-18 |
| .NET開発 | [`techinfoofmicrosofttech/MS_DotNetDevelopment.md`](MS_DotNetDevelopment) | 2026-05-25 |
| .NET言語 | [`techinfoofmicrosofttech/MS_DotNetLanguages.md`](MS_DotNetLanguages) | 2020-06-20 |

※1 `Linux` `クラウド` は dotnetdevelopmentinfrastructure に同名ページが存在するため、`MS_` プレフィックスを付与。

### フェーズ4（10ページ）

配置先: `techinfoofmicrosofttech/testing/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| 単体・結合テスト方式 | [`MS_UnitAndIntegrationTestMethods.md`](MS_UnitAndIntegrationTestMethods) | 2020-02-12 | － |
| 使用APIの一覧、関数コールグラフ、単体テストのエビデンス | [`MS_ApiListCallGraphAndTestEvidence.md`](MS_ApiListCallGraphAndTestEvidence) | 2020-02-12 | － |
| 負荷テストのポイント | [`MS_LoadTestingPoints.md`](MS_LoadTestingPoints) ※2 | 2021-03-16 | `MS_LoadTestingPoints_1.png` |
| 脆弱性対策のポイント | [`MS_VulnerabilityCountermeasurePoints.md`](MS_VulnerabilityCountermeasurePoints) ※2 | 2021-02-11 | － |
| Azure上でのテスト | [`MS_TestingOnAzure.md`](MS_TestingOnAzure) | 2021-05-11 | － |
| 異種環境への移行時のテスト・ポリシー | [`MS_CrossPlatformMigrationTestPolicy.md`](MS_CrossPlatformMigrationTestPolicy) | 2026-01-15 | － |
| クラスライブラリのバージョンアップ時のライブラリ利用者側のテスト | [`MS_LibraryUpgradeConsumerTesting.md`](MS_LibraryUpgradeConsumerTesting) | 2017-04-24 | － |
| テスト自動化 | [`MS_TestAutomation.md`](MS_TestAutomation) | 2021-02-17 | － |
| CI/CD | [`MS_CICD.md`](MS_CICD) | 2020-11-28 | － |
| DevOps | [`MS_DevOps.md`](MS_DevOps) | 2021-11-25 | － |

※2 `負荷テストのポイント` `脆弱性対策のポイント` は opentouryo に同名ページが存在するため、`MS_` プレフィックスを付与。

### フェーズ5（10ページ・図なし）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| テスティング・フレームワーク | [`testing/MS_TestingFrameworks.md`](MS_TestingFrameworks) | 2022-08-04 |
| CI | [`testing/MS_CI.md`](MS_CI) | 2020-07-14 |
| CD | [`testing/MS_CD.md`](MS_CD) | 2020-06-30 |
| CI/CD パイプライン | [`testing/MS_CICDPipeline.md`](MS_CICDPipeline) | 2020-06-26 |
| コンテナのチェーン | [`testing/MS_ContainerChain.md`](MS_ContainerChain) | 2026-05-21 |
| UIオートメーション | [`testing/MS_UIAutomation.md`](MS_UIAutomation) | 2025-12-22 |
| Apache Jmeter | [`testing/MS_ApacheJMeter.md`](MS_ApacheJMeter) | 2021-03-16 |
| 電文を確認する方法（パケット・キャプチャ） | [`troubleshooting/MS_PacketCapture.md`](MS_PacketCapture) | 2018-01-10 |
| 障害対応に使用するツールの一覧 | [`troubleshooting/MS_TroubleshootingToolsList.md`](MS_TroubleshootingToolsList) | 2023-12-13 |
| ダンプ取得に使用するツールの一覧 | [`troubleshooting/MS_DumpCollectionToolsList.md`](MS_DumpCollectionToolsList) | 2019-11-05 |

### フェーズ6（10ページ）

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| 設計書作成と作業形骸化 | [`documentation/MS_DesignDocumentsAndFormalism.md`](MS_DesignDocumentsAndFormalism) | 2022-02-18 | － |
| リエンジ用途でリバース・ツールを利用 | [`documentation/MS_ReverseEngineeringToolsForReengineering.md`](MS_ReverseEngineeringToolsForReengineering) | 2024-12-24 | － |
| ドキュメンテーション・ツール | [`documentation/MS_DocumentationTools.md`](MS_DocumentationTools) | 2024-12-24 | `DocumentationTools_1.png` ※3 |
| Doxygen | [`documentation/MS_Doxygen.md`](MS_Doxygen) | 2017-10-05 | `Doxygen_1.png` ※3 |
| 移行・コンバージョン方式 | [`migration/MS_MigrationAndConversionMethods.md`](MS_MigrationAndConversionMethods) | 2026-01-15 | － |
| 各種、技術毎の移行性 | [`migration/MS_MigratabilityByTechnology.md`](MS_MigratabilityByTechnology) | 2026-01-15 | － |
| 移行見積もりの概要 | [`migration/MS_MigrationEstimationOverview.md`](MS_MigrationEstimationOverview) | 2026-01-16 | － |
| つながらない！ | [`troubleshooting/MS_ConnectionFailure.md`](MS_ConnectionFailure) | 2025-06-09 | － |
| 検索サイトで効率的に情報を得る方法 | [`troubleshooting/MS_EfficientWebSearch.md`](MS_EfficientWebSearch) | 2020-04-14 | － |
| 問合せ時、入力頂きたい情報 | [`troubleshooting/MS_SupportInquiryChecklist.md`](MS_SupportInquiryChecklist) | 2020-12-16 | － |

※3 `Doxygen` と `ドキュメンテーション・ツール` には、図のほかに `doxygen.zip`（135,866 B、Doxyfile 雛形一式）が
添付されていた。両ページの添付は sha256 一致の同一ファイルのため、`documentation/Doxygen_doxygen.zip` として
1 つだけ配置し、[`MS_DocumentationTools.md`](MS_DocumentationTools) からも同じファイルを参照している。

### フェーズ7（10ページ・図なし）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| 事務作業系 | [`MS_ClericalWork.md`](MS_ClericalWork) | 2026-04-24 |
| Microsoft Office | [`MS_MicrosoftOffice.md`](MS_MicrosoftOffice) | 2025-04-18 |
| Excel、Excel VBA | [`MS_ExcelAndExcelVBA.md`](MS_ExcelAndExcelVBA) | 2025-04-18 |
| Access、Access VBA | [`MS_AccessAndAccessVBA.md`](MS_AccessAndAccessVBA) | 2025-04-18 |
| Copilot | [`MS_Copilot.md`](MS_Copilot) | 2025-07-10 |
| ツール類（インデックス） | [`MS_ToolsIndex.md`](MS_ToolsIndex) | 2025-08-04 |
| End User Computing (EUC) | [`MS_EndUserComputing.md`](MS_EndUserComputing) | 2020-05-04 |
| ビジネス・アプリケーション | [`MS_BusinessApplications.md`](MS_BusinessApplications) | 2017-04-24 |
| セルフ・サポートのすゝめ | [`troubleshooting/MS_SelfSupportRecommendation.md`](MS_SelfSupportRecommendation) | 2019-11-19 |
| 最小セット開発のすゝめ | [`troubleshooting/MS_MinimalSetDevelopment.md`](MS_MinimalSetDevelopment) | 2020-12-16 |

### フェーズ8（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| Windows OSの設計思想 | [`MS_WindowsOSDesignPhilosophy.md`](MS_WindowsOSDesignPhilosophy) | 2022-02-24 | － |
| Windows OSの基礎的トピック | [`MS_WindowsOSBasicTopics.md`](MS_WindowsOSBasicTopics) | 2024-12-16 | － |
| Windows OSの機能と役割 | [`MS_WindowsOSFeaturesAndRoles.md`](MS_WindowsOSFeaturesAndRoles) | 2021-06-28 | － |
| Windowsの系統とバージョン | [`MS_WindowsLineageAndVersions.md`](MS_WindowsLineageAndVersions) | 2022-02-24 | － |
| 組み込み系のWindowsを調査 | [`MS_EmbeddedWindows.md`](MS_EmbeddedWindows) | 2021-06-28 | － |
| 組み込み系のLinuxを調査 | [`MS_EmbeddedLinux.md`](MS_EmbeddedLinux) | 2020-08-31 | － |
| Windows上で動くLinux | [`MS_LinuxOnWindows.md`](MS_LinuxOnWindows) | 2022-02-02 | － |
| 仮想化アーキテクチャ | [`MS_VirtualizationArchitecture.md`](MS_VirtualizationArchitecture) | 2021-10-07 | － |
| バックアップの基礎知識 | [`MS_BackupBasics.md`](MS_BackupBasics) | 2020-01-26 | `BackupBasics_1..8.png` |
| Volume Shadow Copy Service (VSS) | [`MS_VolumeShadowCopyService.md`](MS_VolumeShadowCopyService) | 2018-02-03 | － |

### フェーズ9（10ページ）

配置先: `techinfoofmicrosofttech/troubleshooting/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| OSI参照モデル | [`MS_OSIReferenceModel.md`](MS_OSIReferenceModel) | 2021-06-23 | `OSIReferenceModel_1.png` |
| ネットワーク機器一覧 | [`MS_NetworkDeviceList.md`](MS_NetworkDeviceList) | 2021-06-23 | － |
| ネットワーク略語一覧 | [`MS_NetworkAbbreviationList.md`](MS_NetworkAbbreviationList) | 2021-06-23 | － |
| NICの設定について | [`MS_NICSettings.md`](MS_NICSettings) | 2021-03-15 | `NICSettings_1..2.png` |
| ネットワークの冗長化 | [`MS_NetworkRedundancy.md`](MS_NetworkRedundancy) | 2021-06-23 | － |
| NICチーミング | [`MS_NICTeaming.md`](MS_NICTeaming) | 2021-06-23 | － |
| スイッチの冗長化 | [`MS_SwitchRedundancy.md`](MS_SwitchRedundancy) | 2021-06-23 | `SwitchRedundancy_1..4.png` |
| ルーティング プロトコル | [`MS_RoutingProtocols.md`](MS_RoutingProtocols) | 2021-06-23 | `RoutingProtocols_1.png` |
| IPsec | [`MS_IPsec.md`](MS_IPsec) | 2021-06-23 | － |
| SSTP | [`MS_SSTP.md`](MS_SSTP) | 2021-06-23 | － |

### フェーズ10（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| カーネルモード・ユーザモード | [`MS_KernelModeUserMode.md`](MS_KernelModeUserMode) | 2018-09-07 | － |
| メモリ管理 | [`MS_MemoryManagement.md`](MS_MemoryManagement) | 2019-10-04 | － |
| ファイルシステム | [`MS_FileSystem.md`](MS_FileSystem) | 2019-08-30 | － |
| ウィンドウ・システム | [`MS_WindowSystem.md`](MS_WindowSystem) | 2020-03-07 | － |
| マルチタスク | [`MS_Multitasking.md`](MS_Multitasking) | 2021-06-23 | － |
| プリエンプティブ・マルチタスク | [`MS_PreemptiveMultitasking.md`](MS_PreemptiveMultitasking) | 2021-06-28 | － |
| ノンプリエンプティブ・マルチタスク | [`MS_NonPreemptiveMultitasking.md`](MS_NonPreemptiveMultitasking) | 2021-06-28 | － |
| （ログオン）セッション | [`MS_LogonSession.md`](MS_LogonSession) | 2020-04-13 | － |
| ウィンドウステーション | [`MS_WindowStation.md`](MS_WindowStation) | 2017-08-10 | － |
| デスクトップ | [`MS_Desktop.md`](MS_Desktop) | 2017-08-10 | － |

### フェーズ11（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| ACL・ACE | [`MS_ACLandACE.md`](MS_ACLandACE) | 2018-09-07 | － |
| アカウント | [`MS_Account.md`](MS_Account) | 2021-03-08 | － |
| ローカル・ポリシー | [`MS_LocalPolicy.md`](MS_LocalPolicy) | 2021-07-07 | － |
| シェル | [`MS_Shell.md`](MS_Shell) | 2026-05-13 | － |
| Sysprep | [`MS_Sysprep.md`](MS_Sysprep) | 2024-12-16 | － |
| SID | [`MS_SID.md`](MS_SID) | 2024-12-16 | － |
| 環境変数の設定方法 | [`MS_EnvironmentVariables.md`](MS_EnvironmentVariables) ※ | 2021-06-22 | － |
| プロキシの設定方法 | [`MS_ProxySettings.md`](MS_ProxySettings) ※ | 2025-07-31 | － |
| Windowsのライセンス | [`MS_WindowsLicense.md`](MS_WindowsLicense) | 2020-02-14 | － |
| 実行コンテキスト | [`MS_ExecutionContext.md`](MS_ExecutionContext) | 2018-02-03 | － |

※ dotnetdevelopmentinfrastructure 側に同名ページがあるため `MS_` プレフィックスを付与。

### フェーズ12（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| TCP, UDP | [`MS_TCPUDP.md`](MS_TCPUDP) | 2021-06-23 | `TCPUDP_1..4.png` |
| IPv4, v6 | [`MS_IPv4v6.md`](MS_IPv4v6) | 2021-06-24 | `IPv4v6_1.png` |
| ICMP | [`MS_ICMP.md`](MS_ICMP) | 2021-06-23 | － |
| PPP | [`MS_PPP.md`](MS_PPP) | 2021-06-23 | － |
| HTTP | [`MS_HTTP.md`](MS_HTTP) | 2021-06-23 | － |
| FTP | [`MS_FTP.md`](MS_FTP) | 2021-06-23 | － |
| メール | [`MS_Mail.md`](MS_Mail) ※ | 2021-08-31 | － |
| NetBIOS | [`MS_NetBIOS.md`](MS_NetBIOS) | 2020-10-12 | `NetBIOS_1..3.png` |
| VPN | [`MS_VPN.md`](MS_VPN) | 2021-06-23 | － |
| RPC | [`MS_RPC.md`](MS_RPC) | 2020-04-19 | － |

※ opentouryo 側に同名ページ「メール」があるため `MS_` プレフィックスを付与。

### フェーズ13（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`（無線LAN・ipconfig・route print は `troubleshooting/`）

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| ディレクトリ サービス | [`MS_DirectoryService.md`](MS_DirectoryService) | 2018-10-09 | － |
| ドメイン サービス (AD DS) | [`MS_ADDS.md`](MS_ADDS) | 2021-01-29 | － |
| DNSサーバ | [`MS_DNSServer.md`](MS_DNSServer) | 2021-03-03 | `DNSServer_1..15.png` |
| LDAPプロトコルでのディレクトリ・エントリ検索処理 | [`MS_LDAPDirectorySearch.md`](MS_LDAPDirectorySearch) | 2018-10-09 | `LDAPDirectorySearch_1..11.png` |
| ケルベロス認証 | [`MS_KerberosAuthentication.md`](MS_KerberosAuthentication) | 2020-05-15 | － |
| pingコマンド | [`MS_PingCommand.md`](MS_PingCommand) | 2020-10-12 | － |
| pathpingコマンド | [`MS_PathpingCommand.md`](MS_PathpingCommand) | 2020-10-12 | － |
| 無線LAN | [`MS_WirelessLAN.md`](MS_WirelessLAN) | 2021-06-23 | － |
| ipconfigコマンド | [`MS_IpconfigCommand.md`](MS_IpconfigCommand) | 2018-02-03 | － |
| route printコマンド | [`MS_RoutePrintCommand.md`](MS_RoutePrintCommand) | 2018-02-03 | － |

### フェーズ14（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| tracertコマンド | [`MS_TracertCommand.md`](MS_TracertCommand) | 2020-10-12 | － |
| HTTPヘッダ | [`MS_HTTPHeader.md`](MS_HTTPHeader) | 2021-04-01 | － |
| HTTPボディ | [`MS_HTTPBody.md`](MS_HTTPBody) | 2020-06-30 | － |
| WebSocket | [`MS_WebSocket.md`](MS_WebSocket) | 2020-08-11 | － |
| IoT関連の通信プロトコル | [`MS_IoTCommunicationProtocols.md`](MS_IoTCommunicationProtocols) | 2021-08-22 | － |
| Binding (ネットワーク) | [`MS_NetworkBinding.md`](MS_NetworkBinding) | 2020-10-12 | － |
| WebAPI | [`MS_WebAPI.md`](MS_WebAPI) | 2021-12-16 | － |
| HttpClientの類の使い方 | [`MS_HttpClientUsage.md`](MS_HttpClientUsage) | 2021-05-29 | － |
| Exponential Backoff（指数バックオフ） | [`MS_ExponentialBackoff.md`](MS_ExponentialBackoff) | 2020-03-13 | － |
| Polly(Retry, Circuit Breaker, Timeout, Bulkhead, Fallback) | [`MS_Polly.md`](MS_Polly) | 2020-03-21 | － |

### フェーズ15（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| Active Directory | [`MS_ActiveDirectory.md`](MS_ActiveDirectory) | 2021-06-28 | － |
| グループ・ポリシー | [`MS_GroupPolicy.md`](MS_GroupPolicy) | 2021-07-07 | － |
| レジストリの設定方法 | [`MS_RegistrySettings.md`](MS_RegistrySettings) | 2018-02-08 | － |
| SAM | [`MS_SAM.md`](MS_SAM) | 2018-02-03 | － |
| ローカル アカウント | [`MS_LocalAccount.md`](MS_LocalAccount) | 2021-03-08 | － |
| ドメイン アカウント | [`MS_DomainAccount.md`](MS_DomainAccount) | 2021-03-08 | － |
| グループ | [`MS_Group.md`](MS_Group) | 2017-03-27 | － |
| リソース アクセス ストラテジ | [`MS_ResourceAccessStrategy.md`](MS_ResourceAccessStrategy) | 2020-05-15 | － |
| 委任 | [`MS_Delegation.md`](MS_Delegation) | 2020-05-15 | － |
| SPN | [`MS_SPN.md`](MS_SPN) | 2021-03-08 | － |

※ フェーズ13〜15 は 3 サイト間でのページ名衝突なし（`MS_` プレフィックス不要）。

### フェーズ16（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図・添付 |
| --- | --- | --- | --- |
| SCM | [`MS_SCM.md`](MS_SCM) | 2018-02-03 | － |
| CMD | [`MS_CMD.md`](MS_CMD) | 2025-07-08 | － |
| BAT | [`MS_BAT.md`](MS_BAT) | 2025-07-08 | － |
| PowerShell | [`MS_PowerShell.md`](MS_PowerShell) | 2025-07-08 | － |
| Windows Terminal | [`MS_WindowsTerminal.md`](MS_WindowsTerminal) | 2026-05-13 | `WindowsTerminal_1.png` |
| WMI | [`MS_WMI.md`](MS_WMI) | 2017-12-08 | － |
| ビルトイン システム アカウント | [`MS_BuiltInSystemAccounts.md`](MS_BuiltInSystemAccounts) | 2021-03-08 | － |
| WOW64 | [`MS_WOW64.md`](MS_WOW64) | 2025-09-08 | － |
| UAC | [`MS_UAC.md`](MS_UAC) | 2019-01-23 | － |
| 資格情報マネージャー | [`MS_CredentialManager.md`](MS_CredentialManager) | 2020-11-06 | － |

### フェーズ17（10ページ）

配置先: `techinfoofmicrosofttech/troubleshooting/`（デスクトップ・ヒープのみ `infrastructure/`）

| 元ページ名 | 移行先ファイル | 元の更新日 | 図・添付 |
| --- | --- | --- | --- |
| ダンプの概要（種類と取得） | [`MS_DumpOverview.md`](MS_DumpOverview) | 2019-10-04 | － |
| ユーザモード・プロセス・ダンプ | [`MS_UserModeProcessDump.md`](MS_UserModeProcessDump) | 2018-01-16 | － |
| クラッシュ・ダンプ | [`MS_CrashDump.md`](MS_CrashDump) | 2019-11-08 | `CrashDump_net45_exception.zip` |
| ハング・ダンプ | [`MS_HangDump.md`](MS_HangDump) | 2019-11-05 | － |
| カーネル・ダンプ | [`MS_KernelDump.md`](MS_KernelDump) | 2023-01-27 | － |
| STOPエラー | [`MS_StopError.md`](MS_StopError) | 2020-04-14 | － |
| OSフリーズ | [`MS_OSFreeze.md`](MS_OSFreeze) | 2024-04-30 | － |
| メモリ・リーク | [`MS_MemoryLeak.md`](MS_MemoryLeak) | 2022-08-25 | － |
| .NETのメモリ・リーク | [`MS_DotNetMemoryLeak.md`](MS_DotNetMemoryLeak) | 2019-10-07 | `DotNetMemoryLeak_Book1.xlsx` |
| デスクトップ・ヒープ | [`MS_DesktopHeap.md`](MS_DesktopHeap) | 2017-08-10 | － |

### フェーズ18（10ページ）

配置先: メモリ管理系は `techinfoofmicrosofttech/infrastructure/`、ログ・監視系は `troubleshooting/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図・添付 |
| --- | --- | --- | --- |
| 物理メモリ管理 | [`MS_PhysicalMemoryManagement.md`](MS_PhysicalMemoryManagement) | 2025-08-04 | － |
| 仮想メモリ管理 | [`MS_VirtualMemoryManagement.md`](MS_VirtualMemoryManagement) | 2017-03-27 | － |
| ヒープ | [`MS_Heap.md`](MS_Heap) | 2020-09-22 | － |
| スレッドのスタック | [`MS_ThreadStack.md`](MS_ThreadStack) | 2019-07-19 | － |
| 仮想アドレス空間の確保のAPI | [`MS_VirtualAddressSpaceAPI.md`](MS_VirtualAddressSpaceAPI) | 2017-03-27 | － |
| パフォーマンス カウンタ | [`MS_PerformanceCounters.md`](MS_PerformanceCounters) | 2023-01-30 | － |
| イベント・ログ | [`MS_EventLog.md`](MS_EventLog) | 2025-07-03 | － |
| IISのログ | [`MS_IISLog.md`](MS_IISLog) | 2020-01-27 | － |
| ログ収集いろいろ | [`MS_LogCollection.md`](MS_LogCollection) | 2021-03-03 | － |
| サーバーの監視 | [`MS_ServerMonitoring.md`](MS_ServerMonitoring) | 2019-11-19 | `ServerMonitoring_1..2.png` |

※ フェーズ16〜18 も 3 サイト間でのページ名衝突なし（`MS_` プレフィックス不要）。\
※ 図以外の添付ファイル（`CrashDump_net45_exception.zip`、`DotNetMemoryLeak_Book1.xlsx`）は\
上記「添付ファイルの命名規則」に従い `<移行先ファイル名>_<元の添付ファイル名>` で配置した。

### フェーズ19（10ページ・図なし）

配置先: `techinfoofmicrosofttech/troubleshooting/dump/`（メモリ・リーク3件は `troubleshooting/memory/`）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| UMPD | [`MS_UMPD.md`](MS_UMPD) | 2019-11-06 |
| ProcDump | [`MS_ProcDump.md`](MS_ProcDump) | 2019-11-07 |
| ADPlus | [`MS_ADPlus.md`](MS_ADPlus) | 2018-06-01 |
| Debug Diagnostic Tool | [`MS_DebugDiagnosticTool.md`](MS_DebugDiagnosticTool) | 2018-05-22 |
| WinDbg | [`MS_WinDbg.md`](MS_WinDbg) | 2020-04-14 |
| UMDH | [`MS_UMDH.md`](MS_UMDH) | 2018-01-16 |
| WER(Windows Error Report) | [`MS_WER.md`](MS_WER) | 2020-03-17 |
| VC++のメモリ・リーク | [`MS_VCPlusPlusMemoryLeak.md`](MS_VCPlusPlusMemoryLeak) | 2020-04-25 |
| COMのメモリ・リーク | [`MS_COMMemoryLeak.md`](MS_COMMemoryLeak) | 2018-04-18 |
| WWWブラウザのメモリ・リーク | [`MS_BrowserMemoryLeak.md`](MS_BrowserMemoryLeak) | 2018-09-10 |

### フェーズ20（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/identity/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| ミラーアカウント | [`MS_MirrorAccount.md`](MS_MirrorAccount) | 2021-03-08 | － |
| 仮想アカウント | [`MS_VirtualAccount.md`](MS_VirtualAccount) | 2021-03-08 | － |
| gMSA | [`MS_gMSA.md`](MS_gMSA) | 2021-03-08 | － |
| ローカル グループ | [`MS_LocalGroup.md`](MS_LocalGroup) | 2021-03-08 | － |
| ドメインのグループ | [`MS_DomainGroup.md`](MS_DomainGroup) | 2021-03-08 | － |
| UPN | [`MS_UPN.md`](MS_UPN) | 2018-02-14 | － |
| ベース クライアント セキュリティ モデル | [`MS_BaseClientSecurityModel.md`](MS_BaseClientSecurityModel) | 2020-05-15 | － |
| サーバ信頼セキュリティ モデル | [`MS_ServerTrustSecurityModel.md`](MS_ServerTrustSecurityModel) | 2020-05-15 | － |
| Active Directory（概要） | [`MS_ActiveDirectoryOverview.md`](MS_ActiveDirectoryOverview) | 2019-10-26 | `ActiveDirectoryOverview_1..5.png` |
| グループポリシー設定リスト | [`MS_GroupPolicySettingsList.md`](MS_GroupPolicySettingsList) | 2019-08-06 | － |

### フェーズ21（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/identity/`（トンネリング系4件は `infrastructure/network/`）

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| 証明書 | [`MS_Certificate.md`](MS_Certificate) | 2021-08-25 | `Certificate_1..2.png` |
| 暗号化アルゴリズム | [`MS_EncryptionAlgorithms.md`](MS_EncryptionAlgorithms) | 2025-02-07 | `EncryptionAlgorithms_1..5.png` |
| SSL/TLS | [`MS_SSLTLS.md`](MS_SSLTLS) | 2021-06-23 | － |
| PKCS | [`MS_PKCS.md`](MS_PKCS) | 2020-02-25 | － |
| 証明書失効リスト (CRL) | [`MS_CertificateRevocationList.md`](MS_CertificateRevocationList) | 2020-10-14 | － |
| 認証基盤 | [`MS_AuthenticationInfrastructure.md`](MS_AuthenticationInfrastructure) ※ | 2021-07-08 | － |
| トンネリング | [`MS_Tunneling.md`](MS_Tunneling) | 2021-06-23 | － |
| PPTP | [`MS_PPTP.md`](MS_PPTP) | 2021-06-23 | － |
| L2TP | [`MS_L2TP.md`](MS_L2TP) | 2021-06-23 | － |
| VPN Gateway | [`MS_VPNGateway.md`](MS_VPNGateway) | 2021-12-22 | － |

※ dotnetdevelopmentinfrastructure 側に同名ページ「認証基盤」があるため `MS_` プレフィックスを付与。\
※ フェーズ19・20 は 3 サイト間でのページ名衝突なし。

### フェーズ22（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/identity/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| Active Directory（機能一覧） | [`MS_ActiveDirectoryFeatures.md`](MS_ActiveDirectoryFeatures) | 2021-01-29 | － |
| Active Directory（機能レベル） | [`MS_ActiveDirectoryFunctionalLevel.md`](MS_ActiveDirectoryFunctionalLevel) | 2017-09-20 | － |
| Active Directory（正常性の確認） | [`MS_ActiveDirectoryHealthCheck.md`](MS_ActiveDirectoryHealthCheck) | 2017-02-27 | － |
| Active Directory（グローバル カタログ） | [`MS_ActiveDirectoryGlobalCatalog.md`](MS_ActiveDirectoryGlobalCatalog) | 2018-02-15 | － |
| DCの冗長化 | [`MS_DCRedundancy.md`](MS_DCRedundancy) | 2020-10-20 | － |
| Active Directory（レプリケーション） | [`MS_ActiveDirectoryReplication.md`](MS_ActiveDirectoryReplication) | 2017-04-29 | `ActiveDirectoryReplication_1..8.png` |
| Active Directory（用語） | [`MS_ActiveDirectoryTerms.md`](MS_ActiveDirectoryTerms) | 2021-01-29 | － |
| Active Directory（操作マスタ・FSMO） | [`MS_ActiveDirectoryFSMO.md`](MS_ActiveDirectoryFSMO) | 2017-04-29 | － |
| Active Directory（計画） | [`MS_ActiveDirectoryPlanning.md`](MS_ActiveDirectoryPlanning) | 2021-03-04 | － |
| Active Directory（参考情報） | [`MS_ActiveDirectoryReferences.md`](MS_ActiveDirectoryReferences) | 2017-04-28 | － |

### フェーズ23（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/identity/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図・添付 |
| --- | --- | --- | --- |
| ライトウェイト ディレクトリ サービス (AD LDS) | [`MS_ADLDS.md`](MS_ADLDS) | 2017-04-05 | － |
| Rights Management Services (AD RMS) | [`MS_ADRMS.md`](MS_ADRMS) | 2017-03-03 | － |
| 証明書信頼リスト (CTL) | [`MS_CTL.md`](MS_CTL) | 2019-10-30 | － |
| 証明書サービス (AD CS) | [`MS_ADCS.md`](MS_ADCS) | 2021-06-03 | － |
| フェデレーション サービス (AD FS) | [`MS_ADFS.md`](MS_ADFS) | 2019-06-20 | － |
| クレームベース認証 | [`MS_ClaimsBasedAuthentication.md`](MS_ClaimsBasedAuthentication) | 2020-02-25 | `ClaimsBasedAuthentication_1.png`<br>`ClaimsBasedAuthentication_OAuth_And_OIDC.xlsx` |
| Microsoft Azure Active Directory | [`MS_AzureActiveDirectory.md`](MS_AzureActiveDirectory) | 2021-12-02 | － |
| PKI（公開鍵暗号基盤） | [`MS_PKI.md`](MS_PKI) | 2019-10-30 | － |
| 証明書で発生する問題 | [`MS_CertificateProblems.md`](MS_CertificateProblems) | 2017-03-27 | － |
| OpenSSL | [`MS_OpenSSL.md`](MS_OpenSSL) | 2021-08-22 | － |

※ 元ページ「Rights Management Services (AD RMS)」は本文が「工事中」であったため、\
　 移行メモを添えたスタブとして作成した。

### フェーズ24（10ページ・図なし）

配置先: `techinfoofmicrosofttech/infrastructure/webapi/`（`NetstatCommand` は `troubleshooting/network/`、\
`OperationsRequiringAdminPrivileges`・`ASPNETTimeoutValues` は `troubleshooting/selfsupport/`）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| Cookie | [`MS_Cookie.md`](MS_Cookie) | 2021-10-03 |
| キャッシュ・コントロールのHTTPヘッダ | [`MS_HTTPCacheControlHeaders.md`](MS_HTTPCacheControlHeaders) | 2021-04-01 |
| セキュリティ強化のHTTPヘッダ | [`MS_SecurityHTTPHeaders.md`](MS_SecurityHTTPHeaders) | 2021-04-01 |
| CORS (Cross-Origin Resource Sharing) | [`MS_CORS.md`](MS_CORS) | 2021-10-03 |
| SameSite属性の件 | [`MS_SameSiteAttribute.md`](MS_SameSiteAttribute) | 2020-11-27 |
| クロス ドメイン接続 | [`MS_CrossDomainConnection.md`](MS_CrossDomainConnection) | 2020-09-24 |
| WebAPIの認証 | [`MS_WebAPIAuthentication.md`](MS_WebAPIAuthentication) | 2018-11-10 |
| netstatコマンド | [`MS_NetstatCommand.md`](MS_NetstatCommand) | 2020-04-25 |
| 管理特権が必要になる処理 | [`MS_OperationsRequiringAdminPrivileges.md`](MS_OperationsRequiringAdminPrivileges) | 2018-06-14 |
| ASP.NETで考慮すべきタイムアウト値 | [`MS_ASPNETTimeoutValues.md`](MS_ASPNETTimeoutValues) | 2020-07-02 |

※ フェーズ22〜24 も 3 サイト間でのページ名衝突なし（`MS_` プレフィックス不要）。\
※ 元 Wiki の「nslookupコマンド」「DNSLintコマンド」は 3 サイトのダンプいずれにも実体が無い\
　 リンク切れであったため、[`MS_DNSServer.md`](MS_DNSServer) 内の節に統合した（TODO.md に記録）。

### フェーズ25（10ページ・図なし）

配置先: `techinfoofmicrosofttech/infrastructure/webapi/`（WebAPI のインターフェイス系）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| SOAP | [`MS_SOAP.md`](MS_SOAP) | 2020-04-19 |
| REST | [`MS_REST.md`](MS_REST) | 2020-04-19 |
| Swagger (OpenAPI) | [`MS_SwaggerOpenAPI.md`](MS_SwaggerOpenAPI) | 2019-09-27 |
| gRPC | [`MS_gRPC.md`](MS_gRPC) | 2020-04-08 |
| GraphQL | [`MS_GraphQL.md`](MS_GraphQL) | 2021-09-30 |
| OData | [`MS_OData.md`](MS_OData) | 2020-04-20 |
| Graph API | [`MS_GraphAPI.md`](MS_GraphAPI) | 2021-03-08 |
| API Gateway | [`MS_APIGateway.md`](MS_APIGateway) ※ | 2020-01-07 |
| ASP.NET Web API | [`MS_ASPNETWebAPI.md`](MS_ASPNETWebAPI) | 2025-05-22 |
| ASP.NET Web Service | [`MS_ASPNETWebService.md`](MS_ASPNETWebService) | 2020-04-19 |

※ dotnetdevelopmentinfrastructure 側に同名ページ「API Gateway」があるため `MS_` プレフィックスを付与。\
　 TODO.md での予約名は `MS_APIGateway.md` であったが、移行時に衝突が判明したため変更した。

### フェーズ26（10ページ・図なし）

配置先: `techinfoofmicrosofttech/infrastructure/webapi/`（ペイロード形式・ツール・HTTP バージョン）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| XML | [`MS_XML.md`](MS_XML) | 2020-04-19 |
| JSON | [`MS_JSON.md`](MS_JSON) | 2019-11-04 |
| MessagePack | [`MS_MessagePack.md`](MS_MessagePack) | 2020-01-08 |
| Protocol Buffers | [`MS_ProtocolBuffers.md`](MS_ProtocolBuffers) | 2020-04-08 |
| CBOR | [`MS_CBOR.md`](MS_CBOR) | 2020-03-12 |
| cURLコマンド | [`MS_CurlCommand.md`](MS_CurlCommand) | 2018-06-27 |
| Postman | [`MS_Postman.md`](MS_Postman) | 2022-01-14 |
| HTTP/2について調べてみた。 | [`MS_HTTP2.md`](MS_HTTP2) | 2021-03-31 |
| HTTP/3について調べてみた。 | [`MS_HTTP3.md`](MS_HTTP3) | 2020-11-12 |
| ASP.NET SignalR | [`MS_ASPNETSignalR.md`](MS_ASPNETSignalR) | 2018-01-29 |

### フェーズ27（10ページ・図なし）

配置先: `techinfoofmicrosofttech/infrastructure/identity/`\
（`LocalMachineCertificateStore` のみ `troubleshooting/selfsupport/`）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| SCIM | [`MS_SCIM.md`](MS_SCIM) | 2020-04-19 |
| PMI（権限管理基盤） | [`MS_PMI.md`](MS_PMI) | 2019-10-29 |
| SAML / WS-FED | [`MS_SAMLWSFED.md`](MS_SAMLWSFED) | 2021-12-14 |
| WS-Federation | [`MS_WSFederation.md`](MS_WSFederation) | 2019-04-15 |
| STS系ミドルウェア | [`MS_STSMiddleware.md`](MS_STSMiddleware) | 2020-05-21 |
| ワンタイム・パスワード | [`MS_OneTimePassword.md`](MS_OneTimePassword) | 2020-08-17 |
| 生体認証 | [`MS_BiometricAuthentication.md`](MS_BiometricAuthentication) | 2019-09-09 |
| LoA(Level of Assurance) | [`MS_LoA.md`](MS_LoA) | 2020-09-23 |
| Role Based Access Control (RBAC) | [`MS_RBAC.md`](MS_RBAC) | 2021-09-08 |
| ローカルマシンの証明書ストアの更新処理 | [`MS_LocalMachineCertificateStore.md`](MS_LocalMachineCertificateStore) | 2017-04-05 |

※ フェーズ26・27 は 3 サイト間でのページ名衝突なし。\
※ フェーズ27 は、フェーズ21〜24 で予約済みだった認証基盤系の TODO を消化したもの。

### フェーズ28（10ページ・図なし）

配置先: `techinfoofmicrosofttech/infrastructure/identity/`（トークン・フェデレーション・暗号の中核）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| トークン | [`MS_Token.md`](MS_Token) | 2026-06-04 |
| PPID | [`MS_PPID.md`](MS_PPID) | 2020-11-28 |
| JWT | [`MS_JWT.md`](MS_JWT) | 2020-10-13 |
| SAML | [`MS_SAML.md`](MS_SAML) | 2020-04-19 |
| OpenID / OAuth / OpenID Connect | [`MS_OpenIDOAuth.md`](MS_OpenIDOAuth) | 2021-03-17 |
| WIF | [`MS_WIF.md`](MS_WIF) | 2020-07-02 |
| FIDO | [`MS_FIDO.md`](MS_FIDO) | 2020-08-17 |
| FIDO2 | [`MS_FIDO2.md`](MS_FIDO2) | 2021-05-08 |
| BouncyCastle | [`MS_BouncyCastle.md`](MS_BouncyCastle) | 2019-04-15 |
| .NETの署名・暗号化アルゴリズム | [`MS_DotNetCryptoAlgorithms.md`](MS_DotNetCryptoAlgorithms) | 2020-11-28 |

### フェーズ29（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/identity/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| ASP.NET Forms認証 | [`MS_ASPNETFormsAuthentication.md`](MS_ASPNETFormsAuthentication) | 2020-08-21 | `MS_ASPNETFormsAuthentication_1.png` |
| ASP.NET Identity | [`MS_ASPNETIdentity.md`](MS_ASPNETIdentity) | 2020-09-18 | － |
| IISのSSL設定 | [`MS_IISSSLSettings.md`](MS_IISSSLSettings) | 2021-06-07 | － |
| FIM/MIM | [`MS_FIMMIM.md`](MS_FIMMIM) | 2019-06-20 | － |
| Active Directory（移行） | [`MS_ActiveDirectoryMigration.md`](MS_ActiveDirectoryMigration) | 2019-05-31 | － |
| AD移行の注意点 | [`MS_ADMigrationNotes.md`](MS_ADMigrationNotes) | 2017-10-06 | － |
| Active Directory（バックアップ） | [`MS_ActiveDirectoryBackup.md`](MS_ActiveDirectoryBackup) | 2018-01-24 | － |
| プログラムの配付技術 | [`MS_SoftwareDeploymentTechnology.md`](MS_SoftwareDeploymentTechnology) | 2020-02-27 | － |
| FIDO1 | [`MS_FIDO1.md`](MS_FIDO1) | 2019-03-01 | － |
| FIDO認証器 | [`MS_FIDOAuthenticator.md`](MS_FIDOAuthenticator) | 2021-05-08 | － |

### フェーズ30（10ページ・図なし）

配置先: `techinfoofmicrosofttech/infrastructure/identity/`（Azure AD / Azure 認可系）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| Azure Active Directory B2C | [`MS_AzureADB2C.md`](MS_AzureADB2C) | 2021-07-24 |
| Azure Active Directory B2B collaboration | [`MS_AzureADB2B.md`](MS_AzureADB2B) | 2021-08-30 |
| Azure Active Directory Domain Services | [`MS_AzureADDomainServices.md`](MS_AzureADDomainServices) | 2021-08-31 |
| Azure Active Directory Identity Protection | [`MS_AzureADIdentityProtection.md`](MS_AzureADIdentityProtection) | 2021-03-17 |
| Web Account Manager API | [`MS_WebAccountManagerAPI.md`](MS_WebAccountManagerAPI) | 2017-10-11 |
| Azureのアクセス制御と権限 | [`MS_AzureAccessControl.md`](MS_AzureAccessControl) | 2025-06-11 |
| Azure Resource Manager (ARM) | [`MS_AzureResourceManager.md`](MS_AzureResourceManager) | 2021-03-17 |
| Azure サービス プリンシパル | [`MS_AzureServicePrincipal.md`](MS_AzureServicePrincipal) | 2021-09-30 |

※ 「Azure Active Directory 条件付きアクセス」と「Azure Managed ID」の 2 行は、\
　 **後のフェーズで別ファイル名により再度移行されていた**ことが判明したため、\
　 統合のうえ本表から削除した（詳細はフェーズ94 の注記を参照）。\
　 統合後の記載は `MS_AzureConditionalAccess.md` /\
　 `MS_AzureManagedID.md` の行（後述）に一本化されている。

※ フェーズ28〜30 は、AGENTS.md 改訂後の**プレフィックス必須ルール**で作成した
（全ファイルが `MS_` 付き）。※ フェーズ28 の `MS_OpenIDOAuth.md` は OAuth / OIDC のハブ ページであり、
配下の詳細ページ（JWS / JWE / SAML 各仕様等）は TODO.md に予約した。

### フェーズ31（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/identity/{federation,authentication}/`、`programming/`\
（フェーズ28 で予約した **JOSE 系（JWT の周辺仕様）** と、署名・暗号／端末側の認証基盤）

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| JOSE | [`MS_JOSE.md`](MS_JOSE) | 2019-03-10 | － |
| JWS | [`MS_JWS.md`](MS_JWS) | 2019-03-10 | `MS_JWS_1.png` / `MS_JWS_2.png` |
| JWE | [`MS_JWE.md`](MS_JWE) | 2019-06-24 | － |
| JWK | [`MS_JWK.md`](MS_JWK) | 2019-05-14 | － |
| Authentication Context | [`MS_AuthenticationContext.md`](MS_AuthenticationContext) | 2019-05-27 | － |
| XML署名・暗号 | [`MS_XMLSignatureEncryption.md`](MS_XMLSignatureEncryption) | 2020-08-25 | － |
| Web Authentication API | [`MS_WebAuthenticationAPI.md`](MS_WebAuthenticationAPI) | 2019-05-18 | － |
| TPM（Trusted Platform Module） | [`MS_TPM.md`](MS_TPM) | 2021-06-23 | － |
| Windows Hello + Microsoft Passport | [`MS_WindowsHelloAndMicrosoftPassport.md`](MS_WindowsHelloAndMicrosoftPassport) | 2019-03-07 | － |
| Windows Hello | [`MS_WindowsHello.md`](MS_WindowsHello) | 2018-02-03 | － |

※ TODO.md では `MS_WindowsHello.md` を「Windows Hello + Microsoft Passport」に予約していたが、\
　 元 Wiki には「Windows Hello + Microsoft Passport」（関係の概説）と「Windows Hello」（機能本体）が\
　 **別ページとして存在する**ため、前者を `MS_WindowsHelloAndMicrosoftPassport.md`、\
　 後者を `MS_WindowsHello.md` に割り当てた（既存のリンク元は「Windows Hello の機能」を指しており、\
　 この対応の方が自然なため）。「Microsoft Passport」単独ページは TODO.md に予約した。

### フェーズ32（10ページ・図なし）

配置先: `techinfoofmicrosofttech/infrastructure/identity/federation/`（SAML 2.0 の仕様一式）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| SAMLの仕様を読む。 | [`MS_SAMLSpecReading.md`](MS_SAMLSpecReading) | 2020-08-03 |
| SAML Core | [`MS_SAMLCore.md`](MS_SAMLCore) | 2019-12-04 |
| SAML Assertions | [`MS_SAMLAssertions.md`](MS_SAMLAssertions) | 2019-12-04 |
| SAML Protocols | [`MS_SAMLProtocols.md`](MS_SAMLProtocols) | 2019-04-24 |
| SAML Bindings | [`MS_SAMLBindings.md`](MS_SAMLBindings) | 2019-05-28 |
| SAML Profiles | [`MS_SAMLProfiles.md`](MS_SAMLProfiles) | 2019-04-20 |
| SAML Metadata | [`MS_SAMLMetadata.md`](MS_SAMLMetadata) | 2019-04-25 |
| SAML Signature or Encryption | [`MS_SAMLSignatureEncryption.md`](MS_SAMLSignatureEncryption) | 2019-04-24 |
| SAMLを実装する。 | [`MS_SAMLImplementation.md`](MS_SAMLImplementation) | 2021-05-21 |
| SAMLの実装を検証する。 | [`MS_SAMLImplementationVerification.md`](MS_SAMLImplementationVerification) | 2023-03-27 |

### フェーズ33（10ページ・図なし）

配置先: `techinfoofmicrosofttech/infrastructure/identity/{federation,authentication}/`\
（ASP.NET Identity / ASP.NET Core Identity と、その STS 実装）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| ASP.NET Core Identity | [`MS_ASPNETCoreIdentity.md`](MS_ASPNETCoreIdentity) | 2020-09-18 |
| ASP.NET Core における 認証 | [`MS_ASPNETCoreAuthentication.md`](MS_ASPNETCoreAuthentication) | 2018-04-25 |
| ASP.NET Forms認証 vs ASP.NET Identity | [`MS_FormsAuthVsASPNETIdentity.md`](MS_FormsAuthVsASPNETIdentity) | 2017-10-05 |
| ASP.NET Identityの外部ログイン | [`MS_ASPNETIdentityExternalLogin.md`](MS_ASPNETIdentityExternalLogin) | 2019-08-28 |
| ASP.NET IdentityによるSTS実装 | [`MS_ASPNETIdentitySTS.md`](MS_ASPNETIdentitySTS) | 2018-08-26 |
| ASP.NET IdentityのOAuth2によるSTS実装 | [`MS_ASPNETIdentitySTSOAuth2.md`](MS_ASPNETIdentitySTSOAuth2) | 2020-07-02 |
| ASP.NET IdentityのOAuth2拡張によるSTS実装 | [`MS_ASPNETIdentitySTSOAuth2Ext.md`](MS_ASPNETIdentitySTSOAuth2Ext) | 2019-02-06 |
| ASP.NET IdentityのOIDCによるSTS実装 | [`MS_ASPNETIdentitySTSOIDC.md`](MS_ASPNETIdentitySTSOIDC) | 2019-02-06 |
| ASP.NET Identity の Community STS | [`MS_ASPNETIdentityCommunitySTS.md`](MS_ASPNETIdentityCommunitySTS) | 2020-09-18 |
| ASP.NET でSessionCookie、Cookie認証Ticketを共有する方法 | [`MS_ASPNETCookieSharing.md`](MS_ASPNETCookieSharing) | 2020-07-16 |

※ フェーズ31〜33 で、**フェデレーション系の主要仕様（JOSE / SAML）と\
　 .NET 側の実装（ASP.NET Identity 系）が一通り揃った**。\
　 未移行で残っている大物は **OAuth 2.0 / OpenID Connect の個別仕様群**（約 60 ページ）で、\
　 これらは TODO.md の「Windows 認証・AD 系」に予約してある。

### フェーズ34（10ページ・図なし）

配置先: `techinfoofmicrosofttech/programming/`\
（**ASP.NET / Web アプリ UI サブシステム**。`MS_FrontPage.md` の\
「プログラミング」枝が最も薄かったため、その中核を埋めた）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| ASP.NET | [`MS_ASPNET.md`](MS_ASPNET) | 2021-11-16 |
| ASP.NET Web Forms | [`MS_ASPNETWebForms.md`](MS_ASPNETWebForms) | 2018-02-02 |
| ASP.NET MVC | [`MS_ASPNETMVC.md`](MS_ASPNETMVC) | 2018-04-17 |
| ASP.NET Web Pages | [`MS_ASPNETWebPages.md`](MS_ASPNETWebPages) | 2018-11-30 |
| SPAとMPA | [`MS_SPAAndMPA.md`](MS_SPAAndMPA) | 2021-12-31 |
| Single-page application | [`MS_SinglePageApplication.md`](MS_SinglePageApplication) | 2021-06-15 |
| ASP.NET SPA | [`MS_ASPNETSPA.md`](MS_ASPNETSPA) | 2026-06-10 |
| Blazor | [`MS_Blazor.md`](MS_Blazor) | 2026-04-16 |
| ASP.NET Core | [`MS_ASPNETCore.md`](MS_ASPNETCore) | 2020-07-16 |
| ASP.NET Core MVC | [`MS_ASPNETCoreMVC.md`](MS_ASPNETCoreMVC) | 2020-02-10 |

※ 本フェーズで、`MS_ASPNET.md`（被参照 8 ページ）・`MS_ASPNETMVC.md`（同 6 ページ）\
　 という**被参照数の多いプレースホルダ**が解消し、28 箇所をリンクに張り替えた。

※ 予約ファイル名の**二重予約**を 2 件解消した（同一の元ページに 2 つの名前が\
　 予約されていたもの）。いずれも**先に使われていた側**へ統一している。

| 元ページ名 | 統一後 | 破棄した予約 |
| --- | --- | --- |
| VSソリューション プロジェクトの構成検討 | `MS_VSSolutionStructure.md` | `MS_VSSolutionProjectStructure.md` |
| ASP.NET Coreへの移行 | `MS_MigrationToASPNETCore.md` | `MS_ASPNETCoreMigration.md` |
| .NET Standardへの移行 | `MS_MigrationToDotNetStandard.md` | `MS_DotNetStandardMigration.md` |

### フェーズ35（10ページ・図なし）

配置先: `techinfoofmicrosofttech/programming/`（**.NET ランタイムと開発ツール**）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| .NET Core | [`MS_DotNetCore.md`](MS_DotNetCore) | 2025-04-21 |
| .NET Standard | [`MS_DotNetStandard.md`](MS_DotNetStandard) | 2025-06-18 |
| Mono | [`MS_Mono.md`](MS_Mono) | 2020-12-11 |
| .NET 6 | [`MS_DotNet6.md`](MS_DotNet6) | 2025-06-17 |
| .NET 8 | [`MS_DotNet8.md`](MS_DotNet8) | 2025-06-17 |
| ReadyToRun + Tiered Compilation | [`MS_ReadyToRunAndTieredCompilation.md`](MS_ReadyToRunAndTieredCompilation) | 2019-09-24 |
| .NET Standardへの移行 | [`MS_MigrationToDotNetStandard.md`](MS_MigrationToDotNetStandard) | 2026-01-15 |
| 開発ツール | [`MS_DevelopmentTools.md`](MS_DevelopmentTools) | 2026-05-25 |
| Visual Studio | [`MS_VisualStudio.md`](MS_VisualStudio) | 2026-07-09 |
| VS系コンテンツ | [`MS_VisualStudioContents.md`](MS_VisualStudioContents) | 2021-06-15 |

※ `.NET Framework` は本文が `[[コチラ>.NET開発#kc9b3965]]` のみの**リダイレクト ページ**\
　（34 バイト）だったため移行対象から外した。TODO.md の `MS_DotNetFramework.md` 予約は残す。

### フェーズ36（10ページ・図なし）

配置先: `programming/`（言語）、`infrastructure/shell/`（スクリプト系）、\
`officeandclericaltopics/`（VBA）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| C Sharp | [`MS_CSharp.md`](MS_CSharp) | programming | 2018-10-23 |
| VB.NET | [`MS_VBNET.md`](MS_VBNET) | programming | 2020-12-11 |
| VB 6.0 | [`MS_VB6.md`](MS_VB6) | programming | 2026-01-15 |
| F Sharp | [`MS_FSharp.md`](MS_FSharp) | programming | 2018-09-12 |
| VC++ | [`MS_VCPlusPlus.md`](MS_VCPlusPlus) | programming | 2020-04-26 |
| VB ⇔ C Sharp 変換 | [`MS_VBToCSharpConversion.md`](MS_VBToCSharpConversion) | programming | 2020-08-31 |
| Visual Basic for Applications (VBA) | [`MS_VBA.md`](MS_VBA) | officeandclericaltopics | 2025-04-18 |
| スクリプティング | [`MS_Scripting.md`](MS_Scripting) | infrastructure/shell | 2025-07-08 |
| WSH | [`MS_WSH.md`](MS_WSH) | infrastructure/shell | 2022-02-21 |
| VBS | [`MS_VBS.md`](MS_VBS) | infrastructure/shell | 2025-07-08 |

※ `F Sharp` は元ページが**見出しのみで本文が空**だったため、\
　他の [.NET言語](MS_DotNetLanguages) 系ページと揃う程度の基本事項を補って記述した（移行メモに明記）。

### フェーズ37（10ページ・図なし）

配置先: `techinfoofmicrosofttech/infrastructure/identity/federation/`\
（**OAuth 2.0 / OpenID Connect の中核**）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| OAuth | [`MS_OAuth.md`](MS_OAuth) | 2021-07-14 |
| OAuth 1.0 | [`MS_OAuth10.md`](MS_OAuth10) | 2026-05-20 |
| OAuth 2.0 | [`MS_OAuth20.md`](MS_OAuth20) | 2026-05-20 |
| OAuth 2.1 | [`MS_OAuth21.md`](MS_OAuth21) | 2026-06-04 |
| OAuth PKCE | [`MS_OAuthPKCE.md`](MS_OAuthPKCE) | 2021-04-21 |
| OAuth 2.0 のトークン | [`MS_OAuth20Tokens.md`](MS_OAuth20Tokens) | 2026-06-04 |
| OAuth 2.0 拡張 | [`MS_OAuth20Extensions.md`](MS_OAuth20Extensions) | 2026-06-04 |
| OpenID | [`MS_OpenID.md`](MS_OpenID) | 2018-10-09 |
| OpenID Connect | [`MS_OpenIDConnect.md`](MS_OpenIDConnect) | 2026-05-20 |
| JWTとOAuth2.0 | [`MS_JWTAndOAuth2.md`](MS_JWTAndOAuth2) | 2020-10-13 |

※ `OAuth 1.0` も元ページの「概要 / 詳細」が空だったため、基本事項を補って記述した。

※ 張り替え時に、**ラベルと予約ファイル名の食い違い**を 1 件修正した。\
　`MS_PowerShell.md` と `MS_RegistrySettings.md` の「WSH」が `MS_VBS.md` を\
　指していたので、`MS_WSH.md` に正した。

※ フェーズ35〜37 で、`MS_FrontPage.md` の**プログラミング枝の中核**\
　（.NET ランタイム・言語・開発ツール）と、**OAuth / OIDC の中核**が揃った。\
　OAuth / OIDC の個別仕様（JAR / JARM / PAR / DPoP / mTLS / FAPI 等 約 40 ページ）は\
　TODO.md の「Windows 認証・AD 系」に予約済み。

### フェーズ38（10ページ・図1＋添付1）

配置先: `techinfoofmicrosofttech/programming/`（**デスクトップ／ネイティブ系 UI**）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| Windows Forms | [`MS_WindowsForms.md`](MS_WindowsForms) | 2019-08-23 |
| WPF | [`MS_WPF.md`](MS_WPF) | 2019-08-23 |
| Windows Form vs WPF | [`MS_WindowsFormsVsWPF.md`](MS_WindowsFormsVsWPF) | 2021-06-15 |
| XAML | [`MS_XAML.md`](MS_XAML) | 2021-05-19 |
| UWP | [`MS_UWP.md`](MS_UWP) | 2021-10-27 |
| Xamarin | [`MS_Xamarin.md`](MS_Xamarin) | 2021-05-19 |
| .NET MAUI | [`MS_DotNetMAUI.md`](MS_DotNetMAUI) | 2021-05-19 |
| Silverlight | [`MS_Silverlight.md`](MS_Silverlight) | 2020-04-20 |
| .NETのクロスプラットフォーム対応 | [`MS_DotNetCrossPlatform.md`](MS_DotNetCrossPlatform) | 2026-01-15 |
| COM | [`MS_COM.md`](MS_COM) | 2019-10-29 |

添付ファイル（`.NETのクロスプラットフォーム対応`）:

| 元の添付 | 出力先 |
| --- | --- |
| XNET.png（図） | `MS_DotNetCrossPlatform_1.png` |
| XNET.xlsx（図以外） | `MS_DotNetCrossPlatform_XNET.xlsx` |

※ `WPF` / `Silverlight` / `UWP` / `Xamarin` は、いずれも本文執筆時から
　 **決着が付いた技術**なので、現状（サポート終了・後継）を補足として明記した。

### フェーズ39（10ページ・図なし）

配置先: `infrastructure/` 配下（**Web サーバ・可用性・サービス・Linux 互換環境**）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| IIS | [`MS_IIS.md`](MS_IIS) | `windowsos/` | 2021-06-28 |
| NLB | [`MS_NLB.md`](MS_NLB) | `network/` | 2020-10-12 |
| WCF | [`MS_WCF.md`](MS_WCF) | `webapi/` | 2020-04-19 |
| Windowsサービス | [`MS_WindowsService.md`](MS_WindowsService) | `windowsos/` | 2017-03-12 |
| サービス・タスク系のいろいろ | [`MS_ServiceAndTaskTopics.md`](MS_ServiceAndTaskTopics) | `windowsos/` | 2021-07-05 |
| サービス・タスク系のアカウント問題 | [`MS_ServiceAndTaskAccountIssues.md`](MS_ServiceAndTaskAccountIssues) | `windowsos/` | 2021-05-31 |
| コンテナ技術 | [`MS_ContainerTechnology.md`](MS_ContainerTechnology) | `platform/` | 2020-11-30 |
| Windows Subsystem for Linux | [`MS_WSL.md`](MS_WSL) | `platform/` | 2022-02-24 |
| Linuxサブシステム | [`MS_LinuxSubsystem.md`](MS_LinuxSubsystem) | `platform/` | 2025-09-30 |
| SSH | [`MS_SSH.md`](MS_SSH) | `shell/` | 2026-05-13 |

※ `Windows Subsystem for Linux` の記述は **WSL 1 前提**だったため、
　 WSL 2 で前提が逆転している点（Hyper-V を使う／本物の Linux カーネル）を明記した。

※ TODO.md にあった `MS_WSLAndWSL2.md`（元ページ名「WSL、WSL2」）は
　 **ダンプに該当ページが存在しない重複予約**だったため削除し、
　 参照元（`MS_ClericalWork.md`）を `MS_WSL.md` に張り替えた。

### フェーズ40（10ページ・図なし）

配置先: `infrastructure/`（クラウド・ミドルウェア）、`programming/`（.NET）、`officeandclericaltopics/`

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Azure | [`MS_Azure.md`](MS_Azure) | `platform/` | 2025-06-11 |
| Azureのシェル | [`MS_AzureShell.md`](MS_AzureShell) | `shell/` | 2026-05-13 |
| SQL Server | [`MS_SQLServer.md`](MS_SQLServer) | `platform/` | 2026-05-27 |
| Office 365 | [`MS_Office365.md`](MS_Office365) | `officeandclericaltopics/` | 2025-04-18 |
| その他、開発の色々 | [`MS_MiscDevelopmentTopics.md`](MS_MiscDevelopmentTopics) | `programming/` | 2021-04-05 |
| ASP.NET Coreへの移行 | [`MS_MigrationToASPNETCore.md`](MS_MigrationToASPNETCore) | `programming/` | 2026-01-15 |
| OWIN | [`MS_OWIN.md`](MS_OWIN) | `programming/` | 2018-04-26 |
| .NET config | [`MS_DotNetConfig.md`](MS_DotNetConfig) | `programming/` | 2020-09-23 |
| ASP.NET Web Forms vs ASP.NET MVC | [`MS_ASPNETWebFormsVsMVC.md`](MS_ASPNETWebFormsVsMVC) | `programming/` | 2021-06-15 |
| .NET 5 | [`MS_DotNet5.md`](MS_DotNet5) | `programming/` | 2025-04-21 |

※ `Azure` / `SQL Server` は**索引ページ**なので、リンク集の構造を保ちつつ
　 前提となる全体像（提供形態・サービスの分類軸）を補足した。

※ 張り替え時に、**予約済みだが実は移行済み**だったものを 4 件見つけ、
　 プレースホルダをリンクに直し TODO.md の行を削除した。
　 `MS_ASPNETTimeoutValues` / `MS_COMMemoryLeak` /
　 `MS_ASPNETIdentity` / `MS_ASPNETFormsAuthentication`

※ フェーズ38〜40 で、`MS_FrontPage.md` の
　 **UIサブシステム（デスクトップ）**・**インフラの主要ロール（IIS / NLB / コンテナ / WSL）**・
　 **クラウド（Azure）** の枝が揃った。

### フェーズ41（10ページ・図1）

配置先: `techinfoofmicrosofttech/programming/`（**デスクトップ／XAML 系 UI の残り**）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| デスクトップ・アプリ | [`MS_DesktopApplications.md`](MS_DesktopApplications) | 2026-06-28 |
| WPF/Silverlight | [`MS_WPFSilverlight.md`](MS_WPFSilverlight) | 2020-04-20 |
| WPFの機能 | [`MS_WPFFeatures.md`](MS_WPFFeatures) | 2018-03-01 |
| Uno Platform | [`MS_UnoPlatform.md`](MS_UnoPlatform) | 2026-06-29 |
| Xamarin.Forms | [`MS_XamarinForms.md`](MS_XamarinForms) | 2020-09-04 |
| ClickOnce | [`MS_ClickOnce.md`](MS_ClickOnce) | 2020-07-02 |
| XBAP | [`MS_XBAP.md`](MS_XBAP) | 2017-08-07 |
| Windowsストアアプリ | [`MS_WindowsStoreApp.md`](MS_WindowsStoreApp) | 2017-03-12 |
| Windows App SDK | [`MS_WindowsAppSDK.md`](MS_WindowsAppSDK) | 2026-07-14 |
| Desktop Bridge | [`MS_DesktopBridge.md`](MS_DesktopBridge) | 2019-10-29 |

添付ファイル: `ClickOnce_1.png`（図）→ `MS_ClickOnce_1.png`

※ `Windowsストアアプリ` は元ページが**見出しのみで本文が空**（455 バイト）だったため、
　 他ページの記述と整合する形で基本事項を補って記述した。

※ TODO.md にあった `MS_UISubsystem.md`（元ページ名「UIサブシステム」）は、
　 実体が**カテゴリ名でありページが存在しない**ことが判明したため予約を削除し、
　 参照元（`MS_WindowsFormsVsWPF.md`）を `MS_DesktopApplications.md` に張り替えた。

### フェーズ42（10ページ・図なし）

配置先: `programming/`（.NET 移行・言語・開発ツール）、`officeandclericaltopics/`

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| .NET Coreへの移行 | [`MS_MigrationToDotNetCore.md`](MS_MigrationToDotNetCore) | `programming/` | 2026-01-15 |
| .NET 5への移行 | [`MS_MigrationToDotNet5.md`](MS_MigrationToDotNet5) | `programming/` | 2026-01-15 |
| .NET 10 | [`MS_DotNet10.md`](MS_DotNet10) | `programming/` | 2025-06-17 |
| Visual Studio Code | [`MS_VisualStudioCode.md`](MS_VisualStudioCode) | `programming/` | 2026-07-09 |
| 64bit対応 | [`MS_Support64bit.md`](MS_Support64bit) | `programming/` | 2026-01-15 |
| VB6.0からVB（.NET）へのコンバージョン | [`MS_VB6ToVBNETConversion.md`](MS_VB6ToVBNETConversion) | `programming/` | 2026-01-15 |
| マネージドコードとアンマネージドコードのブリッジ | [`MS_ManagedUnmanagedBridge.md`](MS_ManagedUnmanagedBridge) | `programming/` | 2024-11-14 |
| 非同期処理 | [`MS_AsynchronousProcessing.md`](MS_AsynchronousProcessing) | `programming/` | 2019-07-26 |
| 技術文書中での Shall / Should / May | [`MS_ShallShouldMay.md`](MS_ShallShouldMay) | `programming/` | 2018-10-27 |
| Office サーバー サイド オートメーション | [`MS_OfficeServerSideAutomation.md`](MS_OfficeServerSideAutomation) | `officeandclericaltopics/` | 2021-06-15 |

※ `.NET 10` の「GPT概説要点」節は、**生成 AI による要約であることが元ページに
　 明示されていた**ため、見出しを「主な強化点」に改めた上で
　 一次情報での確認が必要である旨を移行メモとして残した。

### フェーズ43（10ページ・図2）

配置先: `infrastructure/shell/`（Azure シェル）、`infrastructure/platform/`（仮想化・冗長化）、`infrastructure/network/`

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Azure Cloud Shell | [`MS_AzureCloudShell.md`](MS_AzureCloudShell) | `shell/` | 2022-12-12 |
| Azure CLI | [`MS_AzureCLI.md`](MS_AzureCLI) | `shell/` | 2021-08-27 |
| Azure PowerShell | [`MS_AzurePowerShell.md`](MS_AzurePowerShell) | `shell/` | 2021-09-13 |
| WSL → WSL2 | [`MS_WSLToWSL2.md`](MS_WSLToWSL2) | `platform/` | 2025-10-29 |
| Hyper-V | [`MS_HyperV.md`](MS_HyperV) | `platform/` | 2021-06-28 |
| 冗長化アーキテクチャ | [`MS_RedundancyArchitecture.md`](MS_RedundancyArchitecture) | `platform/` | 2017-04-28 |
| MSCS/WSFC | [`MS_MSCSWSFC.md`](MS_MSCSWSFC) | `platform/` | 2021-03-15 |
| NLB？MSCS/WSFC？ | [`MS_NLBvsMSCSWSFC.md`](MS_NLBvsMSCSWSFC) | `platform/` | 2020-10-20 |
| リモートデスクトップサービス（旧ターミナルサービス） | [`MS_RemoteDesktopServices.md`](MS_RemoteDesktopServices) | `platform/` | 2022-08-29 |
| RDP | [`MS_RDP.md`](MS_RDP) | `network/` | 2021-05-14 |

添付ファイル:

| 元ページ | 元の添付 | 出力先 |
| --- | --- | --- |
| MSCS/WSFC | BlockDiagramOfMSCS.png | `MS_MSCSWSFC_1.png` |
| リモートデスクトップサービス | RDService.png | `MS_RemoteDesktopServices_1.png` |

※ 張り替え時に、**予約済みだが実は移行済み**だったものを 4 件見つけ、
　 プレースホルダをリンクに直し TODO.md の行を削除した。
　 `MS_NICTeaming` / `MS_NetworkRedundancy` / `MS_DCRedundancy` / `MS_ProxySettings`

※ フェーズ41〜43 で、`MS_FrontPage.md` の
　 **デスクトップ・アプリ枝**（Windows Forms / WPF / XAML 系の全体像と ClickOnce / XBAP）、
　 **.NET 移行系の枝**（.NET Core / .NET 5 / .NET 10 への移行）、
　 **冗長化・仮想化・リモート デスクトップの枝**が揃った。

### フェーズ44（10ページ・図1）

配置先: `techinfoofmicrosofttech/infrastructure/identity/federation/`（**OAuth / OIDC の個別仕様**）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| JWA | [`MS_JWA.md`](MS_JWA) | 2020-02-09 |
| COSE | [`MS_COSE.md`](MS_COSE) | 2020-01-08 |
| OAuth 2.0 Form Post Response Mode | [`MS_OAuth20FormPostResponseMode.md`](MS_OAuth20FormPostResponseMode) | 2019-06-25 |
| OAuth 2.0 Token Introspection | [`MS_TokenIntrospection.md`](MS_TokenIntrospection) | 2021-11-15 |
| OAuth 2.0 Token Revocation | [`MS_TokenRevocation.md`](MS_TokenRevocation) | 2021-04-21 |
| OAuth 2.0 for Native Apps | [`MS_OAuthForNativeApps.md`](MS_OAuthForNativeApps) | 2021-04-21 |
| OAuth 2.0 Device Authorization Grant | [`MS_DeviceAuthorizationGrant.md`](MS_DeviceAuthorizationGrant) | 2020-12-18 |
| CIBA(Client Initiated Backchannel Authentication) | [`MS_CIBA.md`](MS_CIBA) | 2020-12-18 |
| Financial API (FAPI) | [`MS_FAPI.md`](MS_FAPI) | 2020-11-28 |
| FAPI Part 2 (Read and Write API Security Profile) | [`MS_FAPIPart2.md`](MS_FAPIPart2) | 2020-11-10 |

添付ファイル: `ciba.png`（図）→ `MS_CIBA_1.png`

※ `OAuth 2.0 Token Introspection` の Request 節の説明が
　 `OAuth 2.0 Token Revocation` からの**コピー時の取り違え**（「取り消したいトークン」
　 「Revocation Endpoint に送信する」）になっていたため訂正した。

### フェーズ45（10ページ・図4）

配置先: `infrastructure/platform/`（仮想化・クラウド）、`programming/`、`designpoints/`

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| WSLg | [`MS_WSLg.md`](MS_WSLg) | `platform/` | 2022-02-24 |
| Docker for Windows | [`MS_DockerForWindows.md`](MS_DockerForWindows) | `platform/` | 2026-07-12 |
| Docker Desktop for Windows | [`MS_DockerDesktopForWindows.md`](MS_DockerDesktopForWindows) | `platform/` | 2026-07-12 |
| Hyper-V ネットワークの仮想化 | [`MS_HyperVNetworkVirtualization.md`](MS_HyperVNetworkVirtualization) | `platform/` | 2020-05-07 |
| Azureの仮想ネットワーク | [`MS_AzureVirtualNetwork.md`](MS_AzureVirtualNetwork) | `platform/` | 2021-03-18 |
| Key Vault | [`MS_AzureKeyVault.md`](MS_AzureKeyVault) | `platform/` | 2021-03-18 |
| Azure IoT Hub | [`MS_AzureIoTHub.md`](MS_AzureIoTHub) | `platform/` | 2023-02-08 |
| IoT | [`MS_IoT.md`](MS_IoT) | `programming/` | 2021-05-10 |
| クラウド系開発 | [`MS_CloudDevelopment.md`](MS_CloudDevelopment) | `programming/` | 2020-03-23 |
| クラウド設計パターン | [`MS_CloudDesignPatterns.md`](MS_CloudDesignPatterns) | `designpoints/` | 2021-04-16 |

添付ファイル:

| 元ページ | 元の添付 | 出力先 |
| --- | --- | --- |
| WSLg | WSLg.png | `MS_WSLg_1.png` |
| Docker Desktop for Windows | enable.png | `MS_DockerDesktopForWindows_1.png` |
| Docker Desktop for Windows | login.png | `MS_DockerDesktopForWindows_2.png` |
| Docker Desktop for Windows | dashboard.png | `MS_DockerDesktopForWindows_3.png` |

※ `Azureの仮想ネットワーク` の「VPF（Virtual Packet Filtering）」は、
　 Azure のホスト側 SDN データプレーンの正式名称
　 **VFP（Virtual Filtering Platform）** の誤りだったため訂正した。

### フェーズ46（10ページ・図なし）

配置先: `infrastructure/`（IIS・SQL Server）、`programming/`、`testing/`、ルート

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| IIS Express | [`MS_IISExpress.md`](MS_IISExpress) | `windowsos/` | 2021-05-29 |
| IISのパフォーマンス カウンタ | [`MS_IISPerformanceCounters.md`](MS_IISPerformanceCounters) | `windowsos/` | 2020-01-27 |
| IISバージョンアップ(ASP移行) | [`MS_IISUpgradeASPMigration.md`](MS_IISUpgradeASPMigration) | `windowsos/` | 2026-01-15 |
| Application Request Routing (ARR) | [`MS_ARR.md`](MS_ARR) | `platform/` | 2017-02-27 |
| ASP.NET Session | [`MS_ASPNETSession.md`](MS_ASPNETSession) | `programming/` | 2020-07-02 |
| CSRF(XSRF)対策の実装方針 | [`MS_CSRFCountermeasures.md`](MS_CSRFCountermeasures) | `testing/` | 2021-10-03 |
| セキュリティ | [`MS_Security.md`](MS_Security) | ルート | 2017-04-14 |
| SQL Server のバックアップ | [`MS_SQLServerBackup.md`](MS_SQLServerBackup) | `platform/` | 2026-05-27 |
| SQL Server の認証 | [`MS_SQLServerAuthentication.md`](MS_SQLServerAuthentication) | `platform/` | 2026-05-27 |
| SQL Server 問題の分析方法 | [`MS_SQLServerProblemAnalysis.md`](MS_SQLServerProblemAnalysis) | `platform/` | 2026-05-27 |

※ `IISのパフォーマンス カウンタ` は元ページが**見出しのみで本文が空**（606 バイト）
　 だったため、`IIS` や `性能問題のポイント` と整合する形で基本事項を補って記述した。

※ 張り替え時に、**予約済みだが実は移行済み**だったものを 6 件見つけ、
　 プレースホルダをリンクに直し TODO.md の行を削除した。
　 `MS_ASPNETCookieSharing` / `MS_PerformanceCounters` / `MS_ResourceAccessStrategy` /
　 `MS_EmbeddedWindows` / `MS_EmbeddedLinux` / `MS_LoA`

※ フェーズ44〜46 で、`MS_FrontPage.md` の
　 **OAuth / OIDC の個別仕様**、**クラウド（Azure ネットワーク・IoT・コンテナ）**、
　 **IIS と SQL Server の運用**、**セキュリティの索引**が揃った。

### フェーズ47（10ページ・図なし）

配置先: `infrastructure/identity/authentication/`、`infrastructure/identity/federation/`

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Microsoft Passport | [`MS_MicrosoftPassport.md`](MS_MicrosoftPassport) | `authentication/` | 2021-05-08 |
| CWT | [`MS_CWT.md`](MS_CWT) | `federation/` | 2020-01-06 |
| OpenID Connect - IDトークン | [`MS_OIDCIDToken.md`](MS_OIDCIDToken) | `federation/` | 2021-07-14 |
| OpenID Connect - Requestオブジェクト | [`MS_OIDCRequestObject.md`](MS_OIDCRequestObject) | `federation/` | 2018-10-12 |
| OAuth 2.0 Multiple Response Type Encoding Practices | [`MS_MultipleResponseType.md`](MS_MultipleResponseType) | `federation/` | 2019-06-24 |
| JWT Secured Authorization Request (JAR) | [`MS_JAR.md`](MS_JAR) | `federation/` | 2019-06-20 |
| JWT Secured Authorization Response Mode for OAuth 2.0 (JARM) | [`MS_JARM.md`](MS_JARM) | `federation/` | 2019-06-26 |
| OAuth2.0 DPoP | [`MS_OAuthDPoP.md`](MS_OAuthDPoP) | `federation/` | 2026-06-05 |
| Token Binding | [`MS_TokenBinding.md`](MS_TokenBinding) | `federation/` | 2026-06-05 |
| FAPI Part 1 (Read Only API Security Profile) | [`MS_FAPIPart1.md`](MS_FAPIPart1) | `federation/` | 2020-11-10 |

### フェーズ48（10ページ・図3）

配置先: `infrastructure/platform/`（コンテナ・Hyper-V・Azure）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Windows Serverコンテナ | [`MS_WindowsServerContainer.md`](MS_WindowsServerContainer) | `platform/` | 2025-08-04 |
| Hyper-V コンテナ | [`MS_HyperVContainer.md`](MS_HyperVContainer) | `platform/` | 2021-07-14 |
| Hyper-V 機能一覧 | [`MS_HyperVFeatures.md`](MS_HyperVFeatures) | `platform/` | 2020-10-20 |
| Azureのメッセージング・サービス | [`MS_AzureMessagingServices.md`](MS_AzureMessagingServices) | `platform/` | 2021-10-01 |
| Azure Event Hubs | [`MS_AzureEventHubs.md`](MS_AzureEventHubs) | `platform/` | 2021-10-14 |
| Azure Bastion | [`MS_AzureBastion.md`](MS_AzureBastion) | `platform/` | 2025-03-03 |
| Azureのストレージ | [`MS_AzureStorage.md`](MS_AzureStorage) | `platform/` | 2022-09-14 |
| Microsoft Azure IoT | [`MS_AzureIoT.md`](MS_AzureIoT) | `platform/` | 2022-12-28 |
| Azure IoT Edge | [`MS_AzureIoTEdge.md`](MS_AzureIoTEdge) | `platform/` | 2023-02-03 |
| Azure Kubernetes Service (AKS) | [`MS_AKS.md`](MS_AKS) | `platform/` | 2021-09-30 |

添付ファイル:

| 元ページ | 元の添付 | 出力先 |
| --- | --- | --- |
| Windows Serverコンテナ | switch.png | `MS_WindowsServerContainer_1.png` |
| Azure Kubernetes Service (AKS) | 1.png | `MS_AKS_1.png` |
| Azure Kubernetes Service (AKS) | 2.png | `MS_AKS_2.png` |

※ `Azure Kubernetes Service (AKS)` は、`az aks browse` と Kubernetes ダッシュボード
　 アドオンが**削除済み**であること、サービス プリンシパルではなく**マネージド ID** が
　 現在の既定であること、`storage.k8s.io/v1beta1` → `v1` および in-tree ドライバ →
　 **CSI（`disk.csi.azure.com`）**、`--delete-local-data` → `--delete-emptydir-data`、
　 `beta.kubernetes.io/os` → `kubernetes.io/os`、`http_application_routing` アドオンの
　 **2025年3月サポート終了**などを補足した。

※ `Azure IoT Edge` の「Azure Arc」は元 Wiki に該当ページが存在しなかったため、
　 予約せず本文中の説明に置き換えた。

### フェーズ49（10ページ・図16）

配置先: `infrastructure/platform/`（SQL Server）、`programming/`、`designpoints/`

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| SQL Server の障害復旧 | [`MS_SQLServerDisasterRecovery.md`](MS_SQLServerDisasterRecovery) | `platform/` | 2026-05-27 |
| SQL Server のログ | [`MS_SQLServerLog.md`](MS_SQLServerLog) | `platform/` | 2026-05-27 |
| SQLプロファイラ（SQLトレース） | [`MS_SQLProfiler.md`](MS_SQLProfiler) | `platform/` | 2026-05-27 |
| SQL Server でのロック・タイムアウト | [`MS_SQLServerLockTimeout.md`](MS_SQLServerLockTimeout) | `platform/` | 2026-05-27 |
| ASP.NETの状態管理方式 | [`MS_ASPNETStateManagement.md`](MS_ASPNETStateManagement) | `programming/` | 2020-10-13 |
| ASP.NET ViewState | [`MS_ASPNETViewState.md`](MS_ASPNETViewState) | `programming/` | 2018-09-06 |
| .NET Core config | [`MS_DotNetCoreConfig.md`](MS_DotNetCoreConfig) | `programming/` | 2022-04-05 |
| ADO.NETデータプロバイダ | [`MS_ADONETDataProvider.md`](MS_ADONETDataProvider) | `programming/` | 2022-06-07 |
| Microsoft Windows Installer | [`MS_WindowsInstaller.md`](MS_WindowsInstaller) | `programming/` | 2020-02-27 |
| プラットフォーム・アーキテクチャ | [`MS_PlatformArchitecture.md`](MS_PlatformArchitecture) | `designpoints/` | 2020-03-16 |

添付ファイル:

| 元ページ | 元の添付 | 出力先 |
| --- | --- | --- |
| SQL Server の障害復旧 | SIMPLE.png | `MS_SQLServerDisasterRecovery_1.png` |
| SQL Server の障害復旧 | FULL.png | `MS_SQLServerDisasterRecovery_2.png` |
| SQL Server の障害復旧 | BULK_LOGGED.png | `MS_SQLServerDisasterRecovery_3.png` |
| SQL Server の障害復旧 | Checkpoint.png | `MS_SQLServerDisasterRecovery_4.png` |
| SQL Server の障害復旧 | rollforward_rollback.png | `MS_SQLServerDisasterRecovery_5.png` |
| ASP.NETの状態管理方式 | 1_ServerStatelessStateManagementSystem.png | `MS_ASPNETStateManagement_1.png` |
| ASP.NETの状態管理方式 | 2_ServerStatefulStateManagementSystem.png | `MS_ASPNETStateManagement_2.png` |
| ASP.NETの状態管理方式 | 3_PostbackOfASPdotNET.png | `MS_ASPNETStateManagement_3.png` |
| ASP.NETの状態管理方式 | 4_ApplicationFoundationProcessingUsingTheViewState.png | `MS_ASPNETStateManagement_4.png` |
| ASP.NETの状態管理方式 | 5_MechanismForHoldingTheInformationInTheWebForm.png | `MS_ASPNETStateManagement_5.png` |
| ASP.NETの状態管理方式 | 6_UnnecessaryViewStateDataExpandDataAndIncreaseNetworkTraffic.png | `MS_ASPNETStateManagement_6.png` |
| ASP.NETの状態管理方式 | 7_ToEnsureTheScalabilityAndReliabilityOfWindowsServerExampleLoadBalancingStructure.png | `MS_ASPNETStateManagement_7.png` |
| ASP.NETの状態管理方式 | 8_SessionOfTheCaseThatUsingNLB.png | `MS_ASPNETStateManagement_8.png` |
| ASP.NETの状態管理方式 | 9_SessionOfTheCaseThatIntroducingStateServiceAndStateDatabase.png | `MS_ASPNETStateManagement_9.png` |
| ASP.NETの状態管理方式 | 10_SeparateTheConstituteNodeOfLoadBalancingInTheEventOfFailure.png | `MS_ASPNETStateManagement_10.png` |
| 添付用１ | 11_UnifiedTheMachineKeyElementInTheOverallConstituteNodeOfLoadBalancing.png | `MS_ASPNETStateManagement_11.png` |

※ `ASP.NETの状態管理方式` の 11 番目の図は、元ページの `#ref` が
　 **別ページ（`添付用１`）の添付**を参照していたため、そちらから取得した。

※ 正誤・最新化の主なもの。
　 `SQL Server の障害復旧`: 復旧モデルは `sp_configure` ではなく
　 `ALTER DATABASE ... SET RECOVERY` で設定する。
　 `SQL Server のログ`: 「ソース消費量」→「**リソース**消費量」、
　 `SQL Server：Latche` → **`Latches`**、`Memory Grants Pending` は
　 Buffer Manager ではなく **Memory Manager**。SQL トレース／プロファイラは
　 非推奨のため**拡張イベント**を併記した。
　 `SQL Server でのロック・タイムアウト`: `.dbo.spt_values` は
　 `master.dbo.spt_values` の誤り、`SELECT * FORM T` → `FROM`、
　 `WHERE [resource_type]<>'Northwind'` は絞り込めていない
　 （`resource_database_id = DB_ID(...)` が正）。
　 `ASP.NETの状態管理方式`: 「Hidden を**仕様**した」→「使用」、
　 `TextChange` → **`TextChanged`**、`EnableViewStateMac="false"` は
　 MS14-059／.NET Framework 4.5.2 以降**無効化できない**。
　 `Microsoft Windows Installer`: 「**MSI** ファイルはマージ・モジュールとも呼ばれる」は
　 **MSM** ファイルの誤り。
　 `ADO.NETデータプロバイダ`: 「ラインタイム」→「ランタイム」、
　 `System.Data.SqlClient` → **`Microsoft.Data.SqlClient`** を補足した。

※ 張り替え時に、**重複予約**を 2 件解消した。
　 `MS_SQLServerAdministration` → `MS_SQLServerManagement`、
　 `MS_DBMSLockingAndConcurrency` → `MS_DBMSLockingAndIsolation`。

### フェーズ50（10ページ・図なし）

配置先: `programming/`（データアクセス）、`infrastructure/platform/sqlserver/`

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| データアクセスのいろいろ | [`MS_DataAccessTopics.md`](MS_DataAccessTopics) | `programming/` | 2018-10-30 |
| ADO.NET | [`MS_ADONET.md`](MS_ADONET) | `programming/` | 2025-06-09 |
| データプロバイダ | [`MS_DataProvider.md`](MS_DataProvider) | `programming/` | 2020-04-25 |
| ADO.NETデータプロバイダの接続文字列 | [`MS_ADONETConnectionString.md`](MS_ADONETConnectionString) | `programming/` | 2025-06-09 |
| ADO.NET以外のデータプロバイダ | [`MS_NonADONETDataProvider.md`](MS_NonADONETDataProvider) | `programming/` | 2021-01-22 |
| ADO.NET vs ORM (Entity Framework, Dapper) | [`MS_ADONETVsORM.md`](MS_ADONETVsORM) | `programming/` | 2019-10-29 |
| Entity Framework | [`MS_EntityFramework.md`](MS_EntityFramework) | `programming/` | 2018-12-14 |
| TransactionScope | [`MS_TransactionScope.md`](MS_TransactionScope) | `programming/` | 2019-12-17 |
| MS-DTC | [`MS_MSDTC.md`](MS_MSDTC) | `programming/` | 2018-01-30 |
| SQL Server のコネクションとセッション | [`MS_SQLServerConnectionSession.md`](MS_SQLServerConnectionSession) | `sqlserver/` | 2026-05-27 |

※ `ADO.NETデータプロバイダの接続文字列` は元ページが見出しのみのスタブだったため、
　 位置付けを保ったまま、接続文字列の共通の性質・主要キー・
　 接続プールが接続文字列単位である点・資格情報の扱いを補って記述した。

※ 正誤・最新化の主なもの。
　 `MS-DTC`: MS-DTC 自身は**トランザクション マネージャ（TM）**であり、
　 リソース マネージャ（RM）は SQL Server / Oracle など各リソース側である。
　 `ADO.NET vs ORM`: 「複雑なデータクセス」→「データ**ア**クセス」、
　 「JION」→「JOIN」、「中途半場」→「中途半端」。
　 `Entity Framework`: `SingleOrDefault()` の例が `Single()` のままだったため修正、
　 Insert のコメント「Unchanged 状態→Added 状態」は
　 正しくは「**Detached** 状態→Added 状態」。
　 `ADO.NET以外のデータプロバイダ`: MSDE は SQL Server 2000 世代の無償エディションで、
　 **SQL Server 2005 でその後継が Express Edition**（「2005 で MSDE が搭載された」は誤り）。
　 「設計さた」→「設計された」、「Close すれは」→「Close すれば」。
　 `TransactionScope`: Oracle 側サンプルの `finally` の括弧の対応を整形した。

### フェーズ51（10ページ・図13）

配置先: `infrastructure/platform/sqlserver/`（構成・物理設計・インデックス）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| SQL Server の管理 | [`MS_SQLServerManagement.md`](MS_SQLServerManagement) | `sqlserver/` | 2026-05-27 |
| SQL Server の基本的な設定 | [`MS_SQLServerBasicSettings.md`](MS_SQLServerBasicSettings) | `sqlserver/` | 2026-02-25 |
| SQL Server での設定取得方法 | [`MS_SQLServerSettingsRetrieval.md`](MS_SQLServerSettingsRetrieval) | `sqlserver/` | 2026-05-27 |
| SQL Server のファイルの配置 | [`MS_SQLServerFileLayout.md`](MS_SQLServerFileLayout) | `sqlserver/` | 2026-05-27 |
| SQL Server のファイル・グループ | [`MS_SQLServerFileGroup.md`](MS_SQLServerFileGroup) | `sqlserver/` | 2026-05-27 |
| SQL Server の照合順序 | [`MS_SQLServerCollation.md`](MS_SQLServerCollation) | `sqlserver/` | 2026-05-27 |
| SQL Server のインデックス | [`MS_SQLServerIndex.md`](MS_SQLServerIndex) | `sqlserver/` | 2017-12-05 |
| SQL Server のオプティマイザ | [`MS_SQLServerOptimizer.md`](MS_SQLServerOptimizer) | `sqlserver/` | 2026-05-27 |
| 実行プランのグラフィカル表示 | [`MS_SQLExecutionPlan.md`](MS_SQLExecutionPlan) | `sqlserver/` | 2025-06-09 |
| SQL Server のトリガ | [`MS_SQLServerTrigger.md`](MS_SQLServerTrigger) | `sqlserver/` | 2026-05-27 |

添付ファイル:

| 元ページ | 元の添付 | 出力先 |
| --- | --- | --- |
| SQL Server の基本的な設定 | PoolMemory.png | `MS_SQLServerBasicSettings_1.png` |
| SQL Server の基本的な設定 | MaxServerMemory.png | `MS_SQLServerBasicSettings_2.png` |
| SQL Server の基本的な設定 | MinServerMemory.png | `MS_SQLServerBasicSettings_3.png` |
| SQL Server のファイルの配置 | Layout.png | `MS_SQLServerFileLayout_1.png` |
| SQL Server のファイル・グループ | Filegroup.png | `MS_SQLServerFileGroup_1.png` |
| SQL Server のファイル・グループ | ParallelQuery.png | `MS_SQLServerFileGroup_2.png` |
| SQL Server のインデックス | IndexPage.png | `MS_SQLServerIndex_1.png` |
| SQL Server のインデックス | ClusteredIndex.png | `MS_SQLServerIndex_2.png` |
| SQL Server のインデックス | NonClusteredIndex.png | `MS_SQLServerIndex_3.png` |
| SQL Server のインデックス | NonClusteredIndexWithClusteredIndex.png | `MS_SQLServerIndex_4.png` |
| SQL Server のインデックス | SegmentExtentPage.png | `MS_SQLServerIndex_5.png` |
| SQL Server のインデックス | Fragmentation.png | `MS_SQLServerIndex_6.png` |
| SQL Server のインデックス | ExtraIO.png | `MS_SQLServerIndex_7.png` |

※ 正誤・最新化の主なもの。
　 `SQL Server の管理`: `DBCC CHECKDB` のオプションは `ESTIMATE ONLY` ではなく
　 **`ESTIMATEONLY`**（スペースなし）。「保守・運用時時」→「保守・運用時」。
　 `SQL Server のファイル・グループ`: スクリプトの `FILE NAME` は
　 **`FILENAME`**（スペースなし）が正しい。トランザクション ログ ファイルは
　 ファイル グループに追加できず、複数作っても並列には書かれない。
　 `SQL Server のオプティマイザ`: 「DBMS はコンポーネントというコンポーネント」→
　 「**オプティマイザ**というコンポーネント」。自動作成は `AUTO_CREATE_STATISTICS`、
　 自動更新は **`AUTO_UPDATE_STATISTICS`** の別オプション。`sp_dboption` は削除済み。
　 `SQL Server のインデックス`: 非クラスタ化インデックスの上限は
　 SQL Server 2008 以降 **999 個**（249 個は 2005 まで）。「カバリンク列」→「カバリング列」。
　 `SQL Server の照合順序`: `KS` / `WS` に `KI` / `WI` という記法は無い。
　 「助文字」→「**補**助文字」、「細い要件」→「細**か**い要件」。
　 `SQL Server のトリガ`: `SET NOCOUNT ON` は `@@ROWCOUNT` をリセットするため、
　 `@@ROWCOUNT` で分岐する実装では配置順に注意が必要である旨を補足した。

### フェーズ52（10ページ・図6）

配置先: `infrastructure/platform/sqlserver/`（同時実行制御・性能・可用性）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| DBMSのロック・分離戦略と同時実行制御 | [`MS_DBMSLockingAndIsolation.md`](MS_DBMSLockingAndIsolation) | `sqlserver/` | 2026-05-27 |
| SQL Server のロックのエスカレーション | [`MS_SQLServerLockEscalation.md`](MS_SQLServerLockEscalation) | `sqlserver/` | 2026-05-27 |
| SQL Server でのデッドロック | [`MS_SQLServerDeadlock.md`](MS_SQLServerDeadlock) | `sqlserver/` | 2026-05-27 |
| SQL Server 大量データ処理時の性能問題 | [`MS_SQLServerBulkDataPerformance.md`](MS_SQLServerBulkDataPerformance) | `sqlserver/` | 2026-05-27 |
| SQL Server アドホック クエリ問題の監視 | [`MS_SQLServerAdHocQueryMonitoring.md`](MS_SQLServerAdHocQueryMonitoring) | `sqlserver/` | 2026-05-27 |
| SQL Server 結合方式の問題を監視する | [`MS_SQLServerJoinMethodMonitoring.md`](MS_SQLServerJoinMethodMonitoring) | `sqlserver/` | 2026-05-27 |
| SQL Server データ圧縮 | [`MS_SQLServerCompression.md`](MS_SQLServerCompression) | `sqlserver/` | 2026-05-27 |
| SQL Server パーティション分割 | [`MS_SQLServerPartitioning.md`](MS_SQLServerPartitioning) | `sqlserver/` | 2026-05-27 |
| SQL Server のクラスタリング | [`MS_SQLServerClustering.md`](MS_SQLServerClustering) | `sqlserver/` | 2026-05-27 |
| SQL Server のレプリケーション | [`MS_SQLServerReplication.md`](MS_SQLServerReplication) | `sqlserver/` | 2026-05-27 |

添付ファイル:

| 元ページ | 元の添付 | 出力先 |
| --- | --- | --- |
| DBMSのロック・分離戦略と同時実行制御 | 1_LockAndMVCC.png | `MS_DBMSLockingAndIsolation_1.png` |
| DBMSのロック・分離戦略と同時実行制御 | 2_DirtyRead.png | `MS_DBMSLockingAndIsolation_2.png` |
| DBMSのロック・分離戦略と同時実行制御 | 3_RepeatableRead.png | `MS_DBMSLockingAndIsolation_3.png` |
| DBMSのロック・分離戦略と同時実行制御 | 4_PhantomRead.png | `MS_DBMSLockingAndIsolation_4.png` |
| DBMSのロック・分離戦略と同時実行制御 | 5_LossOfDataUpdate.png | `MS_DBMSLockingAndIsolation_5.png` |
| SQL Server パーティション分割 | SkipScan.png | `MS_SQLServerPartitioning_1.png` |

※ 正誤・最新化の主なもの。
　 `DBMSのロック・分離戦略と同時実行制御`: SQL Server がサポートする分離レベルの
　 列挙に「繰り返し可能読み取り｜未サポート」という表の断片が紛れ込んでいたため削除した
　 （SQL Server は Repeatable Read を**サポートしている**）。
　 `SQL Server のロックのエスカレーション`: 単一ステートメントのロック数のしきい値は
　 ドキュメント上 **5000**（元ページの 4845 は実測値と思われる）。
　 「最も低い分離レベル」は正確には `READ UNCOMMITTED`。
　 `SQL Server でのデッドロック`: `system_health` からデッドロック グラフを
　 後追いで取得する SQL を追記した。
　 `SQL Server データ圧縮`: 「MSI ファイルはマージ・モジュール」型の取り違えとして、
　 「圧縮対象のパーティション」と「圧縮対象でないパーティション」の
　 **見出しと内容が逆**になっている旨を補足した。
　 「非クラスタ化インデックスのヒープ」は「クラスタ化インデックスを持たないテーブル
　 （＝ヒープ）」の意。
　 `SQL Server パーティション分割`: パーティション インデックスの構文で
　 行末のセミコロンが余分だったため削除した。上限は 2012 以降 **15,000 個**、
　 2016 SP1 以降は **Standard Edition でも利用可能**。
　 `SQL Server のレプリケーション`: スナップショット レプリケーションは
　 **VSS とは無関係**（BCP 形式のデータ ファイルを生成して適用する）。
　 AlwaysOn の説明で AG と FCI が混ざっていた点を補足した
　 （**FCI は現在も共有ストレージ前提**）。

※ 張り替え時に、**重複予約**を 4 件解消した。
　 `MS_SQLServerIndexes` → `MS_SQLServerIndex`、
　 `MS_SQLServerFileGroups` → `MS_SQLServerFileGroup`、
　 `MS_ElasticScaleAndElasticDatabasePool` → `MS_ElasticScaleAndPool`、
　 `MS_SQLServerUpgradeAndMigration` → `MS_SQLServerUpgradeMigration`。

※ フェーズ50〜52 で、`MS_FrontPage.md` の
　 **データアクセス（ADO.NET / ORM / トランザクション）**と
　 **SQL Server の構成・性能・可用性**の索引が揃った。

### フェーズ53（10ページ・図なし・添付1）

配置先: `programming/data_access/`

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| SQL | [`MS_SQL.md`](MS_SQL) | `data_access/` | 2019-06-10 |
| ストアド プロシージャ | [`MS_StoredProcedure.md`](MS_StoredProcedure) | `data_access/` | 2018-08-07 |
| LINQ | [`MS_LINQ.md`](MS_LINQ) | `data_access/` | 2022-02-10 |
| Dapper | [`MS_Dapper.md`](MS_Dapper) | `data_access/` | 2019-01-15 |
| Entity Framework Core | [`MS_EntityFrameworkCore.md`](MS_EntityFrameworkCore) | `data_access/` | 2018-04-06 |
| Entity Framework の懸念 | [`MS_EntityFrameworkConcerns.md`](MS_EntityFrameworkConcerns) | `data_access/` | 2020-02-05 |
| Entity Framework の調査 | [`MS_EntityFrameworkResearch.md`](MS_EntityFrameworkResearch) | `data_access/` | 2019-05-07 |
| DataAdapter | [`MS_DataAdapter.md`](MS_DataAdapter) | `data_access/` | 2024-08-07 |
| TableAdapter | [`MS_TableAdapter.md`](MS_TableAdapter) | `data_access/` | 2024-08-07 |
| AutoMapper | [`MS_AutoMapper.md`](MS_AutoMapper) | `data_access/` | 2018-07-20 |

添付ファイル（図以外）:

| 元ページ | 元の添付 | 出力先 |
| --- | --- | --- |
| LINQ | LINQtoObject.zip | `MS_LINQ_LINQtoObject.zip` |

※ `SQL` / `Entity Framework Core` は元ページが見出しのみのスタブだったため、
　 位置付けを保ったまま補記した（SQL の分類・方言差、EF Core と EF6 の違い）。

※ 正誤・最新化の主なもの。
　 `Dapper`: `IEnumrable<Dynamic>` → **`IEnumerable<dynamic>`**。
　 `Entity Framework の懸念`: `OrberBy` → **`OrderBy`**、
　 `NoMapped` → **`NotMapped`**。一括更新の懸念は
　 **EF Core 7 の `ExecuteUpdate` / `ExecuteDelete` で解消済み**である旨を補足。
　 `ストアド プロシージャ`: 「ODE.NET」は **ODP.NET** の誤記。
　 PostgreSQL / MySQL の「N/A」は **CLR ストアド プロシージャ**の話であり、
　 ストアド プロシージャ自体は存在する旨を補足。
　 `AutoMapper`: 静的 API の廃止と **2025 年の商用ライセンス移行**を補足。
　 `LINQ`: 「`Where` と `GroupBy` の両方を記述できない」は
　 技術的には 1 チェーンで書ける旨を補足した。

### フェーズ54（10ページ・図19・添付1）

配置先: `programming/data_access/`、`infrastructure/platform/sqlserver/`

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 大量データの処理方式 | [`MS_LargeDataProcessing.md`](MS_LargeDataProcessing) | `data_access/` | 2020-07-03 |
| 大量データの処理方式1 | [`MS_LargeDataProcessing1.md`](MS_LargeDataProcessing1) | `data_access/` | 2021-07-14 |
| 大量データの処理方式2 | [`MS_LargeDataProcessing2.md`](MS_LargeDataProcessing2) | `data_access/` | 2021-07-14 |
| 大量データの処理方式3 | [`MS_LargeDataProcessing3.md`](MS_LargeDataProcessing3) | `data_access/` | 2021-07-14 |
| データ連携 | [`MS_DataIntegration.md`](MS_DataIntegration) | `data_access/` | 2021-07-12 |
| クロスDB対応 | [`MS_CrossDBSupport.md`](MS_CrossDBSupport) | `data_access/` | 2021-04-20 |
| Oracle11gXE + ODP.NET Managed Driver | [`MS_Oracle11gXEODPNET.md`](MS_Oracle11gXEODPNET) | `data_access/` | 2020-12-16 |
| PostgreSQL + NpgSql | [`MS_PostgreSQLNpgsql.md`](MS_PostgreSQLNpgsql) | `data_access/` | 2020-12-16 |
| SQL Server リンクサーバ機能 | [`MS_SQLServerLinkedServer.md`](MS_SQLServerLinkedServer) | `sqlserver/` | 2026-05-27 |
| Elastic Scale, Elastic Database Pool | [`MS_ElasticScaleAndPool.md`](MS_ElasticScaleAndPool) | `sqlserver/` | 2026-05-27 |

添付ファイル:

| 元ページ | 元の添付 | 出力先 |
| --- | --- | --- |
| Oracle11gXE + ODP.NET Managed Driver | 1.png | `MS_Oracle11gXEODPNET_1.png` |
| PostgreSQL + NpgSql | 1.png | `MS_PostgreSQLNpgsql_1.png` |
| PostgreSQL + NpgSql | 2.png | `MS_PostgreSQLNpgsql_2.png` |
| Elastic Scale, Elastic Database Pool | SamplesInstructions.png ほか計16点 | `MS_ElasticScaleAndPool_1..16.png` |
| 大量データの処理方式2 | ConsoleApplication.zip | `MS_LargeDataProcessing2_ConsoleApplication.zip` |

※ `大量データの処理方式1` は TODO 未登録だったため、
　 `MS_LargeDataProcessing1.md` として新規に予約・移行した。

※ 正誤・最新化の主なもの。
　 `大量データの処理方式1`: 「n 番目のレコードのファイル・ポインタができない」の
　 脱字を補い、`FileStream.Position` と `StreamReader.ReadLine` の併用が
　 **バッファリングのため正しく動作しない**旨を補足した。
　 `大量データの処理方式2`: 計測プログラム約 250 行は反復のため骨格に絞り、
　 全文は添付 ZIP を参照とした。測定環境が **2014 年・32bit・メモリ 4GB** である
　 前提を明示した。
　 `クロスDB対応`: 「データプロバイダ（バイナリ）事態」→「**自体**」。
　 `Oracle11gXE`: 「出指定した名称」→「**で**指定した名称」。
　 `SQL Server リンクサーバ機能`: 「Management Stidio」→「**Studio**」、
　 「システム DNS」→「システム **DSN**」、「Windwos 認証」→「**Windows** 認証」、
　 `%ORCALE_HOME%` → `%ORACLE_HOME%`。
　 `SET XACT_ABORT ON` は「グローバル トランザクションを有効にするスイッチ」ではなく
　 **エラー時にトランザクション全体をアボートする設定**である旨を補足。
　 `Elastic Scale`: 「naned」→「**named**」。
　 **Elastic Pool（コスト最適化）と Elastic Scale（スケールアウト）は別物**である
　 旨を補足した。

### フェーズ55（10ページ・図1）

配置先: `infrastructure/platform/sqlserver/`（バージョン管理・運用・BI ツール）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| SQL Server のバージョン | [`MS_SQLServerVersions.md`](MS_SQLServerVersions) | `sqlserver/` | 2019-03-21 |
| SQL Server のエディション | [`MS_SQLServerEditions.md`](MS_SQLServerEditions) | `sqlserver/` | 2019-08-02 |
| SQL Server のアップグレードと移行 | [`MS_SQLServerUpgradeMigration.md`](MS_SQLServerUpgradeMigration) | `sqlserver/` | 2026-01-15 |
| データ ファイルの圧縮と拡張 | [`MS_DataFileShrinkAndGrow.md`](MS_DataFileShrinkAndGrow) | `sqlserver/` | 2025-06-09 |
| インデックスの再構築・デフラグ | [`MS_IndexRebuildAndDefrag.md`](MS_IndexRebuildAndDefrag) | `sqlserver/` | 2022-08-02 |
| RAID | [`MS_RAID.md`](MS_RAID) | `sqlserver/` | 2026-05-27 |
| SSMS | [`MS_SSMS.md`](MS_SSMS) | `sqlserver/` | 2026-05-27 |
| SSIS | [`MS_SSIS.md`](MS_SSIS) | `sqlserver/` | 2026-05-27 |
| SSRS | [`MS_SSRS.md`](MS_SSRS) | `sqlserver/` | 2026-05-27 |
| SSAS | [`MS_SSAS.md`](MS_SSAS) | `sqlserver/` | 2026-05-27 |

添付ファイル:

| 元ページ | 元の添付 | 出力先 |
| --- | --- | --- |
| RAID | RAID1_5.png | `MS_RAID_1.png` |

※ 正誤・最新化の主なもの。
　 `SQL Server のエディション`: **Web Edition は廃止されていない**
　 （SPLA 経由で提供継続）。2008 R2 で廃止されたのは Workgroup と
　 Small Business Edition である。
　 **SQL Server 2016 SP1 で多くの機能が Standard / Web / Express に開放された**
　 ため、判断軸が「機能」から「規模と可用性」に移った旨を補足。
　 `SSAS`: MOLAP / ROLAP / HOLAP は**ストレージ モード**であり
　 インストール時に固定されない（固定されるのは多次元／表形式のサーバー モード）。
　 元ページは 2 つの節の説明が取り違えられている。
　 `RAID`: 図の代替テキスト「RAID 0, 1 のボリューム レイアウト」は
　 本文から **RAID 1, 5** の誤記と判断し修正した。
　 `インデックスの再構築・デフラグ`: 「度合に響され（ず）」→「**影響**され（ず）」。
　 `DBCC SHOWCONTIG` は **2012 で削除済み**のため、
　 `sys.dm_db_index_physical_stats` との対応表を補った。
　 `データ ファイルの圧縮と拡張`: 本文の「圧縮」は **shrink（縮小）**であり、
　 [SQL Server データ圧縮](MS_SQLServerCompression)の compression とは
　 別機能である旨を明示。`AUTO_SHRINK` は現在**有効にしてはならない**。
　 `SQL Server のバージョン`: 参照リンクが technet / msdn 中心で
　 既に稼働していないため、**バージョン・内部番号・互換性レベルの対応表**に
　 置き換えた。
　 `SQL Server のアップグレードと移行`: **Upgrade Advisor は 2016 で廃止**され、
　 後継は **Data Migration Assistant (DMA)**。性能回帰の検証には
　 **Database Experimentation Assistant (DEA)** を使う。
　 移行時の**孤立ユーザー（orphaned users）**への対処も補足した。

※ 張り替え時に、**ラベル誤り**を 1 件修正した。
　 `MS_ADONET.md` の `[EF Core](MS_EntityFramework)` →
　 `[EF Core](MS_EntityFrameworkCore)`。

※ フェーズ53〜55 で、`MS_FrontPage.md` の
　 **データアクセス（SQL / ORM / 大量データ処理）**と
　 **SQL Server の運用・BI ツール**の索引が揃った。

### フェーズ56（10ページ）

配置先: `testing/`（ビルド／CI・CD／静的解析・テスト ツール）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| ビルド | [`MS_Build.md`](MS_Build) | `testing/` | 2019-09-05 |
| Jenkins | [`MS_Jenkins.md`](MS_Jenkins) | `testing/` | 2018-07-31 |
| GitLab | [`MS_GitLab.md`](MS_GitLab) | `testing/` | 2024-06-04 |
| SVN vs Git vs TFS | [`MS_SVNvsGitvsTFS.md`](MS_SVNvsGitvsTFS) | `testing/` | 2018-07-31 |
| Visual Studio App Center | [`MS_VisualStudioAppCenter.md`](MS_VisualStudioAppCenter) | `testing/` | 2026-06-10 |
| NUnit | [`MS_NUnit.md`](MS_NUnit) | `testing/` | 2020-02-12 |
| OpenCover | [`MS_OpenCover.md`](MS_OpenCover) | `testing/` | 2020-02-12 |
| StyelCop | [`MS_StyleCop.md`](MS_StyleCop) | `testing/` | 2018-03-15 |
| FxCop | [`MS_FxCop.md`](MS_FxCop) | `testing/` | 2018-03-15 |
| クラウド・インフラ自動化 | [`MS_CloudInfraAutomation.md`](MS_CloudInfraAutomation) | `testing/` | 2020-06-30 |

※ 正誤・最新化の主なもの。
　 `StyelCop`: 元ページ名は **StyleCop の誤字**であるため、
　 ファイル名・タイトルとも `StyleCop` に修正した。
　 併せて、StyleCop → **StyleCop.Analyzers**（Roslyn アナライザー）への
　 移行を補足。
　 `FxCop`: FxCop → FxCop アナライザー → **.NET アナライザー（SDK 同梱）**
　 という系譜を表で整理した。

### フェーズ57（10ページ・図10）

配置先: `testing/`（JMeter・脆弱性対策）、`troubleshooting/`（因果関係の分析例）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Jmeterのインストール | [`MS_JMeterInstallation.md`](MS_JMeterInstallation) | `testing/` | 2020-02-21 |
| Jmeter用語 | [`MS_JMeterTerminology.md`](MS_JMeterTerminology) | `testing/` | 2020-04-19 |
| JmeterによるWebアプリの負荷テスト | [`MS_JMeterWebAppLoadTest.md`](MS_JMeterWebAppLoadTest) | `testing/` | 2020-05-15 |
| Jmeterによる3層C/Sの負荷テスト | [`MS_JMeter3TierLoadTest.md`](MS_JMeter3TierLoadTest) | `testing/` | 2021-03-16 |
| Jmeterによる可変値の追跡 | [`MS_JMeterVariableTracking.md`](MS_JMeterVariableTracking) | `testing/` | 2018-04-03 |
| Jmeterの正規表現 | [`MS_JMeterRegex.md`](MS_JMeterRegex) | `testing/` | 2018-07-10 |
| Jmeterの結果のレポーティング | [`MS_JMeterReporting.md`](MS_JMeterReporting) | `testing/` | 2018-01-16 |
| ネットワーク脆弱性対策 | [`MS_NetworkVulnerabilityCountermeasures.md`](MS_NetworkVulnerabilityCountermeasures) | `testing/` | 2021-02-11 |
| Webアプリケーション脆弱性対策 | [`MS_WebAppVulnerabilityCountermeasures.md`](MS_WebAppVulnerabilityCountermeasures) | `testing/` | 2021-02-11 |
| 因果関係の分析例 | [`MS_CausalAnalysisExamples.md`](MS_CausalAnalysisExamples) | `troubleshooting/` | 2020-04-13 |

添付ファイル:

| 元ページ | 元の添付 | 出力先 |
| --- | --- | --- |
| Jmeter用語 | hierarchy.png | `MS_JMeterTerminology_1.png` |
| JmeterによるWebアプリの負荷テスト | script.png | `MS_JMeterWebAppLoadTest_1.png` |
| JmeterによるWebアプリの負荷テスト | debug1.png | `MS_JMeterWebAppLoadTest_2.png` |
| JmeterによるWebアプリの負荷テスト | debug2.png | `MS_JMeterWebAppLoadTest_3.png` |
| JmeterによるWebアプリの負荷テスト | debug3.png | `MS_JMeterWebAppLoadTest_4.png` |
| JmeterによるWebアプリの負荷テスト | CsvFile.png | `MS_JMeterWebAppLoadTest_5.png` |
| JmeterによるWebアプリの負荷テスト | result.png | `MS_JMeterWebAppLoadTest_6.png` |
| Jmeterによる3層C/Sの負荷テスト | binaries.png | `MS_JMeter3TierLoadTest_1.png` |
| Jmeterによる3層C/Sの負荷テスト | cmd.png | `MS_JMeter3TierLoadTest_2.png` |
| Jmeterによる3層C/Sの負荷テスト | wire.png | `MS_JMeter3TierLoadTest_3.png` |

※ 正誤・最新化の主なもの。
　 `Jmeterのインストール`: **`httpclient4.time_to_live` は TCP の TTL ではなく
　 HttpClient のコネクション保持時間**である旨を訂正。
　 「Oracke Java」→「Oracle Java」、AdoptOpenJDK → **Eclipse Temurin** 改称、
　 `-Xloggc` / `PrintGC*` は Java 11 で削除され `-Xlog:gc*` に統合された旨を補足。
　 `Jmeter用語`: **WorkBench は JMeter 4.0 で削除**、BSF は 5.0 で削除、
　 BeanShell は非推奨（**JSR223 + Groovy** が現在の選択）である旨を補足。
　 コンポーネント階層の**スコープの原則**（サンプラーのみスコープを持たない）を追記。
　 `JmeterによるWebアプリの負荷テスト`: 「HTTS」→「HTTPS」を修正。
　 **リダイレクト 2 方式の違い**（自動リダイレクトでは Cookie が送られない）を表で整理。
　 `Jmeterの結果のレポーティング`: 関数記法 `&{...}` → **`${...}`**、
　 拡張子 `.jlt` → **`.jtl`** を修正。`elapsed` / `latency` / `connect` の
　 関係を図示し、ボトルネック切り分けの観点を追記。
　 `因果関係の分析例`: 「SQL の完了が遅い」の原因欄が直前の項目と同一で
　 あったため**コピー時の取り違え**と判断し、その旨を明記。
　 現在の起点である `sys.dm_os_wait_stats` の**待ち事象**による切り分けを補足。

### フェーズ58（10ページ）

配置先: `designpoints/`（アーキテクチャ）、`infrastructure/`（バックアップ・WCF）、
`troubleshooting/`（ブラウザ）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| アプリケーション・アーキテクチャ | [`MS_ApplicationArchitecture.md`](MS_ApplicationArchitecture) | `designpoints/` | 2018-02-08 |
| Azure Well-Architected Framework | [`MS_AzureWellArchitectedFramework.md`](MS_AzureWellArchitectedFramework) | `designpoints/` | 2021-02-26 |
| クラウド アプリケーション アーキテクチャ ガイド | [`MS_CloudApplicationArchitectureGuide.md`](MS_CloudApplicationArchitectureGuide) | `designpoints/` | 2021-05-07 |
| 参照アーキテクチャ | [`MS_ReferenceArchitecture.md`](MS_ReferenceArchitecture) | `designpoints/` | 2021-02-24 |
| Windows Server のバックアップ | [`MS_WindowsServerBackup.md`](MS_WindowsServerBackup) | `infrastructure/platform/` | 2021-03-17 |
| Hyper-V バックアップ | [`MS_HyperVBackup.md`](MS_HyperVBackup) | `infrastructure/platform/virtualization/` | 2018-02-08 |
| SharePoint のバックアップ | [`MS_SharePointBackup.md`](MS_SharePointBackup) | `infrastructure/platform/` | 2018-02-21 |
| Azureの障害復旧 | [`MS_AzureDisasterRecovery.md`](MS_AzureDisasterRecovery) | `infrastructure/platform/azure/` | 2025-06-12 |
| WCFのタイムアウト | [`MS_WCFTimeout.md`](MS_WCFTimeout) | `infrastructure/webapi/` | 2018-10-06 |
| IE、WWWブラウザのいろいろ | [`MS_WebBrowsers.md`](MS_WebBrowsers) | `troubleshooting/` | 2021-07-07 |

※ 正誤・最新化の主なもの。
　 `アプリケーション・アーキテクチャ`: 「タイムスタンプを**持ちいた**」→「用いた」を修正。
　 弱みの重複記述を統合。
　 3 層以降で悲観排他が使えなくなる**構造上の理由**（接続を跨いで
　 ロックを保持できない）を補足し、`rowversion` に言及。
　 Silverlight / Flash / Java Applet が**実際に廃止された**旨を追記。
　 `Windows Server のバックアップ`: **`wbaadmin` → `wbadmin`**（原典は全箇所で
　 `a` が 1 つ多い）、「シュケジュール」→「スケジュール」、
　 「Windwos」→「Windows」を修正。
　 KB2807849 の原因が **ASP.NET の一時コンパイル フォルダ肥大**である旨を補足。
　 `Hyper-V バックアップ`: 「パス・スルー・ディ**クス**」→「ディスク」を修正。
　 ゲスト・ベースが必要な 4 ケースが**「ホストからは意味が分からない」**という
　 一点に集約されることを整理。本文が空だった「ゲスト・ベースの考慮点」節に
　 要点を補った。
　 `Azureの障害復旧`: **Azure Backup と Azure Site Recovery の役割の違い**
　 （データ復元 ⇔ サービス継続）を表で整理。
　 レプリケーションはバックアップの代わりにならない旨を明記。
　 `WCFのタイムアウト`: `executionTimeout` が効かないのは
　 **`debug="true"` 時は無効**、かつ ASP.NET 互換モードでなければ
　 WCF のディスパッチャが処理するためであり、**仕様どおり**である旨を補足。
　 サーバ側では `ReceiveTimeout` が**セッションのアイドル タイムアウト**として
　 効くことを追記。
　 `IE、WWWブラウザのいろいろ`: 「使用をを理解して」「読みずらい」を修正。
　 **IE 11 は 2022-06-15 にサポート終了**、`showModalDialog` は各ブラウザで削除、
　 ActiveX は Edge 非対応である旨を冒頭と各節で補足。
　 `overflow-x` / `overflow-y` は現在 **CSS 標準**である旨を訂正。

### フェーズ59（10ページ）

配置先: `infrastructure/platform/azure/`（Azure 導入・環境構築・基盤）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Azureの評価環境を入手する | [`MS_AzureTrialEnvironment.md`](MS_AzureTrialEnvironment) | `azure/` | 2025-06-11 |
| AzureのPoC環境を契約する | [`MS_AzurePoCContract.md`](MS_AzurePoCContract) | `azure/` | 2025-09-24 |
| AzureのPoC環境を構築する | [`MS_AzurePoCSetup.md`](MS_AzurePoCSetup) | `azure/` | 2025-06-12 |
| Azure上に素早く環境を構築する | [`MS_AzureQuickSetup.md`](MS_AzureQuickSetup) | `azure/` | 2025-06-11 |
| Azureの課金 | [`MS_AzureBilling.md`](MS_AzureBilling) | `azure/` | 2020-06-16 |
| Azureの仮想マシン | [`MS_AzureVirtualMachine.md`](MS_AzureVirtualMachine) | `azure/` | 2021-08-31 |
| Azureの冗長化 | [`MS_AzureRedundancy.md`](MS_AzureRedundancy) | `azure/` | 2025-06-11 |
| Azureの高可用性設計 | [`MS_AzureHighAvailability.md`](MS_AzureHighAvailability) | `azure/` | 2025-06-12 |
| Azureによる基盤開発法 | [`MS_AzureInfraDevelopment.md`](MS_AzureInfraDevelopment) | `azure/` | 2025-06-11 |
| Azureの管理ポータルとARM API | [`MS_AzurePortalAndARMAPI.md`](MS_AzurePortalAndARMAPI) | `azure/` | 2021-06-23 |

※ 正誤・最新化の主なもの。
　 `Azureの課金`: **OS からシャットダウンしても課金は止まらない**
　 （「停止済み」と「停止（割り当て解除）」の違い）ことを明記。
　 課金の型を「実行時間 / 確保している間 / 使用量」の 3 分類で整理。
　 `Azureの仮想マシン`: 「Virtual **Maschine** Contributor」の誤字、
　 「30秒**異常**必要」→「以上」、「バッ**グ**アップ」を修正。
　 **NLB / WSFC が使えない理由**（SDN でブロードキャスト・GARP が通らない）、
　 **ADE の略称が Azure Disk Encryption である**旨（原典は Advanced Data Encryption）を訂正。
　 `Azureの高可用性設計`: 「アプリケション」「冗長されている」「稼働する化ホスト」
　 「保持メンテナ」「一部 の更新み」などの脱字を補った。
　 本文が空だった「セルフサービス再デプロイ」「スケジュールされたメンテナンス」に要点を補足。
　 `Azureによる基盤開発法`: 「プロタイピング」→「プロトタイピング」。
　 「IoCによる再生成」は文脈から **IaC** を指すものと判断し、その旨を明記。
　 PukiWiki のセル結合記法を使用した 3 環境マトリックスを展開して表現。
　 `Azureの管理ポータルとARM API`: **ARM API がすべての操作の唯一の入口**である
　 （ポータルも CLI も同じ API を叩く）点、ASM と ARM の対比を補足。

### フェーズ60（10ページ）

配置先: `infrastructure/platform/azure/`（Azure PaaS／運用）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| AzureのPaaS | [`MS_AzurePaaS.md`](MS_AzurePaaS) | `azure/` | 2021-09-30 |
| Azure App Service | [`MS_AzureAppService.md`](MS_AzureAppService) | `azure/` | 2021-05-10 |
| Azure Web Apps | [`MS_AzureWebApps.md`](MS_AzureWebApps) | `azure/` | 2021-06-24 |
| Azure API Apps | [`MS_AzureAPIApps.md`](MS_AzureAPIApps) | `azure/` | 2021-05-10 |
| Azure WebJobs | [`MS_AzureWebJobs.md`](MS_AzureWebJobs) | `azure/` | 2021-05-10 |
| Azure Functions | [`MS_AzureFunctions.md`](MS_AzureFunctions) | `azure/` | 2022-09-12 |
| Azure SQL Database | [`MS_AzureSQLDatabase.md`](MS_AzureSQLDatabase) | `azure/` | 2021-02-25 |
| Azure Red Hat OpenShift | [`MS_AzureRedHatOpenShift.md`](MS_AzureRedHatOpenShift) | `azure/` | 2020-05-07 |
| Azure DevOps | [`MS_AzureDevOps.md`](MS_AzureDevOps) | `azure/` | 2020-04-20 |
| Azureの監視と管理 | [`MS_AzureMonitoring.md`](MS_AzureMonitoring) | `azure/` | 2025-06-11 |

※ 正誤・最新化の主なもの。
　 `Azure WebJobs`: 原典の「中身は HTTP をサポートしない Azure Functions」は
　 **因果が逆**である旨を補足（**Functions が WebJobs SDK の上に構築された**）。
　 `Azure Functions`: 「バインディング」節が空だったため、
　 **バインディングこそが Functions の中核**である旨と例を補った。
　 mono に関する疑問（「今なら Core や .NET5 だろうか？」）に対し、
　 **現在は分離ワーカー モデル**である旨を回答。
　 `Azure SQL Database`: 論理サーバーが**物理インスタンスではない**
　 （DB 同士は完全に独立し、クロス DB クエリができない）点を明記。
　 `Azureの監視と管理`: 診断ログの保存期間「？」に対し、
　 **既定ではどこにも保存されない**（診断設定が必要）ことを回答。
　 「今後、統合されていく予定」とされたエージェント統合が
　 **Azure Monitor エージェント（AMA）で完了**した旨を補足。
　 `Azure DevOps` / `Azure Red Hat OpenShift`: 本文がほぼ空だったため概要を補足。
　 参考に挙がっていた **Azure Dev Spaces（2023 廃止）**、
　 **Visual Studio App Center（2025 廃止）**の状況を追記。

### フェーズ61（11ページ）

配置先: `infrastructure/platform/azure/`（Azure ネットワーク）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Azureのサブネッティング | [`MS_AzureSubnetting.md`](MS_AzureSubnetting) | `azure/` | 2021-06-24 |
| Azure ExpressRoute | [`MS_AzureExpressRoute.md`](MS_AzureExpressRoute) | `azure/` | 2021-08-31 |
| Azure Peering Service | [`MS_AzurePeeringService.md`](MS_AzurePeeringService) | `azure/` | 2021-03-17 |
| Azureの仮想ネットワーク ピアリング | [`MS_AzureVNetPeering.md`](MS_AzureVNetPeering) | `azure/` | 2023-07-26 |
| Azure Private Link | [`MS_AzurePrivateLink.md`](MS_AzurePrivateLink) | `azure/` | 2021-09-30 |
| Azure Private Endpoint | [`MS_AzurePrivateEndpoint.md`](MS_AzurePrivateEndpoint) | `azure/` | 2021-03-17 |
| AzureのDNS | [`MS_AzureDNS.md`](MS_AzureDNS) | `azure/` | 2021-03-31 |
| Network Security Group (NSG) | [`MS_AzureNSG.md`](MS_AzureNSG) | `azure/` | 2021-08-26 |
| AzureのGW / LB的なモノ。 | [`MS_AzureGatewayAndLB.md`](MS_AzureGatewayAndLB) | `azure/` | 2021-03-15 |
| Azureのアウトバウンド設計 | [`MS_AzureOutboundDesign.md`](MS_AzureOutboundDesign) | `azure/` | 2021-03-17 |
| Azureのプロキシ的なモノ。 | [`MS_AzureProxy.md`](MS_AzureProxy) | `azure/` | 2021-03-15 |

※ 正誤・最新化の主なもの。
　 `Azureのサブネッティング`: 例 3 の見出しリンクが `192.168.16.0/16` と
　 なっていたが、本文の Address space（`192.168.0.0/20`）と整合しないため
　 誤記と判断しリンクを外した。
　 **サブネットで 5 個の IP が予約される**点、`GatewaySubnet` 等の
　 **名前が予約語**である点を補足。
　 `Azureの仮想ネットワーク ピアリング`: 「2 **ポップ**通信」→「2 **ホップ**通信」を修正。
　 **VNET ピアリングは推移的でない**という性質を図で整理し、
　 `--allow-gateway-transit` / `--use-remote-gateways` の役割を補足。
　 `Azure Private Endpoint`: 「引込と遮断は別」が**閉域化最大の落とし穴**である旨、
　 **プライベート DNS ゾーンが無いと閉域化が機能しない**旨を強調。
　 本文の「リソース・ファイアウォール（NSG）」は正確には
　 **各リソースが持つファイアウォール設定**であり NSG とは別物である旨を訂正。
　 `Network Security Group (NSG)`: 「拒否**すする**」、
　 「NSGを**サブネットを**関連付ける」の助詞の誤りを修正。
　 **既定でアウトバウンドが全開**である点、
　 **ILB のフロントエンド IP を NSG の宛先に書けない理由**（DNAT 済み）を補足。
　 `Azureのアウトバウンド設計`: 「**NA**にルーティング」は
　 **NVA（Network Virtual Appliance）**の脱字と判断し修正。
　 PukiWiki の 2 段ヘッダ＋セル結合の表を 1 行ヘッダに展開して表現。

### フェーズ62（10ページ）

配置先: `infrastructure/windowsos/`（IIS 周辺）、`infrastructure/platform/windows/`（RDS 役割）、
`infrastructure/platform/virtualization/`（VHD）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| IISの動作モデル | [`MS_IISOperationModel.md`](MS_IISOperationModel) | `windowsos/` | 2018-02-06 |
| IIS config | [`MS_IISConfig.md`](MS_IISConfig) | `windowsos/` | 2020-10-28 |
| ホストヘッダー | [`MS_HostHeader.md`](MS_HostHeader) | `windowsos/` | 2020-01-04 |
| Web/APの分離 | [`MS_WebAPSeparation.md`](MS_WebAPSeparation) | `windowsos/` | 2020-03-21 |
| ISAPI、HttpPlatformHandler | [`MS_ISAPIandHttpPlatformHandler.md`](MS_ISAPIandHttpPlatformHandler) | `windowsos/` | 2020-07-02 |
| リモート デスクトップ ライセンス | [`MS_RDLicensing.md`](MS_RDLicensing) | `platform/windows/` | 2020-10-22 |
| リモート デスクトップ ゲートウェイ | [`MS_RDGateway.md`](MS_RDGateway) | `platform/windows/` | 2022-08-29 |
| リモート デスクトップ Webアクセス | [`MS_RDWebAccess.md`](MS_RDWebAccess) | `platform/windows/` | 2018-02-08 |
| リモート デスクトップ接続ブローカー | [`MS_RDConnectionBroker.md`](MS_RDConnectionBroker) | `platform/windows/` | 2017-10-06 |
| VHD | [`MS_VHD.md`](MS_VHD) | `platform/virtualization/` | 2021-05-08 |

※ 添付図: `MS_RDLicensing_1.png`、`MS_RDGateway_1.png`。

※ 正誤・最新化の主なもの。
　 `VHD`: 原文で**容量固定と容量可変のメリット・デメリットが入れ替わっていた**ため訂正
　 （固定 = 性能・安定性で有利／可変 = ディスク使用量で有利）。
　 併せて VM 構成バージョンと vTPM（第 2 世代 VM）について補足。
　 `IISの動作モデル`: クラシック / 統合パイプライン モードの説明に、
　 現在の **ASP.NET Core Module（ANCM）への系譜**（in-process / out-of-process）を補足。
　 `IIS config`: 構成の**委任（delegation）**の仕組みと、`appcmd` / PowerShell の
　 2 系統の管理方法を整理。`maxconnection` の**既定値は 2**である点を明示。
　 `ホストヘッダー`: Host ヘッダが **HTTP/1.1 で必須になった理由**（IP アドレスの節約）を補足し、
　 IP / ポート / ホストヘッダーによるサイト識別 3 方式を表で比較。
　 `Web/APの分離`: IIS と ASP.NET が**不可分**である（= Web 層に ASP.NET を置かない構成は取れない）
　 という原文の主張を尊重しつつ、現在は **Gatekeeper パターン**として整理されている旨を補足。
　 `ISAPI、HttpPlatformHandler`: ISAPI → FastCGI → HttpPlatformHandler → ANCM という
　 **世代交代の流れ**を整理。`%HTTP_PLATFORM_PORT%` によるポート受け渡しの仕組みを明示。
　 `リモート デスクトップ ゲートウェイ`: **RDP over HTTPS** の意義と、
　 **RD CAP / RD RAP の二段階認可**を整理。

### フェーズ63（10ページ）

配置先: `infrastructure/shell/`（SSH クライアント）、`infrastructure/windowsos/`（ファイル系）、
`infrastructure/platform/virtualization/`（コンテナ）、`infrastructure/platform/azure/`（クラウド一般）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| OpenSSH | [`MS_OpenSSH.md`](MS_OpenSSH) | `shell/` | 2025-09-18 |
| Tera Term | [`MS_TeraTerm.md`](MS_TeraTerm) | `shell/` | 2025-09-18 |
| RLogin | [`MS_RLogin.md`](MS_RLogin) | `shell/` | 2025-09-18 |
| KiTTY(PuTTY) | [`MS_KiTTYPuTTY.md`](MS_KiTTYPuTTY) | `shell/` | 2025-09-18 |
| DFS | [`MS_DFS.md`](MS_DFS) | `windowsos/` | 2024-12-17 |
| robocopy | [`MS_Robocopy.md`](MS_Robocopy) | `windowsos/` | 2025-01-07 |
| Rancher Desktop for Windows | [`MS_RancherDesktop.md`](MS_RancherDesktop) | `platform/virtualization/` | 2026-07-13 |
| Podman Desktop for Windows | [`MS_PodmanDesktop.md`](MS_PodmanDesktop) | `platform/virtualization/` | 2026-07-12 |
| メガクラウドサービス | [`MS_MegaCloudServices.md`](MS_MegaCloudServices) | `platform/azure/` | 2020-10-20 |
| クラウド利用時の注意事項 | [`MS_CloudUsageConsiderations.md`](MS_CloudUsageConsiderations) | `platform/azure/` | 2020-03-16 |

※ 図以外の添付ファイル: `MS_DFS_サポートされるシナリオ訳.txt`。

※ 正誤・最新化の主なもの。
　 `DFS`: **DFS 名前空間（DFS-N）と DFS レプリケーション（DFS-R）は別機能**である点を明確化。
　 DFS-R は**同時書き込み競合を解決しない**（＝ HA ストレージではない）旨を補足。
　 `robocopy`: `/MIR` は**バックアップではない**（削除も同期される）点を強調し、
　 実務では `/R:3 /W:5` 相当の指定が事実上必須である旨を補足。
　 `OpenSSH`: Windows の**オプション機能としての OpenSSH**（クライアント / サーバー）と、
　 既定シェルの変更方法を最新化。
　 `Rancher Desktop` / `Podman Desktop`: Docker Desktop の**ライセンス条件変更**を契機とした
　 代替として位置付けられている原文の文脈を保持しつつ、現行の実装（containerd / moby、
　 rootless、`docker` 互換 CLI）を補足。

### フェーズ64（10ページ）

配置先: `infrastructure/webapi/`（JSON / CBOR / メッセージング）、
`infrastructure/platform/azure/`（Azure メッセージング・クォータ）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| JSONを送信するRESTサービスを作成する方法 | [`MS_JSONRestService.md`](MS_JSONRestService) | `webapi/` | 2020-07-02 |
| JSONを受信するJSON-RPCサービスを作成する方法 | [`MS_JSONRPCService.md`](MS_JSONRPCService) | `webapi/` | 2018-05-10 |
| JSONのparseを色々試してみた。 | [`MS_JSONParseExperiments.md`](MS_JSONParseExperiments) | `webapi/` | 2021-06-11 |
| PeterO.Cbor | [`MS_PeterOCbor.md`](MS_PeterOCbor) | `webapi/` | 2019-03-14 |
| Dahomey.Cbor | [`MS_DahomeyCbor.md`](MS_DahomeyCbor) | `webapi/` | 2020-01-10 |
| クラウド環境にFTPサーバを構築する場合 | [`MS_FTPServerOnCloud.md`](MS_FTPServerOnCloud) | `webapi/` | 2021-06-23 |
| RabbitMQ | [`MS_RabbitMQ.md`](MS_RabbitMQ) | `webapi/` | 2021-10-13 |
| Azure Event Grid | [`MS_AzureEventGrid.md`](MS_AzureEventGrid) | `platform/azure/` | 2022-09-14 |
| Azure Service Bus | [`MS_AzureServiceBus.md`](MS_AzureServiceBus) | `platform/azure/` | 2022-09-14 |
| Azureのクォータ | [`MS_AzureQuota.md`](MS_AzureQuota) | `platform/azure/` | 2021-10-07 |

※ 添付図: `MS_JSONParseExperiments_1.png`、`MS_AzureEventGrid_1.png`。

※ 正誤・最新化の主なもの。
　 `JSONを送信するRESTサービスを作成する方法` / `JSONを受信するJSON-RPCサービスを作成する方法`:
　 原文は ASP.NET（.NET Framework）の `DataContractJsonSerializer` / `JavaScriptSerializer` 前提。
　 現在の標準が **`System.Text.Json`**（ASP.NET Core 既定）であること、
　 ASP.NET Web API / Minimal API での書き方を補足。
　 `JSONのparseを色々試してみた。`: 比較対象に **`System.Text.Json`** が無い時代の記事のため、
　 現在の選択指針（性能重視なら `System.Text.Json`、機能重視なら `Json.NET`）を補足。
　 `RabbitMQ`: **AMQP 0-9-1 のモデル**（Exchange / Binding / Queue）と
　 メッセージングの信頼性設計（`publisher confirms`、`ack`、DLX）を整理。
　 クラスタリングと**ミラーリング → Quorum Queue** への移行を最新化。
　 `Azure Event Grid` / `Azure Service Bus`: **イベント（軽量・多数・pub/sub）と
　 メッセージ（業務データ・順序・トランザクション）の使い分け**を明確化。
　 `Azureのクォータ`: クォータは**サブスクリプション×リージョン単位**であり、
　 vCPU クォータは**ファミリ単位**でも掛かる点を補足。

### フェーズ65（12ページ）

配置先: `infrastructure/platform/azure/`（Azure ネットワーク・セキュリティ）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Azure Firewall | [`MS_AzureFirewall.md`](MS_AzureFirewall) | `azure/` | 2021-03-17 |
| Azure Service Endpoint | [`MS_AzureServiceEndpoint.md`](MS_AzureServiceEndpoint) | `azure/` | 2021-03-13 |
| Azure Load Balancer | [`MS_AzureLoadBalancer.md`](MS_AzureLoadBalancer) | `azure/` | 2021-03-16 |
| Azure Application Gateway | [`MS_AzureApplicationGateway.md`](MS_AzureApplicationGateway) | `azure/` | 2021-03-17 |
| Azure Traffic Manager | [`MS_AzureTrafficManager.md`](MS_AzureTrafficManager) | `azure/` | 2020-05-04 |
| AzureのDDoS対策 | [`MS_AzureDDoSProtection.md`](MS_AzureDDoSProtection) | `azure/` | 2025-06-11 |
| Azure DDoS Protection | [`MS_AzureDDoSProtectionService.md`](MS_AzureDDoSProtectionService) | `azure/` | 2021-04-19 |
| Azure Front Door（AFD） | [`MS_AzureFrontDoor.md`](MS_AzureFrontDoor) | `azure/` | 2021-03-31 |
| AzureのCDN | [`MS_AzureCDN.md`](MS_AzureCDN) | `azure/` | 2021-05-08 |
| Azure Virtual Data Center | [`MS_AzureVDC.md`](MS_AzureVDC) | `azure/` | 2025-06-11 |
| Azure Security Center | [`MS_AzureSecurityCenter.md`](MS_AzureSecurityCenter) | `azure/` | 2021-03-17 |
| Azure Policy | [`MS_AzurePolicy.md`](MS_AzurePolicy) | `azure/` | 2021-03-17 |

※ `AzureのDDoS対策` が参照する 2 ページ（`Azure DDoS Protection`、`Azure Front Door（AFD）`）は\
　 本体が短く、単独では意味を成さないため同一フェーズで移行した（12 ページ）。\
　 `Azure DDoS Protection` は `AzureのDDoS対策`（`MS_AzureDDoSProtection.md`）と\
　 ファイル名が競合するため、`MS_AzureDDoSProtectionService.md` とした。

※ 正誤・最新化の主なもの。
　 `Azure Firewall`: **FQDN タグはアプリケーション ルール専用、サービス タグは\
　 ネットワーク ルール専用**であり互換ではない点、FQDN タグは Microsoft 定義の\
　 少数のみで「SQL Database や KeyVault、ストレージ」を FQDN タグで許可はできない点を訂正。\
　 **評価順序（DNAT → ネットワーク → アプリケーション）により、\
　 ネットワーク ルールを広く開けると FQDN 制御が効かなくなる**という事故を補足。\
　 SKU が Basic / Standard / Premium の 3 種になった点、ネットワーク ルールでも\
　 FQDN が使えるようになった点（DNS プロキシ前提）を最新化。
　 `Azure Load Balancer`: 「可用性セットで利用可能」は Basic でも可能であるため、\
　 Standard の本来の差分（**任意の VM をバックエンドにできる／可用性ゾーン対応／\
　 既定でクローズ／SLA**）を表で訂正。**Basic SKU は 2025 年 9 月末で提供終了**を補足。
　 `Azure Service Endpoint`: 「対応サービスは実質 Azure AD 位」は現在は当たらない\
　 （主要 PaaS はおおむね対応）ため訂正。本文の「リソース・ファイアウォール（NSG）」は\
　 正確には**各 PaaS が持つファイアウォール設定**であり NSG とは別物である旨を訂正。\
　 **Service Endpoint はオンプレミスから使えない**という決定的な制約を補足。
　 `Azure Traffic Manager`: 「ペアリージョンは Traffic Manager が決定する」は誤りで、\
　 **リージョン ペアは Azure が定義した固定の対**である旨を訂正。\
　 ルーティング方式が 6 種類（地理的 / サブネット / 複数値を追加）になった点、\
　 「ラウンドロビン」＝重み付け、「レイテンシ」＝パフォーマンスという\
　 現行名称を最新化。**DNS ベースゆえに切替に TTL 分の遅延がある**点を補足。
　 `AzureのCDN`: Verizon / Akamai の各 SKU は**既にサービス終了**、\
　 Standard from Microsoft (classic) も 2027 年 9 月廃止予定であり、\
　 **現行の推奨は Azure Front Door Standard / Premium** である旨を冒頭に明記。
　 `Azure Security Center`: **Microsoft Defender for Cloud** への改称・再編を最新化。
　 `Azure Policy`: **Basic / Premium という有償エディションは存在しない**（本体は無償）\
　 ため訂正。効果（effect）の一覧と、`audit` → `deny` の段階適用という定石を補足。
　 `Azure Virtual Data Center`: VDC は現在 **CAF の Enterprise-scale ランディング ゾーン**に\
　 発展的に置き換わっている旨を補足（考え方自体は現在も有効）。\
　 **Azure Blueprints は非推奨**（2026 年 7 月廃止予定）である旨を明記。

### フェーズ66（10ページ）

配置先: `infrastructure/platform/azure/`（Azure 監視・バックアップ）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Azure Monitor | [`MS_AzureMonitor.md`](MS_AzureMonitor) | `azure/` | 2021-04-19 |
| Azure Alerts | [`MS_AzureAlerts.md`](MS_AzureAlerts) | `azure/` | 2021-04-19 |
| Azure Portal Dashboard | [`MS_AzurePortalDashboard.md`](MS_AzurePortalDashboard) | `azure/` | 2021-09-08 |
| Azure Sentinel | [`MS_AzureSentinel.md`](MS_AzureSentinel) | `azure/` | 2021-04-19 |
| Log Analytics | [`MS_LogAnalytics.md`](MS_LogAnalytics) | `azure/` | 2021-04-16 |
| KQL (Kusto Query Language) | [`MS_KQL.md`](MS_KQL) | `azure/` | 2022-03-15 |
| Application Insights | [`MS_ApplicationInsights.md`](MS_ApplicationInsights) | `azure/` | 2021-03-17 |
| Azure Backup | [`MS_AzureBackup.md`](MS_AzureBackup) | `azure/` | 2025-06-12 |
| Azure Site Recovery | [`MS_AzureSiteRecovery.md`](MS_AzureSiteRecovery) | `azure/` | 2025-06-12 |
| VM復元ポイント | [`MS_VMRestorePoint.md`](MS_VMRestorePoint) | `azure/` | 2025-06-12 |

※ 正誤・最新化の主なもの。
　 `Azure Monitor`: **Log Analytics エージェント（MMA/OMS）と Azure 診断拡張（WAD/LAD）は\
　 2024 年 8 月に廃止**され、**Azure Monitor エージェント（AMA）＋データ収集規則（DCR）**に\
　 一本化された旨を最新化。**Metrics と Logs の使い分け**（安価・高速な Metrics で\
　 まずアラートを組む）を表で整理。`Views` は Workbooks に統合済み。\
　 「Azure Alerts の入力は Logs」とあるが**Metrics も入力である**旨を補足。
　 `Azure Alerts`: シグナル別のルール型（メトリック / ログ / アクティビティ ログ）を整理。\
　 **アクション グループはルールと独立したリソース**であり共有できる点、\
　 メンテナンス時の抑止に使う**アラート処理ルール**を補足。
　 `Log Analytics`: 「Log Analytics」が**ワークスペース / クエリ UI / 旧エージェント**の\
　 3 つを指す点を整理。本文後半の 4 機能（ふるまい検知、不正 IP 検知、更新管理、\
　 ベースライン評価）は、現在は **Sentinel / Defender for Cloud / Azure Update Manager** が\
　 担う機能であり、ワークスペース自体の機能ではない旨を訂正。\
　 **分析ログ / 基本ログ / アーカイブの層分け**という費用設計の要点を補足。
　 `KQL (Kusto Query Language)`: **SharePoint の KQL は Keyword Query Language という\
　 まったく別の言語**である旨を明記（本ページは Kusto についてのもの）。\
　 原文が空欄だった「構文」節に、パイプ構造・主要演算子・SQL 対応表を補足。
　 `Azure Sentinel`: **Microsoft Sentinel** への改称と、SIEM ＋ SOAR という位置づけ、\
　 **Log Analytics ワークスペース上に構築される**という構造を補足（原文は詳細が空欄）。
　 `Application Insights`: 原文は見出しのみのため、\
　 [Azureの監視と管理](MS_AzureMonitoring) での位置づけ（アプリ層の監視）に沿って\
　 主要機能・導入方法・**ワークスペース ベースへの統合**・サンプリングの注意を補足。
　 `Azure Backup`: VM 内 SQL Server は現在**専用のワークロード バックアップ**\
　 （ポイントインタイム リストア対応）である旨を最新化。\
　 **論理的な削除 / 不変コンテナー / MFA 保護**というランサムウェア・内部不正対策を補足。\
　 VM バックアップがプラットフォーム内部経路を使う（＝閉域でも動く）のに対し、\
　 **MARS エージェントは通常のネットワーク経路を使う**という差を明示。
　 `VM復元ポイント`: アプリケーション整合性とクラッシュ整合性の選択基準を表で整理し、\
　 **同一リージョンに作られるためリージョン障害への備えにはならない**点、\
　 **自動削除されない**ため手順に削除を含めるべき点を補足。

### フェーズ67（8ページ）

配置先: `infrastructure/platform/azure/`（Azure コンテナ / AKS / API 管理）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Azure Container Instances (ACI) | [`MS_AzureContainerInstances.md`](MS_AzureContainerInstances) | `azure/` | 2021-09-30 |
| Azure Container Registry | [`MS_AzureContainerRegistry.md`](MS_AzureContainerRegistry) | `azure/` | 2023-09-19 |
| Microsoft Container Registry | [`MS_MicrosoftContainerRegistry.md`](MS_MicrosoftContainerRegistry) | `azure/` | 2021-09-30 |
| Azure Web App for Containers | [`MS_AzureWebAppForContainers.md`](MS_AzureWebAppForContainers) | `azure/` | 2021-09-30 |
| Azure API Management | [`MS_AzureAPIManagement.md`](MS_AzureAPIManagement) | `azure/` | 2021-05-10 |
| ACR（コンテナ・レジストリ）をプライベート化する。 | [`MS_AKSPrivateACR.md`](MS_AKSPrivateACR) | `azure/` | 2021-09-30 |
| プライベートAKSクラスタを作成する。 | [`MS_PrivateAKSCluster.md`](MS_PrivateAKSCluster) | `azure/` | 2020-06-30 |
| AKSのアウトバウンドをAzure Firewallで制限する。 | [`MS_AKSOutboundFirewall.md`](MS_AKSOutboundFirewall) | `azure/` | 2020-06-30 |

※ フェーズ65 で 2 ページを追加したため、本フェーズは 8 ページ（3 フェーズ計 30 ページ）。

※ 正誤・最新化の主なもの。
　 `Azure Container Instances (ACI)`: 本文が期待した **Docker Compose CLI（ACI 統合）は\
　 提供終了**である旨を訂正。「手軽だが低機能」という評価はそのままに、\
　 中間を埋める **Azure Container Apps** を含めた現在の選択肢を表で整理。\
　 AKS の仮想ノード（Virtual Kubelet）としてのバースト用途を補足。
　 `Azure Container Registry`: **SKU による機能差**（Private Endpoint は Premium 必須）を明示。\
　 CMD の例が**バッチ ファイル内では `%%A` になる**点、`az acr login` が Docker を要する点、\
　 **管理者ユーザーは本番で無効にする**（マネージド ID を使う）点を補足。
　 `Microsoft Container Registry`: **MCR（Microsoft 提供の公開レジストリ）と\
　 ACR（利用者のプライベート レジストリ）**の違いを表で整理（原文は詳細が空欄）。\
　 閉域 AKS では**MCR への到達性が必須**である点を補足。
　 `Azure Web App for Containers`: 原文が空欄のため、App Service の枠組みを使える利点、\
　 **HTTP(S) のみ・`WEBSITES_PORT`・ファイル システムは揮発**といった制約、\
　 **デプロイ スロットが使える**（ACI に無い利点）ことを補足。
　 `Azure API Management`: 「機能はポリシー定義から読み取れる」という原文の把握に沿って、\
　 **inbound / backend / outbound / on-error のパイプライン**と 4 階層のスコープを補足。\
　 「キー（基本認証）」は正確には **API キー方式**であり、現在の主流は\
　 **`validate-jwt` による OIDC 認可**である旨を補足。\
　 **レート制限とクォータの違い**、**閉域構成には Premium 系が必要**という\
　 設計初期の判断点を明示。
　 `プライベートAKSクラスタを作成する。`: 原文の推測どおり\
　 **Private Endpoint 方式である**ことを確認したうえで、\
　 プライベート クラスターと承認済み IP 範囲は**排他**である点、\
　 作成後に切り替えられない点、`az aks command invoke` 等の運用回避策を補足。
　 `AKSのアウトバウンドをAzure Firewallで制限する。`: 原文が空欄のため、\
　 **`userDefinedRouting` ＋ UDR ＋ `AzureKubernetesService` FQDN タグ**という\
　 構成の型と、必要な宛先の一覧、`0.0.0.0/0` を向けた際の落とし穴を補足。

### フェーズ68（10ページ）

配置先: `infrastructure/platform/azure/`（エンプラ統制・閉域構成）、\
`infrastructure/identity/azuread/`（PIM）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Azure Subscriptionの管理@エンプラ | [`MS_AzureSubscriptionMgmt.md`](MS_AzureSubscriptionMgmt) | `azure/` | 2025-09-24 |
| Azure Subscriptionの管理手順@エンプラ | [`MS_AzureSubscriptionMgmtSteps.md`](MS_AzureSubscriptionMgmtSteps) | `azure/` | 2025-06-11 |
| FgCF (Financial-grade Cloud Fundamentals) | [`MS_FgCF.md`](MS_FgCF) | `azure/` | 2021-04-26 |
| Azure Well-Architected Framework - Security | [`MS_AzureWAFSecurity.md`](MS_AzureWAFSecurity) | `azure/` | 2021-08-31 |
| OA-LANとAzureのVNETの分離 | [`MS_OALANAndAzureVNet.md`](MS_OALANAndAzureVNet) | `azure/` | 2021-06-24 |
| AppService閉域構成テクニカルリファレンス | [`MS_AppServiceClosedNetwork.md`](MS_AppServiceClosedNetwork) | `azure/` | 2021-06-24 |
| Azure SQL Databaseをプライベート化する。 | [`MS_AzureSQLDatabasePrivate.md`](MS_AzureSQLDatabasePrivate) | `azure/` | 2021-02-25 |
| Azure Blueprints | [`MS_AzureBlueprints.md`](MS_AzureBlueprints) | `azure/` | 2021-03-17 |
| Azure AD Privileged Identity Management (PIM) | [`MS_AzureADPIM.md`](MS_AzureADPIM) | `identity/azuread/` | 2021-04-16 |
| Azure上でのリトライ設計・実装 | [`MS_AzureRetryDesign.md`](MS_AzureRetryDesign) | `azure/` | 2025-06-11 |

※ 正誤・最新化の主なもの。
　 `Azure Subscriptionの管理@エンプラ`: **共同管理者・サービス管理者は\
　 2024 年 8 月末で提供終了**（クラシック デプロイ モデルの廃止）である旨を最新化。\
　 サブスクリプションの上位に**管理グループ**階層ができた点、\
　 **テナントを移すと RBAC のロール割り当てがすべて失われる**点を補足。
　 `Azure Subscriptionの管理手順@エンプラ`: **非管理ディスクは 2025 年 9 月末で提供終了**\
　 のため「非管理ディスクの方が安い」という選択は現存しない旨を訂正。\
　 パブリック IP が Standard SKU・静的割り当て既定になった点も最新化。
　 `FgCF`: **ゼロトラストには NIST SP 800-207 という参照定義ができた**旨を補足\
　 （ただし「製品を買えばゼロトラストになるわけではない」という主張は現在も有効）。\
　 「微妙なゼロトラスト」の 4 分類は現在も判定基準として使える旨を補足。
　 `Azure Well-Architected Framework - Security`: **仮想ネットワーク TAP は\
　 提供されなかった**（プレビューのまま廃止）ため、Flow Logs ＋ Traffic Analytics へ読み替える旨を訂正。\
　 原文の「バードニング」は**ハードニング（hardening）**の誤記として修正。\
　 STRIDE の内訳表、W-AF の柱が CIA トライアド軸に再編された点を補足。
　 `OA-LANとAzureのVNETの分離`: **Azure Bastion は DaaS ではなく踏み台サービス**である旨を訂正\
　 （AVD との用途の違いを表で整理）。RDP リダイレクト遮断で防げるもの／防げないもの（画面キャプチャ）を明示。
　 `AppService閉域構成テクニカルリファレンス`: **入口（Private Endpoint）と\
　 出口（リージョン VNET 統合）は別機能で、両方やらないと閉域にならない**という要点を図解。\
　 `WEBSITE_VNET_ROUTE_ALL` とプライベート DNS ゾーンの必要性を補足。
　 `Azure SQL Databaseをプライベート化する。`: 「マネージド インスタンスには適用されない」は\
　 **MI が最初から VNET インジェクションされるため**であり、\
　 「閉域化できない」意味ではない旨を訂正。接続ポリシー（Redirect / Proxy）の違いを補足。
　 `Azure Blueprints`: **非推奨（2026 年 7 月廃止予定）**である旨を冒頭に明記し、\
　 Deployment Stacks ＋ Azure Policy ＋ Bicep という後継の組み合わせを提示（原文は詳細が空欄）。
　 `Azure AD PIM`: 「AADP2」＝ Entra ID P2 が必要である旨、\
　 資格（Eligible）とアクティブ化の仕組み、**緊急事態用アカウントは PIM 対象外にする**点を補足。
　 `Azure上でのリトライ設計・実装`: 原文はリンクのみのため、\
　 一時的／恒久的な失敗の切り分け、指数バックオフとジッター、サーキット ブレーカー、\
　 **SDK 組み込みのリトライと二重実装しない**こと、**冪等性が前提になる**ことを補足。

### フェーズ69（10ページ）

配置先: `infrastructure/platform/azure/`（AKS セキュア構成）、\
`infrastructure/identity/azuread/`（AzAD テナント・条件付きアクセス）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| AKSをセキュアに利用するためのテクニカルリファレンス | [`MS_AKSSecureReference.md`](MS_AKSSecureReference) | `azure/` | 2021-09-30 |
| AKSクラスタ作成・操作に必要な権限 | [`MS_AKSClusterPermissions.md`](MS_AKSClusterPermissions) | `azure/` | 2021-09-30 |
| AzADによる条件付きアクセス機能を構成する。 | [`MS_AzADConditionalAccess.md`](MS_AzADConditionalAccess) | `azure/` | 2021-05-14 |
| AKS Master APIにAzAD認証を統合する。 | [`MS_AKSMasterAPIAzAD.md`](MS_AKSMasterAPIAzAD) | `azure/` | 2021-03-04 |
| AKSユーザ・アプリからのリソース・アクセス | [`MS_AKSResourceAccess.md`](MS_AKSResourceAccess) | `azure/` | 2020-07-16 |
| AKSのバージョン、サポート、基盤保守について。 | [`MS_AKSVersionSupport.md`](MS_AKSVersionSupport) | `azure/` | 2020-06-30 |
| Azure Kubernetes Service ワークショップ | [`MS_AKSWorkshop.md`](MS_AKSWorkshop) | `azure/` | 2020-06-30 |
| Azure Active Directoryのテナント作成方法 | [`MS_AzureADTenantCreation.md`](MS_AzureADTenantCreation) | `identity/azuread/` | 2025-06-11 |
| Azure Active Directory 条件付きアクセス | [`MS_AzureConditionalAccess.md`](MS_AzureConditionalAccess) | `identity/azuread/` | 2021-08-31 |
| Azure Dev Spaces | [`MS_AzureDevSpaces.md`](MS_AzureDevSpaces) | `azure/` | 2020-04-20 |

※ 正誤・最新化の主なもの。
　 `AKSをセキュアに利用するためのテクニカルリファレンス`: 原文の「DemonSet」を\
　 **DaemonSet** に、`--outbound-type userDefinedRoutiong` を\
　 **`userDefinedRouting`** に修正。\
　 **kubenet は非推奨**となり **Azure CNI Overlay** が既定・推奨になった旨\
　 （原文が指摘する「プライベート IP の大量消費」問題が解消）を最新化。\
　 **`--admin` で取得するローカル アカウントが閉域化の抜け穴になる**ため\
　 `--disable-local-accounts` を併用すべき旨、\
　 Kubernetes ダッシュボード アドオンの廃止、dockershim の削除を補足。\
　 Ingress / Prometheus / Grafana / Istio が AKS のマネージド アドオンで提供される旨も追記。
　 `AKSクラスタ作成・操作に必要な権限`: 「`kubectl apply` に ACR の権限が必要」は\
　 正確には**イメージを Pull するのはノード（kubelet）**であるため訂正。\
　 **SPN 方式は非推奨で、マネージド ID が既定**（シークレット失効による\
　 「1 年後に突然壊れる」事故を構造的に消せる）である旨を最新化。\
　 `--attach-acr` で AcrPull 付与を自動化できる点、\
　 既存 VNET には **Network Contributor** で足りる点を補足。
　 `AKS Master APIにAzAD認証を統合する。`: 原文の推測（Loopback Interface Redirection）は\
　 `kubelogin` の `interactive` モードについては正しい旨を確認したうえで、\
　 当時の既定はデバイス コード フローであった旨を補足。\
　 「プライベート化で事足りる」という判断は**境界型の前提**に立つもので、\
　 **kube config 持ち出し・監査要件には Azure AD 統合でないと対応できない**旨を補足。
　 `AKSユーザ・アプリからのリソース・アクセス`: **Kubernetes Secret は既定では\
　 Base64 であって暗号化ではない**旨を訂正。\
　 **AAD Pod Identity は非推奨で Workload ID に置換**、\
　 **FlexVolume は削除され Secrets Store CSI Driver に置換**された旨を最新化。
　 `AKSのバージョン、サポート、基盤保守について。`: 「マイナー バージョン アップも比較的安全」に\
　 **API の非推奨・削除が起こり得る**という留保を追加。\
　 「対象外性」→**耐障害性**の誤変換を修正。\
　 現在の標準サポートは **GA から 12 ヶ月**、**LTS で 2 年**である旨、\
　 自動アップグレード チャネルとノード OS 自動アップグレードで\
　 Kured が不要になった旨を最新化。
　 `Azure Active Directoryのテナント作成方法`: **AzureAD PowerShell モジュールは廃止**され\
　 Microsoft Graph PowerShell SDK に置換された旨、\
　 現在のクラウド テナントは既定でパスワード無期限である旨を最新化。\
　 「4 アカウント構成」が**職務の分離**（権限を配る役と使う役を分ける）である点、\
　 **サブスクリプションのディレクトリ変更で RBAC 割り当てが消える**点を補足。
　 `Azure Active Directory 条件付きアクセス`: **SMS / 音声通話は非推奨**であり、\
　 フィッシング耐性のある方式（FIDO2 / パスキー、証明書ベース認証）が推奨される旨を最新化。\
　 **継続的アクセス評価 (CAE)** により発行済みトークンにも変化を反映できる旨を補足。
　 `Azure Dev Spaces`: **2023 年 10 月に提供終了**（後継の Bridge to Kubernetes も\
　 2025 年 4 月に終了）である旨を明記し、何を解決しようとしたサービスだったかを補足（原文は詳細が空欄）。

### フェーズ70（10ページ）

配置先: `infrastructure/platform/azure/`（データ・ストア / ビッグデータ / BI / IoT）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Azureのデータ・ストア | [`MS_AzureDataStore.md`](MS_AzureDataStore) | `azure/` | 2022-06-29 |
| Azureのディスク ストレージ | [`MS_AzureDiskStorage.md`](MS_AzureDiskStorage) | `azure/` | 2022-04-20 |
| Azureのストリーム処理テクノロジ | [`MS_AzureStreamProcessing.md`](MS_AzureStreamProcessing) | `azure/` | 2022-03-08 |
| Azureのビッグデータ処理テクノロジ | [`MS_AzureBigDataProcessing.md`](MS_AzureBigDataProcessing) | `azure/` | 2021-10-18 |
| AzureのBI系サービス | [`MS_AzureBIServices.md`](MS_AzureBIServices) | `azure/` | 2022-03-08 |
| Azure Data Explorer | [`MS_AzureDataExplorer.md`](MS_AzureDataExplorer) | `azure/` | 2022-08-08 |
| Azure Synapse | [`MS_AzureSynapse.md`](MS_AzureSynapse) | `azure/` | 2024-11-26 |
| Azure IoT Central | [`MS_AzureIoTCentral.md`](MS_AzureIoTCentral) | `azure/` | 2022-12-28 |
| Azure IoT Hub Device Provisioning Service | [`MS_AzureIoTHubDPS.md`](MS_AzureIoTHubDPS) | `azure/` | 2023-02-13 |
| Azure Digital Twins | [`MS_AzureDigitalTwins.md`](MS_AzureDigitalTwins) | `azure/` | 2023-02-09 |

※ 図以外の添付ファイル:\
　 `MS_AzureDiskStorage_Get-BlobBytes.ps1`、\
　 `MS_AzureDiskStorage_rm-convert-vm-manageddisk-to-vhd.ps1`。

※ 正誤・最新化の主なもの。
　 `Azureのデータ・ストア`: **Azure Database for MariaDB（2025 年 9 月終了）**、\
　 **Azure Time Series Insights（2024 年 7 月終了）**、\
　 **非管理ディスク（2025 年 9 月終了）**を最新化。\
　 原文がリンクしている「Azure Files」は**元 Wiki 側にページが存在しない**\
　 （リンク切れ）ため、内容が [Azureのストレージ](MS_AzureStorage) に含まれる旨を注記。
　 `Azureのディスク ストレージ`: **非管理ディスクは提供終了**しており、\
　 本文の「管理ディスク → 非管理ディスクへの切り替え」手順は現在実行できない旨を冒頭に明記。\
　 原文の「IaaC」を **IaC (Infrastructure as Code)** に修正。\
　 スクリプト中の **AzureRM モジュールは 2024 年 2 月に終了**し Az モジュールに置換された旨、\
　 **Premium SSD v2**（容量と IOPS を独立指定）が加わった旨を最新化。\
　 管理ディスクが「ストレージ アカウント単位の IOPS 上限と SPOF」を解消した点を補足。
　 `Azureのストリーム処理テクノロジ`: 4 サービスの性格の違い\
　 （**Data Factory は本来バッチ ETL でストリーム処理ではない**点を含む）を表で整理。\
　 HDInsight の Storm がサポート終了している旨を最新化。
　 `Azureのビッグデータ処理テクノロジ`: 4 サービスが並列ではなく\
　 「運ぶ / 計算する / 探す」という**役割分担**である旨を図解（原文は各項が見出しのみ）。\
　 **Microsoft Fabric** による統合の動きを補足。
　 `AzureのBI系サービス`: 原文が空欄のため、**BI と AI の違い**、\
　 蓄積側と表現側の役割分担を補足。\
　 **Azure Analysis Services は Power BI Premium / Fabric への移行が案内されている**旨を最新化。
　 `Azure Data Explorer`: [Log Analytics](MS_LogAnalytics) と**同じ Kusto エンジン**であり、\
　 違いは用途と課金体系（取り込み量 vs クラスタ稼働時間）である旨を整理。\
　 **クラスタは起動している間ずっと課金される**ため停止・自動停止を使うべき旨を補足。
　 `Azure Synapse`: 原文が空欄のため、専用 SQL プール / サーバーレス SQL プール /\
　 Spark プール / パイプラインという構成、**MPP における分散方式の選択**が\
　 性能を左右する点を補足。**Microsoft Fabric** が後継の統合基盤である旨を最新化。
　 `Azure IoT Central`: **2027 年 3 月末で提供終了**が予告されている旨、\
　 **IoT solution accelerators は既に提供終了**である旨を明記。\
　 IoT Hub（PaaS）と IoT Central（SaaS）の関係を「部品と完成品」として整理し、\
　 **移行は事実上の作り直しになる**点を補足。
　 `Azure IoT Hub Device Provisioning Service`: 原文が「不明」としていた\
　 シナリオ・シーケンスを補完し、DPS の本質が\
　 **「出荷時に接続先を決めなくてよくなる」**ことである旨を図解。\
　 **再プロビジョニング ポリシー**（障害時・移行時の寄せ替え）を補足。
　 `Azure Digital Twins`: 本ページが**デバイス ツイン（IoT Hub の機能）**と\
　 **Azure Digital Twins（独立したサービス）**という別物を続けて説明している点を明示し、\
　 混同しないよう表で整理。DTDL、典型的な構成、\
　 **プレビューが 2025 年 10 月に終了**している旨を補足。

### フェーズ71（10ページ）

配置先: `infrastructure/platform/azure/`（Azure データ基盤）、\
`infrastructure/identity/azuread/`（マネージド ID）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Azure Data Lake | [`MS_AzureDataLake.md`](MS_AzureDataLake) | `azure/` | 2022-03-08 |
| Azure Cosmos DB | [`MS_AzureCosmosDB.md`](MS_AzureCosmosDB) | `azure/` | 2021-05-13 |
| Azure HDInsight | [`MS_AzureHDInsight.md`](MS_AzureHDInsight) | `azure/` | 2022-03-08 |
| Azure HDInsightチュートリアル | [`MS_AzureHDInsightTutorial.md`](MS_AzureHDInsightTutorial) | `azure/` | 2021-06-22 |
| Azure Data Factory | [`MS_AzureDataFactory.md`](MS_AzureDataFactory) | `azure/` | 2022-03-08 |
| Azure Stream Analytics | [`MS_AzureStreamAnalytics.md`](MS_AzureStreamAnalytics) | `azure/` | 2022-08-08 |
| Elastic on Azure | [`MS_ElasticOnAzure.md`](MS_ElasticOnAzure) | `azure/` | 2022-03-08 |
| Azure Databricks | [`MS_AzureDatabricks.md`](MS_AzureDatabricks) | `azure/` | 2024-05-28 |
| Azure DatabricksのNotebook | [`MS_AzureDatabricksNotebook.md`](MS_AzureDatabricksNotebook) | `azure/` | 2022-02-22 |
| .NET for Apache Spark | [`MS_DotNetForApacheSpark.md`](MS_DotNetForApacheSpark) | `azure/` | 2022-02-28 |
| Azure Managed ID | [`MS_AzureManagedID.md`](MS_AzureManagedID) | `identity/azuread/` | 2021-03-17 |

※ 上表は 11 行あるが、`Azure HDInsightチュートリアル` は\
　 本文が「もうやらない」旨の 2 行のみのページであり、\
　 `Azure HDInsight` からの参照を成立させるために併せて移行した。

※ 正誤・最新化の主なもの。
　 `.NET for Apache Spark`: **2024 年 12 月にサポート終了**し、開発が終了している旨を\
　 冒頭に明記（リポジトリはアーカイブ扱い）。\
　 なぜ普及しきらなかったか（Spark の中心が Python / SQL であった等）と、\
　 現在の代替（PySpark、Microsoft.Data.Analysis、[ML.NET](MS_MLNET)）を補足。
　 `Azure Data Lake`: **Data Lake Analytics と Storage Gen1 は予告どおり\
　 2024 年 2 月に廃止**された旨を最新化。\
　 Gen2 の実体が**ストレージ アカウントの「階層構造の名前空間 (HNS)」**であり、\
　 **HNS はアカウント作成時にしか有効化できない**点を補足。
　 `Azure HDInsight`: 原文の「メイン ストリームは Databricks に移る」という\
　 **予測が当たった**旨を確認し、Storm 等のクラスタ種別の提供終了、\
　 **HDInsight on AKS の廃止**を最新化。`wasbs://` → **`abfss://`** への置換も補足。
　 `Azure Databricks`: ブロンズ／シルバー／ゴールドが\
　 **メダリオン アーキテクチャ**である旨、\
　 **Delta Lake がトランザクション ログで ACID を実現する仕組み**を図解。\
　 コントロール プレーンとデータ プレーンの分離が閉域設計の要である点、\
　 **Unity Catalog** による現在のガバナンスを補足。
　 `Azure Cosmos DB`: 複数 API が**同一エンジン上のプロトコル互換**である旨、\
　 **パーティション キー / RU / 整合性レベル**という 3 つの設計の鍵を補足。\
　 SQL API は現在 **API for NoSQL** に改称。
　 `Azure Stream Analytics`: 原文の「TumbingWindow」を **TumblingWindow** に修正。\
　 ウィンドウ関数の違いを図解し、**遅延・順序乱れの扱いを設定すべき**点、\
　 **SU 使用率の監視**、閉域には専用クラスタが要る点を補足。
　 `Azure Data Factory`: 原文が空欄のため、構成要素と\
　 **統合ランタイム (IR) の 3 種**（特に Azure-SSIS IR による [SSIS](MS_SSIS) 資産の移行）を補足。
　 `Elastic on Azure` / `Azure DatabricksのNotebook`: 原文が空欄・転送のみのため、\
　 位置づけと [Log Analytics](MS_LogAnalytics) 等との比較を補足。
　 `Azure Managed ID`: 原文の自問「何が簡単になるのか？」に対し、\
　 **「秘密を持たないこと」が本質**である旨を明示。\
　 **クライアント ID とプリンシパル ID の使い分け**、IMDS の実体（`169.254.169.254`）、\
　 **IaC で作り直すならユーザー割り当てが扱いやすい**点を補足。

### フェーズ72（10ページ）

配置先: `infrastructure/platform/azure/`（Azure AI / BI）、\
`officeandclericaltopics/`（Power BI）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| AzureのAI系サービス | [`MS_AzureAIServices.md`](MS_AzureAIServices) | `azure/` | 2025-12-03 |
| Azure Cognitive Services | [`MS_AzureCognitiveServices.md`](MS_AzureCognitiveServices) | `azure/` | 2024-11-26 |
| Azure Machine Learning | [`MS_AzureMachineLearning.md`](MS_AzureMachineLearning) | `azure/` | 2024-11-26 |
| ML.NET | [`MS_MLNET.md`](MS_MLNET) | `azure/` | 2022-01-06 |
| Power BI | [`MS_PowerBI.md`](MS_PowerBI) | `officeandclericaltopics/` | 2022-03-10 |
| Microsoft Bot Framework | [`MS_BotFramework.md`](MS_BotFramework) | `azure/` | 2020-11-17 |
| Bing Search API | [`MS_BingSearchAPI.md`](MS_BingSearchAPI) | `azure/` | 2021-10-18 |
| Azure Media Services | [`MS_AzureMediaServices.md`](MS_AzureMediaServices) | `azure/` | 2022-06-28 |
| Azure Time Series Insights | [`MS_AzureTimeSeriesInsights.md`](MS_AzureTimeSeriesInsights) | `azure/` | 2022-09-12 |

※ 添付図: `MS_BotFramework_1.png`。

※ 正誤・最新化の主なもの。
　 `Azure Cognitive Services`: **Azure AI サービスへの改称**と、\
　 個々のサービスの提供終了を網羅的に最新化。\
　 特に **LUIS（2025 年 10 月）・QnA Maker（2025 年 3 月）の廃止**、\
　 「決定」カテゴリ 3 種（Anomaly Detector / Content Moderator / Personalizer）の\
　 廃止予定、Face API の**利用申請制**を明記。\
　 生成 AI により意図解釈が LLM ＋ RAG へ移った構図も補足。
　 `Bing Search API`: **2025 年 8 月に提供終了**し、\
　 用途が **Grounding with Bing Search**（LLM の裏付け）に絞られた旨を明記。
　 `Azure Media Services`: **2024 年 6 月末で提供終了**である旨を冒頭に明記。\
　 マルチ DRM が必要な理由（PlayReady / Widevine / FairPlay の環境差）と、\
　 **AES-128 は DRM ではない**点を補足。Video Indexer は単独で継続。
　 `Azure Time Series Insights`: **2024 年 7 月に提供終了**（予告より前倒し）。\
　 ウォーム／コールド ストアの層分けが\
　 [Log Analytics](MS_LogAnalytics) と同じ発想である旨を補足。
　 `Azure Machine Learning`: 「措定したエンドポイント」→**指定した**の誤変換を修正。\
　 **Studio (classic) は予告どおり 2024 年 8 月末に終了**した旨を確認。\
　 Notebooks / Designer / AutoML の**3 つの入口を問題の性質で使い分ける**という\
　 構成の意図、**Compute Instance の止め忘れ**という最大のコスト事故、\
　 マネージド オンライン エンドポイントへの移行を補足。\
　 ONNX による「学習は Python、推論は .NET」という構成も補足。
　 `ML.NET`: **現在も継続提供**されており [.NET for Apache Spark](MS_DotNetForApacheSpark) と\
　 異なり終息していない旨を明示。\
　 シナリオ一覧を**「やりたいこと」と「タスクの種類」の対応表**として整理し、\
　 Model Builder / CLI / API という 3 つの作り方を補足。
　 `Power BI`: 原文が空欄のため、製品構成、\
　 **「Desktop が無償でも共有にはライセンスが要る」**という落とし穴、\
　 **M / DAX の違い**、接続モード（インポート / DirectQuery / Direct Lake）を補足。
　 `Microsoft Bot Framework`: **Bot Directory と Bot State Service は廃止**され、\
　 「公開が前提（プライベート Bot 不可）」という制約は**現在は存在しない**旨を訂正。\
　 v4 SDK は .NET Core 対応済み。\
　 Gateway ＋ Queue ＋ Dispatcher という構成が\
　 **Webhook のタイムアウト対策としての非同期化**である旨を補足。
　 `AzureのAI系サービス`: **Azure AI サービス / Azure AI Foundry** への再編を最新化。\
　 SaaS / PaaS / IaaS の三層を**「どこまで自分でやるか」の選定軸**として整理。

### フェーズ73（10ページ）

配置先: `infrastructure/platform/azure/`（Azure 残り）、`testing/`（IaC）、\
`infrastructure/platform/sqlserver/`、`programming/data_access/`、`infrastructure/webapi/`

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Azure Virtual Desktop（AVD） | [`MS_AzureVirtualDesktop.md`](MS_AzureVirtualDesktop) | `azure/` | 2021-06-24 |
| Azure Stack | [`MS_AzureStack.md`](MS_AzureStack) | `azure/` | 2022-06-30 |
| IaC (Infrastructure as Code) | [`MS_IaC.md`](MS_IaC) | `testing/` | 2020-06-30 |
| Azure Resource Manager テンプレート | [`MS_ARMTemplate.md`](MS_ARMTemplate) | `azure/` | 2021-06-24 |
| メモリ最適化データベースエンジン | [`MS_InMemoryOLTP.md`](MS_InMemoryOLTP) | `sqlserver/` | 2017-04-05 |
| バッファー プール拡張 | [`MS_BufferPoolExtension.md`](MS_BufferPoolExtension) | `sqlserver/` | 2017-04-05 |
| 再帰クエリ | [`MS_RecursiveQuery.md`](MS_RecursiveQuery) | `programming/data_access/` | 2020-01-29 |
| Azure IoT Centralチュートリアル | [`MS_AzureIoTCentralTutorial.md`](MS_AzureIoTCentralTutorial) | `azure/` | 2023-07-31 |
| Mosquitto | [`MS_Mosquitto.md`](MS_Mosquitto) | `webapi/` | 2022-01-30 |
| Intelligent Tracking Prevention（ITP） | [`MS_IntelligentTrackingPrevention.md`](MS_IntelligentTrackingPrevention) | `webapi/` | 2020-08-28 |

※ 正誤・最新化の主なもの。
　 `Azure Resource Manager テンプレート`: **Bicep** が現在の推奨であり、\
　 本ページが述べる `dependsOn` / `resourceId` の手作業の多くが\
　 **自動推論で解消される**旨を補足。**`what-if`** による事前差分確認、\
　 パスワードは `secureString` または [Key Vault](MS_AzureKeyVault) 参照にすべき点、\
　 サブ・リソースの入れ子／独立の**混在が事故を生む**理由を補足。\
　 「テンプレート化は構成が確定してから」という結論の妥当性も明記。
　 `IaC (Infrastructure as Code)`: 冒頭の「IaC であって IaaC じゃない」を活かしつつ、\
　 **命令的と宣言的の違い（冪等性）**、Azure での DSL の選択肢\
　 （Bicep / Terraform / Pulumi）を補足。
　 `Azure Virtual Desktop（AVD）`: 「ネイティブでは完全な閉域化ができない」は\
　 **AVD の Private Link により現在は解消**している旨を最新化\
　 （サードパーティ製品を入れる必要は薄れた）。\
　 [RDS](MS_RemoteDesktopServices) の各役割との対応、FSLogix の重要性を補足。
　 `Azure Stack`: **Azure Local への統合・再編**と、\
　 **Azure Stack Hub の新規販売終了**を最新化。\
　 原文の「Stack はハードウェア、Arc はソフトウェア」という対比を活かし、\
　 **「まず Arc を検討し、足りなければ Stack」**という現在の順序を補足。
　 `メモリ最適化データベースエンジン` / `バッファー プール拡張`: 原文が空欄のため、\
　 **In-Memory OLTP はロック／ラッチ競合の解消、BPE は I/O 待ちの削減**という\
　 **解決する問題の違い**を明示。\
　 BPE は**クリーン ページのみを保持する**ため書き込みには効かない点、\
　 現在は RAM 増設や NVMe SSD が素直である点を補足。
　 `再帰クエリ`: 一覧に SQL Server が挙がっているが\
　 **SQL Server は `RECURSIVE` キーワードを取らない**旨を訂正し、\
　 T-SQL での書き換え（`REPLICATE`、`+` 連結）を提示。\
　 **`MAXRECURSION` による無限ループ防止**、経路による循環検出、\
　 **結合キーのインデックス**が性能を左右する点を補足。
　 `Mosquitto`: 「Azure：AWS IoT Core」を **AWS** に修正。\
　 **Topic 設計がそのままルーティング設計になる**点と QoS の 3 段階を補足。\
　 [Azure IoT Hub](MS_AzureIoTHub) は**汎用 MQTT ブローカーではない**\
　 （Topic 固定、デバイス間 Pub/Sub 不可）という重要な違いを明示。\
　 **Paho M2Mqtt は更新停止**、**MQTTnet は v4 で API が大きく変わった**旨、\
　 サンプルの証明書検証無効化・秘密鍵の 644 権限・CA 秘密鍵の配置についての\
　 注意を補足。現在は SAN が必須である点も追記。
　 `Intelligent Tracking Prevention (ITP)`: 原文が見出しのみのため、\
　 **なぜフェデレーション認証が巻き添えになるのか**（トラッカーと挙動が同じ）を図解し、\
　 ITP の版ごとの制限強化、Bounce Tracking Protection、\
　 **WebID が FedCM として結実した**こと、\
　 Chrome の 3rd Party Cookie 廃止方針の転換を最新化。
　 `Azure IoT Centralチュートリアル`: 加速度 Z 軸「-9 未満」が\
　 **重力加速度による裏返し判定**である旨、\
　 「5 分ごと・最小値」の集計が**アラート疲れの回避**である旨を補足。\
　 エクスポート先の認証に**マネージド ID** が使われている点も明示。

### フェーズ74（10ページ）

配置先: `programming/dotnetcore/`（.NET Core 系）、`programming/migration/`（移行系）、\
`programming/`（コンテナ配置）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| .NET Framework | [`MS_DotNetFramework.md`](MS_DotNetFramework) | `dotnetcore/` | 2019-03-18 |
| .NET Coreの開発 | [`MS_DotNetCoreDevelopment.md`](MS_DotNetCoreDevelopment) | `dotnetcore/` | 2019-08-08 |
| .NET Coreのデプロイ | [`MS_DotNetCoreDeployment.md`](MS_DotNetCoreDeployment) | `dotnetcore/` | 2020-03-14 |
| .NET CoreのDockerコンテナ化 | [`MS_DotNetCoreDockerization.md`](MS_DotNetCoreDockerization) | `dotnetcore/` | 2026-05-25 |
| dotnetコマンド | [`MS_DotNetCommand.md`](MS_DotNetCommand) | `dotnetcore/` | 2022-04-05 |
| .NETアプリをコンテナにデプロイ | [`MS_DeployDotNetAppToContainer.md`](MS_DeployDotNetAppToContainer) | `programming/` | 2020-11-30 |
| .NETバージョンアップ | [`MS_DotNetVersionUpgrade.md`](MS_DotNetVersionUpgrade) | `migration/` | 2026-01-15 |
| .NET 6への移行 | [`MS_MigrationToDotNet6.md`](MS_MigrationToDotNet6) | `migration/` | 2026-01-15 |
| .NET 8への移行 | [`MS_MigrationToDotNet8.md`](MS_MigrationToDotNet8) | `dotnetcore/` | 2026-01-15 |
| .NET 10への移行 | [`MS_MigrationToDotNet10.md`](MS_MigrationToDotNet10) | `dotnetcore/` | 2026-01-15 |

※ 正誤・最新化の主なもの。
　 `.NET Framework`: 原文は 1 行のリダイレクトのみだったため、\
　 **.NET Framework と .NET（Core 系）の関係**を整理する内容を補足。\
　 4.8.1 が最終版で**新機能は入らない**こと、Windows に同梱され\
　 **サポートは OS に従う**こと、移行可否の目安を表で示した。
　 `.NET Coreのデプロイ`: **FDD / SCD** の対比に加え、\
　 現在の **単一ファイル発行・トリミング・Native AOT** を補足。\
　 RID が `ubuntu.16.04-x64` のような細かい指定から\
　 **`linux-x64` へ簡素化**された点を最新化。
　 `.NET CoreのDockerコンテナ化`: コンテナ化で**必ず問題になる 3 点**\
　 （データ保護キーの共有、TLS 終端、環境変数の `__` による階層表現）を補足。
　 `.NETバージョンアップ`: 原文の「.NET Framework と .NET Core の同居は\
　 **恐らく不可能**」は**誤り**で、**同一マシンに共存できる**旨を訂正。\
　 また「4.7 → 4.7.2 → 4.7.2」は **「4.7 → 4.7.1 → 4.7.2」**の誤記と判断し修正。
　 `.NET 8への移行` / `.NET 10への移行`: 「.NET として最初の LTS」という記述は\
　 **.NET 6 が最初の LTS** であるため訂正。\
　 併せて **LTS / STS の周期**を表で整理し、\
　 .NET 8 での **`BinaryFormatter` 既定無効化**の意味を補足。
　 `.NET 6への移行`: 移行難易度の表は PukiWiki のセル結合を使用していたため、\
　 **同じ値を展開**して掲載。Web Forms に後継が無く\
　 **Blazor / MVC への作り直しになる**点を補足。

### フェーズ75（10ページ）

配置先: `programming/`（ビルド・パッケージ・デプロイ系）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| .NETコンパイラ | [`MS_DotNetCompiler.md`](MS_DotNetCompiler) | `programming/` | 2020-12-11 |
| NuGet | [`MS_NuGet.md`](MS_NuGet) | `programming/` | 2025-08-29 |
| MSBuild | [`MS_MSBuild.md`](MS_MSBuild) | `programming/` | 2020-12-11 |
| .NET Aspire | [`MS_DotNetAspire.md`](MS_DotNetAspire) | `programming/` | 2026-05-25 |
| .NETアセンブリ | [`MS_DotNetAssembly.md`](MS_DotNetAssembly) | `programming/` | 2018-08-26 |
| .NETアセンブリのバージョン情報 | [`MS_DotNetAssemblyVersion.md`](MS_DotNetAssemblyVersion) | `programming/` | 2020-05-07 |
| デプロイ | [`MS_Deploy.md`](MS_Deploy) | `programming/` | 2019-09-04 |
| ビルド環境と開発環境のソースファイルパスを一致させる（PDB）。 | [`MS_PDBSourcePath.md`](MS_PDBSourcePath) | `programming/` | 2018-05-10 |
| パッケージ名と名前空間の違い | [`MS_PackageNameVsNamespace.md`](MS_PackageNameVsNamespace) | `programming/` | 2018-02-03 |
| VSソリューション プロジェクトの構成検討 | [`MS_VSSolutionStructure.md`](MS_VSSolutionStructure) | `programming/` | 2021-11-16 |

※ 正誤・最新化の主なもの。
　 `.NETコンパイラ`: **2 段階コンパイル（IL → ネイティブ）**の整理に加え、\
　 Roslyn が **「API としてのコンパイラ」**であること、\
　 そこから生まれた**ソース ジェネレーター**の意義を補足。\
　 `mcs`（Mono C# コンパイラ）は Roslyn の登場で**役目を終えた**旨を最新化。
　 `NuGet`: **GAC 時代からの文脈**を残しつつ、\
　 `packages.config` と **`PackageReference`** の違いを表で整理。\
　 原文が列挙するエラー群について、**推移的依存とバージョン統一**という\
　 共通の根本原因を明示した。\
　 また、原文が参照する Open棟梁 Wiki「NuGet対応」は\
　 **元 Wiki 側に実体が無い**ためリンクを外し、注記に変更。
　 `MSBuild`: **`.csproj` そのものが MSBuild スクリプトである**という要点を明示。\
　 インストール場所が `14.0` 以前（レジストリ）から\
　 **`15.0` 以降（VS 配下・`vswhere` で探す）**に変わった経緯を補足。
　 `.NET Aspire`: **本番のオーケストレーターではない**（開発時の構成と観測が主眼で、\
　 デプロイ先は Kubernetes 等）点を明確化。AppHost の C# 例を追加。
　 `.NETアセンブリ`: **自己記述的**であることの意味を補足し、\
　 **.NET Core 以降で GAC が廃止**された点を最新化。
　 `.NETアセンブリのバージョン情報`: **AssemblyVersion / FileVersion /\
　 InformationalVersion** の役割の違いを表で整理。\
　 **ワイルドカード `1.0.*` は決定的ビルドを壊す**ため避けるべき点を補足。
　 `ビルド環境と開発環境のソースファイルパスを一致させる（PDB）。`: 原文の\
　 「パスを一致させる」という運用に対し、現在は **Source Link** と\
　 **`DeterministicSourcePaths`** が正攻法である旨を最新化。
　 `VSソリューション プロジェクトの構成検討`: **`.slnx`**（新しいソリューション形式）を最新化。\
　 **AppDomain が .NET Core で廃止**されたため、\
　 分離の議論はプロセス／コンテナ単位に移った点を補足。

### フェーズ76（10ページ）

配置先: `programming/`（.NET 言語機能・基盤ライブラリ）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| async/await | [`MS_AsyncAwait.md`](MS_AsyncAwait) | `programming/` | 2020-05-15 |
| ラムダ式って | [`MS_LambdaExpression.md`](MS_LambdaExpression) | `programming/` | 2019-04-27 |
| 式木（Expression Tree） | [`MS_ExpressionTree.md`](MS_ExpressionTree) | `programming/` | 2019-08-27 |
| 拡張メソッド | [`MS_ExtensionMethods.md`](MS_ExtensionMethods) | `programming/` | 2020-06-17 |
| 列挙型(Enum)の定義 | [`MS_EnumDefinition.md`](MS_EnumDefinition) | `programming/` | 2020-02-13 |
| .NET の Reflection | [`MS_DotNetReflection.md`](MS_DotNetReflection) | `programming/` | 2019-08-27 |
| .NET の Serialize | [`MS_DotNetSerialize.md`](MS_DotNetSerialize) | `programming/` | 2021-05-17 |
| 動的言語ランタイム (DLR) | [`MS_DLR.md`](MS_DLR) | `programming/` | 2019-02-08 |
| Reactive Extensions（Rx） | [`MS_ReactiveExtensions.md`](MS_ReactiveExtensions) | `programming/` | 2020-11-18 |
| 正規表現 | [`MS_RegularExpression.md`](MS_RegularExpression) | `programming/` | 2025-02-20 |

※ 正誤・最新化の主なもの。
　 `async/await`: 原文が詳述する**同期コンテキストとデッドロック**は、\
　 **ASP.NET Core で同期コンテキストが撤廃された**ことにより\
　 構造的に解消した旨を最新化（ただしスレッド プール枯渇は残るため\
　 `.Result` / `.Wait()` を使わない結論は不変）。\
　 `async` 修飾子自体には「同じ同期コンテキストで実行する」意味は無く、\
　 それは **`await` 側の既定動作**である点を補足。\
　 `Task.FromResult` を `async` 付きで待つ書き方は\
　 **`Task.CompletedTask` を返す**形に改める旨、`ValueTask<T>`、\
　 `CallContext` → **`AsyncLocal<T>`**（.NET Core 以降）への移行を補足。\
　 「非同期 t タスク」「Steam クラス」は誤記と判断し修正。
　 `ラムダ式って`: 原文は「式形式」と「ステートメント形式」の\
　 **説明が入れ替わっていた**ため、C# の用語に合わせて訂正\
　 （`{ }` なしが式形式、`{ }` ありがステートメント形式）。\
　 この区別は **式木にできるのは式形式だけ**という実務上の帰結を持つ。\
　 「SELECTやWHEHE句」は **WHERE 句**の誤記と判断し修正。\
　 併せて C# 6.0〜12 の拡張（**`static` ラムダ**、既定引数値など）と\
　 **クロージャの落とし穴**（`for` の変数捕捉、寿命）を補足。
　 `式木（Expression Tree）`: **`IEnumerable` と `IQueryable` の分岐点**が\
　 「デリゲートか式木か」である点を明示し、\
　 `AsEnumerable()` を挟むと**全件取得になる**という\
　 EF Core での性能事故の典型を補足。
　 `拡張メソッド`: 「同じ名前空間内に将とするメソッド」「使ものに」は\
　 誤変換・脱字と判断し修正。\
　 実体は**静的メソッド呼び出しである**こと、\
　 **インスタンス メソッドが常に優先される**ため\
　 ライブラリ更新で呼び先が静かに変わり得ることを補足\
　 （原文が引用する「型の提供者以外は作るべきでない」の根拠）。\
　 発見可能性の問題は **`global using`**（C# 10）で緩和できる旨を最新化。
　 `列挙型(Enum)の定義`: **`[Flags]` が無くてもビット演算自体はできる**\
　 （変わるのは主に `ToString()` の出力と意図表明）点を明確化。\
　 値を明示しないと**メンバー追加で永続化データの意味が変わる**危険、\
　 `HasFlag` のボックス化、`Enum.GetName<T>` などを補足。
　 `.NET の Reflection`: 原文が「不明」としていた\
　 **`Reflection.Emit` / 式木の .NET Core 互換性**は\
　 **いずれも利用可能**と最新化。\
　 ただし制約は**トリミング / Native AOT 側**に生じるため、\
　 現在の第一候補は**ソース ジェネレーター**である旨を補足。
　 `.NET の Serialize`: 本ページの主題である **`BinaryFormatter` は\
　 .NET 9 で実装ごと削除**された旨を冒頭で最新化。\
　 「型情報をデータ側が持ち、それを信じて復元する」という設計自体が\
　 **修正不能な脆弱性（CWE-502）**であったこと、\
　 原文が遭遇した net ⇔ netcoreapp の非互換の原因（内部実装差）を補足。
　 `動的言語ランタイム (DLR)`: **IronPython / IronRuby は Microsoft の手を離れた**が\
　 **`dynamic` 自体は現役**である旨を最新化。\
　 Reflection / 式木 / `Reflection.Emit` / `dynamic` の**速度と用途の違い**を整理。
　 `Reactive Extensions（Rx）`: **`IAsyncEnumerable<T>` の登場**により\
　 Rx の用途の一部が言語機能に吸収された旨を最新化し、\
　 現在の使い分け（単発は `async/await`、有限の列は `IAsyncEnumerable`、\
　 **時間・イベントの合成は Rx**）を明示。\
　 リポジトリは `Reactive-Extensions/Rx.NET` から **`dotnet/reactive`** に\
　 移管されているため URL を更新。\
　 原文の「事件」の節については、**Hot / Cold や購読解除の難しさ**という\
　 技術的な論点として整理し直した。「Asynchronus」「正指定した範囲」は誤記と判断し修正。
　 `正規表現`: 原文に無い **ReDoS（正規表現による DoS）**の節を追加し、\
　 タイムアウト指定・**`NonBacktracking`**（.NET 7+）・\
　 「最短マッチより否定文字クラス」といった対策を補足。\
　 **`[GeneratedRegex]`**（.NET 7+）が現在の第一候補である旨も最新化。\
　 「グループ番号はグループ名の付与の影響を受けない」は **.NET では成り立たない**\
　 （無名グループに先に採番される）ため訂正。\
　 グループ番号の例「グループ1 ： ad」→ **ab**、\
　 入れ子の例で「グループ5」が 2 回 → 後者は **グループ6**、\
　 「最短マッチ」を「最短マッチ」にする → **「最長マッチ」を「最短マッチ」に**、\
　 `Regex.Matchs()` → **`Regex.Matches()`**、「長文字列」→ **文字列長** を\
　 それぞれ誤記と判断し修正。\
　 また、`(123)(\d)+(789)` の例で原文が「Groups（４つ）」としつつ 6 件を\
　 列挙していた点は、**`Group.Value` は最後の 1 回しか返さず\
　 `Group.Captures` に全回分が残る**という仕組みの説明として整理し直した。\
　 メール / HTML / URL の各例には、**`MailAddress`・HTML パーサー・`Uri`** を\
　 使うべき旨の注記を追加。

### フェーズ77（12ページ）

配置先: `techinfoofmicrosofttech/programming/`\
（アセンブリ基盤・コンパイル配置系、および IoC / AOP / DI 系）

※ 「IoC、AOP → DI → 依存性反転原則」は 5 ページが 1 セットで相互参照するため、\
　 分割せず同一フェーズで移行した（このため 12 ページ）。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| アセンブリ | [`MS_Assembly.md`](MS_Assembly) | `programming/` | 2017-03-27 |
| アプリケーション ドメイン | [`MS_ApplicationDomain.md`](MS_ApplicationDomain) | `programming/` | 2017-03-27 |
| ターゲット フレームワークのバージョン | [`MS_TargetFrameworkVersion.md`](MS_TargetFrameworkVersion) | `programming/` | 2018-08-26 |
| .NETアセンブリのtargetFrameworkを確認する方法 | [`MS_DotNetAssemblyTargetFramework.md`](MS_DotNetAssemblyTargetFramework) | `programming/` | 2018-08-26 |
| プリコンパイル | [`MS_Precompile.md`](MS_Precompile) | `programming/` | 2017-04-05 |
| System.Reflection.Emit | [`MS_SystemReflectionEmit.md`](MS_SystemReflectionEmit) | `programming/` | 2020-12-11 |
| IoC、AOP → DI → 依存性反転原則 | [`MS_IoCAOPDI.md`](MS_IoCAOPDI) | `programming/` | 2020-02-09 |
| IoC | [`MS_IoC.md`](MS_IoC) | `programming/` | 2020-03-05 |
| AOP | [`MS_AOP.md`](MS_AOP) | `programming/` | 2020-08-02 |
| DI | [`MS_DI.md`](MS_DI) | `programming/` | 2020-08-02 |
| 依存性反転原則 | [`MS_DependencyInversionPrinciple.md`](MS_DependencyInversionPrinciple) | `programming/` | 2020-03-05 |
| .NET Core における DI | [`MS_DotNetCoreDI.md`](MS_DotNetCoreDI) | `programming/` | 2022-04-05 |

添付ファイル（図）:

| 移行先ファイル | 元の添付ファイル名 |
| --- | --- |
| `MS_AOP_1.png` | AOP-Logging.png |
| `MS_AOP_2.png` | ExampleOfAOP.png |

※ 正誤・最新化の主なもの。
　 `アセンブリ`: 「NET Framework」→ **.NET Framework** の誤記を修正。\
　 **厳密名は「ID の一意性」であって「発行元の証明」ではない**点、\
　 .NET Core 以降は**署名の検証を行わない**ため\
　 **セキュリティ機構ではなく単なる ID の一部**になった点を最新化。\
　 発行元の証明が要るなら **Authenticode を併用**する旨も補足。
　 `アプリケーション ドメイン`: 原文の「.NET ではアプリケーション ドメイン単位で\
　 メモリが分割される」は **.NET Framework については正しいが、\
　 .NET Core 以降では成り立たない**（`CreateDomain` は\
　 `PlatformNotSupportedException`）ため訂正。\
　 代替として **`AssemblyLoadContext`（collectible）**とプロセス分離を補足。\
　 `AppDomain.CurrentDomain.BaseDirectory` 等は現在も有効である点も明記。
　 `ターゲット フレームワークのバージョン`: 原文の警告（`netcore` は\
　 .NET Core ではない）を活かしつつ、**`net48` と `net8.0` の紛らわしさ**\
　 （小数点の有無で .NET Framework と .NET を区別する）を表で整理。\
　 複数ターゲットと **`NET8_0_OR_GREATER` 系の定数**の使い方を補足。
　 `.NETアセンブリのtargetFrameworkを確認する方法`: ildasm（Windows + VS 前提）に加え、\
　 **PowerShell / `MetadataLoadContext` / `ilspycmd`** による\
　 クロスプラットフォームな確認方法を補足。
　 `プリコンパイル`: 本ページは **.NET Framework 版 ASP.NET 専用**であり、\
　 **ASP.NET Core では既定でビルド時コンパイル済みのため問題が構造的に解消**\
　 している旨を最新化。\
　 原文がメリット欄に置いていた 2 項目（「本番環境にソースを格納する必要がある」\
　 「配置前にコンパイルを個別に実行する必要がある」）は\
　 **実質デメリット（制約）**である旨を注記。\
　 「利用することもで、」の脱字を修正。\
　 **`-u` の有無が実質的な分岐点**である点、\
　 **差分配置よりイミュータブルなデプロイが現在の主流**である点を補足。
　 `System.Reflection.Emit`: **Native AOT / フル AOT では利用不可**である点、\
　 現在の第一候補が**ソース ジェネレーター**である点を最新化。\
　 `DynamicMethod` の具体例と、Reflection / 式木 / Emit の使い分けを補足。\
　 `AssemblyBuilder` の永続化保存が **.NET 9 で復活**した点も追記。
　 `IoC、AOP → DI → 依存性反転原則`: **IoC / DIP / DI の 3 つを\
　 「構造の特徴」「設計原則」「実装技法」として層別に整理**。\
　 タイトルの矢印が「目的 → 手段」を表すという読み方を明示。
　 `IoC`: 「アルゴリズム差し替えるための」の脱字を修正。\
　 **ハリウッド原則**による説明、**ライブラリとフレームワークの違い**、\
　 **サービス ロケータが現在アンチパターン扱いである理由**を補足。\
　 原文が「・・・」で空欄にしていた「他パラダイムでの技法」に\
　 高階関数 / Rx / async / FaaS を補った。
　 `AOP`: **`RealProxy`（透過プロキシ）は .NET Core 以降で利用不可**であり、\
　 現在は **`DispatchProxy` / Castle DynamicProxy / ソース ジェネレーター**に\
　 置き換わっている旨を最新化。\
　 原文の「AOP、不評ですね」という感想について、\
　 **デバッグ困難・ポイントカットの脆さ・AOT 非対応**という理由と、\
　 **ミドルウェア／フィルターという「見える拡張点」への置換**が\
　 進んだ経緯を整理した。
　 `DI`: 「依存性の注入」という訳語が理解を妨げているという原文の指摘を\
　 補強しつつ、「依存性を無くす」のではなく\
　 **「具象への依存を抽象への依存に置き換える」**である旨を注記。\
　 「共通I/Fが無いDI場合のDI」の重複入力を修正。\
　 **Captive Dependency（Singleton が Scoped を掴む事故）**と\
　 `ValidateScopes` / `ValidateOnBuild` による検出方法を補足。\
　 `CallContext` は .NET Core で使えず **`AsyncLocal<T>`** に移行する点、\
　 DI が **ASP.NET Core の機能ではなく .NET の機能**になった点を最新化。
　 `依存性反転原則`: 原文は移動先へのリダイレクトのみのため、\
　 参照先として成立するよう **SOLID の D としての定義と、\
　 「インターフェイスは使う側に置く」という要点**を補って残した。\
　 移動先は dotnetdevelopmentinfrastructure 側の未移行ページのため TODO に登録。
　 `.NET Core における DI`: 原文が「対象 > Program」で空欄だった箇所に、\
　 **登録（合成ルート）と解決（constructor 注入）の実際**を補足。\
　 「Public constructor は 1 つ」という制約の正確な条件、\
　 **.NET 8 のキー付きサービス**、\
　 .NET Framework からの移行時に問題になりやすい点（`HttpContext.Current` →\
　 `IHttpContextAccessor` 等）を追記。

### フェーズ78（7ページ）

配置先: `techinfoofmicrosofttech/programming/`（NuGet 系、および ASP.NET Core の DI）

※ 「NuGetパッケージの開発と公開」（32KB）「NuGet を使用したパッケージ管理」（18KB）が\
　 大部のため、フェーズとしては 7 ページとした。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| ASP.NET Core における DI | [`MS_ASPNETCoreDI.md`](MS_ASPNETCoreDI) | `programming/` | 2022-04-05 |
| NuGet を使用したパッケージ管理 | [`MS_NuGetPackageManagement.md`](MS_NuGetPackageManagement) | `programming/` | 2025-08-29 |
| NuGetパッケージの開発と公開 | [`MS_NuGetPackageDevelopment.md`](MS_NuGetPackageDevelopment) | `programming/` | 2025-09-01 |
| NuGetプライベート・リポジトリ | [`MS_NuGetPrivateRepository.md`](MS_NuGetPrivateRepository) | `programming/` | 2025-08-29 |
| NuGetパッケージのデバッグ | [`MS_NuGetPackageDebugging.md`](MS_NuGetPackageDebugging) | `programming/` | 2025-09-03 |
| NuGetパッケージのプレリリース版 | [`MS_NuGetPrerelease.md`](MS_NuGetPrerelease) | `programming/` | 2025-08-29 |
| NuGetでインストールすると依存関係が増えすぎる問題 | [`MS_NuGetDependencyBloat.md`](MS_NuGetDependencyBloat) | `programming/` | 2025-08-29 |

添付ファイル（図）:

| 移行先ファイル | 元の添付ファイル名 |
| --- | --- |
| `MS_NuGetPackageDevelopment_1.png` | Nuget.png |

※ 正誤・最新化の主なもの。
　 `ASP.NET Core における DI`: 「AddSigleton」→ **`AddSingleton`** の誤記を修正。\
　 本節が前提とする **`Startup.cs`（`ConfigureServices` / `Configure`）は\
　 .NET 6 の最小ホスティング モデルで既定では生成されなくなった**旨を最新化\
　 （ライフタイムの意味自体は不変）。\
　 原文の「`ConfigureServices` が `IServiceProvider` を返す」方式による\
　 コンテナー差し替えは **.NET Core 3.0 以降は非対応**であり、\
　 現在は **`UseServiceProviderFactory`** を使う旨を訂正。\
　 `@inject` は表示専用の関心事に限り、\
　 **ビューから DB を引かない**という指針も補足。
　 `NuGet を使用したパッケージ管理`: 本ページの問題群の大半が\
　 **`packages.config` の三重管理（参照設定 / config / packages フォルダ）**に\
　 起因すること、**PackageReference では構造的に消える**ことを明示。\
　 `.nuget` フォルダ方式（Enable NuGet Package Restore）は\
　 **NuGet 2.7 で非推奨**である旨、\
　 `repositoryPath` は PackageReference では効かず\
　 **`globalPackagesFolder`** である旨を最新化。\
　 `bindingRedirect` が何を解決しているか（DLL Hell）と、\
　 **.NET Core 以降では不要になった**点も補足。
　 `NuGetパッケージの開発と公開`: **SDK スタイルでは `.nuspec` が不要**\
　 （`.csproj` から `dotnet pack`）である旨を冒頭で最新化。\
　 原文の **`authors` / `owners` の説明は NuGet における意味と逆**であるため訂正\
　 （`owners` は nuget.org 上の所有アカウントで、`.nuspec` からは設定できない）。\
　 `nuget spec` で `$id$` 等が展開されないのは**仕様**（`nuget pack` 時に解決）\
　 である旨を補足。\
　 **`licenseUrl` / `iconUrl` は非推奨**となり\
　 **`license` / `icon` / `readme` の同梱**に変わった点、\
　 **`DotnetCliTool` は廃止され `DotnetTool` に置換**された点、\
　 **`content` / `install.ps1` / `web.config.transform` は\
　 PackageReference では機能しない**点を最新化。\
　 「*.nspec」「Dependenciesタグ明記した」「リリースビル」「高度なタクス」の\
　 誤記・脱字を修正。\
　 原文が「自動的に追加される依存はバイナリ解析か？」と疑問を呈している点について、\
　 **`.nuspec` の記述のみを辿った推移的依存の展開である**と回答を補足。
　 `NuGetプライベート・リポジトリ`: **NuGet.Server は現在ほぼ使われない**ため、\
　 **Azure Artifacts / GitHub Packages / BaGet / Sleet** といった\
　 現在の選択肢を補足。\
　 **依存関係かく乱（Dependency Confusion）**と、\
　 対策としての **`packageSourceMapping`** を追記。
　 `NuGetパッケージのプレリリース版`: **中央パッケージ管理\
　 （`Directory.Packages.props`）**により、原文の\
　 「後で Grep & Replace」という手順が不要になった旨を最新化。\
　 原文の「ASCII のソートの逆順」という説明は不正確なため、\
　 **SemVer 2.0.0 の比較規則**（数値識別子は数値比較、\
　 プレリリース付きは無し版より常に小さい等）として整理し直した。
　 `NuGetパッケージのデバッグ`: 原文が「紆余曲折」として整理を保留した点について、\
　 **`.symbols.nupkg` → `.snupkg` → Source Link** という変遷を整理。\
　 **「シンボル（pdb）」と「ソース（.cs）」は別々に配られる**という\
　 理解の枠組みを提示し、原文が「詳細不明」としていた\
　 **Source Link の仕組みと設定**を補足。\
　 .NET Framework でシンボル サーバーが動かない原因を\
　 **PDB 形式の違い（`full` と `portable`）**として説明した。
　 `NuGetでインストールすると依存関係が増えすぎる問題`: 問題の本質が\
　 「依存が多い」ではなく\
　 **「`packages.config` が推移的依存まで全部列挙する」**ことである旨を明示。\
　 原文の回避策（集約プロジェクトを挟む）は\
　 **PackageReference + `Directory.Packages.props` / `Directory.Build.props`**\
　 で不要になる旨を補足。\
　 `PrivateAssets="all"` の付け忘れが\
　 「意図しない依存の伝播」の主因である点も追記。

### フェーズ79（11ページ）

配置先: `techinfoofmicrosofttech/programming/`（NuGet / MSBuild のビルド エラー集）

※ エラー個票が 11 件で 1 群を成すため、分割せず同一フェーズで移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Nuget使用時に「error MSB3086 Task could not find AL.exe」が発生 | [`MS_NuGetMSB3086.md`](MS_NuGetMSB3086) | `programming/` | 2019-03-27 |
| Nuget使用時に「error MSB4036 'GetReferenceNearestTargetFrameworkTask' task was not found.」が発生 | [`MS_NuGetMSB4036.md`](MS_NuGetMSB4036) | `programming/` | 2019-03-27 |
| Nuget使用時に「warning MSB3247 Found conflicts between different versions of the same dependent assembly.」が発生 | [`MS_NuGetMSB3247.md`](MS_NuGetMSB3247) | `programming/` | 2020-07-02 |
| Nuget使用時に「which has a higher version X than the version Y in the current target framework...」が発生 | [`MS_NuGetHigherVersion.md`](MS_NuGetHigherVersion) | `programming/` | 2018-11-27 |
| PackageReferenceに切り替え後のビルドで「error CS0246 The type or namespace name ...」が発生 | [`MS_NuGetCS0246.md`](MS_NuGetCS0246) | `programming/` | 2020-06-05 |
| dotnetコマンドのビルドで「error NU1605 Detected package downgrade」が発生 | [`MS_NuGetNU1605.md`](MS_NuGetNU1605) | `programming/` | 2018-11-27 |
| dotnetコマンドのビルドで、＃if-＃endifのDefineConstantsを認識しない | [`MS_MSBuildDefineConstants.md`](MS_MSBuildDefineConstants) | `programming/` | 2018-11-13 |
| ビルド時に「error CS0012 The type 'xxxxx' is defined in an assembly that is not referenced.」が発生 | [`MS_MSBuildCS0012.md`](MS_MSBuildCS0012) | `programming/` | 2019-03-26 |
| ビルド時に「error CS1519 Unexpected symbol 'xxxxx' in class, struct, or interface member declaration.」が発生 | [`MS_MSBuildCS1519.md`](MS_MSBuildCS1519) | `programming/` | 2018-11-08 |
| ビルド時に「error MSB4019 ... `MSBuild\...\Microsoft.WebApplication.targets` was not found...」が発生 | [`MS_MSBuildMSB4019.md`](MS_MSBuildMSB4019) | `programming/` | 2019-09-02 |
| ビルド時に「due to its being in the Internet or Restricted zone or having the mark of the web on the file.」が発生 | [`MS_MSBuildMarkOfTheWeb.md`](MS_MSBuildMarkOfTheWeb) | `programming/` | 2018-09-14 |

※ 正誤・最新化の主なもの。
　 `MSB3086`: 原文の「MSBuild の問題ではない？」という疑問に対し、\
　 **`AL.exe` は Windows SDK（.NET Framework SDK）に含まれ、\
　 サテライト アセンブリ生成時に呼ばれる**という仕組みを補足して回答。\
　 リンク切れが多い個別 SDK の入手先に代えて、\
　 **Visual Studio Installer / Build Tools のコンポーネント**での\
　 導入方法を最新化。**SDK スタイル（.NET Core 以降）では発生しない**点も明記。\
　 セル結合で 2 列にまたがっていた SDK 一覧表は、値を展開して掲載。
　 `MSB4036`: 原文の「各エディションの方からやった場合、解決しなかった」\
　 という観測について、**IDE 側と Build Tools 側で MSBuild の実体が別**である\
　 ことが原因である旨を補足（`vswhere` での特定方法を追記）。\
　 **`dotnet build` では .NET SDK に同梱されるため発生しない**点も最新化。
　 `MSB3247`: MSB3247 が\
　 **「このままだと実行時に落ちる」という予告（警告なのでビルドは通る）**である\
　 点を明示。\
　 `AutoGenerateBindingRedirects` は **クラス ライブラリや ASP.NET では効かない**\
　 という制約を補足。\
　 **.NET Core 以降はバインドの規則自体が変わり、\
　 復元時に版が統一されるため問題が構造的に減った**旨を最新化。\
　 バイナリ ログ（`-bl`）による調査方法も追記。
　 `higher version`: 対応するエラー番号が **MSB3268** である点、\
　 原因が **BCL 組み込みのアセンブリと NuGet 版の同名アセンブリの衝突**\
　 （`System.Net.Http` が典型）である点を補足。\
　 対処として **① NuGet 版を外す ② ターゲットを上げる**を\
　 バインディング リダイレクトより優先すべき旨を整理。
　 `CS0246`: 原文の「オチ」（`nuget.exe restore` ではなく\
　 MSBuild の `Restore` ターゲットが必要）が**本質的な原因**である旨を明示し、\
　 `obj\project.assets.json` の役割と\
　 **`-restore` スイッチ**（`-t:Restore;Build` と繋がない理由）を補足。\
　 原文の結論「.NET Framework 版は PackageReference にしない方がイイ」は\
　 **VS 2017 初期の話であり、現在は PackageReference が推奨**である旨を最新化。
　 `NU1605`: 原文が「詳細不明」とした `NoWarn` について、\
　 **エラーを抑止しているだけで問題は残る**（実行時に落ち得る）ことを明示し、\
　 **直接参照の版を引き上げるのが本来の対処**である旨を補足。\
　 .NET Core 2.0 で警告からエラーに格上げされた経緯も追記。
　 `DefineConstants`: 原文の「Linux 環境と異なるっぽい」という見立てについて、\
　 原因が **`$(Platform)` の既定値の差（IDE / `.sln` 経由かどうか）**であり\
　 **Linux 固有ではない**旨を補足。\
　 対処として **SDK が自動定義する定数（`NETCOREAPP` 等）を使う**ことと、\
　 `$(DefineConstants)` を展開して追記する書き方を提示。
　 `CS0012`: `netstandard.dll` が**型フォワーディング用の中継アセンブリ**である\
　 という仕組みを補足。\
　 原文が試して revert した `NETStandard.Library.NETFramework`（preview）は\
　 **正式版にならず、現在は使うべきでない**旨、\
　 **`net472` 以降では標準搭載のため発生しない**旨を最新化。
　 `CS1519`: 構文エラーではなく\
　 **「コンパイラが古く、その C# 構文を知らない」**ことが原因である旨を明示。\
　 `Microsoft.Net.Compilers` は**現在は非推奨**であり、\
　 **ビルド環境の更新か `dotnet build`** が正しい対処である旨を最新化。\
　 原文の「auto-implemented property」は C# 6.0 の\
　 **自動実装プロパティの初期化子**等を指すと読める旨を注記。
　 `MSB4019`: `Microsoft.WebApplication.targets` を\
　 **Import から削除すると通るが、Web Deploy / `web.config` 変換 /\
　 プリコンパイルが使えなくなる**という代償を明示。\
　 原文が「解決しなかった」と記録している Build Tools のインストールについて、\
　 **選んでいたのが C++ 系ワークロードで、\
　 必要なのは `Workload.WebBuildTools`** である旨を補足。\
　 VS 2017 以降で MSBuild の配置場所が\
　 **マシン共通から VS インストール先配下に変わった**点も追記。
　 `mark of the web`: `ls ... -r unblock-file` のパイプ脱字を修正。\
　 **MotW（`Zone.Identifier` 代替データ ストリーム）**の仕組みと ZoneId の一覧、\
　 **「zip 展開時に中身全部に付く」**という最頻の遭遇経路、\
　 **`git clone` なら付かない**という予防策を補足。\
　 一括解除はセキュリティ機構の解除であるため、\
　 取得元の信頼性を確認した上で行う旨も明記。

### フェーズ80（10ページ）

配置先: `techinfoofmicrosofttech/programming/web/`（ASP.NET Core 系、および近代化・構成）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| ASP.NET Coreの開発 | [`MS_ASPNETCoreDevelopment.md`](MS_ASPNETCoreDevelopment) | `web/` | 2019-08-08 |
| ASP.NET Coreのデプロイ | [`MS_ASPNETCoreDeployment.md`](MS_ASPNETCoreDeployment) | `web/` | 2026-07-13 |
| ASP.NET CoreのWebサーバ | [`MS_ASPNETCoreWebServer.md`](MS_ASPNETCoreWebServer) | `web/` | 2020-03-18 |
| ASP.NET CoreのSession利用方法 | [`MS_ASPNETCoreSession.md`](MS_ASPNETCoreSession) | `web/` | 2022-04-05 |
| ASP.NET Coreのデータ保護 | [`MS_ASPNETCoreDataProtection.md`](MS_ASPNETCoreDataProtection) | `web/` | 2022-04-05 |
| ASP.NET Coreの分散キャッシュ | [`MS_ASPNETCoreDistributedCache.md`](MS_ASPNETCoreDistributedCache) | `web/` | 2020-07-22 |
| ASP.NET Core SPAテンプレート | [`MS_ASPNETCoreSPATemplate.md`](MS_ASPNETCoreSPATemplate) | `web/` | 2026-06-10 |
| JavaScript Services | [`MS_JavaScriptServices.md`](MS_JavaScriptServices) | `web/` | 2021-05-27 |
| ASP.NET の Modernization | [`MS_ASPNETModernization.md`](MS_ASPNETModernization) | `web/` | 2021-03-31 |
| ASP.NETの構成（Webサイト・Webアプリ） | [`MS_ASPNETSiteVsApp.md`](MS_ASPNETSiteVsApp) | `web/` | 2021-11-17 |

※ 正誤・最新化の主なもの。
　 `ASP.NET Coreの開発`: 本ページは **ASP.NET Core 1.0〜2.0 時代（VS 2015〜2017）の\
　 検証記録**である旨を明示し、現在の `dotnet new` / `dotnet watch` による\
　 開発サイクルを補足。「2st Step」「3st Step」は誤記だが節構造を保つため見出しは維持。
　 `ASP.NET Coreのデプロイ`: 原文が取り消し線で記録している\
　 **「dotnet.exe → w3wp.exe に戻った」**という観測について、\
　 **ホスティング モデルの変更（アウトプロセス → インプロセス）**が原因であり、\
　 正確には .NET 5 ではなく **ASP.NET Core 2.2 での追加・3.0 での既定化**である旨を補足。\
　 IIS の 500.19 / 500.30 / 500.34 等の切り分けと `stdout` ログも追記。\
　 原文の「wwwroot にアクセスできないのでコピーが必要」は\
　 **`dotnet publish` を使えば不要**である旨を補足。
　 `ASP.NET CoreのWebサーバ`: 「Kestrel は libuv に基づく」は\
　 **ASP.NET Core 3.0 で libuv のサポートが削除**され、\
　 現在は**マネージド ソケット**である旨を最新化。\
　 「外部公開する場合はリバース プロキシと併用」は **1.x 時代のガイダンス**で、\
　 **現在は Kestrel の直接公開もサポートされる**旨を訂正\
　 （ただしリバース プロキシを置く実務上の理由は別途整理して残した）。\
　 「バース プロキシ」「nginx と Kestre」の脱字を修正。\
　 **インプロセス／アウトプロセス ホスティング**の違い、\
　 リバース プロキシ配下で必須の **`UseForwardedHeaders`** を補足。
　 `ASP.NET CoreのSession利用方法`: 原文が「少し難しい」とする理由を、\
　 **①明示的な有効化が必要 ②`byte[]`/`string` しか入らない\
　 ③複数台では分散キャッシュとデータ保護の両方が要る**として整理。\
　 `CookieBuilder.Expiration` が「効かない」のは**仕様**（セッション Cookie は\
　 有効期限を持たない）である旨を補足。`Startup.cs` から `Program.cs` への移行、\
　 **`UseSession()` の配置順**、`IsEssential` も追記。
　 `ASP.NET Coreのデータ保護`: 原文の到達点（**machineKey の後継**）は正確である旨を\
　 確認した上で、**`PersistKeysTo*`（どこに置くか）と `ProtectKeysWith*`（何で守るか）**の\
　 役割の違い、**`SetApplicationName` を揃えないと鍵を共有できない**点、\
　 コンテナ／IIS／Linux での既定の保管場所の違いを補足。
　 `ASP.NET Coreの分散キャッシュ`: `AddDistributedRedisCache` は**廃止**され\
　 **`AddStackExchangeRedisCache`** を使う旨を最新化。\
　 **`AddDistributedMemoryCache` は「分散」という名前だがプロセス内メモリ**である点、\
　 `abortConnect=false` / `ssl=true` 等の実務的な接続オプション、\
　 「複数台でセッションが切れる」症状の切り分け手順を補足。
　 `ASP.NET Core SPAテンプレート`: 原文の結論（**Visual Studio と統合しない方がよい**）は\
　 **その後の Microsoft 自身の方針転換と一致**した旨を最新化\
　 （`dotnet new angular` / `react` は **.NET 8 で削除**）。\
　 分離した場合の繋ぎ方（開発時はプロキシ、本番は `MapFallbackToFile`）を補足。
　 `JavaScript Services`: 原文が「廃止らしい」とした件は**完了している**\
　 （.NET 5 でパッケージ提供終了）旨を最新化。\
　 廃止の理由を **「.NET プロセスから Node.js を抱える構造の無理」**として整理し、\
　 各機能の現在の代替を対応表で示した。
　 `ASP.NET の Modernization`: **JS/CSS を NuGet で配る方式は現在は非推奨**\
　 （npm / libman へ）である旨、\
　 `modernizr` / `Respond.js` / jQuery UI は**役目を終えている**旨を最新化。\
　 **CDN のキャッシュ共有の利点はブラウザ側の仕様変更で失われた**ため\
　 SRI が必須である点、`defer` によるスクリプト配置も補足。\
　 「パッケージの特定する」の助詞誤りを修正。\
　 `System.Net.Http` の差し替えは **`net472` 以降では版衝突を招く**旨も注記。
　 `ASP.NETの構成（Webサイト・Webアプリ）`: Microsoft の推奨（Web アプリケーション）が\
　 その後も変わらず、**Web サイト プロジェクトは事実上終息**した旨を最新化。\
　 この変換が **[ASP.NET Coreへの移行](MS_MigrationToASPNETCore) の第一歩**になる\
　 という位置づけと、変換時の主な作業を補足。

### フェーズ81（10ページ）

配置先: `techinfoofmicrosofttech/programming/web/`（ASP.NET / MVC 系）、\
`programming/`（リソースファイル）

※ 「ASP.NET MVCの用語」（36KB）「ASP.NET MVCの利用方法」（34KB）\
　 「ASP.NET でのアセンブリ DLL 読み込み」（14KB）と大部が続くため、\
　 関連の深い「リソースファイル」を含めて 10 ページとした。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| ASP.NET config | [`MS_ASPNETConfig.md`](MS_ASPNETConfig) | `web/` | 2020-09-23 |
| ASP.NETの配置（Web Deploy・Web Deployパッケージ） | [`MS_ASPNETDeployment.md`](MS_ASPNETDeployment) | `web/` | 2019-08-07 |
| ASP.NET でのアセンブリ DLL 読み込み | [`MS_ASPNETAssemblyLoading.md`](MS_ASPNETAssemblyLoading) | `web/` | 2020-07-02 |
| HttpApplication（Global.asax）、HttpModule、HttpHandler | [`MS_HttpApplicationModuleHandler.md`](MS_HttpApplicationModuleHandler) | `web/` | 2021-10-12 |
| IIS、ASP.NETでのHTTPメソッドの制御 | [`MS_HTTPMethodControl.md`](MS_HTTPMethodControl) | `web/` | 2020-10-28 |
| ASP.NET MVCの用語 | [`MS_ASPNETMVCTerms.md`](MS_ASPNETMVCTerms) | `web/` | 2020-12-22 |
| ASP.NET MVCの利用方法 | [`MS_ASPNETMVCUsage.md`](MS_ASPNETMVCUsage) | `web/` | 2018-09-06 |
| ASP.NET Web Formsのイベント発生順 | [`MS_ASPNETWebFormsEventOrder.md`](MS_ASPNETWebFormsEventOrder) | `web/` | 2018-02-02 |
| 部分描画とJavaScript | [`MS_PartialRenderingAndJavaScript.md`](MS_PartialRenderingAndJavaScript) | `web/` | 2020-02-05 |
| リソースファイル | [`MS_ResourceFiles.md`](MS_ResourceFiles) | `programming/` | 2020-10-13 |

※ 正誤・最新化の主なもの。
　 `ASP.NET config`: 設定場所が **IIS 版 × パイプライン モード × .NET 版**で\
　 変わるという本ページの主旨を冒頭の表に整理。\
　 推奨値は **.NET 1.1 時代のもの**でそのまま適用してはならない旨、\
　 **`maxconnection`（既定 2）だけは統合モードでも有効**で現在も踏みやすい旨を補足。\
　 `applicationHost.config` のパスは全角疑問符区切り・綴り誤り\
　 （`ApplcationHost.config`）だったため修正。\
　 **`idleTimeout` / 定期リサイクル**の方が実務では効く旨、\
　 .NET 4 で `maxConcurrentRequestsPerCPU` の既定が **12 → 5000** に\
　 緩和された経緯も追記。
　 `ASP.NETの配置（Web Deploy・Web Deployパッケージ）`: 「利用しているものを思われる」の\
　 誤字を修正。**WebMatrix はサポート終了**、\
　 **Azure Cloud Services（`.cspkg`）は 2024 年に廃止**、\
　 現在は **Zip Deploy が主流**である旨を最新化。\
　 `MsDepSvc`（80）と `WMSvc`（8172）の違い、\
　 **`-whatIf` と `-skip` を使わないとユーザー データを消す**という\
　 典型的な事故も補足。
　 `ASP.NET でのアセンブリ DLL 読み込み`: PukiWiki の脚注記法を\
　 GitHub Markdown の脚注（`[^n]`）と本文展開に置き換え。\
　 「起動時に `bin` を全部読む」という挙動が\
　 **`.aspx` の動的コンパイルのため**である背景、\
　 `BadImageFormatException` 等の具体的な症状、\
　 **`<clear/>` より `<remove>` の方が現実的**である旨を補足。\
　 外部サイトの図（＠IT の gif）は**埋め込まずリンクに変更**。
　 `HttpApplication（Global.asax）、HttpModule、HttpHandler`: 原文が\
　 「思わぬ落とし穴」とする**インスタンスの使い回し**について、\
　 リクエスト単位の状態は **`HttpContext.Items`** に持つべき旨を補足\
　 （ASP.NET Core のミドルウェアでも同根の問題がある点も）。\
　 「ReleaserequestState」の表記揺れを統一。\
　 **`Session_End` は InProc でしか発火しない**点、\
　 **`AcquireRequestState` より前にセッションは存在しない**点、\
　 URL Rewrite / セキュリティ ヘッダーは `web.config` で対処できる点を追記。
　 `IIS、ASP.NETでのHTTPメソッドの制御`: 原文の\
　 **「通常、制限を加える必要は無い」**という注意書きが本ページの核心である旨を\
　 補強し、TRACE / OPTIONS / PUT の**実際のリスク**を整理\
　 （**OPTIONS を塞ぐと CORS が壊れる**、XST は現在成立しない）。\
　 本文が `HttpForbiddenHandler`（403）、例が `HttpMethodNotAllowedHandler`（405）と\
　 **食い違っている**点を指摘し、用途別に整理。\
　 原文の例（`verb="*" path="*"`）は**そのまま入れるとアプリが動かない**旨も注記。
　 `ASP.NET MVCの用語`: `[Route("{action=Top")]` の閉じ波括弧欠落、\
　 「ValuProvider」の表記揺れ、`@Model ViewModel`（`@model` との混同）、\
　 `Html.TextBoxFor?()` の余分な `?`、`return View("YYYY, "_XXXXLayout")` の\
　 引用符位置、`"C:\temp\file.zip"` の逐語的文字列リテラル漏れを修正。\
　 `FromBody` の説明（「Form から取得」）は**リクエスト本文から取得**が正しい旨を訂正。\
　 セル結合していた ActionResult 表・Override フィルタ表は**値を展開**。\
　 **オーバーポスティング攻撃**の具体例と対策の優先順位、\
　 ASP.NET Core での対応物（タグ ヘルパー、ビュー コンポーネント、\
　 `[FromRoute]` 等のバインド元属性）を補足。
　 `ASP.NET MVCの利用方法`: 「From タグの切り方」→ **Form**、\
　 「Razer」→ **Razor**、「Mobil」→ **Mobile**、\
　 「EditFor/EditForModel」→ **`EditorFor`/`EditorForModel`**、\
　 `IClientValidation` → **`IClientValidatable`**、\
　 `GetClientValidationRule` → **`GetClientValidationRules`**、\
　 `$.Validator` → **`$.validator`** を修正。\
　 「機能や、＝『全体View ごとに…』」の重複も文脈に合わせて訂正。\
　 原文の疑問（**偽造防止トークンの複数ウィンドウ対応**）に\
　 **対応している**旨を回答。\
　 **`DisplayModes` は ASP.NET Core に移植されず、\
　 レスポンシブ デザインに一本化された**旨、\
　 `Ajax.BeginForm` / WebGrid / jQuery Mobile の廃止も最新化。\
　 **`[HttpPost]` の付け忘れが GET での削除を許す**という\
　 セキュリティ上の指摘、PRG パターン、`[ApiController]` による\
　 `ModelState.IsValid` の自動化も補足。
　 `ASP.NET Web Formsのイベント発生順`: 継承時の Page.Init / Page.Load の内訳が\
　 原文ではすべて「コンストラクタ」と記載されていたため、\
　 **イベント ハンドラ**の誤記と判断し修正。\
　 **ViewState 復元・ポストバック データ処理と `Page_Load` の前後関係**、\
　 **`if (!IsPostBack)` が基本作法**である理由、\
　 **`AutoPostBack=false` 時は Changed 系 → Click の順**で発火する点を補足。
　 `部分描画とJavaScript`: 原文に「戻る」が無かったため補完。\
　 「レスポンスに時間が抱える」の誤記を注記。\
　 **UpdatePanel は見た目が変わるだけで通信量・処理量は全体更新と同じ**\
　 である点を明示。原文が挙げる 2 つの問題点（JavaScript の干渉、\
　 待ち状態が不可視）が**そのまま廃止理由になった**旨、\
　 現在の代替（htmx / Blazor Server / fetch）を整理。
　 `リソースファイル`: 「App_GlobalResouces」等の綴りを修正。\
　 制限事項（`=` と LF）は **`.txt` 形式の制限で `.resx` には該当しない**旨を注記。\
　 `MissingManifestResourceException` の原因（リソース名の解決失敗）と確認方法、\
　 **`SatelliteResourceLanguages` による出力言語の絞り込み**、\
　 ASP.NET Core の **`IStringLocalizer`**（キーが無くても落ちない）を補足。

### フェーズ82（10ページ）

配置先: `techinfoofmicrosofttech/programming/`（国際化・パス）、\
`programming/web/`（ASP.NET 系の国際化）、`programming/ui_subsystem/`

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 国際化対応項目 | [`MS_InternationalizationItems.md`](MS_InternationalizationItems) | `programming/` | 2020-07-02 |
| カルチャ | [`MS_Culture.md`](MS_Culture) | `programming/` | 2020-07-02 |
| 文字コード | [`MS_CharacterEncoding.md`](MS_CharacterEncoding) | `programming/` | 2017-03-27 |
| ASP.NET の 国際化対応 | [`MS_ASPNETI18N.md`](MS_ASPNETI18N) | `web/` | 2017-03-27 |
| ASP.NET Web Formsの国際化対応 | [`MS_ASPNETWebFormsI18N.md`](MS_ASPNETWebFormsI18N) | `web/` | 2017-02-27 |
| ASP.NET MVCの国際化対応 | [`MS_ASPNETMVCI18N.md`](MS_ASPNETMVCI18N) | `web/` | 2019-08-02 |
| Windows Formsの国際化対応 | [`MS_WindowsFormsGlobalization.md`](MS_WindowsFormsGlobalization) | `ui_subsystem/` | 2017-03-27 |
| 各種パスを取得する方法 | [`MS_GettingVariousPaths.md`](MS_GettingVariousPaths) | `programming/` | 2018-08-22 |
| アプリケーションの様々なパスを取得する方法 | [`MS_GettingApplicationPaths.md`](MS_GettingApplicationPaths) | `programming/` | 2018-12-17 |
| Webサイトのパスを取得する方法 | [`MS_GettingWebSitePaths.md`](MS_GettingWebSitePaths) | `programming/` | 2018-08-01 |

※ 正誤・最新化の主なもの。
　 `国際化対応項目`: 「Unicode 似しか含まれない」の誤変換、\
　 「MUI(Multi User Inteface)」の綴り、\
　 レジストリ パス `Microsoft.NETFramework`（区切り欠落）を修正。\
　 同名の見出し「[キーボードと言語]タブ」が 2 つ連続していたため\
　 **（表示言語）／（入力ロケール）**を補って区別。\
　 「平成以降、元号が配信された実績はまだない」は執筆時点の記述で、\
　 **令和改元では実際に配信された**旨を最新化。\
　 **i18n / L10n の区別**、`Parse` の側がより危険である点、\
　 サマータイムで**存在しない時刻・2 回ある時刻**が生じる帰結、\
　 **`{0:C}` は記号を変えるだけで換算しない**（通貨の重大な事故）点、\
　 **U+005C（YEN SIGN）問題**、RTL 対応は論理プロパティで行う点、\
　 Linux / コンテナでは **tzdata / ICU** が情報源になる点を補足。
　 `カルチャ`: サンプル コードに **VB 構文の混在（`public sub`）、\
　 `th,Start()` のカンマ誤り、戻り値型の欠落**があり、\
　 さらに **`th.CurrentCulture` へ 2 回とも同じ値を代入**していた\
　 （2 行目は `CurrentUICulture` が正しい）ため修正。\
　 「新しいスレッドではカルチャが既定値に戻る」という本ページの前提は\
　 **.NET 4.5 の `DefaultThreadCurrent*`、4.6 以降の非同期での引き継ぎ**により\
　 改善している旨を最新化。\
　 **コンテナで ICU が無いと Invariant で動き、静かに壊れる**点、\
　 `zh-Hans` / `zh-Hant` を使う（`zh-CHS` / `zh-CHT` は非推奨）点も補足。
　 `文字コード`: **文字集合・符号位置・エンコーディングの 3 層**を\
　 Unicode の例で具体化し、**Shift_JIS と CP932 は別物**である点を補足。\
　 **.NET Core 以降は `Encoding.GetEncoding("shift_jis")` が例外**になり\
　 `CodePagesEncodingProvider` の登録が要る点、\
　 **`Encoding.Default` の意味が変わった**点を最新化。
　 `ASP.NET の 国際化対応`: 原文の指摘\
　 「必ずしも App_GlobalResources 等に配置する必要はない」を補強し、\
　 **これらのフォルダは動的コンパイルされる等の制約がある**ため\
　 **通常の `.resx` を使うのが現在の推奨**である旨を整理。\
　 `jquery-globalize` は現在使われず **`Intl` API / i18next** に\
　 置き換わっている旨、ASP.NET Core の\
　 `RequestLocalizationMiddleware` と 3 つのプロバイダーを補足。
　 `ASP.NET Web Formsの国際化対応`: 「App_GlobalResouces」の綴りを修正。\
　 **明示的ローカライズと暗黙的ローカライズ**の違いを整理。\
　 引用されている「Web オークション サイト」の例が\
　 **`CurrentCulture` と `CurrentUICulture` を分ける理由**を\
　 端的に示している旨を補足。\
　 DB 方式の利点と代償（キャッシュ必須、フォールバック設計）、\
　 ASP.NET Core では **`IStringLocalizer` を自作して DB から引く**のが\
　 同等かつ素直である旨も追記。
　 `ASP.NET MVCの国際化対応`: 原文の主張\
　 「MVC では Razor が使えるので通常の `.resx` が便利」を補強し、\
　 **`[DisplayName]` では国際化できず `[Display]` を使う**点、\
　 **リソースを `Public` にする必要がある理由**\
　 （`DataAnnotations.dll` 経由のリフレクション）を整理。\
　 ASP.NET Core の `DataAnnotationLocalizerProvider` により\
　 **`ResourceType` の記述と `Public` 問題が不要になった**旨を最新化。
　 `Windows Formsの国際化対応`: `Localizable` / `Language` プロパティによる\
　 デザイナ ローカライズの仕組みを補足し、\
　 原文が挙げる「できないこと」（階層型プロパティ、DataGrid の列順）の\
　 **回避策（コードで `ResourceManager` から適用）**を提示。\
　 **起動後の言語切り替えは反映されない**（画面の作り直しが要る）点も追記。
　 `各種パスを取得する方法` / `アプリケーションの様々なパスを取得する方法` /\
　 `Webサイトのパスを取得する方法`: 3 ページで 1 セット。\
　 原文の結論（**`AppDomain.CurrentDomain.BaseDirectory` が推奨**）は\
　 現在も妥当である旨を確認し、\
　 **.NET 6 以降は `AppContext.BaseDirectory` / `Environment.ProcessPath`** が\
　 素直である旨を最新化。\
　 `GetEntryAssembly` のサンプルは\
　 **変数宣言が二重でコンパイルできない**ため修正。\
　 **単一ファイル発行・Native AOT では `Assembly.Location` が空文字列になる**\
　 （.NET 5 以降の破壊的変更）点を補足。\
　 Web 側は**物理パスと仮想パスの区別**、`ApplicationPath` と `~/` 記法、\
　 ASP.NET Core の **`ContentRootPath` / `WebRootPath` / `PathBase`** への\
　 対応関係を整理した。

### フェーズ83（10ページ）

配置先: `techinfoofmicrosofttech/programming/`（文字コード・.NET 基礎）、\
`infrastructure/shell/`（CLI）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| エンコーディング | [`MS_Encoding.md`](MS_Encoding) | `programming/` | 2017-03-27 |
| 文字のチェック方式 | [`MS_CharacterValidation.md`](MS_CharacterValidation) | `programming/` | 2019-01-18 |
| アプリケーションのUnicode化 | [`MS_ApplicationUnicodeMigration.md`](MS_ApplicationUnicodeMigration) | `programming/` | 2020-02-25 |
| JIS文字･漢字コード | [`MS_JISCharacterCode.md`](MS_JISCharacterCode) | `programming/` | 2017-03-27 |
| JIS2004関連 | [`MS_JIS2004.md`](MS_JIS2004) | `programming/` | 2018-03-20 |
| Windowsの外字 | [`MS_WindowsGaiji.md`](MS_WindowsGaiji) | `programming/` | 2018-09-07 |
| .NETのログ | [`MS_DotNetLogging.md`](MS_DotNetLogging) | `programming/` | 2025-07-02 |
| 数値の計算方法 | [`MS_NumericCalculation.md`](MS_NumericCalculation) | `programming/` | 2019-03-17 |
| 自作CUI（CLI）の話 | [`MS_BuildingYourOwnCLI.md`](MS_BuildingYourOwnCLI) | `infrastructure/shell/` | 2026-07-09 |
| 帳票出力 | [`MS_ReportOutput.md`](MS_ReportOutput) | `programming/` | 2019-11-08 |

添付ファイル（図）:

| 移行先ファイル | 画像 | 元の添付ファイル名 |
| --- | --- | --- |
| `MS_ApplicationUnicodeMigration.md` | `MS_ApplicationUnicodeMigration_1.png` | `UnicodeSupport.png` |
| `MS_WindowsGaiji.md` | `MS_WindowsGaiji_1.png` | `IMEパッド外字.png` |
| `MS_JIS2004.md` | `MS_JIS2004_1.png` … `MS_JIS2004_7.png` | `CombiningCharacter_Input.png`、`CombiningCharacter_VerticalWriting.png`、`jis90_font.png`、`jis90_ime_config1.png`、`jis90_ime_config2.png`、`jis90_ime_result1.png`、`jis90_ime_result2.png` |

※ 正誤・最新化の主なもの。

　 `数値の計算方法`: **`System.UnderflowException` は .NET に存在しない**\
　 （浮動小数点のアンダーフローは例外にならず、**静かに 0 になる**）点を訂正。\
　 コンパイラ オプションの `/checked` が効くのは**整数型だけ**である点、\
　 **`Math.Round` の既定が四捨五入ではなく銀行丸め**である点、\
　 **浮動小数点の加算に結合則が成り立たない**点を補足。\
　 現在の `CheckForOverflowUnderflow`、`Half` / `Int128` / `INumber<T>` も追記。
　 `エンコーディング`: 事例４（波ダッシュ問題）の記述で\
　 **1 番目も 2 番目も「JA16SJIS → Unicode 方向」**となっていたため、\
　 1 番目は**逆方向が正しい**旨を注記。\
　 XML 宣言が `?>` で閉じられていない点も修正。\
　 `SJIS` は Java でも `Shift_JIS` と CP932 の差が残るため\
　 「同義語」という表現は誤解を招く旨を注記。\
　 **.NET Core 以降は `CodePagesEncodingProvider` の登録が必須**、\
　 **`Encoding.Default` が常に UTF-8 になった**点、\
　 `Uri.EscapeDataString` と `HttpUtility.UrlEncode` の使い分け、\
　 **CSV は BOM 付き UTF-8、XML は BOM なし**という逆の指針を補足。
　 `文字のチェック方式`: 「Unicode の外字範囲チェック」のサンプルが\
　 **`char`（16 ビット）で走査しているため 15 面・16 面を検出できない**\
　 （仕様を実装が満たしていない）点を指摘し、`Rune` を使う修正版を提示。\
　 「HasError」は正しくは **`HasErrors`**。\
　 正規表現版が**空文字列で結果が反転する**点、\
　 .NET 5 で **`StringInfo` が UAX #29（書記素クラスタ）準拠**になった点、\
　 SQL Server の照合順序は **`_SC` 付き**が必要な点を補足。
　 `JIS2004関連`: サロゲート ペア文字の表は本文が「304 文字」とするが\
　 **実際に含まれるのは 303 字**であり、`U+20E6D` のセルはコロンが\
　 欠落していた（他と揃えた）。\
　 問題点 6 の括弧書きが問題点 5 と同文（**逆方向が正しい**）である点も注記。\
　 **JIS90 互換フォントは現在入手できない**ため、\
　 **IVS（異体字セレクタ）**が本筋の解である旨を最新化。\
　 IME の入力制限は**コピー＆ペーストや他端末を防げない**ため、\
　 **サーバ側の検査が唯一の保証**である点を補足。
　 `JIS文字･漢字コード`: 「JIS X 0213:2000 は 0xF000～0xFFFC を外字領域として使用」は\
　 **逆で、この領域を第 3・第 4 水準に割り当てた**（外字に使えなくなった）旨を注記。\
　 セル結合（`~`）は GitHub の表が非対応のため**同じ値を展開**。\
　 2010 年の**常用漢字表改定**、**IVS の実用化**、**MJ 文字情報一覧表**など\
　 2009 年以降の動きを追記。
　 `Windowsの外字`: 外字の作成 API は現在も存在せず、\
　 **配布は依然としてファイル差し替えしかない**点を確認。\
　 **Session 0 分離の問題は現行 Windows にも残っており、\
　 IIS のアプリケーション プール配下でも同じ症状が出る**旨を補足。\
　 `EnableEUDC` は **GDI にしか効かず、DirectWrite 系では効かない**点、\
　 外字を減らすための**棚卸し → 分類 → 変換表 → IVS 移行**の手順も追記。
　 `.NETのログ`: 現在の第一候補が **`Microsoft.Extensions.Logging`（`ILogger<T>`）**\
　 である点、**構造化ログ**（文字列を組み立てずテンプレートで渡す）、\
　 `Debug` と `Trace` の違い（**Release で消えるか**）、\
　 Serilog を含む現在のライブラリ選択、OpenTelemetry を補足。
　 `自作CUI（CLI）の話`: `System.CommandLine` / Sharprompt / ConsoleAppFramework の\
　 **役割の違い**（引数解析・対話入力・ホスティング）を整理。\
　 CLI のログインは **Device Code Flow / Loopback + PKCE** が定石で、\
　 **CLI に ID・パスワードを直接入力させない**点、\
　 トークンの保存先（DPAPI / キーチェーン / libsecret）、\
　 終了コード・stdout と stderr の分離・機械可読な出力形式など\
　 **CLI 設計の作法**、Native AOT による起動高速化を補足。
　 `帳票出力`: 2018 年時点の「製品系は .NET Core 対応なし」は**現在は逆転**しており、\
　 ActiveReports・CoReports・SVF は対応済み。\
　 **ReportViewer だけは今も .NET Framework 専用**である点を明示。\
　 `wkhtmltopdf` 系（DinkToPdf / Rotativa）は**本体がアーカイブ済み**で\
　 新規採用を推奨しない旨、**QuestPDF / Playwright / ClosedXML** など\
　 現在の選択肢とライセンス上の注意（iText の AGPL、QuestPDF の年商条件）、\
　 Linux コンテナでの**日本語フォント欠落**を補足。

### フェーズ84（10ページ）

配置先: `techinfoofmicrosofttech/programming/web/`

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| ASP.NET の RouteConfig | [`MS_ASPNETRouteConfig.md`](MS_ASPNETRouteConfig) | `web/` | 2020-02-10 |
| ASP.NET の BundleConfig | [`MS_ASPNETBundleConfig.md`](MS_ASPNETBundleConfig) | `web/` | 2021-03-31 |
| ASP.NET のプロジェクト・テンプレートの変遷 | [`MS_ASPNETTemplateHistory.md`](MS_ASPNETTemplateHistory) | `web/` | 2018-12-07 |
| *.aspx.designer.cs(vb)を生成する方法 | [`MS_ASPXDesignerGeneration.md`](MS_ASPXDesignerGeneration) | `web/` | 2021-11-17 |
| ASP.NET MVCのWebGrid | [`MS_ASPNETMVCWebGrid.md`](MS_ASPNETMVCWebGrid) | `web/` | 2017-02-27 |
| ASP.NET MVCでDataTableを使用する。 | [`MS_ASPNETMVCDataTable.md`](MS_ASPNETMVCDataTable) | `web/` | 2018-07-20 |
| ASP.NET Web Forms の Modernization | [`MS_ASPNETWebFormsModernization.md`](MS_ASPNETWebFormsModernization) | `web/` | 2021-03-31 |
| ASP.NET MVC の Modernization | [`MS_ASPNETMVCModernization.md`](MS_ASPNETMVCModernization) | `web/` | 2021-03-31 |
| OWIN化手順 | [`MS_OWINMigrationSteps.md`](MS_OWINMigrationSteps) | `web/` | 2021-07-08 |
| ASP.NETとSSRSの連携と認証 | [`MS_ASPNETAndSSRS.md`](MS_ASPNETAndSSRS) | `web/` | 2020-05-15 |

※ 正誤・最新化の主なもの。

　 `ASP.NET の RouteConfig`: ルーティングの導入は\
　 **「URL と物理ファイルを切り離した」**ことに意味がある旨を整理。\
　 規約ベース ルーティングの**登録順の原則**（具体的なものを先に）、\
　 現在の主流である**属性ルーティング**、\
　 ASP.NET Core では**ルーティングがミドルウェア**になり\
　 MVC 以外（Minimal API / SignalR / gRPC）も同じ基盤に載る点を補足。
　 `ASP.NET の BundleConfig`: 見出しの誤字「プロムラム」を修正。\
　 **HTTP/2 以降、まとめる利点が小さくなった**（むしろコード分割が有利）点、\
　 **CDN のキャッシュ共有の利点はブラウザのキャッシュ分離で失われた**点、\
　 バンドルの仮想パスを**実在しないパスにする**理由、\
　 `CssRewriteUrlTransform`、キャッシュ バスティング（`?v=` ハッシュ）を補足。
　 `ASP.NET のプロジェクト・テンプレートの変遷`: 「ASP.NET 5 / MVC 6」は\
　 **2016 年に ASP.NET Core 1.0 へ改称**された旨、\
　 「ASP.NET Core 自体が OWIN 互換レイヤーを実装」は正確には\
　 **OWIN の思想を採用したもので、互換は別パッケージ**である旨を注記。\
　 VS2019 / VS2022 の続き（**Blazor、Minimal API、`Startup.cs` の廃止、\
　 SPA テンプレートの `.esproj` 化**）を追記。
　 `*.aspx.designer.cs(vb)を生成する方法`: 原文の疑問\
　 「最近の VS で使えなくなってませんかね？」に対し、\
　 **[Web アプリケーションに変換] は現在も存在するが表示条件が分かりにくい**\
　 （コード ビハインドを選択していると出ない）旨を回答。\
　 サンプルのプロジェクト ファイルで**`Default2` と `Default` が混在**している点、\
　 `.designer` が VS のデザイナでしか再生成されない仕組み\
　 （＝ VS 外で編集すると壊れる理由）、整合条件の一覧を補足。
　 `ASP.NET MVCでDataTableを使用する。`: 見出しの誤字「Hidenn」を修正。\
　 「DataRow の public property が **HasError**」は正しくは **`HasErrors`**。\
　 **Hidden へのバイナリ シリアライズは現在は使ってはならない**\
　 （改竄可能、かつ **`BinaryFormatter` は .NET 9 で削除**）旨を明示し、\
　 **都度 DB から取得（DB 側ページング）が正解**である理由、\
　 `row.Field<T>()` による `DBNull` の扱いを補足。
　 `ASP.NET MVCのWebGrid`: 原文はリンクのみのため、\
　 **`System.Web.Helpers.WebGrid` は .NET Framework 専用で\
　 ASP.NET Core には存在しない**こと、廃れた理由、\
　 現在の代替（素の `foreach`、クライアント側グリッド、Blazor `QuickGrid`）を補足。
　 `ASP.NET Web Forms の Modernization`: 本ページの核心である\
　 「**ScriptManager の中から ScriptBundle を組み合わせて使っている**」という\
　 結論を図示（**2 つの仕組みは競合ではなく上下に積み重なる**）。\
　 「webopt:bundlereference と言う**タブ**」は「タグ」。\
　 `<pages>` は `<system.web>` の中の要素である点、\
　 **`ajax.aspnetcdn.com` は 2022 年に提供終了**しており\
　 既存アプリは毎回 404 → フォールバックになる点、\
　 `Modernizr` / `Respond.js` は IE 終了により不要である点を補足。\
　 `WebFormsJs` の各ファイルが何をしているか（原文が「詳細は不明」とした部分）も補足。
　 `ASP.NET MVC の Modernization`: レイアウトが参照する **`~/bundles/jqueryuno` は\
　 BundleConfig 側に定義がなく（`jqueryvaluno` の誤りと読める）、\
　 404 になる `<script>` が出力される**点を指摘。\
　 jQuery 3.1.1 / Bootstrap 3.3.7 の**既知の脆弱性・サポート終了**、\
　 `Unobtrusive` の仕組み（`data-val-*` 属性と読み込み順）、\
　 `<body onload>` は **CSP と衝突する**ため属性に JS を書かない点、\
　 Model Binding と非同期コントローラーが**最も本質的な近代化**である点を補足。
　 `OWIN化手順`: OWIN 化は **ASP.NET Core への中間ステップ**として\
　 今も意味がある旨を整理。\
　 `Microsoft.Owin.Host.SystemWeb` の実体は **HttpModule 1 つ**であり\
　 **IIS / System.Web からの脱却ではない**点、\
　 Startup クラスの**検出の優先順位**、\
　 `CreatePerOwinContext` が Core では**標準 DI に置き換わる**点、\
　 「Global.**aspx**」は `Global.asax`、Web API の Routing 定義は\
　 `RouteConfig` ではなく **`WebApiConfig.Register`** である点を注記。
　 `ASP.NETとSSRSの連携と認証`: 原文の疑問「昔は委任が必要だったが、\
　 簡単に実装可能な方法がサポートされた？」に対し、\
　 **`IReportServerCredentials` で固定アカウント接続にできるが、\
　 その代償として認可の責任がアプリ側に移る**（SSRS 側の権限が効かなくなる）\
　 というトレードオフを明示。\
　 `<identity impersonate userName password>` は**平文パスワード**であり、\
　 現在は **gMSA / マネージド ID / アプリケーション プール ID** を使う旨、\
　 レポート パラメータを**サーバ側で導出する**必要がある点を補足。\
　 **ReportViewer に .NET（Core 系）版はない**ため、\
　 移行時は **SSRS の REST API で PDF を取得する**方式になる点も追記。

### フェーズ85（10ページ）

配置先: `techinfoofmicrosofttech/programming/web/`

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| ASP.NET Core Angularテンプレート | [`MS_ASPNETCoreAngularTemplate.md`](MS_ASPNETCoreAngularTemplate) | `web/` | 2021-05-27 |
| ASP.NET Core React.jsテンプレート | [`MS_ASPNETCoreReactTemplate.md`](MS_ASPNETCoreReactTemplate) | `web/` | 2021-05-27 |
| ASP.NET Core React+Reduxテンプレート | [`MS_ASPNETCoreReactReduxTemplate.md`](MS_ASPNETCoreReactReduxTemplate) | `web/` | 2021-05-27 |
| Node Services | [`MS_NodeServices.md`](MS_NodeServices) | `web/` | 2019-11-08 |
| Spa Services | [`MS_SpaServices.md`](MS_SpaServices) | `web/` | 2018-08-29 |
| Visual Studio CodeによるSPA開発 | [`MS_VSCodeSPADevelopment.md`](MS_VSCodeSPADevelopment) | `web/` | 2026-06-10 |
| Web Essentials | [`MS_WebEssentials.md`](MS_WebEssentials) | `web/` | 2026-06-10 |
| .esproj（JavaScript・TypeScriptプロジェクトシステム） | [`MS_ESProj.md`](MS_ESProj) | `web/` | 2026-06-10 |
| TypeScript | [`MS_TypeScript.md`](MS_TypeScript) | `web/` | 2019-12-13 |
| JavaScript | [`MS_JavaScript.md`](MS_JavaScript) | `web/` | 2020-11-16 |

添付ファイル（図）:

| 移行先ファイル | 画像 | 元の添付ファイル名 |
| --- | --- | --- |
| `MS_VSCodeSPADevelopment.md` | `MS_VSCodeSPADevelopment_1.png` | `Debug.png` |

※ 正誤・最新化の主なもの。

　 `ASP.NET Core Angularテンプレート`: 原文がサンプルを取り消し線で消し\
　 「流行ってないので削除しました」と記録した判断は**結果として正しかった**旨、\
　 「IDE のテンプレート一覧から消えた」が**段階的な廃止の第 1 段階**である旨を補足。\
　 .NET 8 以降のテンプレートは**2 プロジェクト構成（`.esproj`）**に変わった。
　 `ASP.NET Core React.jsテンプレート`: 解説の構造（エントリ ポイント →\
　 ルーティング → コンポーネント）は今も有効だが、\
　 **`ReactDOM.render` → `createRoot`、クラス コンポーネント → Hooks、\
　 react-router v4 → v6、`exact` の廃止**など API の変化を併記。\
　 「exact は初期表示」は正確には**パスの完全一致の指定**である旨を注記。\
　 `isomorphic-fetch` は **Node 18 以降 `fetch` が標準搭載**され不要になった点、\
　 サンプルに**エラー処理・中断処理・失敗状態の表示が欠けている**点、\
　 `fetch` は **404 / 500 でも例外を投げない**点を補足。\
　 `create-react-app` は**React 公式から非推奨**（現在は Vite）。
　 `ASP.NET Core React+Reduxテンプレート`: 「非同期処理は Reducer に書かれる」は\
　 **Redux の原則に照らすと逆**（Reducer は純粋関数で、非同期は thunk 側）である旨を注記。\
　 「redux-thunk の導入により isomorphic-fetch が削除された」も、\
　 **fetch 自体は必要**で、SSR 対応のため `domain-task` に置き換わった経緯を補足。\
　 store の構成が **Ducks パターン**であること、\
　 `connect` → Hooks（`useSelector` / `useDispatch`）、\
　 **Redux Toolkit が公式推奨**である点、\
　 そして**サーバの状態は Redux ではなく TanStack Query を使う**という\
　 現在の状態管理の分類を追記。
　 `Node Services`: 原文が「Edge.js はメンテナンスが止まっている」と記録した\
　 その `NodeServices` 自身も**廃止済み**である旨を明示。\
　 「.NET から JavaScript を実行したい」への現在の答え\
　 （**別サービス + HTTP、Jint、ClearScript**）を整理。
　 `Spa Services`: **`SpaServices` は廃止されたが\
　 `SpaServices.Extensions` は残っている**という分かりにくい状況を整理。\
　 残った機能（`UseSpa` / プロキシ）と消えた機能（Webpack Dev Middleware / SSR）の\
　 境目に設計判断が表れている点、\
　 **`MapFallbackToFile` がなぜ必要か**（SPA の直接アクセス・再読込）を補足。
　 `Visual Studio CodeによるSPA開発`: 原文の予測\
　 「主流は VS Code + Node.js 系ツールになる可能性がある」は**その通りになった**旨。\
　 `C# for Visual Studio Code` は **OmniSharp から Roslyn LSP / C# Dev Kit** に変わり、\
　 **C# Dev Kit はライセンス条件が VS に準じる**点を補足。\
　 フロントとバックを繋ぐ実務上の課題（**CORS より Vite の proxy が優れる**理由、\
　 認証方式、**OpenAPI からの型生成**）も追記。
　 `Web Essentials`: 拡張機能が **VS 本体に吸収されて役割を終えたのは成功**である旨。\
　 2015 年の「**コンパイラの削除**」が本ページ最大の転換点で、\
　 **BundleConfig の廃止・JavaScript Services の廃止と同じ方向**（.NET 側が\
　 フロントの面倒を見るのをやめる）を向いている点を整理。\
　 Gulp / Grunt は現在ほぼ使われず **npm scripts** が標準である点、\
　 Lint / Format は**エディタではなく `package.json` と CI に置く**点を補足。
　 `.esproj（JavaScript・TypeScriptプロジェクトシステム）`: 原文の\
　 「...VSCode 使えば良いのでは？...」に対し、\
　 **`.esproj` でなければできないことはほぼなく、利点は利便性と CI の一本化**\
　 である旨を公平に整理（VS Code 側の利点も併記）。\
　 **`.esproj` は独自のビルド機構を持たず npm を呼ぶだけ**なので\
　 「VS がないとビルドできない」状態にはならない点、\
　 `ShouldRunNpmInstall` が **`package-lock.json` を更新し得る**点\
　 （CI では `npm ci` を使う）、本番にはプロキシが存在しない点を補足。
　 `TypeScript`: 参考リンクの **`goo.gl` 短縮 URL は解決終了で辿れない**ため\
　 公式ハンドブックの該当箇所を併記。\
　 「\*.ts ファイルを**ビルコンパイル**」の誤記を修正。\
　 DefinitelyTyped のリポジトリ移管（`borisyankov/` → `DefinitelyTyped/`）、\
　 **C# の公称型に対し TypeScript は構造的部分型**である点、\
　 **型は実行時に消える**（実行時検証には Zod 等が要る）点、\
　 `strict` / `strictNullChecks` / `unknown` の重要性、\
　 **グローバル インストール（`-g`）ではなくプロジェクト単位**にする理由、\
　 現在は **`tsc --noEmit` で型チェックのみ**を行い変換は esbuild が担う点、\
　 **NuGet で JS ライブラリを取る方式は廃れた**点を補足。
　 `JavaScript`: 原文はリンク集のみのため、\
　 本 Wiki 内の JavaScript 関連ページを分類して集約し、\
　 **Node.js とブラウザは別の実行環境**である点、\
　 .NET 開発者が押さえるべき言語差（`===`、`this`、シングル スレッド）を補足。

### フェーズ86（10ページ）

配置先: `techinfoofmicrosofttech/programming/`、`infrastructure/windowsos/`（IME）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| アップロード・ダウンロード | [`MS_UploadAndDownload.md`](MS_UploadAndDownload) | `programming/` | 2019-09-25 |
| アップロードのいろいろ | [`MS_UploadTopics.md`](MS_UploadTopics) | `programming/` | 2019-09-25 |
| ダウンロードのいろいろ | [`MS_DownloadTopics.md`](MS_DownloadTopics) | `programming/` | 2023-12-13 |
| Grid | [`MS_Grid.md`](MS_Grid) | `programming/` | 2020-01-07 |
| IME | [`MS_IME.md`](MS_IME) | `infrastructure/windowsos/` | 2018-02-03 |
| IME制御 | [`MS_IMEControl.md`](MS_IMEControl) | `programming/` | 2018-02-03 |
| *.configの暗号化 | [`MS_ConfigEncryption.md`](MS_ConfigEncryption) | `programming/` | 2020-09-23 |
| FaaS config | [`MS_FaaSConfig.md`](MS_FaaSConfig) | `programming/` | 2021-05-10 |
| プロセス間通信 | [`MS_InterProcessCommunication.md`](MS_InterProcessCommunication) | `programming/` | 2020-10-12 |
| 逆コンパイル・難読化 | [`MS_DecompileAndObfuscation.md`](MS_DecompileAndObfuscation) | `programming/` | 2021-11-05 |

※ 正誤・最新化の主なもの。

　 `アップロードのいろいろ`: 「Streaming 対応が無いと**メモリ・リーク**に陥る」は\
　 厳密には**メモリ枯渇**（解放漏れではない）である旨を注記。\
　 「PUT は multipart と組み合わせられない」も**プロトコルの制約ではなく\
　 当時のフレームワーク実装の都合**である旨を補足。\
　 `RFC 1867` は**現在 RFC 7578 に置き換えられている**点、\
　 **`filename` を信用してはならない**（パス トラバーサル）点、\
　 **保存先を公開ディレクトリにしない**点、\
　 現在は **SAS URL によるストレージへの直接アップロード**が定石である点、\
　 `jQuery-File-Upload` は**アーカイブ済み**で `tus` / `Uppy` が後継である点を補足。
　 `ダウンロードのいろいろ`: `Response.Flash()` は **`Response.Flush()`** の誤記。\
　 **`Response.End()` は `ThreadAbortException` を投げる**ため\
　 `try/catch` に入る問題があり、`CompleteRequest()` を使う旨を明示。\
　 原文のヘッダ ダンプに**サーバのフル パスが漏れている**\
　 （`filename=e:xxx.pdf`）点、`charset` がバイナリに付いている点を指摘。\
　 **日本語ファイル名は `filename*=UTF-8''…`（RFC 6266）で出す**必要がある点、\
　 **`X-Content-Type-Options: nosniff`** と\
　 **利用者由来のファイルは必ず `attachment`** にする点、\
　 `Content-Range`（原文は「Content-Ranges」）の綴り、\
　 **ZoneId は現在 MOTW と呼ばれ、Office のマクロ ブロックで影響が拡大した**点を補足。
　 `IME制御`: **`ime-mode` は Chromium 系で一度も実装されておらず、\
　 現在はほぼ効かない**旨を明示（原文の「使わない方が良い」は正しかった）。\
　 `inputmode` は**現在は主要ブラウザで使えるが、\
　 デスクトップの IME には影響しない**点、\
　 [Windows Forms](MS_WindowsForms) の `ImeMode` は**今も有効**で\
　 `Off` と `Disable` の違いが実務で効く点、\
　 [WPF](MS_WPF) は `InputMethod` 添付プロパティで制御する点、\
　 別スレッドで IME が壊れるのは**IME コンテキストがスレッド単位**のためである点を補足。
　 `*.configの暗号化`: **保護された構成は .NET Framework の仕組みで、\
　 .NET（Core 系）には存在しない**（設計が「隠す」から「持たない」へ移った）旨を明示。\
　 「CNG のプロバイダを使用している模様」は正しくは **CryptoAPI(CAPI) の RSA キー コンテナ**。\
　 暗号化できないセクションがある理由（**復号の仕組みより先に読まれる**）、\
　 **`aspnet_regiis -pa` によるアクセス権付与を忘れて落ちる**という最頻出の障害、\
　 Web ファームでの鍵のエクスポート／インポート手順、\
　 現在は **User Secrets / Key Vault / マネージド ID** を使う旨を補足。
　 `プロセス間通信`: 「HandleInheritability.Inheritable は内部的に DuplicateHandle」\
　 という推測は方向として正しく、**実際は `bInheritHandle` + `CreateProcess` で\
　 OS がまとめて複製する**点を補足。\
　 `fork` と `CreateProcess` の違い、\
　 **`DisposeLocalCopyOfClientHandle()` の呼び忘れで子が終了を検知できない**点、\
　 **`.NET Remoting` / WCF は .NET Core 以降に存在しない**ため\
　 現在は **gRPC / メッセージ キュー**である点、\
　 **標準入出力 IPC は LSP / MCP で今も現役**（stderr を読まないとデッドロックする）点を補足。
　 `逆コンパイル・難読化`: 「難読化は単なる時間稼ぎ」という原文の核心は**今も最も正確**。\
　 C/C++ の逆コンパイルは「不可能」ではなく\
　 **Ghidra / IDA で擬似コードまでは読める**（非常に手間がかかる、が正しい）旨を更新。\
　 「スクリプト言語は難読化もできない」は**正確でない**（JS の難読化は広く行われている）。\
　 **ConfuserEx / Telerik JustDecompile / dnSpy は開発停止**、\
　 **難読化はリフレクション・シリアライズ・XAML バインディングを壊す**点、\
　 **秘密情報は難読化しても守れない**（サーバに置く／Native AOT）点を補足。

### フェーズ87（10ページ）

配置先: `techinfoofmicrosofttech/programming/`、`infrastructure/shell/`（CLI 系）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| CLI開発（Sharprompt） | [`MS_CLISharprompt.md`](MS_CLISharprompt) | `infrastructure/shell/` | 2021-06-23 |
| CLI開発（System.CommandLine） | [`MS_CLISystemCommandLine.md`](MS_CLISystemCommandLine) | `infrastructure/shell/` | 2021-06-23 |
| Apache log4net | [`MS_ApacheLog4net.md`](MS_ApacheLog4net) | `programming/` | 2025-07-02 |
| NLog | [`MS_NLog.md`](MS_NLog) | `programming/` | 2025-07-02 |
| CSharp for Visual Studio Code | [`MS_CSharpForVSCode.md`](MS_CSharpForVSCode) | `programming/` | 2026-06-10 |
| Python for Visual Studio Code | [`MS_PythonForVSCode.md`](MS_PythonForVSCode) | `programming/` | 2026-06-10 |
| OmniSharp | [`MS_OmniSharp.md`](MS_OmniSharp) | `programming/` | 2021-04-19 |
| DLL作成手順 | [`MS_DLLCreationSteps.md`](MS_DLLCreationSteps) | `programming/` | 2018-02-03 |
| .NETにおいてAOPを実現する透過プロキシ | [`MS_TransparentProxyForAOP.md`](MS_TransparentProxyForAOP) | `programming/` | 2020-08-02 |
| Windows App Development CLI（winapp CLI） | [`MS_WinAppCLI.md`](MS_WinAppCLI) | `programming/` | 2026-06-29 |

添付ファイル:

| 移行先ファイル | ファイル | 元の添付ファイル名 |
| --- | --- | --- |
| `MS_CSharpForVSCode.md` | `MS_CSharpForVSCode_1.png` … `_3.png` | `Win-1.png`、`Win-2.png`、`Win-3.png` |
| `MS_TransparentProxyForAOP.md` | `MS_TransparentProxyForAOP_1.png` … `_3.png` | `BasicOperationOfRealProxy1.png` … `3.png` |
| `MS_TransparentProxyForAOP.md` | `MS_TransparentProxyForAOP_RealProxy.zip` | `RealProxy.zip`（図以外の添付） |

※ 正誤・最新化の主なもの。

　 `CLI開発（Sharprompt）`: [CLI開発（System.CommandLine）](MS_CLISystemCommandLine) との\
　 **役割の違い**（引数解析 vs 対話入力）を明示し、\
　 **両方を組み合わせる**のが実際の使い方である旨を整理。\
　 **端末でない環境（CI・パイプ）では対話をやめる**必要がある点、\
　 全角文字の表示幅の問題、Spectre.Console との使い分けを補足。
　 `CLI開発（System.CommandLine）`: 本ライブラリは**長期間 beta で API が\
　 何度も破壊的に変更された**ため、**バージョンを固定して使う**必要がある旨を明示。\
　 `[parse]` / `[debug]` ディレクティブの実用的な価値、\
　 レスポンス ファイル（コマンドライン長の上限）、\
　 **`Rendering` は開発停止**（現在は Spectre.Console）、\
　 **DragonFruit も更新が止まっている**点、\
　 `Hosting` により **Web / バッチ / CLI で実装を共有できる**点を補足。
　 `Apache log4net`: 原文の「**lon4net**」の綴りを修正。\
　 **log4net は 2020 年に開発休止が示唆されたが、その後メンテナンスが再開**した旨を最新化。\
　 「composite では**ファイル数を一定に保てない**（古い日付が消えない）」という\
　 原文の指摘は**ディスク枯渇の実障害に直結する**ため補強し、対策を追記。\
　 **`AdoNetAppender` / `SmtpAppender` は推奨しない**理由、\
　 **複数プロセスからの書き込み**（`MinimalLock`）、\
　 `ThreadContext` と **`LogicalThreadContext`（async をまたぐ）**の違い、\
　 コンテナでは**標準出力に出す**のが定石である点を補足。
　 `NLog`: **ラッパー ターゲット**（`AsyncWrapper` / `FallbackGroup` / `LimitingWrapper`）が\
　 log4net の `AdoNetAppender` の問題を解決する仕組みである点を具体化。\
　 参考リンクが依拠する「log4net の開発休止」という前提は\
　 **現在は当てはまらない**旨を注記。\
　 **`maxArchiveFiles` により世代数を制限できる**点（log4net にない利点）、\
　 `ILogger` との統合と `JsonLayout` による構造化ログ、\
　 **`LogManager.Shutdown()` を呼ばないとログが失われる**点を補足。
　 `CSharp for Visual Studio Code`: 原文は図が中心で本文が乏しいため、\
　 拡張機能の構成（**C# / C# Dev Kit / IntelliCode**）と\
　 **C# Dev Kit は Visual Studio のライセンス条件に従う**点を補足。\
　 言語サービスが **OmniSharp から Roslyn LSP へ移行した**（2023）点、\
　 `launch.json` の **`console: integratedTerminal`** を指定しないと\
　 `Console.ReadLine` が効かない点、Visual Studio との使い分けを追記。
　 `Python for Visual Studio Code`: 拡張の分割（**Pylance が言語サービス**）、\
　 **WSL2 上で動かす構成の理由**（ライブラリが Linux 前提、本番との差を減らす）、\
　 プロジェクトを **`/mnt/c` ではなく WSL2 側に置く**点、\
　 **インタープリターの選択が最初の関門**である点、\
　 `.ipynb` をソース管理する際の**出力のクリア**を補足。
　 `OmniSharp`: 「Visual Studio Code 開発の中で派生してしまった感」は\
　 **順序が逆**（OmniSharp が先。VS Code が採用した）である旨を注記。\
　 これが **LSP（M×N 問題を M+N にする）**の先駆けであった点、\
　 **VS Code の C# 拡張は 2023 年に Roslyn ベースへ置き換わり、\
　 現在は OmniSharp を経由していない**点、\
　 それでも **Vim / Emacs では現役**である点を補足。
　 `DLL作成手順`: 冒頭の表が**「DLL 側の公開方法」×「呼ぶ側の読み込み方」**の\
　 2 軸である旨を図解。\
　 `#include <stdafx.h>` は引用符が正しく、**VS 2017 以降は `pch.h`** である点、\
　 **`extern "C"` と `.def` が「装飾なしの名前」を得るために要る**理由、\
　 **`__stdcall` と `__cdecl` の不一致でスタックが壊れる**（最頻出の不具合）点、\
　 **C++ 例外を DLL 境界の外へ投げてはならない**点、\
　 **DLL 検索順序と DLL Hijacking**、\
　 `[LibraryImport]`（.NET 7 以降、AOT 対応）を補足。
　 `.NETにおいてAOPを実現する透過プロキシ`: **`RealProxy` は\
　 `System.Runtime.Remoting` に属し、.NET（Core 系）では使えない**旨を明示。\
　 `MarshalByRefObject` の継承要求が**単一継承・sealed で適用できない**という\
　 実用上の障害である点、\
　 `Invoke` で **`TargetInvocationException` を剥がす**必要がある点、\
　 現在の代替（**`DispatchProxy`（標準）/ Castle DynamicProxy /\
　 DI のデコレーター / Source Generator**）を補足。
　 `Windows App Development CLI（winapp CLI）`: 原文の\
　 「Visual Studio モノリシック（ロックイン）」という診断を、\
　 **「GUI 操作が前提だと CI にもエージェントにも載らない」**という形で整理。\
　 対応フレームワークに **Rust / Electron / Flutter / Tauri** が並ぶことが\
　 「作り方は自由、配り方を標準化する」設計を示す点、\
　 **CLI が本体で GUI（VS Code 拡張）はその上の層**という順序が\
　 [.esproj](MS_ESProj) や [Web Essentials](MS_WebEssentials) と同じである点を補足。

### フェーズ88（10ページ）

配置先: `techinfoofmicrosofttech/programming/`、`programming/data_access/`（バッチ）

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| CDN（Content Delivery Network） | [`MS_CDN.md`](MS_CDN) | `programming/` | 2021-03-31 |
| C10k problem (C10K問題) | [`MS_C10kProblem.md`](MS_C10kProblem) | `programming/` | 2021-06-23 |
| WebAssembly | [`MS_WebAssembly.md`](MS_WebAssembly) | `programming/` | 2020-03-09 |
| ネイティブ vs ハイブリッド | [`MS_NativeVsHybrid.md`](MS_NativeVsHybrid) | `programming/` | 2021-06-15 |
| ネイティブ vs SPA（Single-page Application） | [`MS_NativeVsSPA.md`](MS_NativeVsSPA) | `programming/` | 2021-06-15 |
| ネイティブ vs クロスプラットフォーム | [`MS_NativeVsCrossPlatform.md`](MS_NativeVsCrossPlatform) | `programming/` | 2021-06-15 |
| モバイル系開発 | [`MS_MobileDevelopment.md`](MS_MobileDevelopment) | `programming/` | 2021-06-15 |
| .NETとスマホ | [`MS_DotNetAndSmartphone.md`](MS_DotNetAndSmartphone) | `programming/` | 2021-05-31 |
| .NETでバッチは書けるか？ | [`MS_DotNetBatch.md`](MS_DotNetBatch) | `data_access/` | 2026-05-27 |
| アンマネージドコードのクロスプラットフォーム化 | [`MS_UnmanagedCodeCrossPlatform.md`](MS_UnmanagedCodeCrossPlatform) | `programming/` | 2020-12-08 |

※ 当初「Content Security Policy (CSP)」を予定していたが、\
　 **3 サイトのダンプいずれにも実体がなかった**ため\
　 「アンマネージドコードのクロスプラットフォーム化」に差し替えた\
　 （CSP は TODO.md の「元 Wiki 側のリンク切れ」へ移動）。

※ 正誤・最新化の主なもの。

　 `CDN（Content Delivery Network）`: 原文はリンク集のため、\
　 CDN の効果（低遅延だけでなく**オリジンの負荷軽減・DDoS 緩和・TLS 終端**）、\
　 **キャッシュ設計の誤りで他人のレスポンスが返る**という最も危険な事故、\
　 **第三者 CDN からライブラリを借りる方式はキャッシュ分離により利点を失った**点、\
　 **`ajax.aspnetcdn.com` は 2022 年に提供終了**した点を補足。
　 `C10k problem (C10K問題)`: 「.NET の `async/await` は ≒ イベントループ、\
　 ノンブロッキング I/O で動作する」は**本質は正しいが、\
　 .NET はシングル スレッドのイベントループではない**（スレッド プール + IOCP）旨を明示。\
　 [ノンプリエンプティブ・マルチタスク](MS_NonPreemptiveMultitasking) との対比が\
　 秀逸である点を補強し、\
　 **epoll（準備完了通知）と IOCP（完了通知）の違い**、\
　 「ノンブロッキング I/O」と「非同期 I/O」の用語の違い、\
　 **`.Result` / `.Wait()` によるスレッド プール枯渇**、\
　 現在のボトルネックは **DB 接続プール・ソケット枯渇**へ移った点を補足。
　 `WebAssembly`: 原文はリンク集のため、\
　 **Wasm は DOM を直接操作できず、JS を置き換えるものではない**点、\
　 [Blazor](MS_Blazor) の **Server と WebAssembly の違い**（.NET 8 の\
　 レンダー モードで二者択一ではなくなった）、\
　 **WASI（ブラウザ外の Wasm）**の位置付けを補足。
　 `ネイティブ vs ハイブリッド`: **本文が転送リンク 1 行のみ**のページのため、\
　 転送であることを明示したうえで、\
　 「ハイブリッド」が 3 分類のうちの 1 つに再整理された経緯を補足。
　 `ネイティブ vs SPA（Single-page Application）`: セル結合を展開。\
　 比較表のうち**「デバイスの機能」の評価が最も変化した**（Web API が大幅に増えた）旨を更新し、\
　 **iOS Safari の対応が実質的な上限**である点、\
　 **ストア審査の存在が業務システムではネイティブを避ける決め手になる**点を補足。
　 `ネイティブ vs クロスプラットフォーム`: セル結合を展開。\
　 **3 分類（ハイブリッド型 / ネイティブ UI 型 / 独自レンダラ型）は今も有効**と評価し、\
　 描画の仕組みの違いを図解。\
　 **Cordova は 2025 年にアーカイブ、Xamarin は 2024 年 5 月サポート終了**を明示し、\
　 **MAUI Blazor Hybrid** が第 4 の分類として加わった点、\
　 原文が挙げる技術の多くが終了した事実自体が\
　 **「技術の寿命もコストに含める」**という教訓を裏付ける点を補足。
　 `モバイル系開発`: **User-Agent は凍結・削減が進み、Client Hints へ移行**した点、\
　 **GraphQL はトレードオフのある別方式**（キャッシュ・認可・重いクエリ）であり\
　 **REST + BFF で足りることも多い**点を補足。
　 `.NETとスマホ`: **Xamarin はサポート終了、CodePush / App Center は 2025 年に終了**を明示。\
　 「FCM 経由にすると APNs の複雑さがブラックボックス化される」という\
　 原文の判断は**今も正しい**旨を補強し、\
　 **`serviceAccountKey.json` は Key Vault に置く**点、\
　 **トークンは変わるため失効時に削除する／ログアウト時に無効化する**\
　 （しないと他人の端末に通知が届く）点、\
　 **通知本文に個人情報を入れない**点を補足。\
　 APNs の参考リンクが依拠する**バイナリ プロバイダ API は 2021 年に廃止**された点も注記。
　 `.NETでバッチは書けるか？`: サンプルの `UPDATE SET …` は\
　 **テーブル名が欠けている**（疑似コードと読める）旨を注記。\
　 **SQL Server のパラメータ上限 2,100**、`INSERT ... VALUES` の 1,000 行上限を明示。\
　 **テーブル値パラメータが原文の課題（パラメータ数の制約）への解**である点、\
　 **`SQL CLR` は Azure SQL Database で使えず、CLR strict security で導入が煩雑になった**点、\
　 **ラウンドトリップが支配的**（同一サーバ 50 秒 → クラウド越し 83 分）という数字、\
　 結論の「ステージング + DB 機能へ委譲」が\
　 **現在の ELT の考え方そのもの**である点、\
　 現在は **Worker Service / `SqlBulkCopy`** が定石である点を補足。
　 `アンマネージドコードのクロスプラットフォーム化`: **`Environment.OSVersion` による分岐は\
　 現在は非推奨**で `OperatingSystem.IsWindows()` を使う旨を明示\
　 （アナライザーが `[SupportedOSPlatform]` と連動する）。\
　 「ラッパー内部で分岐させる」という原文の結論は\
　 **.NET のランタイム自身が採る設計**であり\
　 [依存性反転原則](MS_DependencyInversionPrinciple) そのものである点を補強。\
　 **`DllImport` は拡張子を書かない**（書くと移植性が落ちる）点、\
　 **glibc と musl の差**、NuGet の `runtimes/` 規約による\
　 ネイティブ ライブラリの配布、`DllNotFoundException` の切り分け手順を補足。

### フェーズ89（6ページ）

配置先: `techinfoofmicrosofttech/programming/ui_subsystem/`、`programming/`（Invoke）

※ **6 ページに減らした**。`XAMLの書き方（１）`（138KB / 図 42 点）と\
　 `XAMLの書き方（２）`（67KB / 図 12 点）が突出して大きく、\
　 分割すると図番号と本文の対応が崩れるため、\
　 一括で移行することを優先した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| WPFのコントロール | [`MS_WPFControls.md`](MS_WPFControls) | `ui_subsystem/` | 2017-03-12 |
| VSデザイナの問題 | [`MS_VSDesignerProblem.md`](MS_VSDesignerProblem) | `ui_subsystem/` | 2021-03-26 |
| Control.Invoke、.BeginInvoke | [`MS_ControlInvoke.md`](MS_ControlInvoke) | `programming/` | 2018-09-14 |
| WPFのアーキテクチャ | [`MS_WPFArchitecture.md`](MS_WPFArchitecture) | `ui_subsystem/` | 2017-03-12 |
| XAMLの書き方（１） | [`MS_XAMLWriting1.md`](MS_XAMLWriting1) | `ui_subsystem/` | 2017-05-28 |
| XAMLの書き方（２） | [`MS_XAMLWriting2.md`](MS_XAMLWriting2) | `ui_subsystem/` | 2021-06-11 |

※ 添付ファイル（図）。

　 `XAMLの書き方（１）`: 図 42 点を `MS_XAMLWriting1_1.png` 〜 `_42.png` として配置。\
　 `#ref` の出現順で採番したが、`RenderingResultOfStyleTemplate2.png` のみ\
　 **2 箇所から参照される同一ファイル**のため、1 つだけ配置し両方から参照している。
　 `XAMLの書き方（２）`: 図 12 点を `MS_XAMLWriting2_1.png` 〜 `_12.png` として配置。

※ 体裁の主なもの。

　 `XAMLの書き方（１）`: 移行元では、PukiWiki の表セル内に `&br;` / `&nbsp;` で\
　 コードを詰め込んでいる箇所が多数あったため、\
　 **表には説明列のみを残し、コード例は表の直後にフェンス付きコード ブロックとして展開**した。\
　 併せて、PukiWiki のセル結合（`>` / `~`）は GitHub Wiki に対応機能がないため\
　 **同じ値を展開**している。

※ 正誤・最新化の主なもの。

　 `WPFのコントロール`: **UWP / WinUI 3 / .NET MAUI / Avalonia** への系譜を整理し、\
　 WPF が **.NET 8/9 でも継続保守**されている点を明示。
　 `Visual Studioデザイナの問題`: **.NET Core 世代でデザイナが再実装**され、\
　 Windows Forms デザイナは **VS 2019 16.10（2021 年 5 月）で正式提供**された点を補足。
　 `コントロールのInvokeメソッド`: **UI サブシステムごとのマーシャリング手段**\
　 （`Control.Invoke` / `Dispatcher` / `DispatcherQueue`）を対比し、\
　 現在は **`async`/`await` + `IProgress<T>`** で書くのが定石である点を補足。
　 `WPFのアーキテクチャ`: 見出しアンカーへのリンク\
　 （`[...](#wpfプロパティ-システム)`）は GitHub Wiki では解決が不安定なため、\
　 **プレーン テキストに変更**した。
　 `XAMLの書き方（１）`: **暗黙のスタイル（`x:Key` なし）は完全一致でのみ適用される**点、\
　 **`TemplateBinding` と `RelativeSource TemplatedParent` の性能・機能差**、\
　 **依存関係プロパティの優先順位（ローカル値はトリガーより強い）**、\
　 **`ItemsPanel` を差し替えると仮想化が止まる**点、\
　 `ListView`+`GridView` と `DataGrid` の使い分けを補足。\
　 また「データトリガには、Trigger と、MultiTrigger の 2 つがある」を\
　 **「プロパティ トリガには」の誤記**と判断して修正した。
　 `XAMLの書き方（２）`: 「アニメーション」節が**見出しのみで本文がない**ため、\
　 参照元（`XAMLの書き方（１）` のイベント トリガ）から辿る読者のために\
　 `Storyboard` / `FillBehavior` / `VisualStateManager` の骨子を補足。\
　 「WindowNavigation / Window が使用出来ない」を **`NavigationWindow` の誤記**として修正。\
　 `Application.Properties` は**プロセス単位の静的辞書であり Session とは異なる**点、\
　 **`Owner` を設定しないモーダル ダイアログが操作不能に見える**問題、\
　 `MessageBox` が **Win32 API のラッパーでスタイルが効かない**理由、\
　 **`OpenFolderDialog` が .NET 8 で標準化**された点、\
　 バリデーションの 4 方式（`INotifyDataErrorInfo` 推奨）と\
　 **フォーカス制御が難しい理由（論理フォーカスとキーボード フォーカス）**を補足。

### フェーズ90（12ページ）

配置先: `techinfoofmicrosofttech/programming/`、`techinfoofmicrosofttech/testing/`

※ **12 ページに増やした**。開発ツール系（`Sharp Develop` / `Mono Develop` /\
　 `Xamarin Studio` / `Visual Studio for Mac`）は相互に参照し合う 1 セットであり、\
　 分割すると未移行リンクが大量に発生するため、まとめて移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| .NETコントロールのカスタマイズ方法 | [`MS_DotNetControlCustomization.md`](MS_DotNetControlCustomization) | `programming/` | 2019-05-07 |
| Gridのヘッダ固定方法 | [`MS_GridHeaderFix.md`](MS_GridHeaderFix) | `programming/` | 2020-01-07 |
| GridViewとjQGrid | [`MS_GridViewAndjQGrid.md`](MS_GridViewAndjQGrid) | `programming/` | 2020-01-07 |
| Sharp Develop | [`MS_SharpDevelop.md`](MS_SharpDevelop) | `programming/` | 2020-09-02 |
| Mono Develop | [`MS_MonoDevelop.md`](MS_MonoDevelop) | `programming/` | 2020-09-02 |
| Xamarin Studio | [`MS_XamarinStudio.md`](MS_XamarinStudio) | `programming/` | 2020-09-04 |
| Express関連 | [`MS_VisualStudioExpress.md`](MS_VisualStudioExpress) | `programming/` | 2025-08-21 |
| Visual Studio for Mac | [`MS_VisualStudioForMac.md`](MS_VisualStudioForMac) | `programming/` | 2020-09-02 |
| Visual Studio＋Apache Cordova | [`MS_VSApacheCordova.md`](MS_VSApacheCordova) | `programming/` | 2022-01-14 |
| Visual Studio＋Monaca | [`MS_VSMonaca.md`](MS_VSMonaca) | `programming/` | 2020-02-21 |
| OSSホスティング・サービス | [`MS_OSSHostingService.md`](MS_OSSHostingService) | `testing/` | 2023-12-13 |
| Dart・Flutter for Visual Studio Code | [`MS_DartFlutterForVSCode.md`](MS_DartFlutterForVSCode) | `programming/` | 2026-06-10 |

※ 添付ファイルなし。

※ 正誤・最新化の主なもの。

　 `.NETコントロールのカスタマイズ方法`: `[DefaultValue]` は\
　 **既定値を設定する属性ではなく、デザイナがコードを出すかどうかの目印**である点、\
　 `HtmlTextWriter` は **`AddAttribute` を使わないと属性値がエスケープされず XSS になる**点、\
　 カスタム コントロールの `name` 属性には **`UniqueID`（`ClientID` ではない）**を使う点、\
　 `RenderControl` で HTML を後から `ToUpper()` すると\
　 **`id` / `name` まで大文字化されて壊れる**点、\
　 Windows Forms 側は **`Refresh()` より `Invalidate()`** が適切である点、\
　 `new` による隠蔽が危険な理由（変数の型で呼ばれる実装が決まる）を補足。\
　 また、Windows Forms の `OnPaint` 節の冒頭が\
　 **ASP.NET 側からのコピー残り（「出力される HTML のカスタマイズは Render 系メソッドで」）**\
　 になっていたため削除した。\
　 MSDN の URL 群は Microsoft Learn の `previous-versions` アーカイブへ置換。
　 `Gridのヘッダ固定方法`: 列挙されている 6 手法は\
　 **CSS に固定手段がなかった時代の回避策**であり、\
　 現在は **`position: sticky` の 1 行で済む**点、\
　 効かないときの典型原因（祖先の `overflow`、背景色の指定漏れ）を補足。\
　 `readonly` と `disabled` の差は **POST されるかどうか**が最重要である旨を表で整理。\
　 jqGrid のライセンス変更の警告は**現実になった**（Guriddo は商用有償、\
　 `free-jqgrid` は MIT のまま分岐）ことを追記。
　 `GridViewとjQGrid`: 「更新処理があるならサーバ側で完結させた方が楽」という\
　 **判断軸は今も有効**と評価したうえで、\
　 **Web Forms が .NET Core 以降に移植されていない**という前提の変化を明示し、\
　 現在の読み替え（Blazor / API + AG Grid 等）を補足。\
　 `DataTable` をバインドした場合 `SelectedValue` は **`DataRowView`** であり\
　 `DataRow` へのキャストは失敗する点を指摘。
　 `Sharp Develop`: **2016 年 4 月を最後にリリースなし、リポジトリはアーカイブ済み**。\
　 ただし **AvalonEdit / ILSpy / NRefactory** という遺産は今も広く使われている点を補足。
　 `Mono Develop`: **2024 年に GitHub リポジトリがアーカイブ**され、\
　 **Mono 本体も 2024 年に WineHQ へ移管**された点、\
　 現在 Linux で .NET を開発するなら **VS Code + C# Dev Kit / Rider** である点、\
　 GTK の GUI なら **Avalonia UI** が最も現実的な移行先である点を補足。
　 `Xamarin Studio`: MonoDevelop → Xamarin Studio → Visual Studio for Mac という\
　 系譜が **2024 年 8 月 31 日に終着**した点、\
　 **Xamarin 自体も 2024 年 5 月 1 日にサポート終了**（後継は .NET MAUI）を明示。
　 `Express関連`: **Visual Studio Express は 2017 版を最後に廃止**（Community に統合）、\
　 **SQL Server Compact は廃止**、`IIS Express` は現役だが\
　 **ASP.NET Core の既定は Kestrel** である点を表で整理。\
　 移行元のアンカー リンク（`Visual Studio#...`）は\
　 GitHub Wiki で解決が不安定なため**節の参照に変更**した。
　 `Visual Studio for Mac`: **2024 年 8 月 31 日にサポート終了**。\
　 原文の「MonoDevelop 寄りで Visual Studio っぽくない」という評価が、\
　 **Windows 版とコードベースを共有しなかったこと＝廃止の実質的な理由**を\
　 言い当てていた点を補足。
　 `Visual Studio＋Apache Cordova`: **Visual Studio Tools for Apache Cordova は\
　 VS 2019 で提供されなくなり、2020 年に公式サイトも閉鎖**された点、\
　 **Adobe PhoneGap は 2020 年 10 月にサポート終了**し、\
　 Cordova 自体も Attic 入りが議論される状況である点、\
　 後継は **Capacitor / PWA / MAUI Blazor Hybrid** である点を補足。\
　 「Window 上でエミュレータを」を「**Windows 上**」に修正。
　 `Visual Studio＋Monaca`: **本文が「...。」のみで未執筆**のページ。\
　 見出しは残したうえで、Monaca が **Cordova のクラウド ビルド サービス**であること、\
　 **Monaca for Visual Studio は現在提供されていない**ことを補足。
　 `OSSホスティング・サービス`: 3 者（GitHub / GitLab / GitBucket）の\
　 選定の観点を補い、**ホスティング サービスの価値は Git そのものではない**\
　 （Issue / PR / CI / 権限管理）という点、近年の選択肢を補足。
　 `Dart・Flutter for Visual Studio Code`: 「参考」の 3 件が\
　 **すべて Jupyter / Python に関するもので、本ページの主題と無関係**\
　 （`Python for Visual Studio Code` からのコピー時の混入と思われる）である旨を明記し、\
　 本来参照すべき一次情報（Flutter 公式 / dartcode.org / Marketplace）を補った。

### フェーズ91（12ページ）

配置先: `techinfoofmicrosofttech/`（RPA）、`infrastructure/platform/`、\
`infrastructure/platform/virtualization/`、`infrastructure/identity/certificate/`、\
`programming/`、`programming/ui_subsystem/`、`programming/desktop/`、\
`programming/dotnetcore/`、`programming/migration/`

※ **12 ページに増やした**。組み込み系（`Windows 10 IoT Core` /\
　 `.NET Micro Framework` / `TinyCLR OS`）が相互に参照し合う 1 セットであるため、\
　 まとめて移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Windows 10 IoT Core | [`MS_Windows10IoTCore.md`](MS_Windows10IoTCore) | `platform/` | 2021-05-01 |
| Visual Studio Kubernetes Tools | [`MS_VSKubernetesTools.md`](MS_VSKubernetesTools) | `virtualization/` | 2026-07-12 |
| GitHub Copilot Coding Agent | [`MS_GitHubCopilotCodingAgent.md`](MS_GitHubCopilotCodingAgent) | `programming/` | 2026-07-14 |
| Windows Desktop Packsへの移行 | [`MS_MigrationToWindowsDesktopPacks.md`](MS_MigrationToWindowsDesktopPacks) | `dotnetcore/` | 2026-01-15 |
| VB6→VB.NET移行 FAQ | [`MS_VB6ToVBNETFAQ.md`](MS_VB6ToVBNETFAQ) | `migration/` | 2026-01-15 |
| ASP.NET＋クライアント証明書 | [`MS_ASPNETClientCert.md`](MS_ASPNETClientCert) | `certificate/` | 2021-05-10 |
| .NET Micro Framework | [`MS_DotNetMicroFramework.md`](MS_DotNetMicroFramework) | `platform/` | 2021-06-23 |
| RPA (Robotic Process Automation) | [`MS_RPA.md`](MS_RPA) | ルート | 2022-06-15 |
| React Native for Windows | [`MS_ReactNativeForWindows.md`](MS_ReactNativeForWindows) | `desktop/` | 2021-05-24 |
| .NET4におけるサンドボックス化API | [`MS_DotNet4Sandbox.md`](MS_DotNet4Sandbox) | `programming/` | 2017-02-27 |
| TinyCLR OS | [`MS_TinyCLROS.md`](MS_TinyCLROS) | `platform/` | 2019-10-29 |
| コンストラクタで子コントロール追加すると二重追加される件 | [`MS_DoubleAddedControls.md`](MS_DoubleAddedControls) | `ui_subsystem/` | 2017-10-17 |

※ 添付ファイル（図）。

　 `Windows 10 IoT Core`: 図 7 点を `MS_Windows10IoTCore_1.png` 〜 `_7.jpg` として配置\
　 （`#ref` の出現順。`_2` と `_7` は `.jpg`）。
　 `Visual Studio Kubernetes Tools`: 図 4 点を\
　 `MS_VSKubernetesTools_1.png` 〜 `_4.png` として配置。

※ 正誤・最新化の主なもの。

　 `Windows 10 IoT Core`: **Windows 11 IoT Core は存在せず、\
　 Raspberry Pi 4 への正式対応もついに提供されなかった**点を明示し、\
　 現在は **Raspberry Pi OS + .NET（`System.Device.Gpio` / `Iot.Device.Bindings`）**が\
　 定番である点を補足。\
　 移行元にパンくずがなかったため、Tags から\
　 [組み込み系のWindowsを調査](MS_EmbeddedWindows) を戻り先として補った。\
　 LCD のコード中の疑問「先頭 `0x40` は？」に対し、\
　 **ST7032 系コントローラの制御バイト（RS ビット）**である旨を回答。\
　 BME280 の 600 行超のクラスは **Bosch のデータシート由来の補正計算**であり、\
　 **温度を先に読まないと気圧・湿度が狂う（`t_fine` 依存）**点を明示。\
　 **Twitter API は 2023 年に有料化**され本節の手順はそのままでは実行できない点、\
　 IoT の通知先としては **Slack Webhook / MQTT / InfluxDB + Grafana** が現実的である点を補足。\
　 併せて **Android Things も 2021 年 1 月に終了**しており、\
　 「汎用 OS を IoT へ持ち込む」路線自体が終息した旨を追記。
　 `Visual Studio Kubernetes Tools`: **Azure Dev Spaces は 2023 年 10 月に廃止**、\
　 後継の **Bridge to Kubernetes も 2025 年に非推奨化**された点を明示。\
　 **Compose on Kubernetes も 2021 年頃に非推奨化**されており、\
　 作者が到達した「Kompose を移行ツールのように使うしかない」という結論が\
　 **正しかった**点を評価。\
　 「その文字は使えない」＝ **RFC 1123 に反する `_` を含むリソース名**、\
　 「ファイルをマウントしろ」＝ **`hostPath` ではなく `ConfigMap` を使う**という\
　 具体的な原因を補足。\
　 「ASK を使いこなす」を「**AKS**」に修正。
　 `GitHub Copilot Coding Agent`: **エージェント（`.agent.md`）とスキル（`SKILL.md`）の\
　 役割の違い**（人格・ツール vs 手順・知識、独立コンテキスト vs 読み込み）を表で整理し、\
　 **Progressive Disclosure** により description の書き方が最重要である点を補足。\
　 レガシー .NET 開発でエージェントが躓く 2 点\
　 （**旧形式 `.csproj` の編集競合**、**BOM 付き UTF-8 の要求**）を一般化し、\
　 `.editorconfig` / `AGENTS.md` での対処を提示。\
　 「文字化が発生して」を「**文字化け**が発生して」に修正。
　 `Windows Desktop Packsへの移行`: 「VS2019 ではデザイナ使用不可」は当時として正しいが、\
　 **WPF は 16.3 頃、Windows Forms は 16.10（2021 年 5 月）で正式提供**された点、\
　 現在は **`Microsoft.NET.Sdk` + `net8.0-windows`** で書け\
　 `Microsoft.NET.Sdk.WindowsDesktop` は不要である点、\
　 **ClickOnce は .NET 5 以降で正式サポート**され\
　 **VB のテンプレートも提供された**点（本ページの予測どおり）を補足。\
　 条件付きコンパイル シンボルの **`NETCOREAPP_3_0` は `NETCOREAPP3_0` の誤り**を修正。\
　 「designs/compat-pack.md」のリンクが**直前の項目と同一 URL**だったため\
　 GitHub の設計文書へ張り替えた。
　 `VB6→VB.NET移行 FAQ`: **2020 年の民法改正で「瑕疵担保責任」は\
　 「契約不適合責任」に変わり、準委任も履行割合型／成果完成型が明文化**された点を補足。\
　 **アップグレード ウィザードは VS 2010 で削除済み**であり、\
　 現在は VS 2008 での 2 段階変換か商用ツール（Mobilize.Net 等）である点、\
　 **VB6 ランタイムは Windows に同梱され今も動くこと自体が塩漬けの一因**である点、\
　 「変換率はスクリーニング指標であって見積もりの根拠にはならない」という\
　 本ページの洞察を補強。\
　 `ADODB` → `ADO.NET` の対応表と **`DBNull` の扱い**を補足。
　 `ASP.NET＋クライアント証明書`: **証明書をヘッダで渡す構成は、\
　 前段プロキシが同名ヘッダを必ず上書きしないと\
　 任意の証明書になりすませる**という致命的な落とし穴を明示。\
　 Kestrel の `ClientCertificateMode` と\
　 **`CertificateForwarding` ミドルウェア**という現在の解を提示し、\
　 作者が保留した「OpenSSL と何が違うか不明」に対しては\
　 **EKU（`clientAuth`）の欠落**が最有力である旨を回答。\
　 未執筆だった Linux 配下 3 節（Kestrel / Apache / nginx）の設定要点を補い、\
　 nginx では **`$ssl_client_cert` は改行を含むため `$ssl_client_escaped_cert` を使う**点を明記。\
　 **PEM の読み書きは .NET 5/6 で標準化され Bouncy Castle は不要**になった点も補足。\
　 「クラアント」（イの欠落）を「クライアント」に統一。
　 `.NET Micro Framework`: **2018 年にリポジトリがアーカイブ**され、\
　 実質的な後継は **.NET nanoFramework**（ESP32 / STM32 対応）である点、\
　 **Netduino も 2019 年に販売終了**し後継は Meadow である点を補足。\
　 .NET Gadgeteer の「ハンダ付け不要のモジュール式」という思想自体は\
　 **Grove / M5Stack / Qwiic として業界に定着した**旨を追記。
　 `RPA (Robotic Process Automation)`: 「UI オートメーション ベースなので\
　 多分そんな簡単じゃない」という留保が**的中した**と評価し、\
　 三大失敗パターン（**野良ロボット / 画面変更で壊れる / 非効率を固定化する**）を整理。\
　 **Power Automate for desktop の Windows への無償同梱（2021 年）**が\
　 実際に淘汰をもたらした点、\
　 **UiPath が WF4 の `.xaml` を使っている**という観察が正確である点、\
　 次の波は **生成 AI との統合（Copilot / Autopilot）と Computer Use 型エージェント**である点を補足。\
　 併せて **Google Tables は 2022 年に AppSheet へ統合されて終了**した旨を追記。
　 `React Native for Windows`: **開発は今も継続中**（Office / Xbox アプリで使用）だが、\
　 Microsoft の本命は **WinUI 3 / Windows App SDK**（＝本ページが「敗走を重ねた」とした\
　 XAML 系そのもの）に戻った点を明示。\
　 原文の問い「Electron はどうなった？」には、\
　 **VS Code は今も Electron のまま**であり、\
　 Teams は **WebView2 へ刷新**されたという第三の道が主役になった旨を回答。\
　 「突っ込んてくる」を「突っ込んでくる」に修正。
　 `.NET4におけるサンドボックス化API`: **CAS は .NET Framework 4.0 で非推奨、\
　 .NET Core 以降は AppDomain の複数生成自体が不可能**（`PlatformNotSupportedException`）\
　 である点を明示。\
　 現在の代替は **プロセス分離 / OS のサンドボックス / コンテナ / WebAssembly** であり、\
　 **`AssemblyLoadContext` はセキュリティ境界ではない**点を補足。\
　 併せて **`BinaryFormatter` は .NET 9 で完全に削除**された旨を追記。
　 `TinyCLR OS`: **GHC の自社ボード専用**であり汎用の .NET 組み込み基盤ではない点、\
　 コミュニティ主導の **.NET nanoFramework** が最も活発な後継である点、\
　 Raspberry Pi のような SBC 向けは **.NET IoT Libraries** と\
　 対象が異なる点を整理。
　 `コンストラクタで子コントロール追加すると二重追加される件`: デザイナが\
　 **コントロールのインスタンスを実際に生成して描画している**という\
　 事実がこの現象の根本である点を明示。\
　 Windows Forms 側は `InitLayout` 以外の選択肢\
　 （`OnHandleCreated` / `OnLoad`）と再入防止の定石を補い、\
　 **`DesignMode` はコンストラクタ内では常に `false`** であり\
　 本ページの主題では役に立たない（`LicenseManager.UsageMode` を使う）点を指摘。\
　 Web Forms 側は、二重化が「永続化される Items」と\
　 「毎回 DataBind で追加される Items」の**二重の足し算**である点を解説し、\
　 `GetErrorDesignTimeHtml` / `GetEmptyDesignTimeHtml` の存在、\
　 **デザイナ クラスは実行時に不要なので別アセンブリに分ける**のが正しい点を補足。\
　 「カスタム **ラベル** コントロール（`WebCustLabel`）のクラス定義に」は\
　 直後のコードと一致しない（正しくは `WebCustRadioButtonList`）ため注記した。

※ 当初「データアクセスのいろいろ」を予定していたが、\
　 **`MS_DataAccessTopics.md` として移行済み**であることが\
　 検証段階で判明したため、\
　 「コンストラクタで子コントロール追加すると二重追加される件」に差し替えた\
　 （本フェーズの `MS_VSDesignerProblem` / `MS_DotNetControlCustomization` の\
　 双方から参照されており、予約のまま残すと未移行リンクになるため）。

※ TODO.md の「元 Wiki 側のリンク切れ」に記録していた\
　 「Content Security Policy (CSP)」について、\
　 **ハイフン区切りの別名 `Content-Security-Policy` には実体がある**ことを確認したため、\
　 techinfoofmicrosofttech / dotnetdevelopmentinfrastructure の双方で予約し、\
　 当該行にその旨を追記した（ページ名が異なるため、CSP 側の記載は維持）。

### フェーズ92（10ページ）

配置先: `techinfoofmicrosofttech/programming/`、\
`techinfoofmicrosofttech/infrastructure/windowsos/`

※ 当初 11 ページを予定していたが、「DLL作成手順」が\
　 **`MS_DLLCreationSteps.md` として移行済み**であることが判明したため、\
　 10 ページとした（TODO.md に残っていた `MS_DLLCreation.md` の予約行は削除し、\
　 当該プレースホルダを持っていた 2 ファイルは既存ページへ張り替えた）。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| コンポーネント技術 | [`MS_ComponentTechnology.md`](MS_ComponentTechnology) | `programming/` | 2018-09-07 |
| DLL | [`MS_DLL.md`](MS_DLL) | `programming/` | 2018-02-03 |
| DLL/COMユーザ | [`MS_DLLandCOMUser.md`](MS_DLLandCOMUser) | `programming/` | 2018-02-03 |
| マーシャリング | [`MS_Marshaling.md`](MS_Marshaling) | `programming/` | 2021-06-23 |
| STA | [`MS_STA.md`](MS_STA) | `programming/` | 2021-06-23 |
| MTA | [`MS_MTA.md`](MS_MTA) | `programming/` | 2021-06-23 |
| GDI | [`MS_GDI.md`](MS_GDI) | `infrastructure/windowsos/` | 2018-09-07 |
| ウィンドウ メッセージ | [`MS_WindowMessage.md`](MS_WindowMessage) | `infrastructure/windowsos/` | 2018-11-08 |
| SendMessage | [`MS_SendMessage.md`](MS_SendMessage) | `infrastructure/windowsos/` | 2025-12-22 |
| PostMessage | [`MS_PostMessage.md`](MS_PostMessage) | `infrastructure/windowsos/` | 2025-12-22 |

※ 添付ファイルなし。

※ 正誤・最新化の主なもの。

　 `コンポーネント技術` / `DLL`: いずれも**リンク集（ハブ）**のページのため、\
　 本ページ単体では文脈が掴めない。DLL → COM → .NET アセンブリという\
　 系譜と、それぞれが「何を解決しようとしたか」を冒頭に補った。
　 `DLL/COMユーザ`: 言語 × DLL/COM の対応表について、\
　 移行元で **PHP の行が壊れていた**（`dotnet_l.NET参照で利用可能：oad(実験的実装)`）ため、\
　 前後の版から `dotnet_load`（実験的実装）と `.NET 参照で利用可能` に復元した。\
　 併せて、表中の **VB6 / VBA の「DllImport」は誤り**であり\
　 正しくは **`Declare` ステートメント**である点を補足。
　 `マーシャリング`: **`Windwos` → `Windows`** に修正。\
　 移行元の参考 1 件目が**自ページへのリンク**になっていたためリンクを外した。\
　 marshal の語源（鉄道操車場）の説明を補強し、\
　 **Blittable / Non-Blittable 型**の区別、構造体マーシャリングの必須知識、\
　 **`MarshalByRefObject`（.NET Remoting / AppDomain 前提）は事実上役目を終えた**点、\
　 **DCOM の運用上の注意**が大きく変わった点を補足。
　 `STA` / `MTA`: 移行元の参考 1 件目が**自ページへのリンク**だったためリンクを外した。\
　 **アパートメント**の全体像、`[STAThread]` 属性とスレッド生成時の指定という\
　 「.NET から見れば意識するのはこの 2 つだけ」という要点、\
　 および STA / MTA の**使い分けの指針**を表で補足。
　 `GDI`: 「デバイス非依存」という GDI の発想を補い、\
　 **GDI+ が .NET の描画基盤そのものだったが位置付けが大きく変わった**点\
　 （`System.Drawing.Common` の Windows 専用化）を補足。
　 `ウィンドウ メッセージ`: 移行元の誤字を修正した。\
　 **`Win32PI` → `Win32API`**、**`TransrateMessage` → `TranslateMessage`**、\
　 **`IsWindowsUnicode` → `IsWindowUnicode`**、\
　 **`SetForgroundWindow` → `SetForegroundWindow`**、\
　 **`WinProc` → `WndProc`**、「システムハードウェア入力**キー**」→「キュー」、\
　 「スレッド２の**ウィンド**に」→「ウィンドウ」、\
　 全角アンダースコアの `HWND＿TOP` → `HWND_TOP`。\
　 併せて、**メッセージ キューは遅延生成される**点、\
　 **`SetForegroundWindow` が失敗する条件は公式に明文化されている**点、\
　 **`AttachThreadInput` は最後の手段**である点、\
　 サブクラス化の注意点と現在の推奨 API、\
　 **ユーザ オブジェクトにも上限がある**点を補足。
　 `SendMessage` / `PostMessage`: **`SendMessageTimeOut` → `SendMessageTimeout`**\
　 （正しい綴り）に修正。\
　 **同期（Send）と非同期（Post）の決定的な違い**を整理し、\
　 送信系 API の一覧に `FindWindow` が並んでいる理由とその危うさ、\
　 `PostMessage` / `PostThreadMessage` / `PostQuitMessage` の使い分け、\
　 「積むだけ」ゆえの落とし穴を補足。\
　 移行元の MSDN リンク（`cc411022.aspx` / `cc410952.aspx`）は\
　 **到達しない**旨を注記した。

### フェーズ93（11ページ）

配置先: `techinfoofmicrosofttech/programming/`、`techinfoofmicrosofttech/testing/`

※ **11 ページに増やした**。GitHub 系（`GitHub` / `GitHub Actions` /\
　 `GitHub Copilot` / `GitHub Copilot CLI`）は相互に参照し合う 1 セットであり、\
　 分割すると未移行リンクが大量に発生するため、まとめて移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 開発支援ツール | [`MS_DevelopmentSupportTools.md`](MS_DevelopmentSupportTools) | `programming/` | 2023-12-13 |
| 開発支援ツールの種類 | [`MS_DevelopmentSupportToolTypes.md`](MS_DevelopmentSupportToolTypes) | `programming/` | 2020-05-04 |
| 開発支援ツールの自動生成方式 | [`MS_DevSupportToolCodeGen.md`](MS_DevSupportToolCodeGen) | `programming/` | 2024-07-04 |
| 構成管理ツール | [`MS_ConfigurationManagementTools.md`](MS_ConfigurationManagementTools) | `testing/` | 2023-12-13 |
| Git | [`MS_Git.md`](MS_Git) | `testing/` | 2023-12-13 |
| GitHub | [`MS_GitHub.md`](MS_GitHub) | `testing/` | 2026-07-19 |
| GitHub Actions | [`MS_GitHubActions.md`](MS_GitHubActions) | `testing/` | 2026-07-19 |
| GitHub Copilot | [`MS_GitHubCopilot.md`](MS_GitHubCopilot) | `testing/` | 2026-07-19 |
| GitHub Copilot CLI | [`MS_GitHubCopilotCLI.md`](MS_GitHubCopilotCLI) | `testing/` | 2026-07-13 |
| ビルドスクリプト | [`MS_BuildScript.md`](MS_BuildScript) | `testing/` | 2020-06-05 |
| Jenkins構築手順 | [`MS_JenkinsSetup.md`](MS_JenkinsSetup) | `testing/` | 2018-03-15 |

※ 添付ファイルなし。

※ 正誤・最新化の主なもの。

　 `開発支援ツール`: **`TERASORUNA` → `TERASOLUNA`**（正しい製品名）に修正。\
　 移行元の PukiWiki 記法が残っていた注記 2 箇所を整形。\
　 「前述の「HTML/CSS/JavaScript」は」の**参照先が欠落**していた点を注記。\
　 「IDE を中心としたエコシステムへの集約」という見立てが**その後さらに強まった**点、\
　 3 つの理由のうち**「エンジニアが習得しない」が最も本質的**である点、\
　 「AltJS が登場した」という論拠は**正しく、しかも決着がついた**（TypeScript）点を補足。
　 `開発支援ツールの種類`: 「コーディングを行わずシステムを**生成タイプ**の」を修正。\
　 移行元で **EUC ツールと RAD ツールの見出しが重複**していた点を注記。\
　 挙げられている **EUC / RAD / BRMS / CASE 各プロダクトのその後**を補足し、\
　 **BRMS の語の展開**、**Dynamics 製品群の 2016 年以降の改称**、\
　 **CASE ツールが遺したもの**を追記。\
　 参考リンクの多く（`itpro.nikkeibp.co.jp` / `readwrite.jp` /\
　 `developerWorks` / `msdn.microsoft.com`）は**到達しない**旨を注記。
　 `開発支援ツールの自動生成方式`: **`生産生` → `生産性`** に修正。\
　 「アプリケーションの柔軟性を高める。」の**閉じ括弧の欠落**を補った。\
　 **ラウンド トリップ問題**（生成コードに手を入れると再生成で消える）に対する\
　 4 つの定石（`partial` による物理分離 / 継承 / ソース ジェネレータ /\
　 スキャフォールディングとして使い捨てる）を整理し、\
　 「編集しないでください」と書くだけは**アンチパターン**である点を補足。\
　 併せて **Rete アルゴリズム**、**Excel 設計書型の構造的な問題**、\
　 **スキーマ定義型が現在の主流である理由**を追記。
　 `構成管理ツール`: **`Vusial` → `Visual`**、\
　 「排他ロックを使用**しな**モード」→「しない」に修正。\
　 PukiWiki のヘッダ行が崩れていた比較表を GitHub 表に整形。\
　 **VSS は延長サポートも 2017 年 7 月に終了**、\
　 **TFS は Azure DevOps Server へ改称**した点、\
　 比較表の出典が **Microsoft の VSS → TFS 移行キャンペーン ページ**であり\
　 販促資料である点に注意が要る旨、\
　 Git の「Global Information Tracker」は**公式の正式名称ではない**点を補足。
　 `Git` / `GitHub`: いずれも**リンク集（ハブ）**であり、\
　 利用ノウハウは開発基盤部会 Wiki 側にある旨を明示。\
　 `GitHub` の「買収前の名残」の一行が何を指しているかを補足。
　 `GitHub Actions`: 「Azure Pipelines の方が上位」という当時の見立てに対し、\
　 **その後 主従が逆転した**点、導入時に押さえる要点、\
　 公式ドキュメント（一次情報）を補足。
　 `GitHub Copilot`: 「GPT を使って**描いた**」、\
　 「どの**ようか**仕様を」の誤字を修正。\
　 中身のない箇条書き（`--` のみの行）を削除。\
　 **「LLM（GPT-4）」はもう固定ではない**点、\
　 **テスト生成は使い方を誤ると品質を下げる**点、\
　 **パブリック コード一致フィルタとライセンス上の位置付け**、\
　 **`proxyStrictSSL: false` は TLS 検証を無効化するため最後の手段**である点、\
　 「雑感」の見立てを現在から振り返った当否、\
　 参考リンクの 1 件が**競合製品（Codeium）のブログ**である点を補足。
　 `GitHub Copilot CLI`: `/allow-all（エイリアス /yolo` など\
　 **閉じ括弧が欠落**していた箇所（2 箇所）を補い、\
　 「**仕様**状況の確認」→「使用状況」に修正。\
　 移行元で**「モード」という同名の見出しが重複**していた点を注記。\
　 **2 つの「CLI」の違い**、**Instruction ファイル 3 種の使い分け**、\
　 **Auto Pilot の使いどころと危険**、**Programmatic モードの注意**、\
　 **`/delegate` と `/fleet` の違い**、**MCP とは何か**を補足。
　 `ビルドスクリプト`: **`package.config` → `packages.config`**（正しいファイル名）に修正。\
　 「例えばテスト・ツール「**NAnt**」の」は\
　 **NAnt 自身の呼び出しでは意味が通らない**ため、取り違えとして注記。\
　 **`devenv` を CI で使うべきではない理由**、**ビルド イベントの壊れやすさ**、\
　 **NAnt のその後**、**`packages.config` と `PackageReference` の違い**、\
　 ビルド自動化の現在の到達点を補足。
　 `Jenkins構築手順`: **`StyelCop` → `StyleCop`**（4 箇所）、\
　 **`Generaet` → `Generate`**、**`Marven` → `Maven`**、\
　 **`Buid` → `Build`** に修正。\
　 移行元の `[English]([日本語])` 形式（UI 名の英日併記）は\
　 Markdown ではリンクとして解釈されてしまうため、\
　 **`[English]（[日本語]）` と全角括弧に置き換えた**（97 箇所）。\
　 併せて、**Jenkins の Java 要件が 11 / 17 / 21 に上がった**点、\
　 **FxCop / StyleCop は .NET アナライザー / StyleCop.Analyzers に置き換わった**点、\
　 **Violations プラグインは廃止（後継は Warnings Next Generation）**、\
　 **OpenCover は開発停止（後継は Coverlet）**、\
　 **CodePlex は 2017 年に閉鎖**（本ページのリンクは到達しない）点を補足。

### フェーズ94（9ページ）

配置先: `techinfoofmicrosofttech/programming/`、\
`techinfoofmicrosofttech/programming/dotnetcore/`、\
`techinfoofmicrosofttech/designpoints/`、\
`techinfoofmicrosofttech/infrastructure/platform/virtualization/`、\
`techinfoofmicrosofttech/infrastructure/platform/sqlserver/`、\
`techinfoofmicrosofttech/infrastructure/shell/`

※ **9 ページに減らした**。`Visual Studio Tools for Docker` が\
　 **画像 31 枚を含む大部のページ**であるため、その分を差し引いた。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Visual Studio Tools for Docker | [`MS_VSToolsForDocker.md`](MS_VSToolsForDocker) | `infrastructure/platform/virtualization/` | 2026-07-12 |
| WSL上での.NET Core開発 | [`MS_DotNetCoreOnWSL.md`](MS_DotNetCoreOnWSL) | `programming/dotnetcore/` | 2021-10-04 |
| Visual Studio Tools for Apache Cordova | [`MS_VSToolsForApacheCordova.md`](MS_VSToolsForApacheCordova) | `programming/` | 2020-02-21 |
| Cordova Tools Extension | [`MS_CordovaToolsExtension.md`](MS_CordovaToolsExtension) | `programming/` | 2022-03-02 |
| コード・アクセス・セキュリティ | [`MS_CodeAccessSecurity.md`](MS_CodeAccessSecurity) | `programming/` | 2018-01-18 |
| Gtk Sharp | [`MS_GtkSharp.md`](MS_GtkSharp) | `programming/` | 2020-09-02 |
| SQL Server Express | [`MS_SQLServerExpress.md`](MS_SQLServerExpress) | `infrastructure/platform/sqlserver/` | 2025-06-09 |
| デザイン・パターン | [`MS_DesignPatterns.md`](MS_DesignPatterns) | `designpoints/` | 2020-03-06 |
| PowerShellをリモートコンピューターで実行 | [`MS_PowerShellRemoting.md`](MS_PowerShellRemoting) | `infrastructure/shell/` | 2020-07-24 |

※ 添付ファイル（画像）。

- `MS_VSToolsForDocker_1.png` 〜 `MS_VSToolsForDocker_31.png`（31 枚）\
  配置先: `techinfoofmicrosofttech/infrastructure/platform/virtualization/`
- `MS_DotNetCoreOnWSL_1.png`、`MS_DotNetCoreOnWSL_2.png`（2 枚）\
  配置先: `techinfoofmicrosofttech/programming/dotnetcore/`

※ 正誤・最新化の主なもの。

　 `Visual Studio Tools for Docker`: 移行元の誤字\
　 「思われ**れる**」「必要**時**応じて」「設定も必要に**ある**」\
　 「２つのコンテナを**作成を・管理する**場合」を修正。\
　 手順が長大なため画面図 31 枚をすべて移送した。\
　 本ページが **2017〜2020 年の検証記録**である旨を冒頭に明示したうえで、\
　 **拡張機能は VS に統合された**点、**ボリューム共有でつまずく理由**、\
　 **`10.0.75.1` はもう使えない**（コンテナからホストへ接続する現行の手段）点、\
　 **`links` は非推奨・`version` も不要**になった点、\
　 **Kitematic は廃止**された点、**この Dockerfile はそのままでは動かない**点、\
　 **IP 直書きではなくサービス名で解決する**点、\
　 **`keys *` は本番で使ってはいけない**点、\
　 **`docker-entrypoint-initdb.d` の落とし穴**などを補足。\
　 `docs.microsoft.com` は **Microsoft Learn へ統合**され、\
　 イメージのリポジトリも **MCR へ移行**した旨を注記。
　 `WSL上での.NET Core開発`: 「[**Maneged**(.NET Core for Unix) コード]」、\
　 「ファイル**を**共有については」の誤字を修正。\
　 移行元の apt / コンソールのログは**長大なため中略**した（2 箇所）。\
　 本ページが **WSL1 + .NET Core 2.0 + Ubuntu 16.04（xenial）**の記録であり\
　 **現在のインストール手順は使えない**点、\
　 **`/mnt/c` 経由のビルドは WSL2 では性能上の大きな落とし穴**である点\
　 （初回リクエストに 6.6 秒かかっているログがその特性を示している）、\
　 **ホーム ディレクトリ直下でプロジェクトを作らない**点、\
　 **`Environment.OSVersion` による OS 判定は .NET Core 以降 不適切**である点、\
　 **`UseUrls("http://*:5000")` は WSL2 では意味が変わる**点、\
　 **テレメトリの無効化**、`vsdbg` / `DebugAdapterHost` の位置付けを補足。\
　 **Build Insider は 2019 年に更新を終了**している旨を注記。
　 `Visual Studio Tools for Apache Cordova`: 「メンテナンス・フェーズ」という\
　 当時の見立てに対し、**その後 完全に廃止された**点を補足。\
　 記録されているエラーが**「同梱ツールの古さ」の典型例**である点、\
　 **Ripple エミュレーター**とは何か、\
　 `vs-mda-remote`（リモート エージェント方式）は\
　 **現在も形を変えて生きている**点を補足。\
　 ＠IT 連載の第 2 回と第 3 回が**同一 URL**になっている点を注記。
　 `Cordova Tools Extension`: 移行元でハイフンが**全角ダッシュ（`–g`）**に\
　 化けていた箇所を `-g` に修正。\
　 型定義の拡張子 **`.dts` → `.d.ts`** に修正。\
　 「プロジェクトを**用に**作成したフォルダ」、見出しの「デバック設定」を修正。\
　 移行元の概要 2 番目が**自ページへのリンク**だったためリンクを外した。\
　 **`cordova platform add windows` は使えなくなった**点、\
　 **型定義の入手方法は変わった**（`.vscode\typings` に手で置く方式は現在使われない）点、\
　 **Marketplace の発行元 ID が変更**された点を補足。
　 `コード・アクセス・セキュリティ`: 「アクセス許可**を設定を**評価し」、\
　 「.NET4 **移行**に残っており」の誤字を修正。\
　 **CAS は .NET Framework 4.0 で非推奨となり、.NET Core 以降には存在しない**点を\
　 冒頭に明示したうえで、**4 つのレベルがどう合成されたか**、\
　 **「ゾーン」だけは Windows の仕組みとして今も生きている**点、\
　 **`caspol.exe` は同梱されているが機能しない**点を補足。
　 `Gtk Sharp`: 挙げられている 2 つの開発ツールが**いずれも提供終了**している点、\
　 **`dotnet new gtkapp` は標準テンプレートではない**点、\
　 **GUI デザイナの現況**、箇条書きの記述が一見矛盾している点、\
　 **2 つの GitHub リポジトリは別系統**である点を補足。
　 `SQL Server Express`: 「Wikipedia などを詳細は確認」の誤記を修正。\
　 PukiWiki 記法が残っていた箇所を整形。\
　 **現行バージョンの制限値**を明示し、\
　 制限一覧のうち **`SQL Server エージェント` がないことの影響が最大**である点、\
　 **3 パッケージ構成は SQL Server 2014 頃までの形**である点、\
　 **古いバージョンはすでにサポートが終了している**点を補足。\
　 `blogs.technet.microsoft.com` は**到達しない**旨を注記。
　 `デザイン・パターン`: 「例を**上げらながら**」、\
　 「Transaction ルートを定義する際に**しよう**される」の誤字を修正。\
　 冒頭の 4 分類のうち\
　 **「マルチスレッドプログラミングに関するパターン」は GoF に含まれない**\
　 （GoF は 3 分類）点を明示。\
　 **`Iterator` は C# の中核機能（`foreach` / `IEnumerable`）になった**点、\
　 **`System.IO.Stream` は Decorator の教科書的実例**である点、\
　 **`Service locator` は現在アンチパターン扱い**である点、\
　 **.NET の並行処理は「パターンを書かない」方向へ進んだ**点、\
　 **Active Record と DAO の対立軸**、**テスト ダブルの用語整理**を補足。\
　 Qiita 一覧で **Builder と Bridge が同一 URL** になっている点を注記。
　 `PowerShellをリモートコンピューターで実行`: 「ネットワー**リ**ソース」、\
　 「-ComputerName に１つ**つず**指定します」、\
　 「-Authentication CredSSP を付けて**を**実行」の誤字を修正。\
　 移行元で `#` 始まりだった注記など、体裁の崩れを整形。\
　 本ページが **Workgroup（非ドメイン）環境**という最も面倒なケースを扱っている旨を\
　 冒頭に明示したうえで、**`Enable-PSRemoting` が開けるもの**、\
　 **`LocalAccountTokenFilterPolicy` の意味と危険性**、\
　 **パスワードのファイル保存は同一ユーザー・同一マシン限定**である点、\
　 **ダブルホップ問題**とは何か、**CredSSP の既知の脆弱性**を補足。\
　 `technet.microsoft.com` は **Microsoft Learn へ統合**され到達しない旨を注記。

※ 「SVN vs Git vs TFS」について。\
　 フェーズ90 で `programming/MS_SVNVsGitVsTFS.md` として移行したが、\
　 検証段階で **`testing/MS_SVNvsGitvsTFS.md` として移行済み**\
　 （フェーズ56）であることが判明した。\
　 GitHub Wiki はファイル名が**大文字小文字の違いだけでは区別されない**ため、\
　 衝突を避けるべく後から作成した `MS_SVNVsGitVsTFS.md` を削除し、\
　 参照していた 5 ファイルを既存の `MS_SVNvsGitvsTFS` へ張り替えた。\
　 フェーズ90 の枠は「OSSホスティング・サービス」に差し替えている\
　 （`testing/MS_OSSHostingService.md`、元の更新日 2023-12-13）。\
　 同ページには、3 者（GitHub / GitLab / GitBucket）の選定の観点、\
　 **ホスティング サービスの価値は Git そのものではない**という点、\
　 近年の選択肢を補足した。

※ 既存の重複（本フェーズの成果物ではない）を 2 件検出し、**統合した**。\
　 いずれも同一の元ページが異なるファイル名で 2 度移行されていたもの。\
　 残す側に、削除する側の固有記述を取り込んだうえで統合し、\
　 参照元のリンクを張り替えた（18 ファイル）。

| 元ページ名 | 残したファイル | 削除したファイル | 選定理由 |
| --- | --- | --- | --- |
| Azure Active Directory 条件付きアクセス | `MS_AzureConditionalAccess.md` | `MS_AzureADConditionalAccess.md` | Azure AD は **Microsoft Entra ID へ改称**されたため、旧製品名を含まない側を採用 |
| Azure Managed ID | `MS_AzureManagedID.md` | `MS_AzureManagedIdentity.md` | 元ページ名（`Azure Managed ID`）に一致する側を採用 |

　 取り込んだ固有記述は次のとおり。

　 `MS_AzureConditionalAccess.md`: [LoA](MS_LoA) / ゼロ トラストとの関係、\
　 **NIST SP 800-63B における SMS / 音声通話の「制限付き」扱い**、\
　 **MFA 疲労攻撃と番号一致（Number Matching）**、\
　 **break-glass アカウントは 2 つ用意しオフライン保管する**という運用、\
　 **複数ポリシーは AND で合成され、ブロックが常に優先される**という規則、\
　 および本 Wiki 内の関連ページへのリンク。
　 `MS_AzureManagedID.md`: [仮想アカウント](MS_VirtualAccount) / [gMSA](MS_gMSA) との対比、\
　 **IMDS に対する SSRF 対策の具体策**（`Metadata: true` 必須・リダイレクト不可、\
　 外部入力 URL を取得しない設計、[RBAC](MS_RBAC) は最小限）、\
　 および本 Wiki 内の関連ページへのリンク。

### フェーズ95（10ページ）

配置先: `techinfoofmicrosofttech/migration/`

「移行・マイグレーション」配下の見積もり・方式系と、\
「各種、技術毎の移行性」からリンクされるプラットフォーム移行系を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 移行性評価作業の作業内容 | [`MS_MigratabilityAssessmentTasks.md`](MS_MigratabilityAssessmentTasks) | `migration/` | 2026-01-16 |
| 移行時のテスト工程の工数 | [`MS_MigrationTestEffort.md`](MS_MigrationTestEffort) | `migration/` | 2026-01-15 |
| サーバ更改（バージョン・アップ移行） | [`MS_ServerReplacement.md`](MS_ServerReplacement) | `migration/` | 2026-01-15 |
| OSバージョンアップ時のプロダクトの対応 | [`MS_OSUpgradeProductSupport.md`](MS_OSUpgradeProductSupport) | `migration/` | 2026-01-15 |
| ターミナルサービス系への移行 | [`MS_MigrationToTerminalServices.md`](MS_MigrationToTerminalServices) | `migration/` | 2026-01-15 |
| シェル（スクリプト）の移行 | [`MS_ShellScriptMigration.md`](MS_ShellScriptMigration) | `migration/` | 2026-01-15 |
| P2V | [`MS_P2V.md`](MS_P2V) | `migration/` | 2026-01-15 |
| サポート切れOSの延命処置 | [`MS_EOLOSWorkaround.md`](MS_EOLOSWorkaround) | `migration/` | 2026-01-15 |
| Windows, IE移行 | [`MS_WindowsAndIEMigration.md`](MS_WindowsAndIEMigration) | `migration/` | 2026-01-15 |
| IEバージョンアップ情報 | [`MS_IEUpgradeInfo.md`](MS_IEUpgradeInfo) | `migration/` | 2025-12-10 |

※ 添付ファイル（図以外）

| 移行先ファイル | 添付ファイル |
| --- | --- |
| `MS_ServerReplacement.md` | `MS_ServerReplacement_機能・役割（2003→2008R2）.xlsx`（42,574 B） |

※ 正誤・補足の主なもの。

　 `MS_MigratabilityAssessmentTasks.md`: 「ビルト」→「ビルド」を修正。\
　 段階的に進める 4 段階が**見積もりの確度が上がっていく順**でもあること、\
　 **3RD パーティ製コンポーネントの棚卸しを最優先で行う**べき理由を補足。
　 `MS_MigrationTestEffort.md`: 「前提条件下」のリンク先が\
　 **工数比率を定義している[移行見積もりの概要](MS_MigrationEstimationOverview)**であるため張り替え。\
　 本文中の「CL」が**チェック リスト**の略であることを明記し、\
　 移行案件では**入出力が変わらない**性質から回帰テスト（差分比較）が効く点を補足。
　 `MS_ServerReplacement.md`: 「エスクポート」→「エクスポート」を修正。\
　 「ストコン」が**ストレート・コンバージョン**の略であることを明記。\
　 元ページが「ウォッチできてません」としていた **2008 以降の変更点**\
　 （Server Core、Nano Server、**TLS 1.0/1.1 の既定無効化による接続断**、SMB 署名）と、\
　 **インプレースは 2 世代先まで**という制約、\
　 `netsh advfirewall` → **NetSecurity モジュール**、\
　 `Get-WmiObject` → **`Get-CimInstance`**（PowerShell 7 で前者は削除）を補足。
　 `MS_OSUpgradeProductSupport.md`: **Microsoft 365 Apps はサポート対象 Windows が動的に定義される**ため、\
　 永続ライセンス版と対応関係が逆向きになる点、\
　 DB クライアントの動作保証が **3 次元の組み合わせ**になるため探し難い構造を補足。
　 `MS_MigrationToTerminalServices.md`: **リモート デスクトップ サービス（RDS）**への改称を追記。\
　 **固定パスの作業ファイルが全ユーザで衝突する**という定番の罠、\
　 `Global\` は**サーバ全体で 1 インスタンスに制限したい場合のみ**であること\
　 （一律に付けると 1 人しか起動できなくなる）、\
　 画面転送では帯域だけでなく**遅延**が効く点を補足。
　 `MS_ShellScriptMigration.md`: 「同じ用に」→「同じ様に」を修正。\
　 **Windows PowerShell 5.1 と PowerShell 7 は別物**であること、\
　 一括変換ツールが無いため**外側から段階的に置き換える**方針が採れることを補足。
　 `MS_P2V.md`: **SCVMM の P2V 機能は System Center 2016 以降で削除**されており、\
　 現在は Disk2VHD または **Azure Migrate** になることを明記。\
　 P2V が[リホスト](MS_MigrationAndConversionMethods)に相当し\
　 **サポート切れ OS の問題は解決しない**こと、\
　 起動時の `INACCESSIBLE_BOOT_DEVICE` などの後始末を補足。
　 `MS_EOLOSWorkaround.md`: 「最近」が **XP / Server 2003 の EOL 時点**であることを明記。\
　 カスタムサポートがその後 **ESU として制度化**されたこと（年ごとに価格が上がる、最長 3 年）、\
　 ネットワーク分離では**持ち込み媒体経由の感染**を防げないことを補足。
　 `MS_WindowsAndIEMigration.md`: リンクの `www.atmark-it.co.jp` → `www.atmarkit.co.jp` を修正。\
　 OS ごとに 4 本あった Windows ヘルプの URL はフラグメント違いの同一ページのため 1 本に集約。\
　 **.NET Framework 4.8 / 4.8.1 が最終**で確認軸が「OS が対応しているか」から\
　 「**ランタイム自体がサポート期間内か**」へ移ったこと、\
　 **VB6 ランタイムは現在もサポートされる**（詰まるのは 3RD パーティ製 OCX）ことを補足。
　 `MS_IEUpgradeInfo.md`: **IE11 デスクトップ アプリは 2022 年 6 月 15 日に提供終了**という\
　 現在地を冒頭に明記したうえで、当時の互換性問題の事例集として保持した。\
　 「2022 年 6 月 16 日」は米国時間 6 月 15 日である旨、「使用た場合」→「使用した場合」を修正。\
　 **互換モード / ドキュメント・モード / ブラウザ・モードの違い**を表で整理。\
　 著者が「案外、IE が discon にならないかも」と述べた予想は外れたが、\
　 **LTS なブラウザの需要は IE モードとして残った**という読み方を追記。\
　 ASP.NET が IE10 を認識しなかった件は\
　 **バージョン番号を正規表現で判定していた**ことに起因し、\
　 後年の Chrome / Firefox のバージョン 100 問題と同型であることを補足。\
　 `showModalDialog` の代替（`<dialog>` + `showModal()`）、\
　 **WebBrowser コントロール（MSHTML）は IE 提供終了後も動作する**が\
　 WebView2 への置き換えが推奨されること、\
　 完全移行時に grep で拾える IE 依存の一覧を追記。

### フェーズ96（10ページ）

配置先: `techinfoofmicrosofttech/migration/`、\
`techinfoofmicrosofttech/officeandclericaltopics/`

プロダクト別のバージョンアップ／移行系と、そこから連なる Office / EUC 系を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| VB6の保守 | [`MS_VB6Maintenance.md`](MS_VB6Maintenance) | `migration/` | 2026-01-15 |
| VBA移行 | [`MS_VBAMigration.md`](MS_VBAMigration) | `migration/` | 2026-01-15 |
| VC++バージョンアップ | [`MS_VCPlusPlusUpgrade.md`](MS_VCPlusPlusUpgrade) | `migration/` | 2026-01-15 |
| .NET Coreバージョンアップ | [`MS_DotNetCoreUpgrade.md`](MS_DotNetCoreUpgrade) | `migration/` | 2026-01-15 |
| Accessバージョンアップ | [`MS_AccessUpgrade.md`](MS_AccessUpgrade) | `migration/` | 2021-09-22 |
| VBAは何故、最強EUCツールなのか？ | [`MS_WhyVBAIsTheBestEUCTool.md`](MS_WhyVBAIsTheBestEUCTool) | `officeandclericaltopics/` | 2023-12-13 |
| Excelアドイン | [`MS_ExcelAddIn.md`](MS_ExcelAddIn) | `officeandclericaltopics/` | 2025-04-22 |
| Excel VBA | [`MS_ExcelVBA.md`](MS_ExcelVBA) | `officeandclericaltopics/` | 2020-02-28 |
| Excelをフロントエンドとして使う | [`MS_ExcelAsFrontend.md`](MS_ExcelAsFrontend) | `officeandclericaltopics/` | 2020-02-28 |
| Office Script | [`MS_OfficeScript.md`](MS_OfficeScript) | `officeandclericaltopics/` | 2025-04-18 |

※ 添付ファイルなし。

※ 正誤・補足の主なもの。

　 `MS_VB6Maintenance.md`: 「サードパティ製ミドル」→「サードパーティ製ミドル」、\
　 「VB6ラインタイム」→「VB6 ランタイム」、「合わせてた古いもの」→「合わせた古いもの」を修正。\
　 **VB6 ランタイムは Windows 11 / Server 2022 でも動作・サポートされる**一方、\
　 **VBScript は非推奨化され将来削除される**という別ライフサイクルであることを明記。\
　 保守が行き詰まるのは**ほぼ 3RD パーティ製 OCX / ActiveX** である点、\
　 `MSXML2.XMLHTTP` の HTTPS 通信は **OS の TLS 設定に依存する**ため\
　 VB6 側を変更していなくても疎通が落ちること、\
　 XP Mode / MED-V / App-V / ThinApp の現況と\
　 現在の代替（VDI、RDS、P2V、MSIX）を補足。\
　 IE 上でホストされる ActiveX の構成は、IE 提供終了により\
　 **保守ではなく移行の対象**である旨も追記。
　 `MS_VBAMigration.md`: 「64 ビット版fficeでも」→「64 ビット版 Office でも」を修正。\
　 **Microsoft 365 の新規インストールは 64bit 版が既定**となったため\
　 `PtrSafe` / `LongPtr` 対応が必須作業になること、\
　 **インターネット由来の Office ファイルのマクロが既定でブロック**されるため\
　 信頼できる場所またはデジタル署名が要ること、\
　 **Access Services の廃止**、**VBA は Microsoft 365 でも現役**だが\
　 Web 版では動かないことを補足。
　 `MS_VCPlusPlusUpgrade.md`: `CRT_SECURE_NO_WARNINGS` → `_CRT_SECURE_NO_WARNINGS`、\
　 ワトソン博士の実行ファイル名 `dtwtsn32` → `drwtsn32`、\
　 「新バージョンのラインタイム」→「ランタイム」、「DDLなどのプロジェクト」→「DLL」を修正。\
　 **VS 2015 で CRT が UCRT に再構成され、VS 2015〜2022 の再頒布は互換**であるため\
　 「CRT バージョンアップ ≒ 開発環境のバージョンアップ」の関係が緩和されたこと、\
　 ワトソン博士は **Windows Error Reporting に置き換わった**こと、\
　 **MFC の MBCS 廃止は撤回され現在も提供されている**こと、\
　 UNIX 移植の現在の選択肢（WSL、vcpkg）を補足。
　 `MS_DotNetCoreUpgrade.md`: **LTS 3 年 / STS 18 か月**というサポート体系のため\
　 .NET Framework と違い「動いているから触らない」が成立しないこと、\
　 **.NET Standard は .NET 5 での基盤統合により役割を終えた**こと、\
　 本ページが繰り返し指摘する `Startup.cs` の変更が\
　 **.NET 6 の Minimal Hosting で `Program.cs` に集約された**ことを補足。\
　 また、`IHostingEnvironment` の参考リンクが\
　 別サイトを指していたため当該 Issue の URL に修正した。
　 `MS_AccessUpgrade.md`: 本ページが前提とする\
　 **「SQL Server 側の OLE DB 廃止決定」は 2017 年に撤回**され\
　 MSOLEDBSQL として再提供されていること（ただし **ADP の廃止は撤回されていない**）、\
　 **Access Services は 2018 年に提供終了**しており\
　 「Access アプリへの変換」パスは現在選べないことを明記。\
　 リンクテーブル方式では ADP と**データ アクセス方式が変わる**ため\
　 ストアド プロシージャの扱いや性能面の作り直しが要る点を補足。
　 `MS_WhyVBAIsTheBestEUCTool.md`: 著者の言う「サンドボックス化」が\
　 **ビルドもデプロイも不要である**という意味であり、\
　 現代の EUC ツールが同じ条件をクラウド側で満たしていることを補足。\
　 一方でその手軽さが**マクロの既定ブロック**という統制につながった点も追記。
　 `MS_ExcelAddIn.md`: **VSTO が普及しなかった理由**を EUC の条件と対比して整理。\
　 「Node.js で開発するアドイン」は正しくは **Office アドイン（Office.js）**で、\
　 Node.js は開発時のツールチェーンであり実行環境ではないことを明記。\
　 **Office アドイン＝開発者向け、Office Script＝EUC 向け**という住み分けを補足。
　 `MS_ExcelVBA.md`: 元ページの節が見出しのみだったため、\
　 オートメーションの実務上の注意（`Select` を使わない、\
　 `Range` を配列で一括処理、`ScreenUpdating`）、\
　 ユーザー定義関数は**自セル以外を書き換えられない**こと、\
　 **LAMBDA 関数**という代替を補足。
　 `MS_ExcelAsFrontend.md`: **フォーム コントロールと ActiveX コントロールの違い**、\
　 スライサーが**テーブルに対しても使える**こと、\
　 現在は入力を Power Apps、出力を Power BI、取り込みを Power Query が\
　 分担する形になっていることを補足。
　 `MS_OfficeScript.md`: 元ページが「制限がある」とだけ述べていた点を、\
　 **ユーザーフォームが無い / `MsgBox` が無い / Excel 以外を操作できない /\
　 外部 API を直接叩けない / イベント駆動が弱い**と具体化。\
　 **スクリプトがブックの外（OneDrive）に保存される**ため\
　 VBA の「ファイル 1 つで完結する」性質とは配布の考え方が異なることを表で整理。

### フェーズ97（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/platform/virtualization/`、\
`techinfoofmicrosofttech/infrastructure/platform/`、\
`techinfoofmicrosofttech/infrastructure/windowsos/`

仮想化基盤（Hyper-V / System Center）と、Windows のシステム管理系を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| System Center | [`MS_SystemCenter.md`](MS_SystemCenter) | `infrastructure/platform/virtualization/` | 2021-04-16 |
| SCVMM 機能一覧 | [`MS_SCVMMFeatures.md`](MS_SCVMMFeatures) | `infrastructure/platform/virtualization/` | 2021-04-16 |
| Hyper-V ライブ・マイグレーション | [`MS_HyperVLiveMigration.md`](MS_HyperVLiveMigration) | `infrastructure/platform/virtualization/` | 2018-02-08 |
| Hyper-V 高可用性オプション | [`MS_HyperVHighAvailability.md`](MS_HyperVHighAvailability) | `infrastructure/platform/virtualization/` | 2020-10-20 |
| Hyper-V NICの推奨構成 | [`MS_HyperVNICConfig.md`](MS_HyperVNICConfig) | `infrastructure/platform/virtualization/` | 2017-03-27 |
| Nano Server | [`MS_NanoServer.md`](MS_NanoServer) | `infrastructure/platform/virtualization/` | 2020-04-12 |
| ローリング・アップグレード | [`MS_RollingUpgrade.md`](MS_RollingUpgrade) | `infrastructure/platform/` | 2017-10-06 |
| WSUS | [`MS_WSUS.md`](MS_WSUS) | `infrastructure/windowsos/` | 2020-03-11 |
| Windows 10のパッケージ・マネージャ | [`MS_WindowsPackageManager.md`](MS_WindowsPackageManager) | `infrastructure/windowsos/` | 2020-07-03 |
| Windows 自動パラメタとチューニング | [`MS_WindowsAutoTuning.md`](MS_WindowsAutoTuning) | `infrastructure/windowsos/` | 2019-02-19 |

※ 添付ファイル（図）

| 移行先ファイル | 図 |
| --- | --- |
| `MS_RollingUpgrade.md` | `MS_RollingUpgrade_1.png`（元: `RollingUpgrade.png`） |

※ 正誤・補足の主なもの。

　 `MS_SystemCenter.md`: 「バックアップなどのを行う」→「バックアップなどを行う」を修正。\
　 各製品に**対応するクラウド側サービス**（Intune、Azure Monitor、Azure Arc）を対置。\
　 **ネットワーク アクセス保護（NAP）は Windows Server 2016 で削除**済みである旨を追記。\
　 なお、元ページには `Tags:` 行が無かったため、\
　 同系ページに合わせて `インフラストラクチャ, Windows, 仮想化` を付与した。
　 `MS_SCVMMFeatures.md`: 「PxEブート」→ **PXE**、\
　 「VMMプロビジョニンング・ツール」→「プロビジョニング・ツール」、\
　 「WindwosPEイメージ」→「Windows PE イメージ」を修正。\
　 **セルフサービス ポータルは SCVMM 2012 R2 で廃止**済みである旨、\
　 **PRO は SCOM 必須・動的最適化は SCVMM 単体で動く**という違い、\
　 NVGRE の **Provider Address / Customer Address** がなぜ別プールなのか、\
　 「物理スイッチも含めた SDN」という予想が **Windows Server 2016 の SDN** として\
　 実現したことを補足。\
　 サービス・テンプレートの発想が現在の **IaC / コンテナ**に受け継がれた点、\
　 Azure Pack / App Controller の後継が **Azure Local / Azure Arc** である点も追記。\
　 なお、元ページには `Tags:` 行が無かったため、\
　 同系ページに合わせて `インフラストラクチャ, Windows, 仮想化` を付与した。
　 `MS_HyperVLiveMigration.md`: 「やり取りさせること機能」→「やり取りさせる機能」、\
　 「似て否なるもの」→「似て非なるもの」を修正。\
　 参考リンクの 1 回目・3 回目がどちらも「構築手順」となっていたため、\
　 1 回目を「仕組み」と補って区別した。\
　 フェイル・オーバとの違いが**計画的（無停止）か非計画的（再起動）か**である点、\
　 著者が指摘する **CSV の単一障害点は記憶域スペース ダイレクト（S2D）で解消**された点、\
　 **プロセッサ互換性モードはベンダをまたげない**点を補足。
　 `MS_HyperVHighAvailability.md`: 元ページのリンク `MIPO` は `MPIO` の誤記と思われるが、\
　 **どちらの名前のページも 3 サイトのダンプに実体が無い**ためリンクを外し、用語表記とした。\
　 著者が「？」を付けていた\
　 「ゲスト・クラスタの全ノードを異なるホストに配置する必要があるか」に対し、\
　 **非対応 VM（`AntiAffinityClassNames`）で自動制御できる**と回答を補足。\
　 **レプリカは HA ではなく DR**（非同期・手動フェイル・オーバ）であること、\
　 Exchange / SQL Server / AD DC がレプリカに向かない理由、\
　 iSCSI がチーミングではなく MPIO である理由、\
　 **`.BIN` ファイルは Windows Server 2016 以降では作られない**ことを補足。
　 `MS_HyperVNICConfig.md`: NIC を物理的に分ける前提が 1GbE 時代のものであり、\
　 現在は **SET で束ねて QoS で分ける Converged Network** が標準であることを補足。\
　 ライブ・マイグレーション用 NIC が帯域を使い切る性質と、\
　 転送方式（圧縮 / SMB Direct）についても追記。
　 `MS_NanoServer.md`: **バージョン 1709 以降、Nano Server はコンテナのベース イメージ専用**\
　 となり、インストール オプションとしては提供されなくなったことを明記。\
　 `nanoserver` / `servercore` / `windows` の**ベース イメージの選び分け**を表で整理。
　 `MS_RollingUpgrade.md`: 「"オン中"あっても」の脱字を「"オン中" であっても」と補った。\
　 元ページが概要と図のみだったため、\
　 **成立の条件**（N+1 では足りない場合がある）、\
　 **混在期間の互換性**（DB スキーマは Expand and Contract で段階的に）、\
　 Windows 環境での例（**クラスターの OS ローリング アップグレード**、\
　 ライブ・マイグレーション、LB からの切り離し）を補足した。
　 `MS_WSUS.md`: 「調べたでメモ」→「調べたのでメモ」を修正。\
　 **2024 年 9 月に WSUS の非推奨が発表**され、後継が\
　 Windows Autopatch / Intune / Azure Update Manager である旨を明記。\
　 **配信の最適化（Delivery Optimization）** による負荷軽減、\
　 **WID の肥大化とクリーンアップ運用**、\
　 オフライン構成では**オンライン側と設定を揃える**必要がある点、\
　 現在の自動化手段（PSWindowsUpdate、二重ホップの注意）を補足。
　 `MS_WindowsPackageManager.md`: **winget が「アプリ インストーラー」として標準搭載**され\
　 公式の主流になったこと（`winget configure` による宣言的な環境構築を含む）、\
　 **PackageManagement（OneGet）は事実上メンテナンス モード**であること、\
　 Scoop が**管理者権限不要でユーザー プロファイル配下に入れる**設計である理由、\
　 システム／アプリ層と言語／ライブラリ層を混同しないことを補足。
　 `MS_WindowsAutoTuning.md`: 「既定値のままでよい」という結論が\
　 [Windows OSの設計思想](MS_WindowsOSDesignPhilosophy)から導かれること、\
　 「古いガイドラインが害になる」実例（**TCP 受信ウィンドウの自動チューニング**、\
　 ページ ファイルの経験則、**メタベースは IIS 7.0 で `applicationHost.config` に置換**）を補足。

※ 台帳の整理（フェーズ95〜97 に付随して実施）

- **TODO.md の重複予約を解消**した。\
  「Excel ピボット・テーブル、ピボット・グラフ」に\
  `MS_ExcelPivot.md` と `MS_ExcelPivotTable.md` の**2 つの予約が併存**していたため、\
  参照箇所が多い `MS_ExcelPivotTable.md` に一本化し、\
  `MS_SSAS.md` のプレースホルダを張り替えた（そのままでは 1 ページが 2 ファイルに分かれる状態だった）。

- **TODO.md の「元ページ名」がダンプに存在しない予約 7 件を修正**した。\
  いずれも実体はダンプに存在し、記録側の名前だけが違っていた\
  （元 Wiki 側の表記ゆれ・誤記を含む）。

| 記録されていた名前 | ダンプ上の実際の名前 | 予約ファイル名 |
| --- | --- | --- |
| Bash（Bourne-Again Shell） | Bash | `MS_Bash.md` |
| XSS対策 | XSS対策の実装方針 | `MS_XSSCountermeasures.md` |
| SQLインジェクション対策 | SQLインジェクション対策の実装方針 | `MS_SQLInjectionCountermeasures.md` |
| クライアント・アクセス・ライセンス（CAL） | CAL | `MS_CAL.md` |
| .NET On Raspbian | .NET On Rasbian | `MS_DotNetOnRaspbian.md` |
| Mono On Raspbian | Mono On Rasbian | `MS_MonoOnRaspbian.md` |
| 自習書シリーズとステップ バイ ステップ評価ガイド | 自習書シリーズとテップ バイ ステップ評価ガイド | `MS_SelfStudyGuides.md` |

　 あわせて、「.NET Core On Raspbian」の予約行を削除した\
　 （同一ファイル `MS_DotNetCoreOnRaspbian.md` に対して\
　 正しい名前「.NET Core On Rasbian」の行が既に存在したため）。

- **元 Wiki 側でリンクのみ存在していた 4 件**を、\
  下の「元 Wiki 側のリンク切れ（移行対象外）」相当の扱いに変更した（TODO.md 側で管理）。\
  いずれも 3 サイトのダンプいずれにも実体が無いことを確認済み。

| 元ページ名 | 参照元での処理 |
| --- | --- |
| OAuth 2.0 Pushed Authorization Requests (PAR) | `MS_FAPI.md`（2 箇所）/ `MS_FAPIPart2.md` / `MS_JWTAndOAuth2.md` のリンクを注記に変更し、**RFC 9126** を補記 |
| OAuth 2.0 Rich Authorization Requests (RAR) | `MS_JWTAndOAuth2.md` のリンクを注記に変更し、**RFC 9396** を補記 |
| Win32 | `MS_UIAutomation.md` のリンクを注記に変更（[GDI](MS_GDI) で描画するネイティブ Win32 API ベースの UI の意） |
| 便利ツール | `MS_ToolsIndex.md` のリンクを注記に変更 |

### 「元の更新日」列の再導出（57 行）

本表の「元の更新日」は、冒頭に定義したとおり\
**PukiWiki ダンプ（`_dump/`）上のページ更新日時**であり、更新チェックの基準になる。\
しかし、**日付付き 960 行のうち 57 行**がダンプの値と食い違っていたため、\
**ダンプから再導出して置き換えた**（日付セルのみを書き換え、\
元ページ名・移行先ファイル・配置先は変更していない）。

食い違いは全体に散っておらず、**次の 7 フェーズに集中**していた。

| フェーズ | 不一致 / 当該フェーズの行数 |
| --- | --- |
| 56 | 10 / 10 |
| 57 | 6 / 10 |
| 84 | 9 / 10 |
| 85 | 8 / 10 |
| 89 | 4 / 6 |
| 90 | 10 / 12 |
| 91 | 10 / 12 |

他の約 90 フェーズ・約 900 行はすべて一致していた。\
また、これらのフェーズ内では**複数ページに同一の日付が使い回されていた**\
（例：フェーズ56 の「Jenkins」「GitLab」「クラウド・インフラ自動化」が\
いずれも `2021-05-24` だが、ダンプ上は 2018-07-31 / 2024-06-04 / 2020-06-30 とすべて異なる）。

記載値がページ本文中の日付や `backup/`（PukiWiki の旧版）の日付に\
由来する可能性も確認したが、**いずれにも一致しなかった（0 / 57）**。\
したがって、当該フェーズでは**ファイル単位でダンプの更新日時を読まず、\
クラスタ単位で日付を推測して記録していた**と判断した。

系統的なオフセットではないため一括補正はできず、\
57 行を個別にダンプの値で再導出している。\
再導出後、**日付付き 960 行の不一致は 0 件**（残る 2 行は\
元ページ名の表記ゆれのため突合対象外。後述の「Intelligent Tracking Prevention (ITP)」と\
MSB4019 の行）。

**再導出した 57 行**（差の大きい順）

| 元ページ名 | 移行先ファイル | 旧（記載） | 新（ダンプ） |
| --- | --- | --- | --- |
| VB6→VB.NET移行 FAQ | `MS_VB6ToVBNETFAQ.md` | 2017-03-27 | 2026-01-15 |
| Visual Studio CodeによるSPA開発 | `MS_VSCodeSPADevelopment.md` | 2019-08-08 | 2026-06-10 |
| Visual Studio App Center | `MS_VisualStudioAppCenter.md` | 2019-12-19 | 2026-06-10 |
| Windows Desktop Packsへの移行 | `MS_MigrationToWindowsDesktopPacks.md` | 2020-12-08 | 2026-01-15 |
| ASP.NET Core React.jsテンプレート | `MS_ASPNETCoreReactTemplate.md` | 2026-06-10 | 2021-05-27 |
| ASP.NET Core React+Reduxテンプレート | `MS_ASPNETCoreReactReduxTemplate.md` | 2026-06-10 | 2021-05-27 |
| ASP.NET Core Angularテンプレート | `MS_ASPNETCoreAngularTemplate.md` | 2026-06-10 | 2021-05-27 |
| .NET Micro Framework | `MS_DotNetMicroFramework.md` | 2017-08-07 | 2021-06-23 |
| OWIN化手順 | `MS_OWINMigrationSteps.md` | 2018-04-26 | 2021-07-08 |
| WPFのコントロール | `MS_WPFControls.md` | 2020-04-20 | 2017-03-12 |
| WPFのアーキテクチャ | `MS_WPFArchitecture.md` | 2020-04-20 | 2017-03-12 |
| GitLab | `MS_GitLab.md` | 2021-05-24 | 2024-06-04 |
| ASP.NET の BundleConfig | `MS_ASPNETBundleConfig.md` | 2018-04-25 | 2021-03-31 |
| ASP.NET Web Forms の Modernization | `MS_ASPNETWebFormsModernization.md` | 2018-04-25 | 2021-03-31 |
| ASP.NET MVC の Modernization | `MS_ASPNETMVCModernization.md` | 2018-04-25 | 2021-03-31 |
| XAMLの書き方（１） | `MS_XAMLWriting1.md` | 2020-04-20 | 2017-05-28 |
| Jenkins | `MS_Jenkins.md` | 2021-05-24 | 2018-07-31 |
| Gridのヘッダ固定方法 | `MS_GridHeaderFix.md` | 2017-03-27 | 2020-01-07 |
| GridViewとjQGrid | `MS_GridViewAndjQGrid.md` | 2017-03-27 | 2020-01-07 |
| Visual Studio＋Monaca | `MS_VSMonaca.md` | 2017-08-07 | 2020-02-21 |
| TinyCLR OS | `MS_TinyCLROS.md` | 2017-08-07 | 2019-10-29 |
| OpenCover | `MS_OpenCover.md` | 2018-01-16 | 2020-02-12 |
| NUnit | `MS_NUnit.md` | 2018-01-16 | 2020-02-12 |
| Jmeterによる可変値の追跡 | `MS_JMeterVariableTracking.md` | 2020-04-19 | 2018-04-03 |
| JavaScript | `MS_JavaScript.md` | 2018-11-27 | 2020-11-16 |
| Visual Studio＋Apache Cordova | `MS_VSApacheCordova.md` | 2020-02-21 | 2022-01-14 |
| ASP.NET の RouteConfig | `MS_ASPNETRouteConfig.md` | 2018-04-25 | 2020-02-10 |
| Jmeterの正規表現 | `MS_JMeterRegex.md` | 2020-04-19 | 2018-07-10 |
| XAMLの書き方（２） | `MS_XAMLWriting2.md` | 2020-04-20 | 2021-06-11 |
| RPA (Robotic Process Automation) | `MS_RPA.md` | 2021-05-19 | 2022-06-15 |
| Spa Services | `MS_SpaServices.md` | 2019-09-04 | 2018-08-29 |
| TypeScript | `MS_TypeScript.md` | 2019-01-05 | 2019-12-13 |
| クラウド・インフラ自動化 | `MS_CloudInfraAutomation.md` | 2021-05-24 | 2020-06-30 |
| Jmeterによる3層C/Sの負荷テスト | `MS_JMeter3TierLoadTest.md` | 2020-05-15 | 2021-03-16 |
| SVN vs Git vs TFS | `MS_SVNvsGitvsTFS.md` | 2019-05-30 | 2018-07-31 |
| Visual Studio for Mac | `MS_VisualStudioForMac.md` | 2021-06-15 | 2020-09-02 |
| Xamarin Studio | `MS_XamarinStudio.md` | 2021-05-19 | 2020-09-04 |
| ネットワーク脆弱性対策 | `MS_NetworkVulnerabilityCountermeasures.md` | 2020-06-10 | 2021-02-11 |
| ASP.NET のプロジェクト・テンプレートの変遷 | `MS_ASPNETTemplateHistory.md` | 2018-04-26 | 2018-12-07 |
| Mono Develop | `MS_MonoDevelop.md` | 2021-04-14 | 2020-09-02 |
| ASP.NET MVCでDataTableを使用する。 | `MS_ASPNETMVCDataTable.md` | 2018-01-16 | 2018-07-20 |
| ビルド | `MS_Build.md` | 2020-02-27 | 2019-09-05 |
| React Native for Windows | `MS_ReactNativeForWindows.md` | 2020-12-08 | 2021-05-24 |
| *.aspx.designer.cs(vb)を生成する方法 | `MS_ASPXDesignerGeneration.md` | 2021-06-15 | 2021-11-17 |
| Dart・Flutter for Visual Studio Code | `MS_DartFlutterForVSCode.md` | 2026-01-13 | 2026-06-10 |
| ASP.NET＋クライアント証明書 | `MS_ASPNETClientCert.md` | 2021-08-25 | 2021-05-10 |
| Jmeterのインストール | `MS_JMeterInstallation.md` | 2020-05-15 | 2020-02-21 |
| Express関連 | `MS_VisualStudioExpress.md` | 2025-06-09 | 2025-08-21 |
| Node Services | `MS_NodeServices.md` | 2019-09-04 | 2019-11-08 |
| StyelCop | `MS_StyleCop.md` | 2018-01-16 | 2018-03-15 |
| FxCop | `MS_FxCop.md` | 2018-01-16 | 2018-03-15 |
| .NETコントロールのカスタマイズ方法 | `MS_DotNetControlCustomization.md` | 2019-04-04 | 2019-05-07 |
| ASP.NET MVCのWebGrid | `MS_ASPNETMVCWebGrid.md` | 2017-03-27 | 2017-02-27 |
| .NET4におけるサンドボックス化API | `MS_DotNet4Sandbox.md` | 2017-03-27 | 2017-02-27 |
| Webアプリケーション脆弱性対策 | `MS_WebAppVulnerabilityCountermeasures.md` | 2021-01-19 | 2021-02-11 |
| Visual Studio Kubernetes Tools | `MS_VSKubernetesTools.md` | 2026-07-09 | 2026-07-12 |
| GitHub Copilot Coding Agent | `MS_GitHubCopilotCodingAgent.md` | 2026-07-13 | 2026-07-14 |

### フェーズ98（10ページ）

配置先: `techinfoofmicrosofttech/officeandclericaltopics/`、\
`techinfoofmicrosofttech/`（ルート）、\
`techinfoofmicrosofttech/infrastructure/platform/`

Power Platform / Dynamics / Office サーバ製品（SharePoint・Exchange）を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Microsoft Power Platform | [`MS_PowerPlatform.md`](MS_PowerPlatform) | `officeandclericaltopics/` | 2025-03-21 |
| Power Apps | [`MS_PowerApps.md`](MS_PowerApps) | `officeandclericaltopics/` | 2022-03-01 |
| Microsoft Power Automate | [`MS_PowerAutomate.md`](MS_PowerAutomate) | `officeandclericaltopics/` | 2024-12-17 |
| Dynamics | [`MS_Dynamics.md`](MS_Dynamics) | `techinfoofmicrosofttech/` | 2017-04-24 |
| Dynamics CRM | [`MS_DynamicsCRM.md`](MS_DynamicsCRM) | `techinfoofmicrosofttech/` | 2017-03-27 |
| Dynamics AX | [`MS_DynamicsAX.md`](MS_DynamicsAX) | `techinfoofmicrosofttech/` | 2017-03-01 |
| SharePoint | [`MS_SharePoint.md`](MS_SharePoint) | `infrastructure/platform/` | 2021-04-16 |
| Microsoft SharePoint Online | [`MS_SharePointOnline.md`](MS_SharePointOnline) | `officeandclericaltopics/` | 2024-12-17 |
| Exchange | [`MS_Exchange.md`](MS_Exchange) | `infrastructure/platform/` | 2024-12-17 |
| Microsoft Exchange Online | [`MS_ExchangeOnline.md`](MS_ExchangeOnline) | `officeandclericaltopics/` | 2024-12-17 |

※ 添付ファイルなし。

※ 正誤・補足の主なもの。

　 `MS_PowerPlatform.md`: Microsoft Docs へのリンクが\
　 `…/common-data-service/data-` と途中で切れていたため修正。\
　 **Common Data Service は Dataverse に改称**、\
　 **Power Virtual Agents は Copilot Studio に統合・改称**、\
　 **Power Apps Community Plan は開発者プランに置き換わった**ことを補足。\
　 著者の「入力 → 加工 → 出力」というパイプラインの見立てが、\
　 [Excelをフロントエンドとして使う](MS_ExcelAsFrontend)の\
　 「入力は Power Apps、出力は Power BI」という分担と同じ構図である点も追記。
　 `MS_PowerApps.md`: 「キャンパス・アプリ」→**キャンバス アプリ**、\
　 `Power Fx（ローコード言語` の閉じ括弧の欠落、`SharePoint on-line` の表記を修正。\
　 **キャンバス アプリとモデル駆動型アプリの選び分け**を表で整理。\
　 著者の「SI とは競合しない」という見立てはおおむね当たったが、\
　 部門内製の増加により**野良アプリの統制**という新しい課題が生まれ、\
　 Managed Environments などが追加された点を補足。\
　 拡張ポイント（プラグイン / Web API / SDK / **PCF**）の現況も追記。
　 `MS_PowerAutomate.md`: 見出し「フロー（トリガー、アクション、コネクタ」の\
　 閉じ括弧の欠落、「デクストップ・フロー」→「デスクトップ・フロー」を修正。\
　 `powerautomate.microsoft.com/` と `ja-jp/` が改行で分断されていた URL を結合。\
　 **Microsoft Flow → Power Automate への改称**と\
　 **UI フロー → Power Automate for desktop** の経緯、\
　 実装上の注意（ポーリング トリガ、`Apply to each` の逐次実行、エラー時の分岐）、\
　 **API があるならクラウド フロー**という使い分けを補足。\
　 大量のテンプレート一覧は**当時のスナップショット**である旨を明記したうえで保持し、\
　 実際に多いのが**通知・承認・転記**の 3 パターンであることを追記。
　 `MS_Dynamics.md`: **Dynamics 365 への統合**に伴う製品名の対応表を追加。\
　 なお、元ページには `Tags:` 行が無かったため、\
　 元 Wiki のタグ語彙にある `ビジネス・アプリケーション` を付与した。
　 `MS_DynamicsCRM.md`: **機能別アプリ（Sales / Customer Service 等）への分割**と\
　 **エンティティ → テーブル**という用語変更を明記。\
　 著者が挙げる「厳密なプロセスを規定しない」「ゆるいトランザクション」が\
　 **ERP との性格の違い**を表しており、\
　 整合性をアプリ側で担保しない前提であることを補足。\
　 「フィード（Yammer）」の Yammer が **Viva Engage** に改称された旨も追記。
　 `MS_DynamicsAX.md`: 元ページは概要が空だったため、\
　 ERP としての位置づけ（旧称 Axapta、X++ と AOT、\
　 **Dynamics 365 Finance / Supply Chain Management への分割**）を補い、\
　 [Dynamics CRM](MS_DynamicsCRM) との設計思想の違いを表で整理した。\
　 なお、元ページには `Tags:` 行が無かったため、`ビジネス・アプリケーション` を付与した。
　 `MS_SharePoint.md`: **SharePoint Designer の提供終了**と\
　 ワークフローの [Power Automate](MS_PowerAutomate) への移行、\
　 **サブ サイト階層は非推奨となりフラット + ハブ サイトが推奨**であること、\
　 「サイト コレクションは 1 つのコンテンツ DB に収まる」制約が\
　 **容量設計の上限**を意味することを補足。
　 `MS_SharePointOnline.md`: 元ページは概要の一文のみで詳細・参考が空だったため、\
　 オンプレミス版との差分を表で整理し、\
　 **Teams / OneDrive / Lists の実体が SharePoint である**という関係、\
　 移行時にツールでは移せない範囲（**サーバ サイド コード、サブ サイト階層、\
　 SharePoint Designer ワークフロー**）を補足した。
　 `MS_Exchange.md`: **Exchange Server 2016 / 2019 は 2025 年 10 月にサポート終了**、\
　 後継は Subscription Edition であること、\
　 オンプレミス版は**インターネットに公開される認証入口**を持つため\
　 更新適用が特に重要であること、ハイブリッド構成という中間形態を補足。\
　 なお、元ページには `Tags:` 行が無かったため、\
　 同じ「プロダクト」配下の [SharePoint](MS_SharePoint) に合わせて\
　 `インフラストラクチャ` を付与した。
　 `MS_ExchangeOnline.md`: 本ページが扱う **SMTP AUTH の Basic 認証廃止**について、\
　 影響が出るのが**業務システムからの自動メール送信**（帳票配信、\
　 バッチ通知、監視アラート）であり、\
　 [サーバ更改（バージョン・アップ移行）](MS_ServerReplacement)の\
　 「既定値の変更による障害」と同じ構図である点を補足。\
　 洗い出しに **SMTP AUTH クライアント送信レポート**が使えること、\
　 選択肢（MSAL で OAuth2 / Microsoft Graph / Azure Communication Services）の\
　 使い分けを表で整理し、**SMTP AUTH 自体の廃止ではない**ことを明記した。

### フェーズ99（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/platform/virtualization/`、\
`techinfoofmicrosofttech/infrastructure/platform/embedded/`、\
`techinfoofmicrosofttech/infrastructure/shell/`、\
`techinfoofmicrosofttech/programming/dotnetcore/`

コンテナ（Docker）と、クロスプラットフォームな実行環境（Raspbian / IoT / シェル）を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Visual Studio Code Docker extension | [`MS_VSCodeDockerExtension.md`](MS_VSCodeDockerExtension) | `infrastructure/platform/virtualization/` | 2020-06-04 |
| .NET CoreのDockerfile | [`MS_DotNetCoreDockerfile.md`](MS_DotNetCoreDockerfile) | `programming/dotnetcore/` | 2026-05-26 |
| Docker for Windowsのネットワーク設定 | [`MS_DockerForWindowsNetwork.md`](MS_DockerForWindowsNetwork) | `infrastructure/platform/virtualization/` | 2020-08-06 |
| Server Core | [`MS_ServerCore.md`](MS_ServerCore) | `infrastructure/platform/virtualization/` | 2020-04-12 |
| Bash | [`MS_Bash.md`](MS_Bash) | `infrastructure/shell/` | 2026-05-13 |
| Python on Windows | [`MS_PythonOnWindows.md`](MS_PythonOnWindows) | `infrastructure/shell/` | 2025-07-20 |
| .NET Core On Rasbian | [`MS_DotNetCoreOnRaspbian.md`](MS_DotNetCoreOnRaspbian) | `infrastructure/platform/embedded/` | 2021-05-17 |
| .NET On Rasbian | [`MS_DotNetOnRaspbian.md`](MS_DotNetOnRaspbian) | `infrastructure/platform/embedded/` | 2021-04-15 |
| Mono On Rasbian | [`MS_MonoOnRaspbian.md`](MS_MonoOnRaspbian) | `infrastructure/platform/embedded/` | 2021-04-14 |
| Windows 10 IoT | [`MS_Windows10IoT.md`](MS_Windows10IoT) | `infrastructure/platform/embedded/` | 2021-06-30 |

※ 添付ファイル（図）

| 移行先ファイル | 図 |
| --- | --- |
| `MS_DotNetCoreDockerfile.md` | `MS_DotNetCoreDockerfile_1.png`（元: `hoge.png`） |

※ ファイル名について。元 Wiki のページ名「Rasbian」は\
　 「Raspbian」（Raspberry + Debian）の綴りが正しいため、\
　 **ページ名・見出しは元表記のまま**とし、\
　 移行先ファイル名のみ正しい綴りに合わせた\
　 （`MS_DotNetOnRaspbian.md` / `MS_MonoOnRaspbian.md` / `MS_DotNetCoreOnRaspbian.md`）。\
　 これはフェーズ86 の [Windows 10 IoT Core](MS_Windows10IoTCore) で予約した方針の踏襲である。

※ 正誤・補足の主なもの。

　 `MS_VSCodeDockerExtension.md`: 著者が「何が何だか解らない」として\
　 「恐らく Remote - Containers がソレ」と推測していた点について、\
　 **実際には 2 つの別々の拡張機能である**ことを表で整理した\
　 （`ms-azuretools.vscode-docker`（Docker を操作する。現 Container Tools）と\
　 `ms-vscode-remote.remote-containers`（コンテナの中で開発する。現 Dev Containers））。\
　 本ページの参考リンクはすべて前者を指す。\
　 Dev Containers の要点（`devcontainer.json` により**開発環境をコードとして共有**）と、\
　 著者の「Docker を素で触れるようにしておいたほうが良い」が現在も有効である旨を補足。
　 `MS_DotNetCoreDockerfile.md`: 「各バーション」→「各バージョン」を修正。\
　 GitHub の既定ブランチ変更（`master` → `main`）に伴いリンクを修正。\
　 **.NET 5 以降イメージ名から `core` が外れた**こと、\
　 `.csproj` を先に COPY する書き方が**レイヤー キャッシュのための定石**であることを補足。\
　 著者が実験で突き止めた「開発用 Dockerfile の `build` / `publish` は\
　 F5 実行では通らない」という結論は **Visual Studio の Fast Mode** の挙動として正しいが、\
　 **Release 構成や Fast Mode 無効時には全ステージがビルドされる**ため、\
　 削るなら開発専用と割り切るべき旨を注意として追記した。
　 `MS_DockerForWindowsNetwork.md`: 本ページが **Hyper-V バックエンド**\
　 （`MobyLinuxVM` / `DockerNAT`）を前提としていることを冒頭に明記し、\
　 **現行の WSL 2 バックエンドでの構成**を末尾に表で追加した。\
　 コンテナ間通信はホスト経由ではなく\
　 **ユーザー定義ネットワーク（コンテナ名で名前解決）**を使うのが現在の方法であること、\
　 著者が最後にたどり着いた `host.docker.internal` が現在の推奨だが\
　 **Docker Desktop 限定**である点を補足。
　 `MS_ServerCore.md`: 元ページはコンテナ用 OS としての側面のみだったため、\
　 **Windows Server のインストール オプション**というもう 1 つの側面\
　 （2012 以降は既定。更新の再起動が減り、攻撃対象領域が小さい）を補い、\
　 [Nano Server](MS_NanoServer) との使い分け（**既存資産のコンテナ化には Server Core が必要**、\
　 ただし数 GB あり、ホストと Windows バージョンを揃える必要がある）を追記。
　 `MS_Bash.md`: macOS の既定シェルが **Catalina 以降 zsh に変更**された旨を修正。\
　 Windows で Bash が動く 4 つの経路（[WSL](MS_WSL) / Git Bash / Cygwin・MSYS2 / コンテナ）を\
　 区別する必要がある点と、WSL での躓きどころ\
　 （パス、**CRLF による `bash: \r: command not found`**、パーミッション、性能）を補足。
　 `MS_PythonOnWindows.md`: 「だたし」→「ただし」を修正。\
　 **Anaconda は一定規模以上の組織で商用利用が有償**である点、\
　 winget からのインストール、`py` ランチャーの具体的な使い方、\
　 PowerShell での `Activate.ps1` が**実行ポリシーでブロックされる**こと\
　 （`-Scope Process` で回避）、\
　 `pip` が Windows のプロキシ設定を見ない理由を補足。
　 `MS_DotNetOnRaspbian.md`: 「Mono が GUI、.NET Core が CUI」という役割分担が、\
　 **Mono の .NET への統合**と `System.Device.Gpio` 等の整備により\
　 **解消された**ことを明記（現在は .NET で統一してよい）。
　 `MS_MonoOnRaspbian.md`: 著者が「ナンチャッテ」「本域」と評した 2 方式について、\
　 前者（.NET Fx バイナリを Mono で実行）が\
　 **Windows Forms の非互換・P/Invoke・レジストリ依存**で詰まりやすく、\
　 後者（[Gtk Sharp](MS_GtkSharp)）は UI 書き直しになる代わりに安定する、\
　 というトレードオフを表で整理。現在の代替として **Avalonia UI** を挙げた。\
　 なお、参考リンクのうち「初級　後編」と「パーツサンプル集」は\
　 元ページで同一 URL が記載されており、どちらが正しいか判断できないため元のまま残した。
　 `MS_DotNetCoreOnRaspbian.md`: 「Raspberry Pi 4 に .NET 5 SDK を…」のリンクが\
　 直前の Qiita 記事と同一 URL だったため、ブログのトップ URL に置き換えた。\
　 **アーキテクチャ毎に Dockerfile を使い分ける**という試行錯誤は、\
　 現在は **Docker Buildx のマルチ アーキテクチャ ビルド**で一括して扱える旨、\
　 著者が「[OmniSharp](MS_OmniSharp) の ARM 対応待ち」としていた件は\
　 **C# 拡張の Roslyn 化により linux-arm64 で解消**したが\
　 **armv7 は依然対象外**であるため 64bit 版 OS が実質的な解決策である旨、\
　 `--privileged` は最小権限に絞れる旨を補足。\
　 また、**.NET 5 はサポート終了**しているため LTS を選ぶこと、\
　 現在のインストールは `dotnet-install.sh` / APT が使えることも追記。
　 `MS_Windows10IoT.md`: 3 つの OS のその後を表で整理した。\
　 **IoT Core は新規開発が終息**（Windows 11 IoT Core は提供されない）しており、\
　 残っているのは実質 **IoT Enterprise の系列のみ**である点を明記。\
　 小型ボードで .NET を動かす用途は\
　 現在 **Linux（Raspberry Pi OS）+ .NET** が現実的である旨を追記。

### フェーズ100（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/shell/`、\
`techinfoofmicrosofttech/infrastructure/windowsos/`

PowerShell 系（7 ページ）と、Windows OS の管理系（3 ページ）を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| PowerShell オブジェクトベースのシェル | [`MS_PowerShellObjectBasedShell.md`](MS_PowerShellObjectBasedShell) | `infrastructure/shell/` | 2022-02-21 |
| PowerShellのPS1ファイルの作成と実行 | [`MS_PowerShellPS1File.md`](MS_PowerShellPS1File) | `infrastructure/shell/` | 2020-05-18 |
| PowerShell プロバイダとドライブ | [`MS_PowerShellProvider.md`](MS_PowerShellProvider) | `infrastructure/shell/` | 2018-02-13 |
| PowerShell Cmdletの作り方 | [`MS_PowerShellCmdlet.md`](MS_PowerShellCmdlet) | `infrastructure/shell/` | 2018-02-13 |
| PowerShell Module vs Snapin | [`MS_PowerShellModuleVsSnapin.md`](MS_PowerShellModuleVsSnapin) | `infrastructure/shell/` | 2018-02-13 |
| PowerShell Core | [`MS_PowerShellCore.md`](MS_PowerShellCore) | `infrastructure/shell/` | 2020-03-21 |
| PowerShell ISE | [`MS_PowerShellISE.md`](MS_PowerShellISE) | `infrastructure/shell/` | 2018-01-29 |
| Windowsの帯域制御 | [`MS_WindowsBandwidthControl.md`](MS_WindowsBandwidthControl) | `infrastructure/windowsos/` | 2020-11-06 |
| セーフモードで起動 | [`MS_SafeMode.md`](MS_SafeMode) | `infrastructure/windowsos/` | 2020-04-13 |
| マイクロソフト管理コンソール（MMC） | [`MS_MMC.md`](MS_MMC) | `infrastructure/windowsos/` | 2021-06-28 |

※ 添付ファイルなし。

※ 正誤・補足の主なもの。

　 `MS_PowerShellObjectBasedShell.md`: 「Get-Memberコマンドレット調べる」の脱字、\
　 `sort-obejct` → `sort-object` を修正。\
　 テキストベースとオブジェクトベースの差が\
　 **「書式への依存」対「プロパティ名への依存」**として現れることを補足。\
　 **`Format-*` はパイプラインの終端に置く**（通した後のオブジェクトは別物になる）、\
　 `$dirs += $ret` は要素数が増えると重い（`List<T>` を使う）という実装上の注意も追記。\
　 著者の「Windows には強力なテキスト処理の CUI が無い」という指摘は、\
　 [WSL](MS_WSL) と [winget](MS_WindowsPackageManager) により状況が変わった旨も補足。
　 `MS_PowerShellProvider.md`: Microsoft Docs のリンクが移転していたため修正。\
　 プロバイダの設計思想（**すべてを階層的な名前空間として扱う**）により\
　 `Get-ChildItem` 等が対象を問わず使えること、\
　 `AD:` / `SQLSERVER:` は**追加モジュールが必要**であること、\
　 `New-PSDrive` はセッション内でのみ有効であることを補足。
　 `MS_PowerShellModuleVsSnapin.md`: **PowerShell 3.0 以降はモジュールの自動読み込み**が\
　 働くため明示的な `Import-Module` は必須ではないこと（それでも書く意味）、\
　 **Snapin がレジストリ登録を要するため配布性で Module に劣り廃止された**という\
　 経緯を表で整理。**5.1 では Snapin も動く**ため、\
　 古い製品の管理スクリプトが PowerShell 7 移行の障壁になる点も追記。\
　 PowerShell ギャラリーからの導入手順（`Install-Module -Scope CurrentUser`）も補足。
　 `MS_PowerShellCmdlet.md`: **`[CmdletBinding()]` を付けて Advanced Function にする**と\
　 `-Verbose` / `-WhatIf` 等の共通パラメーターが使えること、\
　 **承認された動詞**（`Get-Verb`）に従う命名規約、\
　 配布には `.psd1`（モジュール マニフェスト）を用意することを補足。\
　 PowerShell 実装と C# 実装の使い分けを表で整理し、\
　 C# 製 cmdlet は **.NET Standard 2.0 をターゲットにすると 5.1 と 7 の両方で動く**旨も追記。
　 `MS_PowerShellPS1File.md`: `powersehll` → `powershell`、`testt.txt` → `test.txt`、\
　 「スクリプトを終了しや後で」→「終了した後で」を修正。\
　 **実行ポリシーはセキュリティ境界ではない**（本ページの回避方法が成立することが傍証）\
　 という位置づけを明記し、実際の境界（署名、AppLocker、制約言語モード）を補足。\
　 `-Scope Process` と `-ExecutionPolicy Bypass -File` という\
　 影響の小さい方法、`RemoteSigned` が **Mark of the Web** で判定される仕組み\
　 （`Unblock-File`）を追記。\
　 変数スコープの要点が**「読み取りは親を辿るが、代入は常にローカルに新規作成される」**\
　 ことである点、`param` はファイルの先頭に置く必要がある点も補足。
　 `MS_PowerShellCore.md`: 元ページの詳細が空だったため、\
　 **Windows PowerShell 5.1 / PowerShell Core 6.x / PowerShell 7.x** の\
　 関係を表で整理した（7.0 で "Core" が外れたのは .NET と同じ流れ）。\
　 移行時の非互換（`Get-WmiObject` の削除、Snapin の廃止、\
　 **既定エンコーディングの UTF-8 化**、[PowerShell ISE](MS_PowerShellISE) が付属しない）と、\
　 **5.1 のまま使い続ける判断も現実的**である旨を補足。\
　 インストール手順の URL は製品名変更に伴い移転しているため修正した。
　 `MS_PowerShellISE.md`: 「WindowsWindows PowerShell」の重複、\
　 「Integrated Scripting Environmentnt」の誤記を修正。\
　 **ISE は機能追加が終了し、[PowerShell Core](MS_PowerShellCore) には付属しない**ため\
　 現在は [Visual Studio Code](MS_VisualStudioCode) が推奨である旨、\
　 ISE 固有の挙動（`$Host.Name`、コンソール専用 API が動かない）により\
　 **ISE で動いたのにタスク スケジューラで失敗する**事故が起こり得る点を補足。
　 `MS_WindowsBandwidthControl.md`: 帯域制御を**どのレイヤで行うか**（アプリ / OS 送信 / ネットワーク機器）を\
　 表で整理し、本ページの例が\
　 [PowerShell プロバイダとドライブ](MS_PowerShellProvider)の\
　 `IIS:` ドライブの実例になっている点を補足。\
　 元ページが「？？」としていた **PowerShell からの QoS 操作**\
　 （`Get-NetQosPolicy` / `New-NetQosPolicy`）を追記。\
　 なお、「TCP Monitor Plus」と「Traffic Management Controller」の\
　 アンカー（`#trafficcon` / `#tcpmon`）は入れ替わっている可能性があるが、\
　 確認できないため元の記載のまま残した。
　 `MS_SafeMode.md`: 著者の「セーフモードはあまり役に立たない」という評価が\
　 **「再現しなかった場合に得られる情報が少ない」**という性質によることを補足し、\
　 次に取るべき手段（**クリーン ブート**による二分探索、イベント ログ、\
　 [クラッシュ・ダンプ](MS_CrashDump)、`verifier.exe`）を追記。\
　 **Windows 8 以降［F8］は既定で無効**であるため、現在の起動方法も補足した。\
　 なお、元ページの冒頭のフッタ表記が他ページと異なる旧い形式\
　 （「Open棟梁Project - マイクロソフト系技術情報 Wiki」）だったが、\
　 他ページと同様に当該行は除去している。
　 `MS_MMC.md`: 著者の「Microsoft 純正品はクロス・プラットフォームを\
　 意識していないので MMC で開発されている」という指摘はその後\
　 **Windows Admin Center / Azure Portal / PowerShell** への移行という形で\
　 裏付けられた旨を補足（**MMC 自体は廃止されていない**）。\
　 元ページが見出しのみだった「証明書スナップイン」について、\
　 **ローカル コンピューターと現在のユーザーは別ストア**であること、\
　 **中間証明機関のチェーン欠落**が定番の障害であること、\
　 **秘密鍵のアクセス許可**をサービスの実行アカウントに与える必要があることを補い、\
　 主要な `.msc` の一覧と、リモート接続できる性質\
　 （[Server Core](MS_ServerCore) の管理に使う）も追記した。

※ 台帳の整理（フェーズ98〜100 に付随して実施）

- **新たに 11 件を予約**した。移行した 3 ページからリンクされているが、\
  まだ移行していないページ。

| 元ページ名 | 予約ファイル名 | リンク元 |
| --- | --- | --- |
| Dynamics CRM Online | `MS_DynamicsCRMOnline.md` | `MS_DynamicsCRM.md` |
| CRMのシステム要件と必須テクノロジ | `MS_CRMSystemRequirements.md` | `MS_DynamicsCRM.md` |
| CRMのインストールと構成 | `MS_CRMInstallation.md` | `MS_DynamicsCRM.md` |
| CRMの展開マネージャを使用した管理 | `MS_CRMDeploymentManager.md` | `MS_DynamicsCRM.md` |
| CRMのアップグレード（2011→2013） | `MS_CRMUpgrade2011To2013.md` | `MS_DynamicsCRM.md` |
| マーケティング・モジュール | `MS_CRMMarketingModule.md` | `MS_DynamicsCRM.md` |
| 営業モジュール | `MS_CRMSalesModule.md` | `MS_DynamicsCRM.md` |
| サービス・モジュール | `MS_CRMServiceModule.md` | `MS_DynamicsCRM.md` |
| 共通的なレコード | `MS_CRMCommonRecords.md` | `MS_DynamicsCRM.md` |
| 共通的な機能 | `MS_CRMCommonFeatures.md` | `MS_DynamicsCRM.md` |
| PuTTY | `MS_PuTTY.md` | `MS_DotNetCoreOnRaspbian.md` |

　 「マーケティング・モジュール」「営業モジュール」「サービス・モジュール」\
　 「共通的なレコード」「共通的な機能」は元ページ名が汎用的だが、\
　 いずれも [Dynamics CRM](MS_DynamicsCRM) の配下ページ\
　 （ダンプ上の「戻る」が Dynamics CRM）であることを確認したうえで、\
　 予約ファイル名に `CRM` を含めて識別できるようにした。

### フェーズ101（10ページ）

配置先: `techinfoofmicrosofttech/`（ルート）

[Dynamics CRM](MS_DynamicsCRM) の導入（要件・インストール・構成）系を移行した。\
フェーズ98で `MS_DynamicsCRM.md` に置いたプレースホルダのうち、導入関連を解消している。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| CRMのシステム要件と必須テクノロジ | [`MS_CRMSystemRequirements.md`](MS_CRMSystemRequirements) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRMのサーバ要件 | [`MS_CRMServerRequirements.md`](MS_CRMServerRequirements) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRMのクライアント要件 | [`MS_CRMClientRequirements.md`](MS_CRMClientRequirements) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRMのサポート・テクノロジ | [`MS_CRMSupportingTechnologies.md`](MS_CRMSupportingTechnologies) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRMのエディションとライセンス | [`MS_CRMEditionsAndLicensing.md`](MS_CRMEditionsAndLicensing) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRMのサーバ機能 | [`MS_CRMServerRoles.md`](MS_CRMServerRoles) | `techinfoofmicrosofttech/` | 2020-05-15 |
| CRMAppPool | [`MS_CRMAppPool.md`](MS_CRMAppPool) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRMのインストールと構成 | [`MS_CRMInstallation.md`](MS_CRMInstallation) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRMレポート拡張機能のインストール | [`MS_CRMReportingExtensions.md`](MS_CRMReportingExtensions) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRMの高可用性オプション | [`MS_CRMHighAvailability.md`](MS_CRMHighAvailability) | `techinfoofmicrosofttech/` | 2021-03-15 |

※ 添付ファイルなし。

※ 元ページには `Tags:` 行が無かったため、元 Wiki のタグ語彙にある\
　 `Dynamics CRM` を付与した（フェーズ101〜103の CRM 系ページに共通。\
　 例外は `MS_CRMIFD.md` で、内容に即して `認証基盤, クレームベース認証` とした）。\
　 この旨は `MS_CRMSystemRequirements.md` に移行メモとして記録している。

※ 正誤・補足の主なもの。

　 `MS_CRMSystemRequirements.md`: 「ビジネス・プロセスヘのマッピング」の\
　 「ヘ」（カタカナ）→「へ」（ひらがな）を修正。\
　 本ページ群が **Dynamics CRM 2013/2015 世代**を対象にしていることを明記し、\
　 導入方法論 **Sure Step** がその後 FastTrack に置き換わった旨を補足。
　 `MS_CRMServerRequirements.md`: 「実行されてること」の脱字を修正。\
　 [Server Core](MS_ServerCore) と [SQL Server Express](MS_SQLServerExpress) が\
　 サポート外である理由（フル .NET と SSRS への依存、DB サイズ上限）と、\
　 SQL Server への接続が **Windows 認証のみ**であることの意味を補足。
　 `MS_CRMClientRequirements.md`: **IE11 デスクトップ アプリは提供終了**、\
　 Mobile Express は 2015 以降非推奨である旨を明記。\
　 ネイティブ アプリが [IFD](MS_CRMIFD) を要求する理由を補った。
　 `MS_CRMSupportingTechnologies.md`: 「Dynamics CRM にアクセスにインターネットから」の\
　 語順の乱れを修正。リンク先「CRMのサーバ機能とクライアント要件」は\
　 実体が無く、[CRMのサーバ機能](MS_CRMServerRoles)と\
　 [CRMのクライアント要件](MS_CRMClientRequirements)の 2 ページに分かれているため張り替えた。\
　 Azure AD → **Microsoft Entra ID** の改称、\
　 [Microsoft Exchange Online](MS_ExchangeOnline) の **Basic 認証廃止**も補足。
　 `MS_CRMEditionsAndLicensing.md`: 元ページで「・・・」のみだった節を補い、\
　 Essential / Basic / Professional という当時の体系が\
　 現在の **Sales / Customer Service 等のアプリ別ライセンス**に\
　 置き換わっている旨を明記。
　 `MS_CRMServerRoles.md`: 「ワークフローブロセス」→「ワークフロープロセス」を修正。\
　 サーバ機能の 3 分割（フロントエンド／バックエンド／展開管理）が\
　 現在も有効な設計原則である点と、\
　 **インストール後に基本言語を変更できない**ことの影響を補足。
　 `MS_CRMAppPool.md`: 元ページが 722 バイトと短いため、\
　 `CRMAppPool` が何であり、**IIS 側で直接変更してはいけない**\
　 （展開マネージャ経由で変更する）ことを補った。
　 `MS_CRMInstallation.md`: IE のゾーン設定が必要な理由、\
　 インストール時に作成される AD グループと DB 権限の関係、\
　 「完了後変更不可」の項目に注意すべき理由を補足。
　 `MS_CRMReportingExtensions.md`: 「全て、既定のレポートは全て SQL ベースの…」の\
　 重複を整理。フィルター ビューと FetchXML の使い分けを補足し、\
　 著者が「？？」を付けた箇所に回答を補った。
　 `MS_CRMHighAvailability.md`: 著者が予想していたとおり\
　 **データベース ミラーリングは非推奨**となり、\
　 Always On 可用性グループに置き換わったことを明記。\
　 [NLB](MS_NLB) のアフィニティ「単一」の意味と、\
　 両ノードで同じサービス アカウントを使う理由（[SPN](MS_SPN)）を補足。

### フェーズ102（10ページ）

配置先: `techinfoofmicrosofttech/`（ルート）

[Dynamics CRM](MS_DynamicsCRM) の運用（展開管理・アップグレード・セキュリティ・\
電子メール連携）系を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| CRMの展開マネージャを使用した管理 | [`MS_CRMDeploymentManager.md`](MS_CRMDeploymentManager) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRMの展開の管理とトラブルシューティング | [`MS_CRMDeploymentManagement.md`](MS_CRMDeploymentManagement) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRMのアップグレード（2011→2013） | [`MS_CRMUpgrade2011To2013.md`](MS_CRMUpgrade2011To2013) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRMインターネット展開用の構成（IFD） | [`MS_CRMIFD.md`](MS_CRMIFD) | `techinfoofmicrosofttech/` | 2020-05-15 |
| CRM セキュリティモデルの作成 | [`MS_CRMSecurityModel.md`](MS_CRMSecurityModel) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRM 追加のセキュリティ オプション | [`MS_CRMAdditionalSecurityOptions.md`](MS_CRMAdditionalSecurityOptions) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRMの電子メールの管理 | [`MS_CRMEmailManagement.md`](MS_CRMEmailManagement) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRM E-mail Router | [`MS_CRMEmailRouter.md`](MS_CRMEmailRouter) | `techinfoofmicrosofttech/` | 2017-02-27 |
| CRM サーバー側同期 | [`MS_CRMServerSideSync.md`](MS_CRMServerSideSync) | `techinfoofmicrosofttech/` | 2017-02-27 |
| Outlook用Microsoft Dynamics CRM | [`MS_OutlookForDynamicsCRM.md`](MS_OutlookForDynamicsCRM) | `techinfoofmicrosofttech/` | 2017-03-03 |

※ 添付ファイルなし。

※ TODO.md では「CRM セキュリティモデルの作成」を `MS_DynamicsSecurityModel.md`、\
　 「CRM 追加のセキュリティ オプション」を `MS_DynamicsSecurityOptions.md` として\
　 予約していたが、他の CRM 系ページと接頭辞を揃えるため\
　 `MS_CRMSecurityModel.md` / `MS_CRMAdditionalSecurityOptions.md` に改めた。\
　 唯一のリンク元である `MS_Security.md` のプレースホルダも張り替え済み。

※ 正誤・補足の主なもの。

　 `MS_CRMDeploymentManager.md`: 「SQL Serve」→「SQL Server」の脱字を修正。\
　 展開マネージャが持つ「第 3 の権限体系（展開管理者）」が\
　 セキュリティ ロールとは別物であること、\
　 「削除しても DB は残る」という設計の意図を補足。
　 `MS_CRMDeploymentManagement.md`: 「転送用メールボックスを関し」→「監視し」を修正。\
　 リンク先「Windows サービス」の綴りを `MS_WindowsService` に修正。\
　 **暗号化キーを控えていないと復旧できない**という点が本ページで最も重要である旨、\
　 CRM Server は「捨てて作り直す」のが復旧手順である旨を強調。
　 `MS_CRMUpgrade2011To2013.md`: 「設定/設定」の重複、「チェッック」、「構成セッテ」を修正。\
　 3 つのアップグレード方法のトレードオフを表で整理し、\
　 [サーバ更改（バージョン・アップ移行）](MS_ServerReplacement)や\
　 [移行時のテスト工程の工数](MS_MigrationTestEffort)との対応を補足。
　 `MS_CRMIFD.md`: 「もしくはは同等の語句」の重複を修正。\
　 手順中の `$ClaimSettings` は前後と整合しない可能性がある旨を注記（元の表記は残置）。\
　 IFD が「インターネット公開の設定」ではなく\
　 **クレームベース認証への切り替え**である点を補足。\
　 本ページのみ `Tags:` を `認証基盤, クレームベース認証` とした。
　 `MS_CRMSecurityModel.md`: 「セキュリ モデル」「ユーザ個人にに」「アクセク許可」\
　 「MicrosOft」「性能のが向上する」を修正。\
　 アクセス レベルの表が 4 段階なのに本文が「5 つすべて」としている\
　 食い違いを注記。\
　 複数ロールが **OR で合成される**ことの含意、\
　 共有による `PrincipalObjectAccess` の肥大化、\
　 部署移動でレコードの権限が変わる運用上の落とし穴を補足。
　 `MS_CRMAdditionalSecurityOptions.md`: 「レコードにレコードに対する共有特権」の\
　 重複を修正。\
　 ロール／レコード／フィールドの 3 層と、監査が **AND** で構成される点を補足。
　 `MS_CRMEmailManagement.md`: 3 方式（Outlook クライアント／E-mail Router／\
　 サーバー側同期）を並列に比較しているが、\
　 **現在はサーバー側同期の一択**である旨を明記。
　 `MS_CRMEmailRouter.md`: 見出し「プロファルの数と種類」→「プロファイルの数と種類」を修正。\
　 E-mail Router が**提供終了**であること、\
　 「代理送信（Send on Behalf）」と「代理人送信（Send As）」の違いを補足。
　 `MS_CRMServerSideSync.md`: 「アクティでないメールボックスの無効化する」を修正。\
　 元ページの表で Online 行の一部の列が空欄だった箇所を注記。\
　 POP3 / SMTP では予定・取引先担当者・タスクが同期できない点を補足。
　 `MS_OutlookForDynamicsCRM.md`: 見出し「オンラン」→「オンライン」を修正。\
　 手順の「表示で［いいえ］」が前後と整合しないため注記。\
　 この Outlook 用クライアント（アドイン）は**提供終了**しており、\
　 現在は Web ベースの **Dynamics 365 App for Outlook** である旨を明記。\
　 オフライン同期が**フィールド レベルで後勝ち**である仕様の含意を補足。

### フェーズ103（10ページ）

配置先: `techinfoofmicrosofttech/`（ルート）

[Dynamics CRM](MS_DynamicsCRM) のモジュール構成・共通機能・カスタマイズ系と、\
[Dynamics](MS_Dynamics) のカスタマイズ（[AX](MS_DynamicsAX) を含む）を移行した。\
これによりフェーズ98で `MS_DynamicsCRM.md` に置いたプレースホルダは全て解消した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Dynamics CRM Online | [`MS_DynamicsCRMOnline.md`](MS_DynamicsCRMOnline) | `techinfoofmicrosofttech/` | 2017-03-01 |
| Dynamicsのカスタマイズ | [`MS_DynamicsCustomization.md`](MS_DynamicsCustomization) | `techinfoofmicrosofttech/` | 2017-03-01 |
| Dynamics AX開発 (AOT) | [`MS_DynamicsAXAOT.md`](MS_DynamicsAXAOT) | `techinfoofmicrosofttech/` | 2017-03-01 |
| CRMのカスタマイズ | [`MS_CRMCustomization.md`](MS_CRMCustomization) | `techinfoofmicrosofttech/` | 2020-04-20 |
| CRM 業務ルールの構成 | [`MS_CRMBusinessRules.md`](MS_CRMBusinessRules) | `techinfoofmicrosofttech/` | 2017-02-27 |
| マーケティング・モジュール | [`MS_CRMMarketingModule.md`](MS_CRMMarketingModule) | `techinfoofmicrosofttech/` | 2017-04-05 |
| 営業モジュール | [`MS_CRMSalesModule.md`](MS_CRMSalesModule) | `techinfoofmicrosofttech/` | 2017-04-22 |
| サービス・モジュール | [`MS_CRMServiceModule.md`](MS_CRMServiceModule) | `techinfoofmicrosofttech/` | 2017-03-27 |
| 共通的なレコード | [`MS_CRMCommonRecords.md`](MS_CRMCommonRecords) | `techinfoofmicrosofttech/` | 2017-03-27 |
| 共通的な機能 | [`MS_CRMCommonFeatures.md`](MS_CRMCommonFeatures) | `techinfoofmicrosofttech/` | 2020-02-21 |

※ 添付ファイルなし。

※ 「マーケティング・モジュール」は、元ページが\
　 「概要」の見出しのみで**本文が書かれていなかった**（398 バイト）。\
　 見出しだけを移行しても意味がないため、\
　 [Dynamics CRM](MS_DynamicsCRM) 本体ページの記述と、\
　 姉妹ページである[営業モジュール](MS_CRMSalesModule)・\
　 [サービス・モジュール](MS_CRMServiceModule)の構成から位置づけを補い、\
　 その旨を移行メモとして明記した。\
　 著者による本文が加筆された場合は、当該節を置き換えること。

※ 正誤・補足の主なもの。

　 `MS_DynamicsCRMOnline.md`: 「ユーザビューの作成管・管理」の衍字を修正。\
　 「サブスクリプションによって制限が異なる。」の直後にあった\
　 対応の無い閉じ括弧「」」を除去。\
　 「管理者が更新を承認するまで更新されない」というモデルが\
　 現在の**年 2 回のリリース ウェーブ**方式に置き換わっている点、\
　 Office 365 管理センター → **Microsoft 365 管理センター**、\
　 記憶域が **データベース / ファイル / ログ**の 3 種に分かれた点を補足。
　 `MS_DynamicsCustomization.md`: 「諸パケージ」→「諸パッケージ」を修正。\
　 「パッケージ付属の開発ツールはその製品でしか通用しないスキルになる」という\
　 著者の見立てが、現在の**ローコード / ノーコード全般**に当てはまること、\
　 Dynamics 側がその後 [Power Platform](MS_PowerPlatform) へ統合した経緯を補足。\
　 本ページと `MS_DynamicsAXAOT.md` は CRM 専用ではないため、\
　 `Tags:` は [Dynamics](MS_Dynamics) と同じ `ビジネス・アプリケーション` とした。
　 `MS_DynamicsAXAOT.md`: 「アセンプリ」→「アセンブリ」、\
　 「基本列挙方」→「基本列挙型」を修正。\
　 AOT が **AX 2012 までの開発環境**であり、\
　 後継の Dynamics 365 Finance and Operations では\
　 Visual Studio + ファイル化されたソース + [Azure DevOps](MS_AzureDevOps) に\
　 変わっている旨を明記。\
　 著者が「大規模開発向けではなさそう」と評した理由（AOT がモデル ストア（DB）で\
　 管理されるためテキスト系 VCS と相性が悪い）と、\
　 レイヤーが**継承ではなくコピー**であることが\
　 「カスタマイズが案外面倒」の原因である点を補足。\
　 **.NET Business Connector は廃止**されている旨も追記。
　 `MS_CRMCustomization.md`: 「サイズが小さくて済管理も容易」の脱字、\
　 「開発用用途の」の重複、「インポートフィアル」→「インポートファイル」、\
　 「RetrieveMultipleMethod メソッド」の重複、\
　 `WhoAml` → `WhoAmIRequest`（`I` を `l` と表記した綴り誤り）を修正。\
　 「アンマネージド ソリューションを削除すると既定のソリューションから\
　 カスタマイズも削除される」は直前の記述と矛盾しており、\
　 **実際には実体は削除されない**旨を注記。\
　 「インポート元の方がバージョン番号が大きい場合はインポート不可能」も\
　 記述が逆である旨を注記。\
　 リンク先だった `WF` は元 Wiki 側に実体が無かったため、\
　 プレーン テキストとし正式名称（Windows Workflow Foundation）を補った。\
　 [SOAP](MS_SOAP) エンドポイントと OData v2 が**Web API に一本化**された点、\
　 「エンティティ／フィールド／関連付け」が現在の Dataverse では\
　 「テーブル／列／リレーションシップ」である点も補足。
　 `MS_CRMBusinessRules.md`: 「読み取り変更」→「読み取り専用」、\
　 「するかどうを変更する」（3 箇所）の脱字を修正。\
　 元ページで「・・・」のみだった「スコープ＞エンティティ」の節と、\
　 「？」付きで列挙されていた画面名を整理して補った。\
　 「AND のみ、OR は別ルールに分ける」という制約が\
　 現在は **AND / OR の切り替えと Else 分岐**で解消されている旨を補足。
　 `MS_CRMServiceModule.md`: 元ページの「サポート情報をキューで管理する」は、\
　 キューの管理対象が**サポート情報（ナレッジ記事）ではなく作業アイテム**であるため、\
　 リンクは残したうえで読み替えを注記。
　 `MS_CRMCommonFeatures.md`: 概要が\
　 「『Dynamics CRM』の共通的な**レコード**について説明します。」となっていたが、\
　 これは[共通的なレコード](MS_CRMCommonRecords)からの転記時の写し誤りと判断し修正。\
　 見出し「タクス」→「タスク」を修正。\
　 「[FetchXML](MS_CRMCustomization) を使用して**自由 SQL** を実装できる」は\
　 FetchXML が SQL そのものを書ける仕組みではないため注記。\
　 リンク先「CRM グラフ・ダッシュボードのカスタマイズ」は元 Wiki 側に実体が無く、\
　 実在するのは「CRM グラフのカスタマイズ」と「CRM ダッシュボードのカスタマイズ」の\
　 2 ページであるため、グラフ／ダッシュボードの各節に割り当てた。\
　 元ページで「・・・」または見出しのみだった「ダイアログ・ボックス」「操作」の\
　 各節を整理・補完し、**ダイアログとクラシック ワークフローは非推奨／廃止**で\
　 [Power Automate](MS_PowerAutomate) に置き換わっている旨を明記。

※ 台帳の整理（フェーズ101〜103 に付随して実施）

- TODO.md から**移行済みの 17 行を削除**した。

- **新たに 27 件を予約**した。移行したページからリンクされているが、\
  まだ移行していないページ。いずれもダンプに実体があることを確認済み。

| 元ページ名 | 予約ファイル名 | リンク元 |
| --- | --- | --- |
| 営業管理 | `MS_CRMSalesManagement.md` | `MS_CRMSalesModule.md` |
| 潜在顧客の管理 | `MS_CRMLeadManagement.md` | `MS_CRMSalesModule.md` |
| 営業案件の管理 | `MS_CRMOpportunityManagement.md` | `MS_CRMSalesModule.md` |
| 製品カタログ | `MS_CRMProductCatalog.md` | `MS_CRMSalesModule.md` |
| 受注処理 | `MS_CRMOrderProcessing.md` | `MS_CRMSalesModule.md` |
| 営業の指標と目標 | `MS_CRMSalesGoals.md` | `MS_CRMSalesModule.md` |
| 営業分析 | `MS_CRMSalesAnalytics.md` | `MS_CRMSalesModule.md` |
| 顧客サービス | `MS_CRMCustomerService.md` | `MS_CRMServiceModule.md` |
| サポート案件 | `MS_CRMCase.md` | `MS_CRMServiceModule.md` |
| サポート情報 | `MS_CRMKnowledgeBase.md` | `MS_CRMServiceModule.md` |
| キューの管理 | `MS_CRMQueueManagement.md` | `MS_CRMServiceModule.md` |
| 契約 | `MS_CRMContract.md` | `MS_CRMServiceModule.md` |
| サービスの指標と目標 | `MS_CRMServiceGoals.md` | `MS_CRMServiceModule.md` |
| サービス分析 | `MS_CRMServiceAnalytics.md` | `MS_CRMServiceModule.md` |
| サービス・スケジュール設定 | `MS_CRMServiceScheduling.md` | `MS_CRMServiceModule.md` |
| 主キー フィールド | `MS_CRMPrimaryKeyField.md` | `MS_CRMCommonRecords.md` |
| 顧客エンティティ | `MS_CRMCustomerEntity.md` | `MS_CRMCommonRecords.md` |
| 活動エンティティ | `MS_CRMActivityEntity.md` | `MS_CRMCommonRecords.md` |
| CRM エンティティのカスタマイズ | `MS_CRMEntityCustomization.md` | `MS_CRMCustomization.md` |
| CRM フィールドのカスタマイズ | `MS_CRMFieldCustomization.md` | `MS_CRMCustomization.md` |
| CRM 関連付けの管理 | `MS_CRMRelationshipManagement.md` | `MS_CRMCustomization.md` |
| CRM フォームのカスタマイズ | `MS_CRMFormCustomization.md` | `MS_CRMCustomization.md` |
| CRM ビューのカスタマイズ | `MS_CRMViewCustomization.md` | `MS_CRMCustomization.md` |
| CRM グラフのカスタマイズ | `MS_CRMChartCustomization.md` | `MS_CRMCustomization.md` |
| CRM ダッシュボードのカスタマイズ | `MS_CRMDashboardCustomization.md` | `MS_CRMCustomization.md` |
| CRM 業務プロセス フロー | `MS_CRMBusinessProcessFlow.md` | `MS_CRMCustomization.md` |
| アプリケーションプール | `MS_ApplicationPool.md` | `MS_CRMAppPool.md` |

### フェーズ104（10ページ）

配置先: `techinfoofmicrosofttech/dynamics/`

[CRMのカスタマイズ](MS_CRMCustomization)の配下（エンティティ／フィールド／関連付け／\
フォーム／ビュー／グラフ／ダッシュボード／業務プロセス フロー）と、\
[共通的なレコード](MS_CRMCommonRecords)の配下 2 ページを移行した。\
これによりフェーズ103で `MS_CRMCustomization.md` に置いたプレースホルダは全て解消した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| CRM エンティティのカスタマイズ | [`MS_CRMEntityCustomization.md`](MS_CRMEntityCustomization) | `techinfoofmicrosofttech/dynamics/` | 2017-02-27 |
| CRM フィールドのカスタマイズ | [`MS_CRMFieldCustomization.md`](MS_CRMFieldCustomization) | `techinfoofmicrosofttech/dynamics/` | 2017-02-27 |
| CRM 関連付けの管理 | [`MS_CRMRelationshipManagement.md`](MS_CRMRelationshipManagement) | `techinfoofmicrosofttech/dynamics/` | 2017-02-27 |
| CRM フォームのカスタマイズ | [`MS_CRMFormCustomization.md`](MS_CRMFormCustomization) | `techinfoofmicrosofttech/dynamics/` | 2017-02-27 |
| CRM ビューのカスタマイズ | [`MS_CRMViewCustomization.md`](MS_CRMViewCustomization) | `techinfoofmicrosofttech/dynamics/` | 2017-02-27 |
| CRM グラフのカスタマイズ | [`MS_CRMChartCustomization.md`](MS_CRMChartCustomization) | `techinfoofmicrosofttech/dynamics/` | 2017-02-27 |
| CRM ダッシュボードのカスタマイズ | [`MS_CRMDashboardCustomization.md`](MS_CRMDashboardCustomization) | `techinfoofmicrosofttech/dynamics/` | 2017-02-27 |
| CRM 業務プロセス フロー | [`MS_CRMBusinessProcessFlow.md`](MS_CRMBusinessProcessFlow) | `techinfoofmicrosofttech/dynamics/` | 2017-02-27 |
| 主キー フィールド | [`MS_CRMPrimaryKeyField.md`](MS_CRMPrimaryKeyField) | `techinfoofmicrosofttech/dynamics/` | 2017-03-27 |
| 顧客エンティティ | [`MS_CRMCustomerEntity.md`](MS_CRMCustomerEntity) | `techinfoofmicrosofttech/dynamics/` | 2017-04-22 |

※ 添付ファイルなし。

※ 正誤・補足の主なもの。

　 `MS_CRMEntityCustomization.md`: 活動エンティティのプライマリ フィールドの\
　 「名前」が「情報カテゴリ」となっていたが、これはスキーマ名 `subject` を\
　 Subject エンティティの訳語と取り違えたものと判断し `subject` に改めた。\
　 「企業形態」は現在の UI では「所有権」（Ownership）と表示される旨を注記。\
　 所有権が作成後に変更できない理由（セキュリティ モデルの適用範囲そのものを\
　 決めるため）、重複データ検出が非同期ジョブであり\
　 保存をブロックする一意キーには**代替キー**を使う点を補足。
　 `MS_CRMFieldCustomization.md`: 整数の上限「2,147,483,648」→\
　 「2,147,483,647」、整数の容量「1バイト」→「4バイト」（SQL の `int`。\
　 同じ `int` のオプション セットの行が 4バイトになっており、そちらが正しい）、\
　 2つのオプションのラベル既定値「ははい」→「はい」を修正。\
　 変更可能プロパティの表で通貨と日付と時間の番号が入れ替わっていたため連番に整理し、\
　 「2つのオプション セット」→「2つのオプション」に統一。\
　 その後追加されたデータ型（BigInt・顧客・ファイル・複数選択・数式列）を補足。
　 `MS_CRMRelationshipManagement.md`: 親子関係の説明が\
　 「**親**の外部キーが**子**のプライマリー キーを指している」となっていたが\
　 外部キーを持つのは子側なので修正。\
　 「**１対多の多側**を表現するエンティティには交差エンティティという用語を使用する」も、\
　 交差エンティティは**多対多**の中間テーブルを指す用語であり\
　 直前の記述と矛盾していたため修正。\
　 テンプレートの表「削除：関連付けの**削除**」→「関連付けの**解除**」、\
　 「気密性」→「機密性」を修正。\
　 「削除」の節が同じ趣旨の 2 文で重複していたため 1 文に整理。\
　 オプション セットのマッピングで値が無い場合の挙動が疑問形のままだったため、\
　 コピーされず未設定になる旨に書き改めた。\
　 共有が `PrincipalObjectAccess` に積まれるためパフォーマンスに響く点を補足。
　 `MS_CRMFormCustomization.md`: 「クラッシック フォーム」→「クラシック フォーム」、\
　 「天安製品」→「提案製品」、「標示される」→「表示される」を修正。\
　 フィールドのプロパティの節に「目的の**セクション**を…」と\
　 セクションからの写しが残っていたため「フィールド」に改めた。\
　 元ページで「・・・」のみだったメモ コントロールのプロパティを補完。\
　 簡易表示フォームの「親から子」の例に付いていた「？」について、\
　 検索フィールド（多対１）をたどる仕組みのため親→子には使えず\
　 サブグリッドを使う旨を明記。\
　 Silverlight の Web リソースが廃止され PCF に置き換わった点を補足。
　 `MS_CRMViewCustomization.md`: 「FetchXML **をして**保存される」の脱字、\
　 「他のユーザチーム」→「他のユーザ・チーム」、\
　 「マスタ レコードに表示されている**と**トランザクション レコードの列」の\
　 衍字を修正。\
　 高度な検索ビューのクエリの説明が「**自由 SQL** を使用してビューを提供」と\
　 なっていたが、生成されるのは FetchXML であり任意の SQL を書ける仕組みでは\
　 ないため書き改めた（フェーズ103 の `MS_CRMCommonFeatures.md` と同じ趣旨）。\
　 簡易検索のインデックスが作られなくなる条件「900 を超えるテキスト フィールド」は、\
　 SQL Server の非クラスタ化インデックスのキー サイズ上限（900 バイト）に\
　 由来するため「テキスト フィールドの合計が 900 バイトを超えた場合」に改めた。\
　 元ページで見出しのみだった「既存のビューの編集」を補完。
　 `MS_CRMChartCustomization.md`: 「個人用**ブラフ**」（3 箇所）→「個人用グラフ」、\
　 要約メソッド「Count:A」→「Count:All」を修正。\
　 インポート手順にエクスポート手順からの写し（「エクスポートするグラフを選択し、」）が\
　 残っていたため削除。\
　 元ページで見出しのみだったグラフの種類（Area／折線／複数系列／比較／面）を補完。\
　 日付カテゴリで折れ線グラフを避ける理由（`GROUP BY` の結果なので\
　 0 件の日付が行として現れず、両隣が直線で結ばれてしまう）を補足。
　 `MS_CRMDashboardCustomization.md`: 「別の組織に展開可能**されて**いる必要がある」の\
　 誤り、システム ダッシュボードのコピー手順に残っていた「？」を修正。\
　 元ページで空だったリスト／グラフの「削除」手順と、\
　 「・・・？」で終わっていたコンポーネントのプロパティを補完。\
　 サイトマップは CRM 2016 以降 GUI で編集できる旨を注記。
　 `MS_CRMBusinessProcessFlow.md`: 「業務プロセス フロー**にって**」→「によって」、\
　 「可能なった」→「可能になった」、「**を**各ステージで」の衍字、\
　 「[アプティブ化]」（2 箇所）→「[アクティブ化]」、\
　 「作成されたれコード」→「作成されたレコード」を修正。\
　 「ココ と ココ の仕様によって」の 2 つのリンクはリンク先が空だったため、\
　 文脈から本ページの「必須」の節とフィールド セキュリティを指すと判断し\
　 それぞれへのリンクにした。\
　 元ページで見出しのみだった「用途」「ステージ（手順）」と、\
　 「・・・」で終わっていた「[プロセス サイクルのクローズ]」を補完。\
　 「分岐ロジックを含めることはできない」は CRM 2013 当時の制限で、\
　 CRM 2016 以降は条件分岐がサポートされている旨を注記。\
　 ダイアログが廃止され Power Automate に置き換わった旨も追記。
　 `MS_CRMPrimaryKeyField.md`: 「これにより、・・・。」で途切れていたため、\
　 GUID を主キーにしたことの帰結（環境をまたいでも衝突しない、\
　 クライアント側で採番できる、URL や API で一意に指せる）を補った。\
　 予約ファイル名の接頭辞が付くのはカスタム エンティティのみで、\
　 システム エンティティは `accountid` のように接頭辞なしである点、\
　 主キー フィールドとプライマリ フィールドは別物である点を補足。
　 `MS_CRMCustomerEntity.md`: 「顧客」という実体のテーブルは無く、\
　 取引先企業と取引先担当者のどちらかを指せる**顧客型の検索**である点、\
　 潜在顧客が未精査データを本番マスタから隔離する入れ物である点を補足。

### フェーズ105（10ページ）

配置先: `techinfoofmicrosofttech/dynamics/`

[営業モジュール](MS_CRMSalesModule)の配下 7 ページと、\
[共通的なレコード](MS_CRMCommonRecords)の[活動エンティティ](MS_CRMActivityEntity)、\
[サービス・モジュール](MS_CRMServiceModule)の配下 2 ページを移行した。\
これにより `MS_CRMSalesModule.md` と `MS_CRMCommonRecords.md` の\
プレースホルダは全て解消した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 活動エンティティ | [`MS_CRMActivityEntity.md`](MS_CRMActivityEntity) | `techinfoofmicrosofttech/dynamics/` | 2017-04-22 |
| 営業管理 | [`MS_CRMSalesManagement.md`](MS_CRMSalesManagement) | `techinfoofmicrosofttech/dynamics/` | 2017-04-22 |
| 潜在顧客の管理 | [`MS_CRMLeadManagement.md`](MS_CRMLeadManagement) | `techinfoofmicrosofttech/dynamics/` | 2017-04-22 |
| 営業案件の管理 | [`MS_CRMOpportunityManagement.md`](MS_CRMOpportunityManagement) | `techinfoofmicrosofttech/dynamics/` | 2017-04-22 |
| 製品カタログ | [`MS_CRMProductCatalog.md`](MS_CRMProductCatalog) | `techinfoofmicrosofttech/dynamics/` | 2017-04-22 |
| 受注処理 | [`MS_CRMOrderProcessing.md`](MS_CRMOrderProcessing) | `techinfoofmicrosofttech/dynamics/` | 2017-04-22 |
| 営業の指標と目標 | [`MS_CRMSalesGoals.md`](MS_CRMSalesGoals) | `techinfoofmicrosofttech/dynamics/` | 2017-04-22 |
| 営業分析 | [`MS_CRMSalesAnalytics.md`](MS_CRMSalesAnalytics) | `techinfoofmicrosofttech/dynamics/` | 2017-04-22 |
| 顧客サービス | [`MS_CRMCustomerService.md`](MS_CRMCustomerService) | `techinfoofmicrosofttech/dynamics/` | 2017-04-22 |
| サポート案件 | [`MS_CRMCase.md`](MS_CRMCase) | `techinfoofmicrosofttech/dynamics/` | 2017-03-27 |

※ 添付ファイルなし。

※ 正誤・補足の主なもの。

　 `MS_CRMActivityEntity.md`: 「示する」→「示す」を修正。\
　 各活動が専用テーブルを持ちながら同じ GUID で `ActivityPointer` にも\
　 行を持つため、種類を問わず時系列で並べられる——という構造を補足。
　 `MS_CRMSalesManagement.md`: 「サビス」→「サービス」、\
　 「取引のクロース」→「クローズ」、「教育期間」→「教育機関」を修正。\
　 通貨型が取引通貨と基本通貨の 2 列で保持され、\
　 集計は基本通貨側で行う点を補足。
　 `MS_CRMLeadManagement.md`: 「性（必須）」（2 箇所）→「姓（必須）」を修正。\
　 見出し「プロセスリポン」はフォーム上部の**プロセス バー**を指すと判断し改めた。\
　 評価は削除ではなく非アクティブ化であり、\
　 元の潜在顧客が残るため評価率を集計できる点を補足。
　 `MS_CRMOpportunityManagement.md`: 「公表上場高」→「公表売上高」\
　 （競合企業エンティティの `reportedrevenue`）を修正。\
　 内容の無い箇条書き（「-割当」の次の空行）を整理。\
　 受注／失注のクローズが「営業案件のクローズ」活動を生成し、\
　 失注理由と競合企業を残せば失注分析ができる点を補足。
　 `MS_CRMProductCatalog.md`: 「インストール**自**に設定した通貨」→「インストール時」、\
　 「公開を効率できる」→「効率化できる」を修正。\
　 元ページで見出しのみだった「再分類」を補完。\
　 CRM の在庫数量は受注しても自動では減らない参考値である点、\
　 値上げ率（Markup）と利益率（Margin）は同じ数値でも結果が異なる点、\
　 基本通貨は後から変更できない点を補足。
　 `MS_CRMOrderProcessing.md`: 品目の追加の一覧で\
　 「請求書：請求書**レコード**」となっていたが、\
　 他の 3 つと同様に明細を表すエンティティの列挙なので「請求書製品」に改めた。\
　 受注・請求書のフィールド一覧で分類名が「？」だったグループを\
　 「配送・支払条件」「管理」に整理し、「？受注」「？顧客」の疑問符を外した。\
　 リスト外（Write-in）製品は製品別集計に現れない点、\
　 見積をアクティブにすると読み取り専用になる理由、\
　 受注の「価格のロック」の意味を補足。
　 `MS_CRMSalesGoals.md` / `MS_CRMServiceGoals.md`: 元ページはいずれも\
　 「営業の指標目標：営業案件数**の**」のように文が途切れていたため、\
　 直後の行が「対象値」の列挙であることを踏まえて整理した。\
　 指標が金額型か数量型かを作成時に決める点を補足。
　 `MS_CRMSalesAnalytics.md`: 冒頭の列挙（営業履歴／営業の生産性／売上予測）と\
　 詳述されている見出し（営業履歴／営業パイプライン）が対応していないため、\
　 元の記述を残したうえで対応関係を注記した。\
　 元ページで見出しのみだった「個人用グラフ」を補完。
　 `MS_CRMCustomerService.md`: 「価格設定・請求書に製品を使うサポートには\
　 取引が存在しないためオプション。」は係り受けが崩れていたため書き改めた。\
　 契約の説明にあった「チケット」「サービス要求」は、\
　 同ページ前半のサポート案件の別称と重複しており\
　 契約の種類ではないため、写し誤りの可能性を注記した（記述自体は残置）。
　 `MS_CRMCase.md`: 「バックグランドプロセス」→「バックグラウンドプロセス」、\
　 見出し「プロセスリポン」→「プロセス バー」を修正\
　 （同ページ後半では「プロセスリボン」と書かれていた）。\
　 誤登録でも削除ではなく取消を使うべき理由（削除すると分析対象からも消える）を補足。

### フェーズ106（10ページ）

配置先: `techinfoofmicrosofttech/dynamics/`、`.../infrastructure/windowsos/`、\
`.../programming/`、`.../documentation/`

[サービス・モジュール](MS_CRMServiceModule)の配下 6 ページを移行し、\
Dynamics CRM のクラスタは**全ページ移行済み**になった。\
残り 4 ページは、CRM 以外で移行済みページからリンクされていた\
[アプリケーションプール](MS_ApplicationPool)・\
[クイック実行形式（C2R）](MS_ClickToRun)・\
[フレームワークの機能について。](MS_FrameworkFeatures)・\
[自習書シリーズとステップ バイ ステップ評価ガイド](MS_SelfStudyGuides)である。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| サポート情報 | [`MS_CRMKnowledgeBase.md`](MS_CRMKnowledgeBase) | `techinfoofmicrosofttech/dynamics/` | 2017-03-27 |
| キューの管理 | [`MS_CRMQueueManagement.md`](MS_CRMQueueManagement) | `techinfoofmicrosofttech/dynamics/` | 2017-03-27 |
| 契約 | [`MS_CRMContract.md`](MS_CRMContract) | `techinfoofmicrosofttech/dynamics/` | 2017-04-22 |
| サービスの指標と目標 | [`MS_CRMServiceGoals.md`](MS_CRMServiceGoals) | `techinfoofmicrosofttech/dynamics/` | 2017-03-27 |
| サービス分析 | [`MS_CRMServiceAnalytics.md`](MS_CRMServiceAnalytics) | `techinfoofmicrosofttech/dynamics/` | 2017-03-27 |
| サービス・スケジュール設定 | [`MS_CRMServiceScheduling.md`](MS_CRMServiceScheduling) | `techinfoofmicrosofttech/dynamics/` | 2017-03-27 |
| アプリケーションプール | [`MS_ApplicationPool.md`](MS_ApplicationPool) | `techinfoofmicrosofttech/infrastructure/windowsos/` | 2017-03-27 |
| クイック実行形式（C2R） | [`MS_ClickToRun.md`](MS_ClickToRun) | `techinfoofmicrosofttech/programming/` | 2020-02-27 |
| フレームワークの機能について。 | [`MS_FrameworkFeatures.md`](MS_FrameworkFeatures) | `techinfoofmicrosofttech/programming/` | 2020-01-15 |
| 自習書シリーズとテップ バイ ステップ評価ガイド | [`MS_SelfStudyGuides.md`](MS_SelfStudyGuides) | `techinfoofmicrosofttech/documentation/` | 2018-05-09 |

※ 添付ファイルなし。

※ 「自習書シリーズとテップ バイ ステップ評価ガイド」は元ページ名の\
　 「ス」が抜けていたため、移行先ページの見出しは\
　 「自習書シリーズと**ス**テップ バイ ステップ評価ガイド」とした\
　 （本表の「元ページ名」は更新チェックのため元の表記のまま）。

※ 正誤・補足の主なもの。

　 `MS_CRMKnowledgeBase.md`: 元ページで見出しのみだった検索のアクセス方法\
　 （ワークプレース／サービス領域／高度な検索／サポート案件）を 1 節にまとめて補完。\
　 検索・関連付け・送信の対象になるのは公開済みの記事だけである点、\
　 現在は `KbArticle` ではなくナレッジ記事（`KnowledgeArticle`）が標準である点を補足。
　 `MS_CRMQueueManagement.md`: 手順の「別のキューを選択し[降順？]」は\
　 [ルーティング] ダイアログの確定操作なので [OK] と判断した。\
　 キューアイテムの「作業対象者」により二重対応を防ぐ仕組みを補足。
　 `MS_CRMContract.md`: 「サポート案件へのリンク**した**状態」→\
　 「リンクが**可能な**状態」を修正。\
　 契約品目の「製品カタログとは無関係？」は、製品・出荷単位は製品カタログを\
　 参照する検索フィールドであること、ただし価格は契約品目側で決めるため\
　 価格表による自動計算は行われないことを補って解消した。\
　 「数量」の「？？」も、組織側で意味を決める欄である旨に沿って用例を補った。\
　 サービス単位はテンプレート側の属性なので後から変えられない点、\
　 契約が編集できるのは下書きの間だけである点、\
　 残量が減るのは解決でクローズしたときだけである点を補足。\
　 現在は権利（Entitlement）と SLA が役割を引き継いでいる旨も注記。
　 `MS_CRMServiceAnalytics.md`: 「サービス案件の概要テーブル・レポート」\
　 「放置されたサービス案件レポート」は、いずれも対象が\
　 サポート案件（Case）なので「サポート案件」に統一した。
　 `MS_CRMServiceScheduling.md`: 「個人**差**業者」→「個人事業者」、\
　 「１つ以上のリソースを**称して**」→「通して」、\
　 「**ソース** グループに追加するメンバ」→「リソース グループ」を修正。\
　 サービス制限の説明に付いていた「？」を整理。\
　 元ページで見出しのみだった「サービス活動の作成」を補完。\
　 作業時間（そもそも稼働している時間）とサービス制限（このサービスには\
　 使わない時間）の違い、出張サービス相当の用途は現在\
　 Dynamics 365 Field Service が担っている旨を補足。
　 `MS_ApplicationPool.md`: アプリケーションプールが\
　 ワーカー プロセスを束ねる**分離の単位**であること、\
　 実行アカウント・リサイクル・アイドル タイムアウト・Web ガーデンなど\
　 運用でよく触る設定を補足した。
　 `MS_ClickToRun.md`: 元ページは「詳細」が「...。」のみで書かれていなかったため、\
　 参考にある解説記事の範囲で MSI 形式との違いと更新チャネルを補った。\
　 Office 2019 以降はボリューム ライセンス版も C2R である旨を注記。
　 `MS_FrameworkFeatures.md`: 「IDE」のリンクが**同一ページ内に存在しない\
　 アンカー**を指していたため、リンクを外してプレーン テキストにした。\
　 「フレームワークのライフサイクルが短い」という著者の見立てについて、\
　 その後 React / Vue / Angular に淘汰が進んで入れ替わりは落ち着いた一方、\
　 「UI サブシステムとしての HTML/CSS/JavaScript」という位置づけは\
　 Blazor や Electron の普及でむしろ既定路線になった旨を補足。
　 `MS_SelfStudyGuides.md`: Active Directory 自習書シリーズの 2 番目の項目に\
　 番号が振られていなかったため「2.」を補い、\
　 「Rights Managemen **t**サービス」（`t` の位置）、\
　 「Office **Share Point** Server 2007」（不要な空白）を修正した。\
　 リンク先の TechNet / MSDN は閉鎖済みで、現在は Microsoft Learn に\
　 統合されている旨を注記（索引としての価値のため URL は残置）。

※ 台帳の整理（フェーズ104〜106 に付随して実施）

- TODO.md から**移行済みの 30 行を削除**した。

- **新たに 2 件を予約**した。いずれも `MS_FrameworkFeatures.md` からの参照。

| 元ページ名 | 予約ファイル名 | リンク元 |
| --- | --- | --- |
| マルチプル・イベントとマルチキャスト・イベント | `MS_MultipleAndMulticastEvents.md` | `MS_FrameworkFeatures.md` |
| Dry (Don't repeat yourself) | `DNET_DRY.md` | `MS_FrameworkFeatures.md` |

### フェーズ107（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/shell/`、\
`.../infrastructure/windowsos/`、`.../officeandclericaltopics/`

[Windows OS](MS_Windows)（基礎・機能）系のうち、\
[シェル](MS_Shell)配下・[ファイルシステム](MS_FileSystem)配下と、\
[事務作業系](MS_ClericalWork)配下のリモート／タスク関連を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Windows shell | [`MS_WindowsShell.md`](MS_WindowsShell) | `techinfoofmicrosofttech/infrastructure/shell/` | 2020-11-27 |
| Windows Explorer | [`MS_WindowsExplorer.md`](MS_WindowsExplorer) | `techinfoofmicrosofttech/infrastructure/shell/` | 2020-11-27 |
| PuTTY | [`MS_PuTTY.md`](MS_PuTTY) | `techinfoofmicrosofttech/infrastructure/shell/` | 2025-09-18 |
| Microsoft Web Platform Installer | [`MS_WebPlatformInstaller.md`](MS_WebPlatformInstaller) | `techinfoofmicrosofttech/infrastructure/windowsos/` | 2021-06-28 |
| ファイル・サイズとディスク使用領域の不一致 | [`MS_FileSizeVsDiskUsage.md`](MS_FileSizeVsDiskUsage) | `techinfoofmicrosofttech/infrastructure/windowsos/` | 2018-02-08 |
| ファイルやパスの文字列長と文字コードの問題 | [`MS_PathLengthAndEncoding.md`](MS_PathLengthAndEncoding) | `techinfoofmicrosofttech/infrastructure/windowsos/` | 2019-09-18 |
| Windowsクライアントのサーバー機能 | [`MS_WindowsClientServerFeatures.md`](MS_WindowsClientServerFeatures) | `techinfoofmicrosofttech/infrastructure/windowsos/` | 2026-04-22 |
| リモート・デスクトップ接続を許可する。 | [`MS_AllowRemoteDesktop.md`](MS_AllowRemoteDesktop) | `techinfoofmicrosofttech/officeandclericaltopics/` | 2020-05-02 |
| リモート操作におけるキーストローク | [`MS_RemoteKeystrokes.md`](MS_RemoteKeystrokes) | `techinfoofmicrosofttech/officeandclericaltopics/` | 2025-08-01 |
| タスクスケジューラで「shutdown」する。 | [`MS_TaskSchedulerShutdown.md`](MS_TaskSchedulerShutdown) | `techinfoofmicrosofttech/officeandclericaltopics/` | 2020-04-02 |

※ 添付ファイルなし。

※ 「PuTTY」は、元ページの本文が\
　 [KiTTY(PuTTY)](MS_KiTTYPuTTY) へのリンク 1 行だけの**転送用ページ**だった（17 バイト）。\
　 名称で辿ってきた読者の入口として意味があるため、\
　 転送先を明示したうえでページとして残した。

※ 「事務作業系」（[`MS_ClericalWork.md`](MS_ClericalWork)）自身は\
　 `techinfoofmicrosofttech/` 直下にあるが、その配下 3 ページは\
　 主題の近い `officeandclericaltopics/` に配置した\
　 （GitHub Wiki はファイル名で解決するため、リンクには影響しない）。

※ 正誤・補足の主なもの。

　 `MS_WindowsExplorer.md`: 元ページの概要が\
　 「Microsoft Windows の代表的な **Windows Explorer**」と\
　 自ページへのリンクになっていた。\
　 直前のページ（[Windows shell](MS_WindowsShell)）の位置づけから\
　 **Windows shell** の代表例を述べたものと解して書き改めた。\
　 Windows 8 で「ファイル エクスプローラー」に改称された旨も注記。
　 `MS_WindowsShell.md`: Unix 系の「シェル」がコマンド インタプリタを指すのに対し、\
　 Windows shell は **GUI のデスクトップ環境そのもの**（`explorer.exe`）である点、\
　 シェル拡張が `explorer.exe` のプロセス内で動くため\
　 不具合がエクスプローラー全体を巻き込む点を補足。
　 `MS_WebPlatformInstaller.md`: Web PI は **2022 年 7 月にサービス終了**しており、\
　 依存関係を解決してまとめて導入する役割は現在 **winget** が担っている旨を補足。
　 `MS_FileSizeVsDiskUsage.md`: 「ゴミ場を空にする。」→「ごみ箱」を修正。\
　 割り当ての単位は正確には**クラスタ**であり NTFS の既定が 4KB であること、\
　 「スキャンディスク」が現在の `chkdsk` にあたること、\
　 高速スタートアップが `hiberfil.sys` を使うため休止状態を無効にしても\
　 ファイルが残ることを補足。
　 `MS_PathLengthAndEncoding.md`: `MAX_PATH` は環境変数ではなく\
　 **SDK のヘッダーで定義された定数**である旨を注記。\
　 長いパスの有効化はレジストリ・マニフェスト・API 側の 3 つが揃って初めて効くこと、\
　 全角文字の問題の原因が **ANSI 版 API とコードページ（CP932）**にあること、\
　 予約デバイス名は拡張子を付けても予約名として扱われることを補足。\
　 末尾の「後者は `#` → `S` で解決する」は、\
　 直前の 2 項目のうち**前者**への対処である旨を注記した。
　 `MS_RemoteKeystrokes.md`: 元ページで「...」のみだった 2 節を補完し、\
　 RDP の標準のキーストローク・コンビネーションを表にした。\
　 全画面表示かウィンドウ表示かでキーの送り先が変わる点も補足。
　 `MS_TaskSchedulerShutdown.md`: 「ログオフはできないっぽい（調査中）」について、\
　 `shutdown /l` が他のオプションと併用できずセッションも指定できないため、\
　 「ログオンしているかどうかにかかわらず実行する」タスクからは\
　 対話セッションをログオフできない旨と、その回避策を補足。
　 `MS_WindowsClientServerFeatures.md`: 技術的制限（製品の実装上の上限）と\
　 ライセンス的制限（条項が禁じる用途）は別物であり、\
　 「技術的に動く＝ライセンス上も許される」ではない点を明示し、\
　 クライアント OS の代表的な上限を表にした。

### フェーズ108（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/windowsos/`、\
`.../infrastructure/identity/account/`、`.../infrastructure/identity/authentication/`、\
`.../programming/encryption/`

[Windowsのライセンス](MS_WindowsLicense)配下 3 ページと、\
Windows 認証・AD 系のうち [Windows Hello](MS_WindowsHello) /\
[FIDO](MS_FIDO) / WebAuthn 実装系を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| CAL | [`MS_CAL.md`](MS_CAL) | `techinfoofmicrosofttech/infrastructure/windowsos/` | 2023-11-01 |
| サーバ・ライセンス | [`MS_ServerLicense.md`](MS_ServerLicense) | `techinfoofmicrosofttech/infrastructure/windowsos/` | 2026-04-21 |
| ライセンス・プログラム | [`MS_LicensingProgram.md`](MS_LicensingProgram) | `techinfoofmicrosofttech/infrastructure/windowsos/` | 2020-02-14 |
| 暗号化 | [`MS_Encryption.md`](MS_Encryption) | `techinfoofmicrosofttech/programming/encryption/` | 2018-11-07 |
| OAuth 2.0 セキュリティ関連トピック | [`MS_OAuthSecurityTopics.md`](MS_OAuthSecurityTopics) | `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/` | 2021-10-03 |
| Windows Hello for Business | [`MS_WindowsHelloForBusiness.md`](MS_WindowsHelloForBusiness) | `techinfoofmicrosofttech/infrastructure/identity/authentication/` | 2018-02-03 |
| Windows.Security.Credentials | [`MS_WindowsSecurityCredentials.md`](MS_WindowsSecurityCredentials) | `techinfoofmicrosofttech/infrastructure/identity/authentication/` | 2021-05-08 |
| Web Authentication API（旧） | [`MS_WebAuthenticationAPIOld.md`](MS_WebAuthenticationAPIOld) | `techinfoofmicrosofttech/infrastructure/identity/authentication/` | 2021-12-21 |
| WebAuthnを実装する。 | [`MS_WebAuthnImplementation.md`](MS_WebAuthnImplementation) | `techinfoofmicrosofttech/infrastructure/identity/authentication/` | 2019-06-05 |
| fido2-net-lib | [`MS_Fido2NetLib.md`](MS_Fido2NetLib) | `techinfoofmicrosofttech/infrastructure/identity/authentication/` | 2019-09-13 |

※ 添付ファイルなし。

※ 台帳の不整合を 1 件検出した。\
　 TODO.md に「ビルトイン システム アカウント」が
　 `MS_BuiltInSystemAccount.md`（単数形）で予約されたまま残っていたが、\
　 当該ページは既に
　 [`MS_BuiltInSystemAccounts.md`](MS_BuiltInSystemAccounts)（複数形）として
　 移行済みだった。\
　 既存ページの内容が十分であるため、
　 本フェーズで作成しかけたページは破棄し、TODO.md の予約行のみを削除した。\
　 併せて、`MS_ServiceAndTaskAccountIssues.md` からのプレースホルダは
　 既存の `MS_BuiltInSystemAccounts.md` に張り替えた。\
　 欠員となった 1 ページは「OAuth 2.0 セキュリティ関連トピック」で補充した。

※ 正誤・補足の主なもの。

　 `MS_CAL.md`: 「エスクターナル・コネクト（EC）」→\
　 「**エクスターナル コネクタ**（External Connector）」、\
　 「CAL の代わりに適用可能**できる**」「RDS のサーバを**をを**使用する」の\
　 衍字・重複を修正。\
　 元ページで「例」が「...」のみだった\
　 「CAL を必要としないサーバー ライセンス」を補完。\
　 **同時使用ユーザー モードは Windows Server 2012 で廃止**されている旨、\
　 デバイス CAL は RD ライセンス サーバーが発行数を管理して接続を拒否するのに対し\
　 ユーザー CAL は追跡のみである（本文の「モラルライセンス」）非対称性を補足。
　 `MS_ServerLicense.md`: 概要の箇条書きから\
　 「クライアント」「サーバー」へのリンクが**それぞれ逆の節**を指していたため、\
　 正しい節に対応付けた。\
　 コア単位ライセンスの最低数（1 プロセッサ 8 コア／1 サーバー 16 コア）、\
　 プロセッサ単位からコア単位へ移行した経緯、\
　 Azure ハイブリッド特典を補足。
　 `MS_LicensingProgram.md`: 「以下**の**貢献することを目的として設計」を修正。\
　 本ページが 2020 年前後の体系であり、その後\
　 **Open License は 2021 年末で新規販売終了**、\
　 CSP と Enterprise Agreement への集約が進んでいる旨を冒頭に注記。\
　 SPLA が必要になる境目、SA の特典がクラウド移行のコストに効く点も補足。
　 `MS_Encryption.md`: 元ページの列挙（ハッシュ化・暗号化・デジタル署名）は\
　 粒度が揃っていないため、**目的（秘匿／改ざん検知／否認防止）で並べ替えた表**を補い、\
　 ハッシュ化は暗号化ではなく元に戻せない点を明示した。
　 `MS_OAuthSecurityTopics.md`: Access Token には\
　 「誰が・いつ認証されたか」が書かれていないため、\
　 これをもってログインさせると Token Substitution を防げないこと、\
　 [OpenID Connect](MS_OpenIDConnect) の ID トークンが\
　 `aud` / `nonce` / `auth_time` でその穴を塞ぐ仕組みであることを補足。\
　 「Implicit フロー非推奨の流れ」はその後\
　 **Security BCP と [OAuth 2.1](MS_OAuth21) で正式に廃止**された旨も明記した。
　 `MS_WindowsHelloForBusiness.md`: 元ページの `Tags:` 行が\
　 「`Tags: Tags: ...`」と重複していたため 1 つにした。\
　 Windows Hello（端末のサインイン）と Hello for Business（組織アカウント）の違い、\
　 現在の 3 つの参加形態（登録／参加／ハイブリッド参加）、\
　 Azure AD が **Microsoft Entra ID に改称**された点を補足。
　 `MS_WindowsSecurityCredentials.md`: サンプル コードが\
　 作成結果を `createRes` に受けながら分岐で `keyCreationResult` を参照しており\
　 変数名が一致していない旨を注記（元コードは残置）。\
　 `KeyCredentialManager` は **UWP 向けでブラウザからは使えず**、\
　 Web からは WebAuthn を使う点、attestation の各状態の意味、\
　 challenge はサーバが生成して保持する必要がある点を補足。
　 `MS_WebAuthenticationAPIOld.md`: 本ページが**勧告前の Edge の ms- プレフィックス実装**を\
　 扱っており、記載のメソッドはいずれも現存しない旨を明示し、\
　 現在の標準 API との対応表を補った。\
　 「CredentialID には認証器が生成した値を使う必要がある」という著者の指摘が\
　 現在の WebAuthn でもそのまま通用する点も補足。
　 `MS_WebAuthnImplementation.md`: `clientDataJSON` のフォーマットが\
　 登録フローの表だけ「CBOR 形式」となっていたが、\
　 **UTF-8 の JSON**であり認証フローの表（ArrayBuffer）が正しいため注記。\
　 認証フローの `type` の例が `"webauthn.create"` になっていた\
　 （正しくは `"webauthn.get"`）点も注記した。\
　 PukiWiki のセル結合で階層を表していた 4 つの表を、\
　 採番とインデントで表す形に組み直した。\
　 UP（存在確認）と UV（本人確認）の違い、`user.id` に個人情報を入れない理由、\
　 rpId の制約が実装パターンを縛る理由を補足。
　 `MS_Fido2NetLib.md`: 見出し「HTPM + WebAPI」→「HTML + WebAPI」、\
　 引用中の「the clientt」→「the client」を修正。\
　 `SignatureCounter` が認証器のクローン検知に、\
　 `AaGuid` が認証器モデルの特定に使われる点、\
　 options の一時保存がリプレイ対策の要である点を補足。

### フェーズ109（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/`

[OpenID Connect](MS_OpenIDConnect) の各論（暗号関連・クライアント認証・\
ユーザー属性クレーム・Discovery・Dynamic Client Registration・Self-Issued OP・\
ACR・Identity Assurance）と、\
[OAuth 2.0 for Native Apps](MS_OAuthForNativeApps) の姉妹ページ 2 件を移行した。\
これにより [OpenID Connect](MS_OpenIDConnect) 本体のプレースホルダは全て解消した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| OpenID Connect - 暗号関連 | [`MS_OIDCCrypto.md`](MS_OIDCCrypto) | `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/` | 2020-02-09 |
| OpenID Connect - ユーザー属性クレーム関連 | [`MS_OIDCUserInfoClaims.md`](MS_OIDCUserInfoClaims) | `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/` | 2019-06-19 |
| OpenID Connect - クライアント認証 | [`MS_OIDCClientAuth.md`](MS_OIDCClientAuth) | `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/` | 2020-02-23 |
| OpenID Connect - Self-Issued OP | [`MS_OIDCSelfIssuedOP.md`](MS_OIDCSelfIssuedOP) | `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/` | 2019-06-05 |
| OpenID Connect - Discovery | [`MS_OIDCDiscovery.md`](MS_OIDCDiscovery) | `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/` | 2019-09-04 |
| OpenID Connect - Dynamic Client Registration | [`MS_OIDCDynamicClientRegistration.md`](MS_OIDCDynamicClientRegistration) | `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/` | 2019-07-04 |
| OpenID Connect - Authentication Context Class Reference | [`MS_OIDCAuthenticationContextClassReference.md`](MS_OIDCAuthenticationContextClassReference) | `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/` | 2019-04-20 |
| OpenID Connect for Identity Assurance | [`MS_OIDCIdentityAssurance.md`](MS_OIDCIdentityAssurance) | `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/` | 2021-02-10 |
| OAuth 2.0 for Browser-Based Apps | [`MS_OAuthForBrowserBasedApps.md`](MS_OAuthForBrowserBasedApps) | `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/` | 2021-04-21 |
| AppAuth | [`MS_AppAuth.md`](MS_AppAuth) | `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/` | 2021-04-21 |

※ 添付ファイルなし。

※ 正誤・補足の主なもの。

　 `MS_OIDCCrypto.md`: 鍵のローテーションの節で\
　 「`jwks_uri` で、**秘密鍵**のセットを JWK Set として公開する」と\
　 書かれていたが、公開するのは公開鍵である旨を注記（元の記述は残置）。\
　 OpenID Connect では**署名済みの JWS を JWE で包む**（Nested JWT）順序が\
　 決まっている理由、署名と暗号化でローテーションの主体が入れ替わる理由を補足。
　 `MS_OIDCClientAuth.md`: 5 つの認証方式を\
　 「秘密の値が回線に乗るか」で対比した表を補い、\
　 [FAPI](MS_FAPI) では `private_key_jwt`（または mTLS）が要求される旨を注記。\
　 `iss` と `sub` がどちらも `client_id` になる理由、\
　 `aud` を Token エンドポイントの URL にする理由も補足。\
　 セル結合で書かれていたクレームの表は `〃` に置き換えた。
　 `MS_OIDCUserInfoClaims.md`: `formatted` の説明が\
　 「フォーマットされたフル**メールアドレス**」となっていたが、\
　 `address` の下位項目なので「フル**住所**」に修正。\
　 `value` の「用途不明確」については、\
　 「この値であることを確認したい」ときに使う旨を補った。\
　 `email_verified` を見ずに名寄せしてはならない理由、\
　 ID トークンと UserInfo の `sub` を突き合わせる理由\
　 （Token Substitution 対策）、\
　 Normal / Aggregated / Distributed の違いを表で補足。
　 `MS_OIDCDiscovery.md`: `jwk_url` は draft 段階の名前で、\
　 実際の仕様およびページ内のサンプルでは **`jwks_uri`** である旨を注記。\
　 「Client を**に**登録する人に向けて」（2 箇所）の衍字を修正。\
　 Discovery が「OP ディスカバリ（WebFinger）」と\
　 「OP 構成情報」の 2 段構えである点、`issuer` の一致確認が\
　 IdP Mix-Up 攻撃の対策になる点、RFC 8414 との関係を補足。
　 `MS_OIDCDynamicClientRegistration.md`: 元ページで\
　 「構成の更新リクエスト・レスポンス」のレスポンスが「・・・」のみだったため補完し、\
　 併せて **OIDC 本体が定義するのは GET だけ**で更新・削除は RFC 7592 側である旨を注記。\
　 セル結合で書かれていた暗号関連パラメタの表は「対象」列を追加して組み直した。\
　 Discovery の `*_supported` と Registration のパラメタが対になっている構造、\
　 `sector_identifier_uri` が必要になる理由、\
　 「標準的な解決策が期待される」とされていた課題が\
　 PKCE と RFC 8252 で解決済みである旨を補足。
　 `MS_OIDCSelfIssuedOP.md`: `registration` と `id_token_hint` に付いていた「★」が\
　 **SIOP 固有のパラメタ**を示す印と読める旨を注記。\
　 元ページで「・・・」のみだった応用の 2 つ目を、\
　 **SIOP v2 と Verifiable Credentials（OID4VP）**への展開として補完。\
　 `sub` が鍵の拇印であることの意味、\
　 Public Client の弱点を補う使い方を補足。
　 `MS_OIDCAuthenticationContextClassReference.md`: 「JSON を base64url？」という\
　 疑問について、`claims` パラメタは JSON をそのまま URL エンコードする\
　 （base64url は不要）旨を補った。\
　 ACR の値が SAML 2.0 から借りたものである点、\
　 `acr_values` は Voluntary にしかならず強制には `claims` の\
　 `"essential": true` が必要な点を補足。
　 `MS_OIDCIdentityAssurance.md`: `verified_claims` が\
　 `verification`（どう確認したか）と `claims`（確認できた属性）に分かれる構造、\
　 本仕様が 2022 年に Final になった旨を補足。
　 `MS_OAuthForBrowserBasedApps.md`: 「バックエンド**コン・ポーネント**」（3 箇所）の\
　 中黒の位置を修正。\
　 本ページの「バックエンド・コンポーネント」が現在の **BFF** にあたり、\
　 後継の草案では第一の選択肢として整理されている点、\
　 Implicit Flow が [OAuth 2.1](MS_OAuth21) で正式に廃止された点、\
　 「1 回限りの使用」が Refresh Token Rotation として定着した点を補足。
　 `MS_AppAuth.md`: WebView を避ける理由\
　 （ホスト アプリから覗ける・接続先を確認できない・SSO が効かない）を補足。\
　 AppAuth-JS の更新頻度が落ちており、\
　 ブラウザ アプリのトークン保管は Web Storage ではなく\
　 BFF に置く方向へ整理されている旨も注記。

※ 台帳の整理（フェーズ107〜109 に付随して実施）

- TODO.md から**移行済みの 30 行を削除**した。

- **新たに 6 件を予約**した。

| 元ページ名 | 予約ファイル名 | リンク元 |
| --- | --- | --- |
| 2FAのUserExperience | `MS_2FAUserExperience.md` | `MS_WebAuthnImplementation.md` |
| OAuth 2.0 Threat Model (Implicit Flow) | `MS_OAuthThreatModelImplicitFlow.md` | `MS_OAuthSecurityTopics.md` |
| OAuth 2.0 Security Best Current Practice | `MS_OAuthSecurityBCP.md` | `MS_OAuthSecurityTopics.md` |
| JWTのコンテキストで何故かSessionとかCookieとか | `MS_JWTSessionCookie.md` | `MS_OAuthSecurityTopics.md` |
| PasswordlessのUserExperience | `MS_PasswordlessUserExperience.md` | `MS_WebAuthnImplementation.md` |
| eKYC（electronic Know Your Customer） | `DNET_eKYC.md` | `MS_OIDCIdentityAssurance.md` |

### フェーズ110（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/`、\
`.../infrastructure/identity/authentication/`

[OAuth 2.0 のセキュリティ関連トピック](MS_OAuthSecurityTopics)から辿れる\
脅威モデル・ベストプラクティス系と、[WebAuthnの実装](MS_WebAuthnImplementation)から\
辿れる UX 系を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| OAuth 2.0 Threat Model and Security Considerations | [`MS_OAuthThreatModel.md`](MS_OAuthThreatModel) | `.../identity/federation/oidc/` | 2018-11-22 |
| OAuth 2.0 Threat Model (Implicit Flow) | [`MS_OAuthThreatModelImplicitFlow.md`](MS_OAuthThreatModelImplicitFlow) | `.../identity/federation/oidc/` | 2020-10-13 |
| OAuth 2.0 Security Best Current Practice | [`MS_OAuthSecurityBCP.md`](MS_OAuthSecurityBCP) | `.../identity/federation/oidc/` | 2019-07-18 |
| Resource Indicators for OAuth 2.0 | [`MS_ResourceIndicators.md`](MS_ResourceIndicators) | `.../identity/federation/oidc/` | 2021-07-14 |
| UserAgentでOAuth2のTokenを取得するベスト・プラクティス | [`MS_UserAgentOAuthBestPractice.md`](MS_UserAgentOAuthBestPractice) | `.../identity/federation/oidc/` | 2026-06-04 |
| Transactional Authorization(XYZ) | [`MS_TransactionalAuthorization.md`](MS_TransactionalAuthorization) | `.../identity/federation/oidc/` | 2026-06-04 |
| JWTのコンテキストで何故かSessionとかCookieとか | [`MS_JWTSessionCookie.md`](MS_JWTSessionCookie) | `.../identity/federation/oidc/` | 2021-11-15 |
| OAuthによる外部ログイン（認証）の研究 | [`MS_OAuthExternalLoginResearch.md`](MS_OAuthExternalLoginResearch) | `.../identity/federation/oidc/` | 2021-07-14 |
| 2FAのUserExperience | [`MS_2FAUserExperience.md`](MS_2FAUserExperience) | `.../identity/authentication/` | 2019-03-01 |
| PasswordlessのUserExperience | [`MS_PasswordlessUserExperience.md`](MS_PasswordlessUserExperience) | `.../identity/authentication/` | 2019-02-19 |

※ 添付ファイル 1 件。

| 元ページ名 | 添付ファイル | 出力先 |
| --- | --- | --- |
| UserAgentでOAuth2のTokenを取得するベスト・プラクティス | （図 1 点） | `MS_UserAgentOAuthBestPractice_1.jpg` |

※ 正誤・補足の主なもの。

　 `MS_OAuthThreatModel.md`: 「RFC 6819 が最新」という書き方だったが、\
　 現在は **OAuth 2.0 Security BCP（RFC 9700）**が上位に来ている旨を補足。\
　 元ページの「今後は〜」の記述が現在では逆転している点を移行メモで注記。

　 `MS_OAuthSecurityBCP.md`: 衍字・正誤を 3 箇所修正。\
　 2025 年に **RFC 9700** として発行された旨、\
　 code 注入対策として `iss` パラメタ（RFC 9207）が標準化された旨、\
　 PoP の主流が **DPoP と mTLS** に定まった旨を補足。

　 `MS_ResourceIndicators.md`: **RFC 8707** として発行済みである旨と、\
　 `resource` パラメタの具体的な使い方を補足。

　 `MS_UserAgentOAuthBestPractice.md`: 元ページの「結論が出ていない」という\
　 記述に対し、その後 **Authorization Code + PKCE に収束**した旨、\
　 Token Binding が普及しなかった旨を補足。\
　 SPA（BFF 前提）とスマホ（AppAuth 前提）で結論が異なる点も整理した。

　 `MS_TransactionalAuthorization.md`: XYZ が **GNAP（RFC 9635）**として\
　 2024 年に発行された旨と、OAuth 2.0 との設計思想の対比を補足。

　 `MS_2FAUserExperience.md` / `MS_PasswordlessUserExperience.md`: \
　 いずれも図中心の短いページで、本文の主張はそのまま維持した。

### フェーズ111（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/`、\
`.../infrastructure/platform/azure/`

[OAuth 2.0 拡張](MS_OAuth20Extensions)配下の PoP 系仕様と、\
[AzureのAI系サービス](MS_AzureAIServices)配下の未移行ページを移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| OAuth2.0 Proof of Possession | [`MS_OAuthPoP.md`](MS_OAuthPoP) | `.../identity/federation/oidc/` | 2026-06-05 |
| OAuth 2.0 Mutual TLS Client Authentication and Certificate Bound Access Tokens | [`MS_OAuthMTLS.md`](MS_OAuthMTLS) | `.../identity/federation/oidc/` | 2026-06-05 |
| JWT bearer token authorizationグラント種別 | [`MS_JWTBearerGrant.md`](MS_JWTBearerGrant) | `.../identity/federation/oidc/` | 2026-05-20 |
| jose-jwt | [`MS_JoseJwt.md`](MS_JoseJwt) | `.../identity/federation/oidc/` | 2019-01-17 |
| Microsoft Cognitive Services | [`MS_MicrosoftCognitiveServices.md`](MS_MicrosoftCognitiveServices) | `.../platform/azure/` | 2020-11-17 |
| Azure AI インフラストラクチャ | [`MS_AzureAIInfrastructure.md`](MS_AzureAIInfrastructure) | `.../platform/azure/` | 2022-03-10 |
| Azure Applied AI Services | [`MS_AzureAppliedAIServices.md`](MS_AzureAppliedAIServices) | `.../platform/azure/` | 2024-11-26 |
| Azure LUIS(Language Understanding Intelligent Service) | [`MS_AzureLUIS.md`](MS_AzureLUIS) | `.../platform/azure/` | 2021-10-18 |
| Azure DSVM / DLVM | [`MS_AzureDSVM.md`](MS_AzureDSVM) | `.../platform/azure/` | 2021-10-18 |
| AzureのNotebook | [`MS_AzureNotebook.md`](MS_AzureNotebook) | `.../platform/azure/` | 2022-03-11 |

※ 添付ファイル 2 件。

| 元ページ名 | 添付ファイル | 出力先 |
| --- | --- | --- |
| jose-jwt | （図 2 点） | `MS_JoseJwt_1.png`、`MS_JoseJwt_2.png` |

※ 正誤・補足の主なもの。

　 `MS_OAuthMTLS.md`: 誤字・助詞を 3 箇所修正。\
　 本仕様が「**mTLS によるクライアント認証**」と\
　 「**証明書に束縛されたアクセストークン**」という\
　 2 つの機能を 1 本にまとめたものである旨、\
　 実装上は **TLS 終端（リバース プロキシ）でクライアント証明書を\
　 どうバックエンドに渡すか**が最大の課題になる旨を補足。\
　 RFC 8705 として発行済みである点も明記した。

　 `MS_JWTBearerGrant.md`: 衍字・正誤を 4 箇所修正。\
　 元ページ中の疑問（アサーションの発行者と署名鍵の関係）に対する答えを補足。\
　 **ADAL は廃止**され MSAL に移行済みである旨も注記。

　 `MS_JoseJwt.md`: 検証結果の表で **Windows と Linux の差**が\
　 何に起因するか（CNG が Windows 専用 API であること、\
　 AES-GCM 系が .NET Core の Linux 実装で例外になること）を補足。\
　 元ページのパス表記の不一致を移行メモで注記。

　 `MS_AzureLUIS.md`: **LUIS は 2025 年 10 月に提供終了**し、\
　 Conversational Language Understanding に統合された旨を補足。

　 `MS_AzureDSVM.md`: **DLVM は DSVM に統合**され単独提供が終了した旨を補足。\
　 元ページに同名の見出しが重複していた点を移行メモで注記。

　 `MS_AzureNotebook.md`: **Azure Notebooks は 2021 年に終了**し、\
　 Azure Machine Learning のノートブックへ移行した旨、\
　 **Azure Data Studio も 2026 年 2 月に提供終了**である旨を補足。

　 `MS_AzureAppliedAIServices.md`: Cognitive Services との違い（\
　 「部品」ではなく「シナリオ単位の完成品」）と、\
　 その後 **Azure AI Services へ再編**された旨を補足。

### フェーズ112（10ページ）

配置先: `techinfoofmicrosofttech/testing/scm/`、`.../infrastructure/webapi/`、\
`.../infrastructure/platform/azure/`

[GitHub](MS_GitHub)配下、[Web API](MS_WebAPI)配下の CSP、\
および DX 系（[.NET for Apache Spark](MS_DotNetForApacheSpark)、\
[Azure Machine Learning](MS_AzureMachineLearning)、\
[Azure IoT Hub](MS_AzureIoTHub)）のチュートリアル系を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| GitHub 資格 | [`MS_GitHubCertification.md`](MS_GitHubCertification) | `techinfoofmicrosofttech/testing/scm/` | 2025-03-16 |
| GitHub CLI | [`MS_GitHubCLI.md`](MS_GitHubCLI) | `techinfoofmicrosofttech/testing/scm/` | 2026-07-20 |
| Content-Security-Policy | [`MS_ContentSecurityPolicy.md`](MS_ContentSecurityPolicy) | `.../infrastructure/webapi/` | 2021-08-02 |
| .NET for Apache Sparkのデータ接続 | [`MS_DotNetForApacheSparkDataAccess.md`](MS_DotNetForApacheSparkDataAccess) | `.../platform/azure/` | 2021-10-20 |
| .NET for Apache Sparkチュートリアル | [`MS_DotNetForApacheSparkTutorial.md`](MS_DotNetForApacheSparkTutorial) | `.../platform/azure/` | 2021-09-29 |
| Azure Machine Learningのモデルのデプロイ | [`MS_AzureMachineLearningDeploy.md`](MS_AzureMachineLearningDeploy) | `.../platform/azure/` | 2022-03-15 |
| Azure Machine Learningのアルゴリズム・モデル | [`MS_AzureMachineLearningAlgorithms.md`](MS_AzureMachineLearningAlgorithms) | `.../platform/azure/` | 2022-09-05 |
| Azure Machine Learningチュートリアル | [`MS_AzureMachineLearningTutorial.md`](MS_AzureMachineLearningTutorial) | `.../platform/azure/` | 2022-12-08 |
| Azure IoT Hubチュートリアル | [`MS_AzureIoTHubTutorial.md`](MS_AzureIoTHubTutorial) | `.../platform/azure/` | 2023-07-31 |
| Azure IoT Edgeチュートリアル | [`MS_AzureIoTEdgeTutorial.md`](MS_AzureIoTEdgeTutorial) | `.../platform/azure/` | 2023-09-19 |

※ 添付ファイルなし。

※ 正誤・補足の主なもの。

　 `MS_ContentSecurityPolicy.md`: 脱字を修正し、リンク切れ URL を移行メモで注記。\
　 CSP は XSS 対策の「二の矢」であり出力エンコードの代替ではない旨、\
　 `meta` タグでは `frame-ancestors` などが効かない旨、\
　 現在の推奨が **nonce + `strict-dynamic`** である旨を補足。

　 `MS_DotNetForApacheSparkTutorial.md`: 脱字を修正。\
　 **.NET for Apache Spark は 2024 年 12 月にサポート終了**した旨、\
　 `Could not load type` の原因（`microsoft-spark-*.jar` と\
　 `Microsoft.Spark` パッケージのバージョン不一致）、\
　 Spark の遅延評価が効く理由を補足。\
　 元ページで参照されていた **Channel 9 は終了**している旨も注記。

　 `MS_DotNetForApacheSparkDataAccess.md`: **WASB は非推奨**で\
　 現在は ABFS（ADLS Gen2）を使う旨、\
　 `WriteStream()` の戻り値が `DataFrame` ではない旨、\
　 Event Hubs の Kafka エンドポイントで詰まりやすい 3 点を補足。

　 `MS_AzureMachineLearningTutorial.md` / `MS_AzureMachineLearningAlgorithms.md` / \
　 `MS_AzureMachineLearningDeploy.md`: 誤字・文字化け・空節・URL 欠落を\
　 あわせて 8 箇所ほど移行メモで注記のうえ修正。\
　 コンピューティング インスタンスとクラスタの違い、\
　 SHAP と LIME の違い、CLI と SDK の版が「ややこしい」理由を補足。

　 `MS_AzureIoTHubTutorial.md`: 誤字を修正。\
　 Device / Service Endpoint の区別、DPS の位置づけ、\
　 デバイス ツインの desired / reported の関係を補足。\
　 **Time Series Insights は 2024 年 7 月に終了**している旨も注記。

　 `MS_AzureIoTEdgeTutorial.md`: 脱字を修正。\
　 **EFLOW は Windows 上の Linux VM** である旨、\
　 `config.yaml` が現在は `config.toml` である旨を補足。

　 `MS_GitHubCLI.md`: 衍字を修正。`git` と `gh` の違い、\
　 複数アカウントの使い分け（`gh auth switch`）を補足。

※ 台帳の整理（フェーズ110〜112 に付随して実施）

- TODO.md から**移行済みの 30 行を削除**した。

- 既存ページ中のプレースホルダ **79 箇所**を Markdown リンクに張り替えた\
  （`MS_OAuthMTLS` 12 箇所、`MS_DotNetForApacheSparkTutorial` 13 箇所、\
  `MS_JWTBearerGrant` 6 箇所ほか）。

- **新たに 17 件を予約**した。

| 元ページ名 | 予約ファイル名 | リンク元 |
| --- | --- | --- |
| OAuth 2.0 Threat Model (Role) | `MS_OAuthThreatModelRole.md` | `MS_OAuthThreatModel.md` |
| OAuth 2.0 Threat Model (Flow) | `MS_OAuthThreatModelFlow.md` | `MS_OAuthThreatModel.md`、`MS_OAuthThreatModelImplicitFlow.md` |
| OAuth 2.0 Threat Model (Access) | `MS_OAuthThreatModelAccess.md` | `MS_OAuthThreatModel.md` |
| OAuth 2.0 Threat Model (Authorization code Flow) | `MS_OAuthThreatModelAuthCodeFlow.md` | `MS_OAuthThreatModelImplicitFlow.md` |
| OAuth 2.0 Security Considerations (General) | `MS_OAuthSecurityConsiderationsGeneral.md` | `MS_OAuthThreatModel.md` |
| OAuth 2.0 Security Considerations (Role) | `MS_OAuthSecurityConsiderationsRole.md` | `MS_OAuthThreatModel.md` |
| OAuth 2.0 Token Binding | `MS_OAuthTokenBinding.md` | `MS_OAuthMTLS.md` |
| Authorization Code Grant Flow with PKCE | `MS_AuthCodeGrantFlowWithPKCE.md` | `MS_UserAgentOAuthBestPractice.md` |
| Azure Event Hubsチュートリアル | `MS_AzureEventHubsTutorial.md` | `MS_DotNetForApacheSparkDataAccess.md` |
| .NET for Apache SparkのSQL | `MS_DotNetForApacheSparkSQL.md` | `MS_DotNetForApacheSparkDataAccess.md`、`MS_DotNetForApacheSparkTutorial.md` |
| GitHub Foundations | `MS_GitHubFoundations.md` | `MS_GitHubCertification.md` |
| GitHub資格Copilot | `MS_GitHubCertCopilot.md` | `MS_GitHubCertification.md` |
| JupyterLab | `DNET_JupyterLab.md` | `MS_AzureMachineLearningTutorial.md` |
| nc (netcat) コマンド | `DNET_NcCommand.md` | `MS_DotNetForApacheSparkTutorial.md` |
| ニューラルネットワーク | `DNET_NeuralNetwork.md` | `MS_AzureMachineLearningAlgorithms.md` |
| AIプロジェクトのマネジメント | `DNET_AIProjectManagement.md` | `MS_AzureMachineLearningAlgorithms.md` |
| データマイニング（DM）- DataSet | `DNET_DataMiningDataSet.md` | `MS_AzureMachineLearningTutorial.md` |

### フェーズ113（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/identity/federation/oidc/`

[OAuth 2.0 Threat Model and Security Considerations](MS_OAuthThreatModel)（RFC 6819）の\
配下にぶら下がる脅威モデル／セキュリティ考慮事項を一式移行し、\
併せて [OAuth PKCE](MS_OAuthPKCE)配下と\
[OpenID / OAuth / OpenID Connect](MS_OpenIDOAuth)配下の残りを片付けた。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| OAuth 2.0 Threat Model (Role) | [`MS_OAuthThreatModelRole.md`](MS_OAuthThreatModelRole) | `.../identity/federation/oidc/` | 2018-10-26 |
| OAuth 2.0 Threat Model (Flow) | [`MS_OAuthThreatModelFlow.md`](MS_OAuthThreatModelFlow) | `.../identity/federation/oidc/` | 2020-05-07 |
| OAuth 2.0 Threat Model (Access) | [`MS_OAuthThreatModelAccess.md`](MS_OAuthThreatModelAccess) | `.../identity/federation/oidc/` | 2018-10-26 |
| OAuth 2.0 Threat Model (Authorization code Flow) | [`MS_OAuthThreatModelAuthCodeFlow.md`](MS_OAuthThreatModelAuthCodeFlow) | `.../identity/federation/oidc/` | 2018-10-26 |
| OAuth 2.0 Threat Model (Resource Owner Password Credentials Flow) | [`MS_OAuthThreatModelROPCFlow.md`](MS_OAuthThreatModelROPCFlow) | `.../identity/federation/oidc/` | 2018-10-26 |
| OAuth 2.0 Security Considerations (General) | [`MS_OAuthSecurityConsiderationsGeneral.md`](MS_OAuthSecurityConsiderationsGeneral) | `.../identity/federation/oidc/` | 2018-10-26 |
| OAuth 2.0 Security Considerations (Role) | [`MS_OAuthSecurityConsiderationsRole.md`](MS_OAuthSecurityConsiderationsRole) | `.../identity/federation/oidc/` | 2019-03-01 |
| OAuth 2.0 Token Binding | [`MS_OAuthTokenBinding.md`](MS_OAuthTokenBinding) | `.../identity/federation/oidc/` | 2026-06-04 |
| Authorization Code Grant Flow with PKCE | [`MS_AuthCodeGrantFlowWithPKCE.md`](MS_AuthCodeGrantFlowWithPKCE) | `.../identity/federation/oidc/` | 2020-11-27 |
| OAuth / OpenID Connectによる課題解決 | [`MS_OAuthOIDCProblemSolving.md`](MS_OAuthOIDCProblemSolving) | `.../identity/federation/oidc/` | 2020-11-28 |

※ 添付ファイル 1 件。

| 元ページ名 | 添付ファイル | 出力先 |
| --- | --- | --- |
| OAuth / OpenID Connectによる課題解決 | （図 1 点） | `MS_OAuthOIDCProblemSolving_1.png` |

※ 元ページは相互に**ページ内アンカー**（`#xxxxxxxx`）で参照し合う構成だったが、\
　 GitHub Wiki では見出しテキストからアンカーが生成されるため、\
　 元アンカーをそのまま持ち込めない。\
　 このため、他ページの特定の節を指す参照は\
　 **ページへのリンク＋節名の明示**に置き換えた\
　 （例：「[OAuth 2.0 Threat Model (Role)](MS_OAuthThreatModelRole)の\
　 「refresh_token の入手」と同じ」）。

※ 正誤・補足の主なもの。

　 `MS_OAuthThreatModelFlow.md`: 4 グラント種別のうち\
　 **Implicit と ROPC が [OAuth 2.1](MS_OAuth21) で廃止**され、\
　 現在は Authorization Code + [PKCE](MS_OAuthPKCE) /\
　 Client Credentials /\
　 [Device Authorization Grant](MS_DeviceAuthorizationGrant)の\
　 3 択に整理された旨を表で補足。\
　 また、`state` パラメタでは code 注入を防げず、\
　 PKCE と `iss` パラメタ（RFC 9207）が必要である旨を補った。

　 `MS_OAuthThreatModelAuthCodeFlow.md`: 「code と client を紐付ける仕組みを\
　 導入すれば対策は可能と思われる」という元ページの推測が、\
　 その後 [PKCE](MS_OAuthPKCE)（RFC 7636）として標準化された旨を補足。\
　 「些細ではない量のエントロピー」（"non-trivial amount of entropy" の直訳）を\
　 意味の通る表現に改めた。

　 `MS_OAuthThreatModelROPCFlow.md`: ROPC が\
　 [Security BCP](MS_OAuthSecurityBCP)（RFC 9700）で禁止された旨、\
　 廃止の決め手が **MFA・リスクベース認証・パスワードレスが\
　 一切使えない**点である旨を補足。誤字「啓示」→「開示」を修正。

　 `MS_OAuthSecurityConsiderationsGeneral.md`: 意味の取れなかった\
　 「非対称暗号使用による**許可サーバ解放**」を、RFC 6819 原文\
　 （"relieves the authorization server"）に照らして\
　 「Authorization Server の負荷軽減」と解し注記。\
　 「コンフェデンシャル」→「コンフィデンシャル」、\
　 「アクセク可能」→「アクセス可能」を修正。

　 `MS_OAuthSecurityConsiderationsRole.md`: 脅威に挙がる「リエンジ攻撃」を\
　 「リバース・エンジニアリング攻撃」の脱字と解して補い、\
　 「事実回復後のメカニズム」を「事後の回復メカニズム」と読み替えた。\
　 「トークン内の暗号化セクションに `client_secret` を同梱」という案が\
　 採用されず、現在は `cnf` クレーム（[mTLS](MS_OAuthMTLS) /\
　 [DPoP](MS_OAuthDPoP)）に落ち着いた旨を補足。

　 `MS_OAuthThreatModelRole.md`: 「token : 認可画面**が**表示しない」の助詞、\
　 括弧の対応漏れを修正。\
　 「ネイティブアプリにもインストール固有の `client_secret` を持たせる」という\
　 前提が、現在は「Public Client に秘密を持たせず PKCE で守る」に\
　 変わっている旨を補足。

　 `MS_OAuthTokenBinding.md`: Token Binding が\
　 **ブラウザ側の実装撤回により廃案**となった経緯と、\
　 後継が [mTLS](MS_OAuthMTLS) / [DPoP](MS_OAuthDPoP) である旨を補足。

　 `MS_AuthCodeGrantFlowWithPKCE.md`: SPA が Public Client であり\
　 `client_secret` は「不要」ではなく「持てない」旨、\
　 `code_verifier` は `sessionStorage` に置くのが一般的である旨、\
　 現在の第一選択が **BFF** である旨を補足。

　 `MS_OAuthOIDCProblemSolving.md`: 「Application **Programing** Interface」\
　 「システム間連**系**」の誤字を修正。\
　 IdP と STS を分けて捉える意味、Authorization Server / Client の\
　 セッションと AccessToken の 3 つが独立している点を表で整理した。\
　 「3 つの段階がある」としながら 2 つしか記述がない点を移行メモで注記。

### フェーズ114（10ページ）

配置先: `techinfoofmicrosofttech/testing/scm/`

フェーズ112 で移行した[GitHub 資格](MS_GitHubCertification)の配下\
（[GitHub Foundations](MS_GitHubFoundations) /\
[GitHub資格Copilot](MS_GitHubCertCopilot)と、その学習コンテンツ）を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| GitHub Foundations | [`MS_GitHubFoundations.md`](MS_GitHubFoundations) | `techinfoofmicrosofttech/testing/scm/` | 2025-03-25 |
| GitHub資格Copilot | [`MS_GitHubCertCopilot.md`](MS_GitHubCertCopilot) | `techinfoofmicrosofttech/testing/scm/` | 2025-04-01 |
| GitHub Foundations - 学習ガイドPDF | [`MS_GitHubFoundationsStudyGuide.md`](MS_GitHubFoundationsStudyGuide) | `techinfoofmicrosofttech/testing/scm/` | 2025-03-16 |
| GitHub Foundations トレーニング | [`MS_GitHubFoundationsTraining.md`](MS_GitHubFoundationsTraining) | `techinfoofmicrosofttech/testing/scm/` | 2026-07-19 |
| GitHub Foundaitons ハンズオン | [`MS_GitHubFoundationsHandsOn.md`](MS_GitHubFoundationsHandsOn) | `techinfoofmicrosofttech/testing/scm/` | 2025-03-16 |
| GitHub Foundaitons MS Learn Collections | [`MS_GitHubFoundationsMSLearn.md`](MS_GitHubFoundationsMSLearn) | `techinfoofmicrosofttech/testing/scm/` | 2025-03-26 |
| LinkedIn Prepare for the GitHub Foundations Certification | [`MS_GitHubFoundationsLinkedIn.md`](MS_GitHubFoundationsLinkedIn) | `techinfoofmicrosofttech/testing/scm/` | 2025-03-16 |
| GitHub Foundations模擬試験 | [`MS_GitHubFoundationsPracticeExam.md`](MS_GitHubFoundationsPracticeExam) | `techinfoofmicrosofttech/testing/scm/` | 2025-03-28 |
| GitHub Copilot - 学習ガイドPDF | [`MS_GitHubCopilotStudyGuide.md`](MS_GitHubCopilotStudyGuide) | `techinfoofmicrosofttech/testing/scm/` | 2025-03-18 |
| GitHub Copilot模擬試験 | [`MS_GitHubCopilotPracticeExam.md`](MS_GitHubCopilotPracticeExam) | `techinfoofmicrosofttech/testing/scm/` | 2025-03-31 |

※ 添付ファイルなし。

※ 元ページ名の綴りについて。\
　 「ハンズオン」「MS Learn Collections」の 2 ページは、\
　 元ページ名が「GitHub **Foundaitons**」（`Foundations` の綴り間違い）である。\
　 ページ名（H1）は元ページ名のまま残し、\
　 **ファイル名のみ正しい綴り**（`MS_GitHubFoundations*`）に統一した。

※ 「GitHub Foundations - 学習ガイドPDF」「LinkedIn Prepare for the …」の 2 ページは\
　 元ページに Tags 行が無かったため、同列のページに合わせて付与した。

※ 「GitHub Copilot MS Learn Collections」（136KB）は分量が大きいため\
　 本フェーズでは移行せず、`MS_GitHubCopilotMSLearn.md` として予約した。

※ 正誤・補足の主なもの。

　 `MS_GitHubFoundationsStudyGuide.md`: Domain 3（30%）と Domain 1（22%）で\
　 出題の過半を占める旨を配点表から補足。\
　 PDF 転記由来の誤り（Domain 7 で 2 項目が 1 行に潰れていた箇所、\
　 「how do to start」）を修正。

　 `MS_GitHubCopilotStudyGuide.md`: PDF 由来の誤字\
　 （`dept` → `depth`、`exlcusions` → `exclusions`、\
　 `confiture` → `configure`、`promoting` → `prompting`、\
　 `stores` → `stored`）を修正。\
　 Individual / Business / Enterprise というプラン区分が\
　 その後 Free / Pro / Pro+ / Business / Enterprise に再編された旨を補足。

　 `MS_GitHubFoundationsPracticeExam.md`: 見出し「ブラン」→「プラン」、\
　 「コード変更**二**関係ある」→「**に**関係ある」、括弧の欠落を修正。\
　 「`.docs` ディレクトリ」が正しくは `docs` である旨、\
　 `CODEOWNERS` / `LICENSE` の拡張子の扱い、\
　 「展開保護ルール」が GitHub Actions の Environment に付く\
　 **Deployment protection rules** である旨、\
　 2FA が既に必須化されている旨、\
　 SAML SSO と EMU の違いを表で補足。\
　 なお参考リンクのうち「Dumps」を掲げるサイトは\
　 受験規約（NDA）違反にあたる可能性がある旨を注記した。

　 `MS_GitHubFoundationsHandsOn.md`: 「転送を確認**ご**削除」→「確認**後**削除」、\
　 「Delete **brunch**」→「**branch**」、\
　 「2FA（**2FA** Authentication）」→「Two-Factor Authentication」を修正。\
　 github.dev vs Codespace の比較表は PukiWiki の横方向セル結合（`|>|`）を\
　 使っていたため、GitHub Markdown 用に「〃」で表現し直した。\
　 Organization / Team のロール表にヘッダ行を補った。

　 `MS_GitHubFoundationsTraining.md`: 「GitHub Copilot とは何ですか?」の\
　 行が二重になっていた箇所を 1 つにまとめ、\
　 URL が `...` で欠落していた「GitHub Packages の概要」に\
　 相当する公式ドキュメントの URL を補足として添えた。

　 `MS_GitHubFoundationsLinkedIn.md`: 表のヘッダ「dryi」を\
　 内容から「内容」の誤りと解して修正。

　 `MS_GitHubFoundationsMSLearn.md`: `git checkout` が\
　 Git 2.23 以降 `git restore` / `git switch` に分離された旨、\
　 「らしい」と留保されていた **SSWS** が Okta の API トークン用\
　 認証スキームである旨を補足。

　 `MS_GitHubCopilotPracticeExam.md`: 「Aze Data Studio」→\
　 「Azure Data Studio」、助詞・句点の誤りを修正。\
　 `copilot-instructions.md` が現在の主流である旨、\
　 重複検出フィルタ（duplication detector）の役割を補足。

### フェーズ115（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/platform/embedded/`、\
`.../platform/compati_layer/`、`.../platform/windows/`、\
`.../platform/virtualization/`、`.../infrastructure/windowsos/`

[組み込み系のWindowsを調査](MS_EmbeddedWindows)配下（CE / Embedded /\
Mobile / Phone）と [Azure Sphere](MS_AzureSphere)、\
[WSL](MS_WSL)配下の 2 ページ、\
および [リモートデスクトップサービス](MS_RemoteDesktopServices)・\
[VHD](MS_VHD)・[ウィンドウ・システム](MS_WindowSystem)配下の\
未移行ページを移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Windows CE | [`MS_WindowsCE.md`](MS_WindowsCE) | `.../platform/embedded/` | 2021-06-28 |
| Windows Embedded | [`MS_WindowsEmbedded.md`](MS_WindowsEmbedded) | `.../platform/embedded/` | 2021-06-28 |
| Windows Mobile | [`MS_WindowsMobile.md`](MS_WindowsMobile) | `.../platform/embedded/` | 2021-06-28 |
| Windows Phone | [`MS_WindowsPhone.md`](MS_WindowsPhone) | `.../platform/embedded/` | 2021-06-28 |
| Azure Sphere | [`MS_AzureSphere.md`](MS_AzureSphere) | `.../platform/embedded/` | 2022-09-12 |
| WSLでのWindowsとLinuxの相互運用 | [`MS_WSLInterop.md`](MS_WSLInterop) | `.../platform/compati_layer/` | 2021-01-28 |
| WindowsとWSL間の接続 | [`MS_WindowsWSLConnection.md`](MS_WindowsWSLConnection) | `.../platform/compati_layer/` | 2021-01-28 |
| RemoteApp | [`MS_RemoteApp.md`](MS_RemoteApp) | `.../platform/windows/` | 2018-02-08 |
| VHD boot | [`MS_VHDBoot.md`](MS_VHDBoot) | `.../platform/virtualization/` | 2018-02-08 |
| Windowを前面に出す | [`MS_BringWindowToFront.md`](MS_BringWindowToFront) | `.../infrastructure/windowsos/` | 2019-03-23 |

※ 添付ファイルなし。

※ 「Azure Sphere」は元ページの「戻る」が\
　 [IoT](MS_IoT) > [Microsoft Azure IoT](MS_AzureIoT)と\
　 [組み込み系のLinuxを調査](MS_EmbeddedLinux)の 2 系統だったため、\
　 主題の近い `platform/embedded/` に配置した\
　 （GitHub Wiki はファイル名で解決するため、リンクには影響しない）。

※ 正誤・補足の主なもの。

　 `MS_WindowsCE.md`: 「コントロールパネル UI **は**サポートは削除」の\
　 助詞を修正。\
　 Windows Embedded Compact 2013 が 2023 年 10 月に\
　 サポート終了しており、後継の [Windows 10 IoT](MS_Windows10IoT)とは\
　 **カーネルが別系統で互換性がない**旨、\
　 CE 6.0 でカーネルを再設計した意味を補足。

　 `MS_WindowsEmbedded.md`: 「提供を**初めた**」→「**始めた**」、\
　 文が途中で切れていた「車内案内表示装置などの」を修正。\
　 Standard / Industry 系が現在の\
　 **Windows 10/11 IoT Enterprise（LTSC）**に統合された旨、\
　 車載系が Android Automotive / QNX に置き換わった旨を補足。

　 `MS_WindowsMobile.md`: Windows Mobile 5.0 の「不揮発性メモリ」が\
　 **バッテリー切れでデータが消える仕様の解消**を指す旨、\
　 6.5 が iPhone に対する応急処置で間に合わなかった旨を補足。

　 `MS_WindowsPhone.md`: 7 → 8 でカーネルを入れ替えた際に\
　 7.x 端末がアップグレードできず、短期間に二度\
　 資産を切り捨てた経緯を補足。\
　 Windows 10 Mobile が 2019 年 12 月にサポート終了し、\
　 現在は他社 OS 上で自社サービスを動かす方針である旨も注記。

　 `MS_AzureSphere.md`: 認定 MCU / Azure Sphere OS /\
　 Security Service の 3 要素構成を表で補足。\
　 **2027 年 9 月にサービス終了**が告知されている旨と、\
　 代替の検討先（[DPS](MS_AzureIoTHubDPS)＋証明書、\
　 [Azure IoT Edge](MS_AzureIoTEdge)）を添えた。

　 `MS_WSLInterop.md`: 本文が **WSL1 前提**である点を明示し、\
　 WSL2 では `/mnt/c` が 9P 越しで遅いこと、\
　 相互運用の制御が現在は `/etc/wsl.conf` である旨、\
　 `WSLENV` のフラグ（`/p` `/l` `/u` `/w`）、\
　 Windows バイナリの出力が CP932 で返るため\
　 パイプ時に文字化けする旨を補足。

　 `MS_WindowsWSLConnection.md`: 「Soket 通信」→「Socket 通信」を修正。\
　 WSL1 と WSL2 で `localhost` の通り方が異なる点、\
　 WSL2 で繋がらない原因の大半がファイアウォールである点、\
　 Windows 11 のミラー化モードを表で補足。

　 `MS_RemoteApp.md`: コードサイニング証明書による署名が\
　 実務上ほぼ必須である旨、\
　 RemoteApp マネージャが Server 2012 以降\
　 サーバー マネージャーの「コレクション」に置き換わった旨、\
　 現在は [Azure Virtual Desktop（AVD）](MS_AzureVirtualDesktop)が\
　 同機能を提供している旨を補足。

　 `MS_VHDBoot.md`: 「Virtual Hard **Disc**」→「Disk」、\
　 「**OS**AHCI ドライバ」の衍字、コマンド例の「Winodws7」を修正。\
　 AHCI ドライバを有効化する理由（実機ブート時の\
　 `INACCESSIBLE_BOOT_DEVICE` 回避）と、\
　 UEFI 環境では `winload.efi` を指定する必要がある旨を補足。

　 `MS_BringWindowToFront.md`: 関数名が抜けていた\
　 「（ 関数の `SPI_GETFOREGROUNDLOCKTIMEOUT` の説明を参照）」に\
　 `SystemParametersInfo` を補い、引用中の\
　 「現在アクティ**なブ**スレッド」を修正。\
　 `SetForegroundWindow` が失敗せずタスクバー点滅で終わるため\
　 戻り値で検知しにくい旨、`AttachThreadInput` の副作用\
　 （相手スレッドのハングに巻き込まれる）、\
　 IE / ActiveX が終了した旨、\
　 現在はトースト通知や `FlashWindowEx` で代替すべき旨を補足。

※ 台帳の整理（フェーズ113〜115 に付随して実施）

- TODO.md から**移行済みの 18 行を削除**した\
  （今回の 30 ページのうち、事前に予約済みだったのは 18 件）。

- 既存ページ中のプレースホルダ **30 箇所**を Markdown リンクに張り替えた。

- **新たに 3 件を予約**した。

| 元ページ名 | 予約ファイル名 | リンク元 |
| --- | --- | --- |
| GitHub Copilot MS Learn Collections | `MS_GitHubCopilotMSLearn.md` | `MS_GitHubCertCopilot.md`、`MS_GitHubCopilotStudyGuide.md`、`MS_GitHubCopilotPracticeExam.md` |
| Gitの基本 | `DNET_GitBasics.md` | `MS_GitHubFoundationsHandsOn.md` |
| Github - フロー関連 | `DNET_GithubFlow.md` | `MS_GitHubFoundationsHandsOn.md` |

### フェーズ116（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/platform/azure/`、\
`.../infrastructure/identity/azuread/`

DX / Azure 系の未移行ページ（チュートリアル系・AI 系）と、\
Azure 関連の転送用ページ 3 件を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Azure Databricksチュートリアル | [`MS_AzureDatabricksTutorial.md`](MS_AzureDatabricksTutorial) | `.../platform/azure/` | 2022-03-04 |
| Azure AI 資格（AI-900） | [`MS_AzureAI900.md`](MS_AzureAI900) | `.../platform/azure/` | 2026-01-08 |
| Azure Event Hubsチュートリアル | [`MS_AzureEventHubsTutorial.md`](MS_AzureEventHubsTutorial) | `.../platform/azure/` | 2022-08-08 |
| Azure OpenAI Service | [`MS_AzureOpenAIService.md`](MS_AzureOpenAIService) | `.../platform/azure/` | 2026-06-10 |
| .NET for Apache SparkのSQL | [`MS_DotNetForApacheSparkSQL.md`](MS_DotNetForApacheSparkSQL) | `.../platform/azure/` | 2021-07-30 |
| Kafka .NET クライアント | [`MS_KafkaDotNetClient.md`](MS_KafkaDotNetClient) | `.../platform/azure/` | 2021-10-15 |
| VNETに接続する。 | [`MS_ConnectToVNet.md`](MS_ConnectToVNet) | `.../platform/azure/` | 2021-02-25 |
| Windows Virtual Desktop（WVD） | [`MS_WindowsVirtualDesktop.md`](MS_WindowsVirtualDesktop) | `.../platform/azure/` | 2021-06-24 |
| Azure Active Directory | [`MS_AzureAD.md`](MS_AzureAD) | `.../identity/azuread/` | 2021-02-24 |
| Azure Resource Manager | [`MS_AzureARM.md`](MS_AzureARM) | `.../identity/azuread/` | 2020-10-02 |

※ 添付ファイル 3 件。

| 元ページ名 | 添付ファイル | 出力先 |
| --- | --- | --- |
| Azure Databricksチュートリアル | （図 3 点） | `MS_AzureDatabricksTutorial_1.png`〜`_3.png` |

※ 転送用ページ 3 件について。\
　 「Azure Active Directory」「Azure Resource Manager」\
　 「Windows Virtual Desktop（WVD）」の 3 ページは、いずれも\
　 **転送先へのリンク 1 行だけの転送用ページ**（20〜113 バイト）だった。\
　 通称・旧称で辿ってきた読者の入口として意味があるため、\
　 フェーズ107 の「PuTTY」と同様、転送先を明示したうえで残した。\
　 なお、移行先のファイル名と紛れないよう、\
　 `MS_AzureAD.md` / `MS_AzureARM.md` /\
　 `MS_WindowsVirtualDesktop.md` という名前にしている。

※ 正誤・補足の主なもの。

　 `MS_AzureDatabricksTutorial.md`: 「データ・**パープライン**系」の誤字、\
　 `curl` の行継続 `\` の欠落を修正。\
　 元ページでは 3 つの節が同一アンカーを共有していたため、\
　 参照を節名の明示に置き換えた。\
　 `wasbs://` が非推奨で現在は `abfss://` である旨、\
　 Databricks CLI（レガシー）が非推奨である旨、\
　 `kafkashaded` プレフィックスが必要な理由（Runtime の shade）、\
　 `format("console")` が Notebook のセルに出ない理由を補足。\
　 エラー メッセージ中に**サブスクリプション ID を含む URL**が\
　 あったため伏せ字にした。

　 `MS_AzureAI900.md`: 助詞・誤字（「〜を事を目的とした」「しる場合」）、\
　 括弧の対応漏れ 4 箇所を修正。リンク先が空のリンクを本文内参照に置換。\
　 単一 / マルチ サービス リソースの違い、Face サービスが\
　 制限付きアクセスになった件、QnA Maker の終了と\
　 カスタム質問応答の中身、Azure AI Studio →\
　 Azure AI Foundry の改称完了、\
　 責任ある生成 AI の 4 段階（特定 → 測定 → 軽減 → 運用）を補足。\
　 参考リンクのうち braindump 系サイトは NDA 違反の恐れがある旨を注記。

　 `MS_AzureEventHubsTutorial.md`: 「データ・パープライン」の誤字、\
　 `az eventhubs namespace network-rule add` の `--action` の値の脱字、\
　 「③ メッセージ送受信編」の重複を修正。\
　 Kafka エンドポイントの互換範囲（ログ圧縮・トランザクション不可）、\
　 `RootManageSharedAccessKey` を配ってはならない旨を補足。

　 `MS_AzureOpenAIService.md`: 「AzureOpneAI」の誤字を修正。\
　 「デプロイ」がリソース デプロイとモデル デプロイの 2 つの意味で\
　 使われている点、グローバル標準 / 標準（リージョン）の違い、\
　 マネージド ID による接続を補足。

　 `MS_ConnectToVNet.md`: 「[Azure Peering Service](MS_AzurePeeringService)\
　 ≒ [Azure ExpressRoute](MS_AzureExpressRoute)」という元ページの整理に対し、\
　 **Peering Service では VNET に接続できない**（対象がパブリック\
　 エンドポイントのみ）点を表で補足。\
　 [Azure Private Link](MS_AzurePrivateLink)がオンプレからも\
　 到達できる旨も注記。

　 `MS_KafkaDotNetClient.md`: `SslCaLocation` がサーバー証明書の検証用で\
　 クライアント認証用ではない旨、現在は OAuth（マネージド ID）で\
　 接続できる旨を補足。

### フェーズ117（10ページ）

配置先: `techinfoofmicrosofttech/testing/vulnerability/`、\
`.../programming/encryption/`、`.../identity/federation/`、\
`.../platform/azure/`、`.../testing/tools/`、`.../testing/scm/`、\
`.../troubleshooting/log/`

セキュリティ・認証・テスト系の未移行ページを移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| RFC4949 Internet Security Glossary, Version 2 | [`MS_RFC4949.md`](MS_RFC4949) | `.../programming/encryption/` | 2018-10-09 |
| XSS対策の実装方針 | [`MS_XSSCountermeasures.md`](MS_XSSCountermeasures) | `.../testing/vulnerability/` | 2021-10-03 |
| SQLインジェクション対策の実装方針 | [`MS_SQLInjectionCountermeasures.md`](MS_SQLInjectionCountermeasures) | `.../testing/vulnerability/` | 2018-12-21 |
| OAuth 2.0 Device Flow | [`MS_OAuthDeviceFlow.md`](MS_OAuthDeviceFlow) | `.../identity/federation/oidc/` | 2020-12-17 |
| パススルー認証 | [`MS_PassThroughAuthentication.md`](MS_PassThroughAuthentication) | `.../identity/federation/` | 2017-04-05 |
| AKSをセキュアに利用する構築デモ | [`MS_AKSSecureDemo.md`](MS_AKSSecureDemo) | `.../platform/azure/` | 2021-09-30 |
| AKSをセキュアに利用する構築デモ（コピペ用） | [`MS_AKSSecureDemoCopy.md`](MS_AKSSecureDemoCopy) | `.../platform/azure/` | 2021-09-30 |
| Test Studio | [`MS_TestStudio.md`](MS_TestStudio) | `.../testing/tools/` | 2021-03-02 |
| GitBucket | [`MS_GitBucket.md`](MS_GitBucket) | `.../testing/scm/` | 2024-06-04 |
| LogParser | [`MS_LogParser.md`](MS_LogParser) | `.../troubleshooting/log/` | 2018-02-03 |

※ 添付ファイル 1 件。

| 元ページ名 | 添付ファイル | 出力先 |
| --- | --- | --- |
| AKSをセキュアに利用する構築デモ | （図 1 点） | `MS_AKSSecureDemo_1.png` |

※ 大部のページの変換について。\
　 `MS_RFC4949.md`（用語 1,657 件の一覧）、\
　 `MS_AKSSecureDemo.md` / `MS_AKSSecureDemoCopy.md`\
　 （シェル コマンドが大半を占める 43KB / 26KB）の 3 ページは、\
　 定型部分をスクリプトで一次変換したうえで、\
　 見出し・リンク・体裁と補足を人手で整えている。

※ 重複ページ 1 件を検出した。\
　 「Intelligent Tracking Prevention**（ITP）**」（全角括弧、2020-08-28）は、\
　 フェーズ73 で移行済みの\
　 「Intelligent Tracking Prevention **(ITP)**」（半角括弧、2021-08-31、\
　 [`MS_IntelligentTrackingPrevention.md`](MS_IntelligentTrackingPrevention)）と\
　 **本文が同一**の旧名ページだった。\
　 移行先に統合し、ページは新規作成していない。\
　 これに伴い、フェーズ117 の 10 件目は「LogParser」に振り替えた。

※ 正誤・補足の主なもの。

　 `MS_RFC4949.md`: 「**FC** 2828」の脱字、IPA の英語版 URL の推定誤りを修正。\
　 定義タイプ I / N / O / D を「使ってよいか」の 2 軸で整理し直し、\
　 各エントリ先頭の `$` が grep 用の目印である旨を補足。

　 `MS_XSSCountermeasures.md`: `<%@ Page ... %>` の開始タグの脱字、\
　 「会員で**しない**と」の誤字を修正。\
　 移行元サイトの絶対 URL で書かれていたリンクを本 Wiki 内リンクに置換。\
　 Web Forms の `Label.Text` が危険な理由、Razor が既定でエンコードする点、\
　 現在の多層防御（出力エスケープ →\
　 [CSP](MS_ContentSecurityPolicy) → Cookie 属性）を表で補足。

　 `MS_SQLInjectionCountermeasures.md`: パラメタライズド・クエリが\
　 決定打である理由（構文木を先に確定させる）と、\
　 **パラメタ化できない箇所**（テーブル名・列名・`ORDER BY`）は\
　 エスケープではなく許可リストで対処する旨を補足。

　 `MS_OAuthDeviceFlow.md`: ドラフト版「Device Flow」が\
　 **RFC 8628「Device Authorization Grant」**として正式化された際の\
　 変更点（`verification_code` → `device_code` ほか）を表で補足。\
　 元ページの「Remote Phishing に注意」が、その後\
　 **Device Code Phishing** として現実の攻撃になった旨も注記。

　 `MS_PassThroughAuthentication.md`: 本ページの主眼である\
　 「パススルー認証」と「要求規則のパススルー」の区別に加え、\
　 その後登場した **Microsoft Entra ID のパススルー認証 (PTA)** を\
　 含めた 3 者を表で整理した。

　 `MS_AKSSecureDemo.md`: 自ページを指すリンクと\
　 ページ内アンカー参照を節名の明示に置き換えた。\
　 2020 年前後の AKS を前提としており、\
　 プライベート クラスタの GA、マネージド ID の既定化など\
　 現在との差異を表で補足。\
　 「切り分け」の節が本ページの読みどころである旨も添えた。

　 `MS_LogParser.md`: 抽出時間帯の 3 項目がすべて同一レベルの連番記法で\
　 書かれていたため 1.〜3. に整理。\
　 入力形式にレジストリや AD、ファイル システムが含まれる点、\
　 `-resolveSIDs:ON` が遅くなる点、\
　 3 つのコマンドの出力先がすべて `_1.log` で上書きされる点を補足。

### フェーズ118（10ページ）

配置先: `techinfoofmicrosofttech/officeandclericaltopics/`、\
`.../infrastructure/windowsos/`

Microsoft Partner Network / 資格系と、Office 系（Excel・Forms・Teams）、\
および転送用ページ 2 件を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Microsoft Partner Network | [`MS_MicrosoftPartnerNetwork.md`](MS_MicrosoftPartnerNetwork) | `.../officeandclericaltopics/` | 2019-11-19 |
| Microsoft Partner Network の コンピテンシーを調査した。 | [`MS_MPNCompetency.md`](MS_MPNCompetency) | `.../officeandclericaltopics/` | 2019-11-19 |
| Microsoft Partner Network の アクション パックを調査した。 | [`MS_MPNActionPack.md`](MS_MPNActionPack) | `.../officeandclericaltopics/` | 2019-11-19 |
| マイクロソフト認定資格プログラムについて調査した。 | [`MS_MicrosoftCertification.md`](MS_MicrosoftCertification) | `.../officeandclericaltopics/` | 2019-11-19 |
| Excel数式と関数 | [`MS_ExcelFormulasAndFunctions.md`](MS_ExcelFormulasAndFunctions) | `.../officeandclericaltopics/` | 2020-02-27 |
| Excel ピボット・テーブル、ピボット・グラフ | [`MS_ExcelPivotTable.md`](MS_ExcelPivotTable) | `.../officeandclericaltopics/` | 2020-02-28 |
| Microsoft Forms | [`MS_MicrosoftForms.md`](MS_MicrosoftForms) | `.../officeandclericaltopics/` | 2024-12-17 |
| Microsoft Teams | [`MS_MicrosoftTeams.md`](MS_MicrosoftTeams) | `.../officeandclericaltopics/` | 2024-12-17 |
| PowerToys | [`MS_PowerToys.md`](MS_PowerToys) | `.../officeandclericaltopics/` | 2025-08-04 |
| 機能と役割 | [`MS_FeaturesAndRoles.md`](MS_FeaturesAndRoles) | `.../infrastructure/windowsos/` | 2021-06-28 |

※ 添付ファイルなし。

※ Microsoft Partner Network 系 4 ページの配置先について。\
　 専用のフォルダが無いため、業務・事務系のトピックを収めている\
　 `officeandclericaltopics/` に配置した\
　 （GitHub Wiki はファイル名で解決するため、リンクには影響しない）。

※ 転送用ページ 2 件について。\
　 「PowerToys」（20 バイト）と「機能と役割」（37 バイト）は、\
　 いずれも転送先へのリンク 1 行だけのページだった。\
　 フェーズ116 と同様、転送先を明示したうえで残している\
　 （「機能と役割」は移行先の\
　 [`MS_WindowsOSFeaturesAndRoles.md`](MS_WindowsOSFeaturesAndRoles) と\
　 紛れないよう `MS_FeaturesAndRoles.md` とした）。

※ 正誤・補足の主なもの。

　 `MS_MPNCompetency.md` ほか MPN 系 3 ページ: **MPN は 2022 年に\
　 Microsoft Cloud Partner Program へ移行**し、現在は\
　 Microsoft AI Cloud Partner Program である旨、\
　 Silver / Gold コンピテンシーが **Solutions Partner 指定**\
　 （Partner Capability Score）に置き換わった旨を表で補足。\
　 Microsoft Action Pack も 2025 年に終了している。

　 `MS_MicrosoftCertification.md`: 「5 つの専門分野」と実際の列挙数の\
　 不一致、空の箇条書きを整理。\
　 **MTA / MCSA / MCSE / MCSD の体系は 2021〜2022 年に廃止**され、\
　 現在は Fundamentals / Associate / Expert の\
　 **ロールベース認定**である旨を表で補足。\
　 MCSM / MCA が 2016 年に廃止された経緯も添えた。

　 `MS_ExcelFormulasAndFunctions.md`: `SUBTOTAL` が\
　 「任意の集計」である理由（集計方法を番号で指定し、\
　 フィルタで隠れた行を除く）、`VLOOKUP` の弱点と `XLOOKUP` /\
　 `INDEX`＋`MATCH`、`CONCATENATE` が非推奨で\
　 `CONCAT` / `TEXTJOIN` が後継である旨を補足。

　 `MS_ExcelPivotTable.md`: 元ページの「単なる集計処理と解る」という\
　 見立てを、BI / OLAP の用語（ピボット・ドリルダウン・\
　 ドリルスルー・スライス）との対応表で裏付けた。\
　 元データをテーブル（Ctrl + T）にしておくべき理由も補足。

　 `MS_MicrosoftForms.md`: 「管理者データ・ポリシー違反」で弾かれる理由\
　 （Power Automate の DLP がコネクタをビジネス / 非ビジネスに分ける）を\
　 表で補足。フォームは個人ではなくグループで作成すべき旨も添えた。

　 `MS_MicrosoftTeams.md`: チャットとチャネルの違い\
　 （過去ログの可視性、ファイルの保存先、退職時の扱い）、\
　 チームを 1 つ作ると Microsoft 365 グループ・SharePoint・Exchange・\
　 OneNote が同時に作られる点を補足。

※ 台帳の整理（フェーズ116〜118 に付随して実施）

- TODO.md から**移行済みの 16 行を削除**した\
  （今回の 30 ページのうち、事前に予約済みだったのは 16 件）。

- 既存ページ中のプレースホルダ **65 箇所**を Markdown リンクに張り替えた\
  （`MS_AzureOpenAIService` 9 箇所、`MS_AzureDatabricksTutorial` 9 箇所、\
  `MS_MicrosoftForms` / `MS_MicrosoftTeams` 各 5 箇所ほか）。

- **新規の予約は無し**（今回作成したページからの未移行リンクは発生しなかった）。

### フェーズ119（9ページ）

配置先: `techinfoofmicrosofttech/programming/`、`.../programming/ui_subsystem/`、\
`.../programming/data_access/`、`.../infrastructure/webapi/`、\
`.../infrastructure/platform/sqlserver/`、`techinfoofmicrosofttech/`

残っていた小規模ページを一括で移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Chart コントロール | [`MS_ChartControl.md`](MS_ChartControl) | `.../programming/ui_subsystem/` | 2017-02-27 |
| C Sharpオンライン・エディター | [`MS_CSharpOnlineEditor.md`](MS_CSharpOnlineEditor) | `.../programming/` | 2018-11-07 |
| リーダブルコード | [`MS_ReadableCode.md`](MS_ReadableCode) | `.../programming/` | 2018-03-15 |
| マルチプル・イベントとマルチキャスト・イベント | [`MS_MultipleAndMulticastEvents.md`](MS_MultipleAndMulticastEvents) | `.../programming/ui_subsystem/` | 2019-05-07 |
| MySQL + Connector/NET | [`MS_MySQLConnectorNET.md`](MS_MySQLConnectorNET) | `.../programming/data_access/` | 2020-06-09 |
| CodePush | [`MS_CodePush.md`](MS_CodePush) | `.../programming/` | 2020-02-25 |
| JSONを送受信するRESTサービスを作成する方法 | [`MS_JSONSendReceiveRestService.md`](MS_JSONSendReceiveRestService) | `.../infrastructure/webapi/` | 2018-04-11 |
| ReportViewer | [`MS_ReportViewer.md`](MS_ReportViewer) | `.../platform/sqlserver/` | 2018-02-03 |
| 書きかけのページ | [`MS_DraftPages.md`](MS_DraftPages) | `techinfoofmicrosofttech/` | 2019-05-08 |

※ 添付ファイルなし。

※ 移行済みページの取りこぼしを 1 件検出した。\
　 「ビルド時に「error MSB4019 ... 〜」が発生」は**フェーズ79 で移行済み**\
　 （[`MS_MSBuildMSB4019.md`](MS_MSBuildMSB4019)）だったが、\
　 DONE.md の元ページ名が**バックティック部分を省いた短縮形**で\
　 記録されていたため、残作業の集計で未移行として拾われていた。\
　 当該行の元ページ名をダンプの正確な名称に修正し、\
　 本フェーズで作成しかけた重複ページは削除した。\
　 このためフェーズ119 は 9 ページである。

※ 同種の記録ゆれをもう 1 件修正した。\
　 「Intelligent Tracking Prevention（ITP）」（全角括弧）が、\
　 フェーズ73 の行では**半角括弧**で記録されていたため、\
　 ダンプの名称に合わせた（元の更新日も 2021-08-31 と記録されていたが、\
　 ダンプの 2020-08-28 に合わせた）。\
　 （フェーズ117 に「重複ページを検出」と記載したが、正しくは\
　 **同一ページの記録ゆれ**である。当該ページは移行済みのため、\
　 フェーズ117 の 10 件目を「LogParser」に振り替えた判断自体は変わらない。）

※ 「JSONを送受信するRESTサービスを作成する方法」「書きかけのページ」について。\
　 前者は**ページ名変更の案内ページ**、\
　 後者は**著者が「書きかけ」と自覚していたページの索引**であり、\
　 いずれも実体のあるコンテンツではないが、\
　 旧タイトルからの入口・編集状況の記録として意味があるため移行した。\
　 「書きかけのページ」に挙がっている 7 ページは、\
　 本移行時点ではすべて移行済みである。

※ 正誤・補足の主なもの。

　 `MS_ChartControl.md`: Chart コントロールが\
　 **.NET Core / .NET 5 以降に移植されていない**旨と、\
　 移行先（ScottPlot、LiveCharts2、Chart.js ほか）を表で補足。

　 `MS_MultipleAndMulticastEvents.md`: 「マルチプル・デリゲート」が\
　 一般的な .NET 用語ではなく本ページ独自の対比である旨を整理し、\
　 多対 1 / 1 対多の関係をコード例で示した。\
　 マルチキャスト時の例外・戻り値・解除漏れの注意点も補足。

　 `MS_ReadableCode.md`: 見出しのみで本文が無いため、\
　 書籍の章立てに照らした要点を対応表で補った。

　 `MS_MySQLConnectorNET.md`: `MySql.Data` と `MySqlConnector` の違い、\
　 GUI の現在の選択肢（DBeaver ほか）を補足。

　 `MS_CodePush.md`: **App Center ごと 2025 年 3 月に提供終了**した旨と\
　 移行先（Expo Updates、code-push-server ほか）を補足。

　 `MS_JSONSendReceiveRestService.md`: 元ページの「セルフ・ツッコミ」の中身\
　 （REST は名詞＝リソース、JSON-RPC は動詞＝手続き）を表で整理した。

　 `MS_ReportViewer.md`: ローカル / リモートの 2 モードの違いと、\
　 .NET Core 以降に移植されていない旨・代替を補足。

### フェーズ120（2ページ・計 189KB）

配置先: `techinfoofmicrosofttech/infrastructure/platform/azure/`

Azure AI 資格（AI-102）系の 2 ページを移行した。\
**1 ページあたりが大きい**（144KB / 44KB）ため、本フェーズは 2 ページとした。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Azure AI 資格（AI-102） | [`MS_AzureAI102.md`](MS_AzureAI102) | `.../platform/azure/` | 2026-06-18 |
| Azure AI 資格（AI-102）対策 | [`MS_AzureAI102Prep.md`](MS_AzureAI102Prep) | `.../platform/azure/` | 2026-01-10 |

※ 添付ファイルなし。

※ 変換方法について。\
　 いずれも見出しと箇条書きが大半を占める大部のページであるため、\
　 定型部分をスクリプトで一次変換したうえで、\
　 見出し・リンク・表・体裁と補足を人手で整えている\
　 （フェーズ117 の `MS_RFC4949.md` / AKS 構築デモと同じ進め方）。

※ 正誤・補足の主なもの。

　 `MS_AzureAI102.md`: [AI-900](MS_AzureAI900)との違い\
　 （Fundamentals と Associate、概念と実装、更新の要否）を表で補足。\
　 本文に **Azure AI Studio / Azure AI Foundry / Microsoft Foundry** が\
　 混在するのは短期間の改称によるもので同一のものである旨、\
　 ページ内アンカー参照はラベルのみを残した旨を注記。\
　 表の縦方向セル結合（`|~|`）は「〃」で表現し直した。

　 `MS_AzureAI102Prep.md`: 本ページが\
　 **模擬試験を解いて詰まった点を潰す作業ノート**である旨を明示。\
　 参考に挙がる ExamTopics は受験規約（NDA）に抵触する恐れがある旨を注記した\
　 （[AI-900](MS_AzureAI900)、\
　 [GitHub Foundations模擬試験](MS_GitHubFoundationsPracticeExam)と同様）。

### フェーズ121（2ページ・計 209KB／添付 60 点）

配置先: `techinfoofmicrosofttech/testing/scm/`、\
`.../troubleshooting/network/`

残る大部の 2 ページを移行し、**techinfoofmicrosofttech の実コンテンツを\
すべて移行済みとした**。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| GitHub Copilot MS Learn Collections | [`MS_GitHubCopilotMSLearn.md`](MS_GitHubCopilotMSLearn) | `techinfoofmicrosofttech/testing/scm/` | 2025-03-30 |
| Wiresharkの操作方法 | [`MS_WiresharkUsage.md`](MS_WiresharkUsage) | `.../troubleshooting/network/` | 2020-10-12 |

※ 添付ファイル 60 件（本移行で最多）。

| 元ページ名 | 添付ファイル | 出力先 |
| --- | --- | --- |
| Wiresharkの操作方法 | （図 60 点） | `MS_WiresharkUsage_1.png`〜`_60.png` |

※ 正誤・補足の主なもの。

　 `MS_GitHubCopilotMSLearn.md`: 元ページに Tags 行が無く、\
　 末尾の「Exercise」節も空だったため、Tags を補い「参考」節を追加した。\
　 2 つのラーニング パス（Fundamentals と Accelerate App Development）の\
　 対応を表で整理し、機能名の鮮度に注意する旨を添えた。

　 `MS_WiresharkUsage.md`: **画像参照の誤りを 1 件修正**した。\
　 「インストール オプション」の図が、元ページでは\
　 直前の図と同じファイル名（`ClassificationOfLanAnalyzer.png`）を\
　 指していたため、キャプションと一致する\
　 `InstallationOptionOfWireshark.png` を参照するよう改めた。\
　 また、`[[[TCP]・[UDP]>TCP, UDP]]` のように\
　 **リンク ラベルに角括弧を含む記述**が 2 箇所あり、\
　 そのままでは Markdown のリンクが壊れるため全角括弧に置き換えた。\
　 「区分ごとの特徴」の表は PukiWiki の横方向・縦方向セル結合を\
　 使っていたため、空セルと「〃」で表現し直している。\
　 本ページが **Wireshark 0.99.7（GTK2 UI）**前提である旨と、\
　 現在の Qt UI との対応（WinPcap → Npcap を含む）を表で補足した。

※ 台帳の整理（フェーズ119〜121 に付随して実施）

- TODO.md から**移行済みの 7 行を削除**した。\
  これにより **techinfoofmicrosofttech の予約行は 0 件**になった。

- 既存ページ中のプレースホルダ **19 箇所**を Markdown リンクに張り替えた。

- **新たに 1 件を予約**した。

| 元ページ名 | 予約ファイル名 | リンク元 |
| --- | --- | --- |
| MCP（Model Context Protocol） | `DNET_MCP.md` | `MS_AzureAI102.md` |

## techinfoofmicrosofttech の移行完了

フェーズ121 をもって、**techinfoofmicrosofttech の実コンテンツ 1,192 ページを\
すべて移行した**（ダンプ全 1,296 ページ）。

残る 104 ページは、以下のとおり **PukiWiki のシステム ページ／カテゴリ ページ**で\
あり、GitHub Wiki のページとしては移行対象外とする。

### カテゴリ ページ（85 件）

`:インフラストラクチャ` のように **`:` で始まるページ**で、本文は

```text
"インフラストラクチャ" にタグ付けされたページを一覧表示します。

#related
```

の 2 行のみである（PukiWiki の `#related` プラグインによるタグ索引）。\
本移行では、各ページ末尾の **`Tags:` 行**がこの役割を担っているため、\
ページとしては作成しない。

対象:\
`:.NET Core`、`:.NET Standard`、`:.NET開発`、`:ADO.NET`、`:AKS`、`:ASP.NET`、
`:ASP.NET Identity`、`:ASP.NET MVC`、`:ASP.NET SPA`、`:ASP.NET SignalR`、
`:ASP.NET Web API`、`:ASP.NET Web Forms`、`:Access`、`:Active Directory`、`:Azure`、
`:BI/AI`、`:CI`、`:Dynamics CRM`、`:EUC`、`:Entity Framework`、`:Excel`、`:FIDO`、
`:Hyper-V`、`:IIS`、`:IT国際標準`、`:IaC`、`:IoT`、`:JavaScript`、`:Linux`、
`:Linuxサブシステム`、`:Microsoft Office`、`:Microsoft Partner Network`、`:Mono`、
`:NuGet`、`:OAuth`、`:OWIN`、`:SAML`、`:SQL Server`、`:SharePoint`、`:UIサブシステム`、
`:Visual Basic`、`:WPF/Silverlight, XAML`、`:Windows`、`:Windows Forms`、`:あるある`、
`:その他、開発の色々`、`:アカウント`、`:アーキテクチャ`、`:インフラストラクチャ`、
`:ウィンドウ・システム`、`:クラウド`、`:クラウド系開発`、`:クレームベース認証`、
`:コンテナ`、`:シェル`、`:セキュリティ`、`:ツール類`、`:テスト`、`:ディレクトリ サービス`、
`:デバッグ`、`:デプロイ`、`:データアクセス`、`:ドキュメンテーション`、`:バックアップ`、
`:ビジネス・アプリケーション`、`:ビッグデータ`、`:プログラミング`、`:メモリ管理`、
`:モバイル系開発`、`:ライセンス`、`:事務作業系`、`:仮想化`、`:信頼性`、`:冗長化`、
`:国際化対応`、`:性能`、`:文字コード`、`:暗号化`、`:構成管理ツール`、`:移行`、
`:設計のポイント`、`:証明書`、`:認証基盤`、`:通信技術`、`:障害対応`

### PukiWiki の設定ページ（12 件）

PukiWiki 本体・プラグインの設定であり、コンテンツではない。

`:RenameLog`、`:config`、`:config/PageReading`、`:config/PageReading/dict`、
`:config/plugin`、`:config/plugin/attach/mime-type`、
`:config/plugin/referer/config`、`:config/plugin/tracker`、
`:config/plugin/tracker/default`、`:config/plugin/tracker/default/form`、
`:config/plugin/tracker/default/list`、`:config/plugin/tracker/default/page`

### その他のシステム ページ（7 件）

| ページ | 内容 | 本リポジトリでの対応 |
| --- | --- | --- |
| `RecentChanges` | 更新履歴（プラグインが自動生成） | Git の履歴が代替 |
| `RecentDeleted` | 削除履歴（同上） | 同上 |
| `MenuBar` | `#recent(100)` のみ | `_Sidebar.md` が代替 |
| `InterWikiName` | 0 バイト | — |
| `テンプレ` | ページの雛形 | `_Template.md` が代替 |
| `メモ` | 「バックログなし。」の 1 行 | — |
| `添付用１` | 添付ファイル数の上限（10）を超えた分の置き場 | 添付は\
[`MS_ASPNETStateManagement_11.png`](MS_ASPNETStateManagement) として取得済み |

## opentouryo

（未着手）

## dotnetdevelopmentinfrastructure

ダンプ: `_dump/dotnetdevelopmentinfrastructure_20260729`（全 756 ページ）

数フェーズ移行を実施したが、低性能のLLMで実施した結果、精度が低かったため一度、ロールバックした。


