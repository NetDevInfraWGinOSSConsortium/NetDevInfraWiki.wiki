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
| Azure Active Directory 条件付きアクセス | [`MS_AzureADConditionalAccess.md`](MS_AzureADConditionalAccess) | 2021-08-31 |
| Azure Active Directory Identity Protection | [`MS_AzureADIdentityProtection.md`](MS_AzureADIdentityProtection) | 2021-03-17 |
| Web Account Manager API | [`MS_WebAccountManagerAPI.md`](MS_WebAccountManagerAPI) | 2017-10-11 |
| Azureのアクセス制御と権限 | [`MS_AzureAccessControl.md`](MS_AzureAccessControl) | 2025-06-11 |
| Azure Resource Manager (ARM) | [`MS_AzureResourceManager.md`](MS_AzureResourceManager) | 2021-03-17 |
| Azure サービス プリンシパル | [`MS_AzureServicePrincipal.md`](MS_AzureServicePrincipal) | 2021-09-30 |
| Azure Managed ID | [`MS_AzureManagedIdentity.md`](MS_AzureManagedIdentity) | 2021-03-17 |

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
| ビルド | [`MS_Build.md`](MS_Build) | `testing/` | 2020-02-27 |
| Jenkins | [`MS_Jenkins.md`](MS_Jenkins) | `testing/` | 2021-05-24 |
| GitLab | [`MS_GitLab.md`](MS_GitLab) | `testing/` | 2021-05-24 |
| SVN vs Git vs TFS | [`MS_SVNvsGitvsTFS.md`](MS_SVNvsGitvsTFS) | `testing/` | 2019-05-30 |
| Visual Studio App Center | [`MS_VisualStudioAppCenter.md`](MS_VisualStudioAppCenter) | `testing/` | 2019-12-19 |
| NUnit | [`MS_NUnit.md`](MS_NUnit) | `testing/` | 2018-01-16 |
| OpenCover | [`MS_OpenCover.md`](MS_OpenCover) | `testing/` | 2018-01-16 |
| StyelCop | [`MS_StyleCop.md`](MS_StyleCop) | `testing/` | 2018-01-16 |
| FxCop | [`MS_FxCop.md`](MS_FxCop) | `testing/` | 2018-01-16 |
| クラウド・インフラ自動化 | [`MS_CloudInfraAutomation.md`](MS_CloudInfraAutomation) | `testing/` | 2021-05-24 |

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
| Jmeterのインストール | [`MS_JMeterInstallation.md`](MS_JMeterInstallation) | `testing/` | 2020-05-15 |
| Jmeter用語 | [`MS_JMeterTerminology.md`](MS_JMeterTerminology) | `testing/` | 2020-04-19 |
| JmeterによるWebアプリの負荷テスト | [`MS_JMeterWebAppLoadTest.md`](MS_JMeterWebAppLoadTest) | `testing/` | 2020-05-15 |
| Jmeterによる3層C/Sの負荷テスト | [`MS_JMeter3TierLoadTest.md`](MS_JMeter3TierLoadTest) | `testing/` | 2020-05-15 |
| Jmeterによる可変値の追跡 | [`MS_JMeterVariableTracking.md`](MS_JMeterVariableTracking) | `testing/` | 2020-04-19 |
| Jmeterの正規表現 | [`MS_JMeterRegex.md`](MS_JMeterRegex) | `testing/` | 2020-04-19 |
| Jmeterの結果のレポーティング | [`MS_JMeterReporting.md`](MS_JMeterReporting) | `testing/` | 2018-01-16 |
| ネットワーク脆弱性対策 | [`MS_NetworkVulnerabilityCountermeasures.md`](MS_NetworkVulnerabilityCountermeasures) | `testing/` | 2020-06-10 |
| Webアプリケーション脆弱性対策 | [`MS_WebAppVulnerabilityCountermeasures.md`](MS_WebAppVulnerabilityCountermeasures) | `testing/` | 2021-01-19 |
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
| Intelligent Tracking Prevention (ITP) | [`MS_IntelligentTrackingPrevention.md`](MS_IntelligentTrackingPrevention) | `webapi/` | 2021-08-31 |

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

## opentouryo

（未着手）

## dotnetdevelopmentinfrastructure

ダンプ: `_dump/dotnetdevelopmentinfrastructure_20260729`（全 756 ページ）

数フェーズ移行を実施したが、低性能のLLMで実施した結果、精度が低かったため一度、ロールバックした。


