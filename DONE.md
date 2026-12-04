# DONE（移行済みページ）

元 Wiki のページ名と、移行先 Markdown ファイルの対応表。\
「元の更新日」は PukiWiki ダンプ（`_dump/`）上のページ更新日時で、更新チェック時の基準にする。

## 移行状況

| サイト | 状況 | 移行ページ | ダンプ全体 | 移行対象外 | 詳細 |
| --- | --- | --- | --- | --- | --- |
| techinfoofmicrosofttech（`MS_`） | 完了（フェーズ121） | 1,192 | 1,296 | 104 | 「techinfoofmicrosofttech の移行完了」 |
| opentouryo（`OTR_`） | 再構築中（移行対象外） | — | — | — | 移行ではなく再構築。予約ファイル名の扱いは TODO.md の「opentouryo」 |
| dotnetdevelopmentinfrastructure（`DNET_`） | 完了（フェーズ86） | 736 | 756 | 20 | 「dotnetdevelopmentinfrastructure の移行完了」 |

- 移行ページ数は各サイトの `*_FrontPage.md` を含む。
- 移行対象外は、PukiWiki のカテゴリ・設定・システム ページと、転送・空のページである。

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

- 本表以下の各フェーズの「移行先ファイル」は、この改訂を反映済み
  （techinfoofmicrosofttech は `MS_`、dotnetdevelopmentinfrastructure は `DNET_` 付き）。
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

- `techinfoofmicrosofttech/` の再編：下記「infrastructure/identity/ の分割」ほか。
- `dotnetdevinfra/` の構成：dotnetdevelopmentinfrastructure の節末尾の
  「dotnetdevinfra/ のフォルダ振り分け（2026-09-10）」を参照。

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

**移行ではなく再構築**（AGENTS.md の「コンテンツ再構築」）。旧ページと再構築ページは 1 対 1 に対応しないため、\
「情報源」列に主な元ページ（`_dump/opentouryo_20260729`）とリポジトリ（`C:\OpenTouryo`）を示す。

### 再構築フェーズ1：marketing（10ページ、2026-10-27）

配置先: `opentouryo/marketing/`（インデックス: `OTR_Marketing.md`）。添付ファイルは無し。

| 再構築ページ | 情報源（元ページ名・元の更新日） | 備考 |
| --- | --- | --- |
| [`OTR_CodingAgentAndDevInfra.md`](OTR_CodingAgentAndDevInfra) | OpenTouryo の `AGENTS.md`・`.claude/skills/opentouryo-layer-b`（2026-10-22 時点） | 新規。マーケティングの主張の核 |
| [`OTR_Concept.md`](OTR_Concept) | コンセプト（2022-01-11）、Open棟梁とは（2019-09-06）、機能一覧（2021-10-04）、OpenTouryo の `Readme.ja.md` | |
| [`OTR_WhatIsDevelopmentInfrastructure.md`](OTR_WhatIsDevelopmentInfrastructure) | 開発基盤とは（2020-01-15） | 予約名 |
| [`OTR_RuntimeFramework.md`](OTR_RuntimeFramework) | ランタイム・フレームワーク（2025-08-29） | 予約名 |
| [`OTR_ProjectTemplate.md`](OTR_ProjectTemplate) | プロジェクト・テンプレート（2020-01-18）、機能一覧（2021-10-04） | 予約名 |
| [`OTR_ApplicationEffects.md`](OTR_ApplicationEffects) | 適用効果（2021-04-20） | |
| [`OTR_DevInfraKPIandKGI.md`](OTR_DevInfraKPIandKGI) | 開発基盤のKPIとKGI（2022-04-25） | 予約名 |
| [`OTR_DevInfraProgramManagement.md`](OTR_DevInfraProgramManagement) | 開発基盤のプログラム・マネジメント（2021-02-21） | 予約名 |
| [`OTR_DevInfraSelectionGuideline.md`](OTR_DevInfraSelectionGuideline) | 開発基盤の選定ガイドライン（2020-01-15） | |
| [`OTR_SoftwareDevelopmentTrends.md`](OTR_SoftwareDevelopmentTrends) | 近年のソフトウェア開発の傾向について。（2020-11-28） | |

- 最新化：対象を .NET Framework 4.8 / .NET 10.0 に更新し、「.NET 5 対応」等の記述を現況に置き換えた。\
  各ページに、コーディング・エージェントの観点（解空間を狭める・スロットを埋める）を補った。
- 適用効果の数値は作者の見積もりであることを明記し、エージェント使用時の定量データが無いことを注記した。
- 「アーキテクチャ」（2019-09-06）はリンク集のみのため、独立ページにせず `OTR_Concept` に吸収した。
- 予約名 5 件の作成に合わせ、リンク元の `` `OTR_Xxx.md` `` 表記を Markdown リンクに張り替えた\
  （`MS_DevelopmentSupportTools`、`MS_FrameworkFeatures`、`DNET_STCSFKPIKGI`、`DNET_PMPOPMProgramLifecycle`）。

### 再構築フェーズ2：promotion（9ページ、2026-10-27）

配置先: `opentouryo/promotion/`（インデックス: `OTR_Promotion.md`）。添付ファイルは無し。\
マーケティング（フェーズ1）の主張を土台に、コーディング・エージェントのトレンドと融合させた。

| 再構築ページ | 情報源（元ページ名・元の更新日） | 備考 |
| --- | --- | --- |
| [`OTR_KeyMessages.md`](OTR_KeyMessages) | フェーズ1 の marketing 各ページ、営業コンテンツ（2021-11-04）、導入前の御相談（2019-09-06） | 新規。プロモーションの主張の核 |
| [`OTR_TargetSegments.md`](OTR_TargetSegments) | 営業コンテンツ（2021-11-04）のメリット／デメリット、導入前の御相談（2019-09-06）の採用実績 | 新規 |
| [`OTR_SalesContents.md`](OTR_SalesContents) | 営業コンテンツ（2021-11-04） | 予約名 |
| [`OTR_PreAdoptionFAQ.md`](OTR_PreAdoptionFAQ) | 導入前の御相談（2019-09-06）、OpenTouryo の `Readme.ja.md`・各 `ANALYSIS.md`・`GitHubUsage.md` | |
| [`OTR_Support.md`](OTR_Support) | サポートについて（2025-12-05）、OpenTouryo の `AGENTS.md` | |
| [`OTR_GitHubRepositories.md`](OTR_GitHubRepositories) | Github上の成果物（2021-05-11）、OpenTouryo の `AGENTS.md`・`GetAgentSkills.ps1` | |
| [`OTR_Evaluation.md`](OTR_Evaluation) | 評価（2021-04-20）、評価方法（2019-08-02） | marketing の候補から promotion に変更 |
| [`OTR_VideoContents.md`](OTR_VideoContents) | 動画コンテンツ（2021-02-02） | 開催回別・Ver 別の重複を Ver 別の表に統合 |
| [`OTR_ProposalPoints.md`](OTR_ProposalPoints) | 営業コンテンツ（2021-11-04）の「ステークホルダー向け提案」「長続きさせる秘訣」等 | 新規（営業コンテンツから分離） |

- 最新化：対応環境を VS 2026・net48 / net10.0 に更新し、テクノロジの表をリポジトリの現況（サンプル・Dam の構成）に合わせた。\
  元ページにあった Entity Framework・Dapper は、現行リポジトリでは固有の機能を提供していないため「固有の機能提供なし」とした。\
  Silverlight・ストアアプリ・XBAP・IE 等の終息した技術は外した。
- 動画コンテンツの第 14 回は、元 Wiki の YouTube リンクが第 13 回と同じ URL だったため、動画リンクを外し注記した。
- 予約名 `OTR_SalesContents` の作成に合わせ、`DNET_MeetingMemo` の `` `OTR_SalesContents.md` `` 表記をリンクに張り替えた。

### 建付けの変更（2026-10-27）

ユーザ指示により、marketing / promotion の建付けを「プロダクトの利用推進」から\
「リードエンジニアが Open 棟梁のノウハウとコーディング・エージェントを活用し、ソリューションの提供をサポートする」に変更した。

- 新規：[`OTR_SolutionSupport.md`](OTR_SolutionSupport)（marketing。守備範囲を SoR から SoE・SoI・クラウドへ）
- 改訂：`OTR_Marketing`、`OTR_CodingAgentAndDevInfra`、`OTR_Concept`、`OTR_Promotion`、`OTR_KeyMessages`（全面改訂）、`OTR_TargetSegments`、`OTR_FrontPage`

### 再構築フェーズ3：howtouse（10ページ、2026-10-27）

配置先: `opentouryo/howtouse/`（インデックス: `OTR_HowToUse.md`）。\
API 単体レベルの利用方法。各ページに「コーディング・エージェントに任せる場合」（使わせるスキルとレビュー観点）を設けた。

| 再構築ページ | 情報源（元ページ名・元の更新日） | 備考 |
| --- | --- | --- |
| [`OTR_ExceptionHandling.md`](OTR_ExceptionHandling) | 例外処理方式（2021-06-11）、スキル `opentouryo-exception` | 予約名。図 6 点（`OTR_ExceptionHandling_1〜6.png`） |
| [`OTR_LoggingLog4net.md`](OTR_LoggingLog4net) | ログ出力方式 (lon4net)（2021-05-25）、ログ出力方式、スキル `opentouryo-logging` | 予約名 |
| [`OTR_LoggingNLog.md`](OTR_LoggingNLog) | ログ出力方式 (NLog)（2025-06-27）、ログ出力方式、`LogIF.cs` | 予約名 |
| [`OTR_DynamicParameterizedQuery.md`](OTR_DynamicParameterizedQuery) | 動的パラメタライズド・クエリ（2019-05-14）、スキル `opentouryo-query-definition`・`opentouryo-dao-common` | 予約名。図 1 点（`OTR_DynamicParameterizedQuery_1.png`） |
| [`OTR_FileUpload.md`](OTR_FileUpload) | ファイルのアップロード（2026-07-26）、スキル `opentouryo-app-design`（`file-upload-download.md`） | 予約名 |
| [`OTR_FileDownload.md`](OTR_FileDownload) | ファイルのダウンロード（2026-07-26）、同上 | 予約名 |
| [`OTR_IntervalImpersonationSample.md`](OTR_IntervalImpersonationSample) | 区間偽装のサンプル（2018-07-30）、IdentityImpersonation、`IdentityImpersonation.cs` | 予約名 |
| [`OTR_VulnerabilityCountermeasurePoints.md`](OTR_VulnerabilityCountermeasurePoints) | 脆弱性対策のポイント（2020-05-07）、スキル `opentouryo-layer-p-mvc`・`opentouryo-app-design` | 予約名 |
| [`OTR_DotNetCoreInitialization.md`](OTR_DotNetCoreInitialization) | .NET Core版の初期化処理（2021-05-11）、`Backend/MVC_Sample/Startup.cs`、`CONFIGURATION.md` | 予約名。タイトルは「.NET版の初期化処理」 |
| [`OTR_DockerSupport.md`](OTR_DockerSupport) | Docker対応（2026-05-21）、`Samples4NetCore/Docker/README.md`・`CONFIGURATION.md` | 予約名 |

- 最新化：
  - ログ切り替えの設定キーを、実装（`LogIF.cs`）どおり `LogLib` とした（元ページは `logLib`）。
  - アップロード／ダウンロードに net10.0（ASP.NET Core）の方法とセキュリティの鉄則を補った。
  - 区間偽装は、`IdentityImpersonation` が net10.0 版の `Public` からビルド除外されていることを明記した。
  - Docker 対応は、現行のサンプル（`appsettings.Container.json`、`appSettings__` 形式の環境変数、`%OT_RESOURCE_ROOT%`）を主とし、\
    元ページの `FxContainerization` は旧来の別方式として位置付けた。
  - 脆弱性対策の CSRF について、不正操作防止機能・画面遷移制御機能が Web Forms 専用であることを明記し、MVC の対策を補った。
- リンク元 13 ファイルの `` `OTR_Xxx.md` `` 表記を Markdown リンクに張り替えた\
  （`MS_AzureWAFSecurity`、`MS_ServiceAndTaskAccountIssues`、`MS_ADONETVsORM`、`MS_CrossDBSupport`、`MS_EntityFrameworkResearch`、\
  `MS_ApacheLog4net`、`MS_NLog`、`MS_DotNetCoreDockerization`、`MS_DownloadTopics`、`MS_UploadTopics`、`MS_XAMLWriting2`、\
  `MS_CSRFCountermeasures`、`DNET_ASPNETCoreContainerPolicy`）。

### 再構築フェーズ4：howtouse（10ページ、2026-10-27）

配置先: `opentouryo/howtouse/`。B 層・D 層を中心とした基本 API と、パッケージ・リリース。

| 再構築ページ | 情報源（元ページ名・元の更新日） | 備考 |
| --- | --- | --- |
| [`OTR_NuGetIntroduction.md`](OTR_NuGetIntroduction) | NuGet導入、NuGet登録（2025-08-29）、OpenTouryo の `RELEASE.md`・`CS/NuGet/README.md`・nuspec | 予約名 |
| [`OTR_VersioningPolicy.md`](OTR_VersioningPolicy) | Open棟梁のバージョン番号付与ポリシー（2020-05-07）、`RELEASE.md` | 予約名 |
| [`OTR_BusinessLogicLayer.md`](OTR_BusinessLogicLayer) | スキル `opentouryo-layer-b`・`opentouryo-p-call-business` | 新規 |
| [`OTR_DataAccessLayer.md`](OTR_DataAccessLayer) | スキル `opentouryo-layer-d`・`opentouryo-dao-*`、`MyBaseDao.cs` | 新規 |
| [`OTR_StaticParameterizedQuery.md`](OTR_StaticParameterizedQuery) | 静的パラメタライズド・クエリ（2018-08-30）、スキル `opentouryo-query-definition` | |
| [`OTR_DaoGenerator.md`](OTR_DaoGenerator) | D層自動生成ツール（2020-06-22）、スキル `opentouryo-dao-generated`・`opentouryo-daogen-cli` | 図 2 点（`OTR_DaoGenerator_1〜2.png`） |
| [`OTR_TransactionControl.md`](OTR_TransactionControl) | スキル `opentouryo-transaction-control`・`opentouryo-layer-b` | 新規 |
| [`OTR_ConfigParameter.md`](OTR_ConfigParameter) | 外部パラメタ（2026-07-28）、スキル `opentouryo-config`、`CONFIGURATION.md` | |
| [`OTR_MessageDefinition.md`](OTR_MessageDefinition) | スキル `opentouryo-message` | 新規 |
| [`OTR_CommonParts.md`](OTR_CommonParts) | 暗号・復号化 部品（2020-02-09）、スキル `opentouryo-common-parts` | 新規（共通部品の地図。暗号部品を含む） |

- 最新化：
  - NuGet のパッケージ ID（`Touryo.Infrastructure.*`）と対象（net48 / net10.0）を、現行の nuspec に合わせた。\
    元ページの TFM（net46・net47・netstandard2.x など）は変遷の表に残した。
  - バージョン番号は、現行の `0_SetVersion.ps1` による 2 系統（`OpenTouryoVersion` / `AssemblyVersion`）の一括更新と、\
    `_NuGetPack.bat` の整合検査を補った。
  - D 層自動生成ツールに、非対話 CLI（`/CUI`）を補った。
- 予約名 2 件の作成に合わせ、`MS_NuGetPackageDevelopment` の `` `OTR_Xxx.md` `` 表記をリンクに張り替えた。
- TODO.md に、フェーズ 5 以降の計画を記載した。

### 再構築フェーズ5：howtouse（10ページ、2026-10-27）

配置先: `opentouryo/howtouse/`。P 層（Web Forms / MVC / Windows Forms）、状態管理、バッチ、連携。

| 再構築ページ | 情報源（元ページ名・元の更新日） | 備考 |
| --- | --- | --- |
| [`OTR_PLayerWebForms.md`](OTR_PLayerWebForms) | スキル `opentouryo-layer-p-webforms-screen`・`-event` | 新規 |
| [`OTR_PLayerMVC.md`](OTR_PLayerMVC) | スキル `opentouryo-layer-p-mvc` | 新規 |
| [`OTR_PLayerWinForms.md`](OTR_PLayerWinForms) | スキル `opentouryo-layer-p-winforms-screen`・`-event`・`opentouryo-p-call-business` | 新規 |
| [`OTR_ScreenTransition.md`](OTR_ScreenTransition) | 画面遷移制御機能（2018-03-27）、スキル `opentouryo-screen-transition` | |
| [`OTR_IllegalOperationPrevention.md`](OTR_IllegalOperationPrevention) | 不正操作防止機能（2018-06-13）、二重送信防止機能（2018-05-24）、Webアプリケーションの不正操作（2018-12-17）、スキル `opentouryo-app-design` | |
| [`OTR_StateManagement.md`](OTR_StateManagement) | Session管理機能（2018-07-30）、共通情報の持ち回り方式（2017-02-27）、スキル `opentouryo-app-design`・`opentouryo-shared-property` | 共有情報取得機能を含む |
| [`OTR_OAuth2Client.md`](OTR_OAuth2Client) | スキル `opentouryo-oauth2-client` | 新規 |
| [`OTR_RichClientAsync.md`](OTR_RichClientAsync) | 非同期呼出フレームワーク（2018-09-14）、スキル `opentouryo-richclient-async` | |
| [`OTR_BatchProcessing.md`](OTR_BatchProcessing) | バッチ処理方式（2026-07-24）、スキル `opentouryo-app-design` | |
| [`OTR_BatchUpdate.md`](OTR_BatchUpdate) | スキル `opentouryo-batch-update` | 新規 |

- 最新化：Web Forms 専用の機能（画面遷移制御・不正操作防止・二重送信防止・ブラウザ／ウィンドウ別 Session 領域）を明記し、\
  MVC での代替（PRG、冪等化トークン、Anti-Forgery）と、net10.0 の Data Protection を補った。

### 再構築フェーズ6：howtouse・marketing（10ページ、2026-10-27）

| 再構築ページ | 配置先 | 情報源（元ページ名・元の更新日） | 備考 |
| --- | --- | --- | --- |
| [`OTR_DPQueryTool.md`](OTR_DPQueryTool) | howtouse | 動的パラメタライズド・クエリ分析ツール（2019-08-08） | |
| [`OTR_LogAnalysis.md`](OTR_LogAnalysis) | howtouse | スキル `opentouryo-log-analysis` | 新規 |
| [`OTR_InputValidation.md`](OTR_InputValidation) | howtouse | 入力値のチェック（2018-06-13）、スキル `opentouryo-app-design` | |
| [`OTR_Authentication.md`](OTR_Authentication) | howtouse | スキル `opentouryo-auth` | 新規 |
| [`OTR_Internationalization.md`](OTR_Internationalization) | howtouse | 国際化（多言語化）辞書テーブル（2019-08-02）、スキル `opentouryo-app-design` | |
| [`OTR_CacheControl.md`](OTR_CacheControl) | howtouse | キャッシュ・コントロール（2021-04-01）、スキル `opentouryo-app-design` | |
| [`OTR_ListPaging.md`](OTR_ListPaging) | howtouse | 一覧ページ制御方式（2018-10-05）、スキル `opentouryo-app-design` | |
| [`OTR_PerformanceDesign.md`](OTR_PerformanceDesign) | howtouse | スキル `opentouryo-app-design` | 新規 |
| [`OTR_FeatureList.md`](OTR_FeatureList) | marketing | 機能一覧（2021-10-04）とその配下（V1〜V3 の機能一覧） | 各機能を howtouse の再構築ページにリンク |
| [`OTR_DevInfraRolloutIssues.md`](OTR_DevInfraRolloutIssues) | marketing | 開発基盤を横展開する際の課題（2019-08-07） | |

- `OTR_DevInfraRolloutIssues` は、主張の核（課題はポートフォリオ・プログラム・マネジメントとステークホルダー・エンゲージメントの問題）を残し、\
  特定のブログ・個人への言及や SNS 分析の節は割愛した。コーディング・エージェントの時代に変わることを補った。
- `OTR_CacheControl` は、`FxCacheControl` の既定が OFF であることを明記し、ASP.NET Core の選択肢を補った。

### 再構築フェーズ7：howtouse（10ページ、2026-10-27）

配置先: `opentouryo/howtouse/`。コーディング・エージェントとの開発の入口と、導入・纏め者向けの機能。\
主な情報源は OpenTouryoCodingAgentAssets（`D:\git\local\OpenTouryoProject\OpenTouryoCodingAgentAssets`、2026-09-03 時点の `0f29d29`）。

| 再構築ページ | 情報源（元ページ名・元の更新日） | 備考 |
| --- | --- | --- |
| [`OTR_CodingAgentAssets.md`](OTR_CodingAgentAssets) | アセットの `README.md`・`install/install.ps1`・`src/instructions/AGENTS.md` | 新規 |
| [`OTR_SpecDrivenDevelopment.md`](OTR_SpecDrivenDevelopment) | アセットの `src/docs/spec`・`plan`・`prompt` | 新規 |
| [`OTR_ProjectSetup.md`](OTR_ProjectSetup) | スキル `opentouryo-project-setup`（＋配下 5 件） | 新規 |
| [`OTR_ProjectTransform.md`](OTR_ProjectTransform) | スキル `opentouryo-project-transform` | 新規 |
| [`OTR_Base2Customize.md`](OTR_Base2Customize) | スキル `opentouryo-base2-customize`・`opentouryo-project-policy` | 新規 |
| [`OTR_TableDrivenControl.md`](OTR_TableDrivenControl) | 権限制御方式（2017-02-27）、国際化（多言語化）辞書テーブル（2019-08-02）、スキル `opentouryo-app-design`（`table-driven-control.md`） | |
| [`OTR_ServiceInterface.md`](OTR_ServiceInterface) | スキル `opentouryo-transmission` | 新規 |
| [`OTR_WebAPI.md`](OTR_WebAPI) | スキル `opentouryo-webapi-server`・`opentouryo-webapi-client` | 新規 |
| [`OTR_WebFormsDialog.md`](OTR_WebFormsDialog) | スキル `opentouryo-webforms-dialog` | 新規 |
| [`OTR_CrudScreens.md`](OTR_CrudScreens) | スキル `opentouryo-webforms-crud-screens`・`opentouryo-mvc-crud-screens`・`opentouryo-winforms-crud-screens` | 新規 |

- `OTR_HowToUse` の先頭に「はじめに（エージェントとの開発）」節を設けた。
- `OTR_CodingAgentAndDevInfra` の「既存資産の移行などのスキル」を、実際のスキルに合わせて「サンプルの変形などのスキル」に修正した。

### 再構築フェーズ8：howtouse（7ページ、2026-10-27）

配置先: `opentouryo/howtouse/`。設計で決める残りの事項。主な情報源は OpenTouryoCodingAgentAssets の `opentouryo-app-design/references/*.md` と `opentouryo-comment-convention`。

| 再構築ページ | 情報源 | 備考 |
| --- | --- | --- |
| [`OTR_TimeoutValues.md`](OTR_TimeoutValues) | `timeout-values.md` | 新規 |
| [`OTR_CharacterEncoding.md`](OTR_CharacterEncoding) | `character-encoding.md`（旧ページ「文字コード、エンコーディング、キャラクタセット」由来） | |
| [`OTR_ConcurrencyTuning.md`](OTR_ConcurrencyTuning) | `concurrency-tuning.md` | 新規 |
| [`OTR_DataAccessDesign.md`](OTR_DataAccessDesign) | `data-access-design.md`（旧ページ「データアクセス」由来） | |
| [`OTR_ProcessingSequence.md`](OTR_ProcessingSequence) | `processing-sequence.md`（旧ページ「処理シーケンス」由来）、`BaseController.cs` | `UOC_CMNFormInit` → `UOC_FormInit` の順をソースで確認 |
| [`OTR_ScreenComposition.md`](OTR_ScreenComposition) | `screen-composition.md`（旧ページ「画面の構成」由来） | |
| [`OTR_CommentConvention.md`](OTR_CommentConvention) | スキル `opentouryo-comment-convention` | 新規。UOC＝User Own Coding |

- これで howtouse は、エージェント用スキル（44 件）と設計事項を一通り網羅した。

### 再構築フェーズ9：FAQ（7ページ、2026-10-27）

配置先: `opentouryo/howtouse/`。旧 Wiki の FAQ を Q&A 形式で再構築し、コーディング・エージェントの FAQ を新設した。

| 再構築ページ | 情報源（元ページ名・元の更新日） | 備考 |
| --- | --- | --- |
| [`OTR_FAQ.md`](OTR_FAQ) | FAQ（2020-04-01） | インデックス |
| [`OTR_FAQPLayer.md`](OTR_FAQPLayer) | FAQ - P層フレームワーク（2020-07-09）、FAQ - ASP.NET P層フレームワーク（2026-07-24）、FAQ - Windows Forms P層フレームワーク（2026-07-24） | 3 ページを統合 |
| [`OTR_FAQBLayer.md`](OTR_FAQBLayer) | FAQ - B層フレームワーク（2020-07-09） | |
| [`OTR_FAQDLayer.md`](OTR_FAQDLayer) | FAQ - D層フレームワーク（2021-05-11） | |
| [`OTR_FAQOther.md`](OTR_FAQOther) | FAQ - その他（2020-08-02） | |
| [`OTR_FAQLargeScale.md`](OTR_FAQLargeScale) | FAQ - 大規模案件導入（2020-11-27） | |
| [`OTR_FAQCodingAgent.md`](OTR_FAQCodingAgent) | OpenTouryoCodingAgentAssets の各スキルの「やってはいけないこと」 | 新規 |

- 最新化：
  - IE6〜8 時代のブラウザの制限事項（業務モーダルは IE 限定など）は、現行版で解消済みとして注記に留めた。
  - 配列バインドの例の `DamOraOdp` を、現行の実クラス `DamManagedOdp` に直した。
  - `.NET Framework Client Profile` の項目は、現行の対象外のため割愛した。
  - 各回答から、再構築済みの howtouse のページへリンクした。
- 汎用認証サイトの FAQ（旧「汎用認証サイトのFAQ」）は、mpos の再構築で扱う。
- `OTR_FrontPage`・`OTR_HowToUse`・`OTR_Support` に FAQ へのリンクを追加した。

### 再構築フェーズ10：release（9ページ、2026-10-28）

配置先: `opentouryo/release/`（インデックス: `OTR_Release.md`）。フォルダは人手で作成。添付ファイルは無し。\
リリース情報を、**利用者向け**と、**Git のタグ間の差分から作る詳細**の 2 段で再構築した（作り方は AGENTS.md の「release」に追記）。

| 再構築ページ | 情報源（元ページ名・元の更新日／リポジトリ） | 備考 |
| --- | --- | --- |
| [`OTR_Release.md`](OTR_Release) | — | インデックス。Open 棟梁と汎用認証サイトの版の対応表 |
| [`OTR_ReleaseEngineering.md`](OTR_ReleaseEngineering) | リリース・エンジニアリング（2025-12-04）、リリース・エンジニアリング（旧）（2025-12-04）、OpenTouryo の `root/programs/RELEASE.md`・`CS/NuGet/README.md`、MultiPurposeAuthSite の `3_BuildLibsAtOtherRepos.bat` | 旧手順は「廃止」の表に。詳細なリリース情報の作り方を追加 |
| [`OTR_VersionUpgrade.md`](OTR_VersionUpgrade) | バージョンアップ対応（2021-02-02）、Open棟梁のバージョンアップ（2021-04-20）、targetFrameworkのバージョンアップ（2021-04-20） | 3 ページを統合。net48 → .NET の注意を追加 |
| [`OTR_ReleaseInfo.md`](OTR_ReleaseInfo) | リリース情報（2026-02-02） | **予約名**（techinfoofmicrosofttech・dotnetdevelopmentinfrastructure 側から参照）。Open 棟梁の利用者向け。03-30（開発中）を追加 |
| [`OTR_MPASReleaseInfo.md`](OTR_MPASReleaseInfo) | リリース情報（2026-02-02）の汎用認証サイトの部分、MultiPurposeAuthSite の `ANALYSIS-IdP.md` | 新規に分割。02-10（開発中）を追加 |
| [`OTR_ReleaseDetails03.md`](OTR_ReleaseDetails03) | OpenTouryo のタグ 02-70〜03-20 と `develop`（2026-10-22）の差分 | 新規。03-20 → develop（未リリース）を含む |
| [`OTR_ReleaseDetails02.md`](OTR_ReleaseDetails02) | OpenTouryo のタグ 02-00〜02-70 の差分 | 新規 |
| [`OTR_ReleaseDetails01.md`](OTR_ReleaseDetails01) | OpenTouryo のタグ 01-00〜02-00 の差分 | 新規 |
| [`OTR_MPASReleaseDetails.md`](OTR_MPASReleaseDetails) | MultiPurposeAuthSite のタグ 01-00〜02-00 と `develop`（2026-10-28）の差分 | 新規。02-00 → develop（未リリース）を含む |

- 最新化・訂正：
  - 旧ページの日付（発表日）とは別に、**タグの日付**を併記した。
  - ターゲット・フレームワークは、各タグのフレームワーク本体のプロジェクトから読み直した（02-30〜03-00 の .NET 側は .NET Standard）。
  - 03-20 の時点の `*.nuspec` が `3.0.0`・`net8.0` のままだったことを、詳細に記録した（develop の #531 で解消）。
- 予約名 `OTR_ReleaseInfo.md` の参照元（`DNET_GithubUseCases`、`DNET_MeetingMemo` の 13 か所）を、Markdown リンクに張り替えた（版の節へのアンカー付き）。
- `OTR_FrontPage`・`OTR_Marketing`・`OTR_Promotion`・`OTR_HowToUse`・`_Sidebar.md`・`opentouryo/_Readme.txt` に release へのリンクを追加した。

### 再構築フェーズ11：marketing の追加（1ページ、2026-10-28）

| 再構築ページ | 配置先 | 情報源 | 備考 |
| --- | --- | --- | --- |
| [`OTR_FrameworkLearningSupplyDemand.md`](OTR_FrameworkLearningSupplyDemand) | marketing | 作者の問題提起（標準化フレームワークの習得が敬遠されるのは需給の問題）、開発基盤を横展開する際の課題（2019-08-07）、近年のソフトウェア開発の傾向について。、OpenTouryoCodingAgentAssets、外部の調査（Web 検索、2026-10） | 新規 |

- 外部の調査（固有 API の幻覚、AGENTS.md の効果、Agent Skills、AI と習得、METR、Stack Overflow 調査、Rails の規約）を角度別に整理し、\
  調査結果と推論を書き分けた。いずれも Open 棟梁を対象にした計測ではない旨を明記した。
- `OTR_Marketing`（主張の核・主張）、`OTR_CodingAgentAndDevInfra`、`OTR_DevInfraRolloutIssues` からリンクした。
- プロモーションの `OTR_KeyMessages` に、トレンドとの接点・「習得と体制のメッセージ（需給）」（9〜11）・ターゲット（リードエンジニア・纏め者を追加）・言わないことを反映した。

### 再構築フェーズ12：marketing の追加と release の訂正（1ページ、2026-10-28）

| 再構築ページ | 配置先 | 情報源 | 備考 |
| --- | --- | --- | --- |
| [`OTR_CurrentChallenges.md`](OTR_CurrentChallenges) | marketing | 外部の生成 AI が挙げた課題の一覧（出発点）、OpenTouryo・MultiPurposeAuthSite の `origin/develop`（`ANALYSIS.md`・`ANALYSIS-IdP.md`・`SignedXml2` など）、開発基盤を横展開する際の課題 | 新規。課題ごとに実態・対応・残る課題。担い手の集中、組織・マネジメントを追加 |

- release の訂正：未リリース区間の基準を **`origin/develop`** に揃えた（ローカルの `develop` は古く、チェックアウト中の `HEAD` は作業中ブランチ `5th_agent` だった）。
  - `OTR_MPASReleaseDetails`：02-00 → develop を `origin/develop`（2026-10-23、312 コミット）で数え直した。\
    #294・#314（`userid` の廃止、`auth` の登録要、設定の再編、`client_mode` への改名、`AccountController` の分割など）は、「作業中ブランチ（develop に未マージ）」の節に移した。
  - `OTR_MPASReleaseInfo`：コミット数（386 → 312）を直し、作業中ブランチの変更を別の節に分けた。
  - `OTR_ReleaseDetails03`・`OTR_ReleaseInfo`：基準の ref を明記し、作業中ブランチの 3 コミット（#636 の SQL Server の `N'～'` など）を別の節に書いた。
  - AGENTS.md の「詳細なリリース情報の作り方」に、基準の ref と作業中ブランチの扱いを追記した。
- 更新のペース：`OTR_CurrentChallenges` の 5 に、年ごとのコミット数（`origin/develop`、マージ除く）を追加した。\
  同じ担い手で、2026 年（ほぼ 7〜10 月）が過去のピークの年に並ぶか超えた（コーディング・エージェントの影響）。\
  `OTR_KeyMessages` に「実践のメッセージ」（12：自分たちの開発で、まず使っている）と、その言わないことを追加した。
- 課題のページへのリンク：`OTR_FrontPage`（マーケティングの節）と `OTR_Promotion`（何を言うか）から参照した。\
  `OTR_FrontPage` のリリースの節にあった文字どおりの `\n` を、行末の `\` に直した。
- [`OTR_CoreAndBranches.md`](OTR_CoreAndBranches)（marketing、新規）：作者のメモ「コアを持つことが強みで、枝葉は使い捨てが効く」を、\
  OpenTouryoProject・NetDevInfraWGinOSSConsortium のリポジトリ（ローカルのクローンと GitHub の一覧）と、Web の資料（GitHub の脆弱性の動向、Gartner のペース・レイヤー、依存更新エージェントの研究、VersiCode など）で検証した。\
  `OTR_Marketing`（ソリューション提供のサポートの子）と `OTR_SolutionSupport` から参照した。\
  `OTR_KeyMessages` のメッセージ 3 の根拠に「コアがあるから、枝葉は速く作れて、捨てて作り直せる」を足し、言わないことに「何でも使い捨てでよい」を足した。
- コンセプトのバージョンの書き分け：V1〜V3 はコンセプトのバージョンで、プロダクト（アセンブリ）のバージョン（`01-00`〜`03-xx`）とは別物。\
  旧 Wiki 由来の「1.x 系・2.x 系・3.x 系」を V1〜V3 に直し、`OTR_Concept` に注意書きを置いた\
  （`OTR_Concept`・`OTR_FeatureList`・`OTR_DevInfraProgramManagement`・`OTR_GitHubRepositories`・`OTR_VideoContents`・`OTR_ReleaseInfo`）。
- コンセプトの V4「AI 駆動の開発基盤」を追加した（作者の指示）：`OTR_Concept`（表と節。5 つの柱）、`OTR_FeatureList`（V4 の機能）、`OTR_GitHubRepositories`（V3・V4 のリポジトリ）。
- 詳細なリリース情報のファイル名を、コンセプトの V1〜V3 と紛らわしくないよう、プロダクトのメジャー・バージョンで改名した：\
  `OTR_ReleaseDetailsV1`・`V2`・`V3` → `OTR_ReleaseDetails01`・`02`・`03`（削除＆追加）。リンクする 10 ページと本ファイルを書き換えた。
- `OTR_CurrentChallenges` に「7. AI 駆動開発の品質（検証の設計）」を追加した。\
  その後、`OTR_DevInfraKPIandKGI` に「AI 駆動開発の品質の指標」を定義し、7 に初回の計測（OpenTouryo・MultiPurposeAuthSite の `origin/develop` の Git 履歴、`COVERAGE.md`、`TESTCASES.md` から）を載せた。\
  さらに、羅針盤の方針案 [`OTR_QualityCompass.md`](OTR_QualityCompass)（release、新規）を作った。品質マップ・正の定義・テストの保護・レビュー観点・フィードバックの輪・計測と、両リポジトリへの起票案。`OTR_Release` と 7 から参照した。\
  作者の見立て（テストの基盤の上でエージェントに書かせ、人はレビュー方針の羅針盤に徹する）を、Web の資料（TDD と LLM、AI レビューの産業事例、ImpossibleBench、Veracode、DORA 2025、Big Sleep）と、OpenTouryo の `SignedXml2` の修正（2026-10-19）の事例で裏付けた。

### 再構築対象外のリンク元の処理（2026-10-29）

TODO.md の「再構築対象外」の予約ファイル名（8 件）を参照していた 9 ページを処理した。

| 予約ファイル名 | リンク元 | 処理 |
| --- | --- | --- |
| `OTR_HighReliabilityDesignPoints` | `MS_CloudApplicationArchitectureGuide`、`MS_RedundancyArchitecture` | [`MS_HighReliabilityDesignPoints`](MS_HighReliabilityDesignPoints) へ張替え |
| `OTR_JenkinsSetup` | `MS_JenkinsSetup` | 注記化（旧 Wiki の URL） |
| `OTR_IE11DialogDiffImport` | `DNET_GithubUseCases` | 注記化（旧 Wiki の URL） |
| `OTR_MeetingMemo`・`2021`・`2022`・`2023`・`2025` | `DNET_DockerNetworking`、`DNET_MeetingMemo`、`MS_MigrationToDotNet8`、`MS_MigrationToDotNet10` | 注記化（旧 Wiki の URL）。`DNET_DockerNetworking` の移行メモも書き換えた |

- 併せて、TODO.md の opentouryo の表のページ数を、現在のファイル数に直し、表の外に出ていた「保留」の行を計画の表に戻した。

### 汎用認証サイトの位置付けの反映（2026-10-31）

作者の説明（経緯、3.0 の目標、レビューと修正もエージェントに任せていること、羅針盤の導入の時期）を反映した。

- `OTR_CoreAndBranches`：「プロダクトに移行するかは未定」を「3.0 で品質保証されたプロダクトとしてのリリースを目指す」に改め、「汎用認証サイトの経緯（品質保証が律速だった）」の節を追加した。
- `OTR_CurrentChallenges`：7 に「実践の現在地：汎用認証サイト」を追加し、残る課題と概要の表を更新した。
- `OTR_QualityCompass`：汎用認証サイトへの導入の時期を状態の行に書いた。
- `OTR_MPASReleaseInfo`：概要に位置付けを書いた。
- `OTR_KeyMessages`：「言わないこと」に追加した。
- 世間の感覚との比較を受けて、`OTR_CoreAndBranches` のアドバイザリーの文言を「本番利用は想定しない。修正は行うが、発行は約束しない」に改め、`OTR_CurrentChallenges` の 7 に、検収の意味と、この進め方が検証の途中であることを書いた。

### 品質の羅針盤の状態の更新（2026-10-31）

`OTR_QualityCompass` を、方針案から導入中の状態に更新した。

- OpenTouryo は導入済み（#640、`origin/develop` の `0be547ca`）、MultiPurposeAuthSite は未着手（#315）。情報源は #640 の進捗報告と `QUALITY.md`（`gh` の参照系）。
- Open 棟梁の品質マップを `QUALITY.md` に合わせ、導入で決めたこと、正の定義の入れ方、3 段の状態、別モデルのレビューの実施、初回の計測、残りを追加した。
- 「起票案」は「起票した本文（記録）」とした。ページの見出しから「（方針案）」を外し、`OTR_CurrentChallenges`・`OTR_FeatureList`・`OTR_Release` のリンクの表記を合わせた。
- 続けて、`OTR_CurrentChallenges` の 7 に導入後の計測を追加し、残る課題と概要の表を更新した。`OTR_DevInfraKPIandKGI` の品質の指標に、トレーラーの割合、`[Basis]` の割合、別モデルのレビューの指摘を追加した。
- さらに、汎用認証サイトの #294 のコミットを分析し、`OTR_CurrentChallenges` の 7 に「事例：人のリファクタリングから、エージェントのレビューへ」を追加した（`origin/5th_agent` の `69d1a932`）。
- `OTR_QualityCompass` の「2. 正の定義」に、検証（`[Basis]`）と観測（`[Observation]`）の分析（違い、使う場面、分ける理由、手法との関係、Open 棟梁の結果）を追加した。
- `OTR_CurrentChallenges` の 7 に「エージェントはどの作業に向くか、律速はどこか（事実と仮説）」を追加した（2026-11-01）。Chen・Stratton の論文は原文の 2026-11-01 版で確認した（二次情報の数値は旧版のもので、使っていない）。
- MultiPurposeAuthSite の #315 の完了（`origin/develop` の `d72c6a0f`）を、`OTR_QualityCompass`・`OTR_CurrentChallenges` に反映した。手元の `origin/develop` が古かったために誤っていた「未マージの 94 コミット」も直した。`OTR_MPASReleaseInfo`・`OTR_MPASReleaseDetails` の作業中ブランチの節には、マージ済みの注を付けた（本文への統合は未）。`WATCH.md` の基準を更新した。
- 太字が崩れていた箇所の `**` の外側に半角空白を入れた（2026-11-01。C-2 案）。規則を `AGENTS.md` に追加した。作業用の文書（`DONE`・`TODO` など）は対象外。

### 再構築ページの画像（第 1 回、2026-11-01）

`_dump/opentouryo_20260729` で参照されていた画像 163 枚のうち、移行済みは 9 枚だった。情報源と記録したページの 18 枚を確認し、15 枚を掲載した。

| 再構築ページ | 掲載 | 元の画像 |
| --- | ---: | --- |
| `OTR_Concept` | 4 | `framework1`・`framework2`・`fx_image11_s`・`fx_image12_s`（後の 2 枚は V1 の当時の図として） |
| `OTR_ProcessingSequence` | 2 | `OnlineSequence`・`OnlineSequence2` |
| `OTR_DevInfraKPIandKGI` | 2 | `image1`・`image2`（当時の事例として） |
| `OTR_DataAccessDesign` | 1 | `timestamp` |
| `OTR_BatchProcessing` | 1 | `BatchSequence` |
| `OTR_IllegalOperationPrevention` | 1 | `IllegalOperationPreventingFunction` |
| `OTR_StateManagement` | 1 | `cmninfo` |
| `OTR_CharacterEncoding` | 1 | `CharacterCodeAndEncoding` |
| `OTR_CommonParts` | 1 | `tool`（ツールは `Tests/Else/EncAndDecUtil` に現存） |
| `OTR_ScreenComposition` | 1 | `ComponentsThatMakeupScreen` |

掲載しなかった 3 枚

| 元の画像 | 元ページ | 理由 |
| --- | --- | --- |
| `fx_image22_s` | コンセプト | 「現在開発中」の mBaaS・Cordova テンプレートの図で、現状と合わない |
| `fx_image23_s` | コンセプト | 汎用認証サイトをビジネスの立ち上げの支援として描く図で、リファレンス実装という現在の位置付けと合わない |
| `rc_fx_s` | 非同期呼出フレームワーク | P 層フレームワークの対象に WPF を含めており、`OTR_RichClientAsync` の説明と合わない |

### 再構築ページの画像（第 2 回、2026-11-02）

移行先の記録が無かった 76 枚を元ページごとに確認し、18 枚を掲載した。

| 再構築ページ | 掲載 | 元ページ（元の画像） |
| --- | ---: | --- |
| `OTR_DataAccessLayer` | 5 | モジュール構成（`ModuleStructure`・`Pattern1`〜`4`） |
| `OTR_ScreenTransition` | 2 | Webアプリケーションの画面遷移（`Response.Redirect`・`Server.Transfer`）。図の 301 は誤りなので注記した |
| `OTR_StateManagement` | 2 | ブラウザ・ウィンドウ別Session領域、親画面別Session領域（`SessionAreaPerParentScreen1`） |
| `OTR_ServiceInterface` | 2 | 通信制御機能（`CC_inprocess`・`CC_remote`） |
| `OTR_Base2Customize` | 2 | クラス構造、モジュール構成（`fx_image_s`） |
| `OTR_BusinessLogicLayer` | 1 | レイヤの説明（`ParamAndReturn`） |
| `OTR_TableDrivenControl` | 1 | 閉塞・閉塞チェック方式 |
| `OTR_BatchProcessing` | 1 | 非同期処理サービス |
| `OTR_DPQueryTool` | 1 | 画面イメージ（`tool1`） |
| `OTR_WebFormsDialog` | 1 | 別ウィンドウ表示機能（`NormalScreen`） |

掲載しなかった 58 枚

| 元ページ | 枚数 | 理由 |
| --- | ---: | --- |
| 画面イメージ（`tool1` 以外） | 11 | STS 系の 6 枚は mpos の再構築のときに扱う。`tool2` は `OTR_DaoGenerator` と重複。残りは当時の画面の例 |
| Jenkins構築 | 8 | OTR に対応するページが無い（古いツールの設定画面） |
| ドキュメント標準のポイント | 7 | OTR に対応するページが無い |
| V2 templateのCSSレイアウト | 5 | OTR に対応するページが無い（旧テンプレート） |
| ボタン履歴情報記録機能 | 4 | 内部の実装の説明で、対応する節が無い |
| OK / YES/NO / 業務モーダル・ダイアログ | 3 | `showModalDialog`（IE 限定）の図で、現状と合わない |
| レイヤの説明 | 4 | `Presentation`・`Business`・`DataAccess` は `OTR_Base2Customize` のクラス構造の図と重複。`fx_image_s` は、モジュール構成の同名の図と同じ |
| カスタマイズ可能レイヤ一覧 | 1 | `OTR_Concept` の P・B・D 層の図と、ほぼ同じ内容 |
| エラー・メッセージの共通編集処理方式 | 2 | `String.Format` の雛形の説明で、現在の `%1` / `%2` の方式と異なる |
| NuGetからローカルに切り替える。 | 2 | Visual Studio の一般の操作で、個人の環境のパスが写っている |
| ナレッジ生成用プロンプト | 2 | 当時は OTR に対応するページが無かった。2026-11-05 に `OTR_KnowledgeGenerationPrompt` を再構築して掲載した（下の節） |
| 非同期処理サービス構築の覚書（新・旧） | 2 | 当時の DB の確認の画面 |
| 親画面別Session領域（`SessionAreaPerParentScreen2`） | 1 | ブラウザ・ウィンドウ別の図に含まれる |
| 通信制御機能（`TestBinaryFormatter`） | 1 | `BinaryFormatter` は .NET 9 で削除された |
| データ・メンテナンス画面の自動生成 | 1 | 対応する機能の説明が `OTR_CrudScreens` に無い |
| バリデーション機能付きカスタム コントロール | 1 | 当時の画面の例 |
| 非同期イベント・フレームワーク | 1 | VS2008 の当時の図で、対応するページが無い |
| 汎用DTO | 1 | Silverlight の当時の図 |
| Webデプロイツール | 1 | 対応するページが無い |

残り：mpos の範囲の 60 枚（再構築の開始のときに扱う）。

### 再構築フェーズ13：marketing の追加（1ページ、2026-11-05）

| 再構築ページ | 配置先 | 情報源 | 備考 |
| --- | --- | --- | --- |
| [`OTR_KnowledgeGenerationPrompt.md`](OTR_KnowledgeGenerationPrompt) | marketing | ナレッジ生成用プロンプト、性能に関するナレッジ生成用プロンプト、移行に関するナレッジ生成用プロンプト（`_dump/opentouryo_20260729`）、作者が提供した Agentic RAG の出力の例（Oracle → SQL Server のデッドロック） | 新規。子ページ 2 つは節にまとめた。PM に関するナレッジ生成用プロンプトは中身が空なので作らない |

- 図 2 枚（`ChatGPT_Image_20250409_1`・`_2`）を `OTR_KnowledgeGenerationPrompt_1.gif`・`_2.gif` として掲載した（上の「掲載しなかった」の表の行を更新）。
- Agentic RAG のプロンプトの優先ナレッジを、旧 Wiki（osscons.jp）から GitHub Pages の公開サイトに替えた。
- 出力の例は、案内された 5 ページを移行先の `MS_` に対応付け、移行済みのページと突き合わせた。\
  エージェントが一般知識で補った部分の誤り（ロックのエスカレーションが行 → ページ → テーブルと段階を踏む、という記述）と古い記述（`sp_lock`）を注記した。
- 元ページの出力の例（grok.com の共有リンク）は載せていない。結果の要旨だけを表にした。
- 「LLM Wiki」（元ページの参考）との関係を、この Wiki の移行・公開と結び付けて書き足した。
- `OTR_Marketing`（主張）と `DNET_LLMUseCases`（旧 Wiki への言及）からリンクした。

### 再構築フェーズ14：promotion の追加（1ページ、2026-11-10）

| 再構築ページ | 配置先 | 情報源 | 備考 |
| --- | --- | --- | --- |
| [`OTR_CodingAgentAssetsPoints.md`](OTR_CodingAgentAssetsPoints) | promotion | OpenTouryoCodingAgentAssets の README・`DevelopmentHistory.md`（`main` = `815e3d7`、2026-11-10）、作者が提示した AI による README の評価 | 新規。評価の観点 1〜5 を事実に直し、観点 6（テスト先行と期待値の保護）と実測、言い過ぎの言い換えを足した |

- `OTR_Marketing` の「価値の所在（AI で顕在化したもの）」を同じ時期に足し、観点 6 をその具体として結び付けた。
- `OTR_Promotion`（営業・提案）からリンクした。

### 再構築フェーズ15：howtouse の追加（1ページ、2026-12-04）

| 再構築ページ | 配置先 | 情報源 | 備考 |
| --- | --- | --- | --- |
| [`OTR_TestFirstDevelopment.md`](OTR_TestFirstDevelopment) | howtouse | OpenTouryoCodingAgentAssets の `src/instructions/TESTING.md`・`src/docs/plan/cmn-testfirst.md`・`cmn-testfirst-review.md`・`src/docs/spec/cmn-testfirst.md`・`test3-testfirst-OrdTf.md`・`src/agents/`（`main` = `786971e`、2026-12-02）、VerifyCaTddForOT の `Reporting.md`（`verify` = `da28c1d`） | 新規。`OTR_SpecDrivenDevelopment` のテスト先行の節を分けて、段・テスト仕様の書き方・役・人が判断すること・テストの保護・仕様の更新への追随を足した |

- `OTR_SpecDrivenDevelopment` には概要と、このページへのリンクを残した。`OTR_HowToUse`・`OTR_CodingAgentAssets` からリンクした。

## dotnetdevelopmentinfrastructure

ダンプ: `_dump/dotnetdevelopmentinfrastructure_20260729`（全 756 ページ）

数フェーズ移行を実施したが、低性能のLLMで実施した結果、精度が低かったため一度、ロールバックした。

### フェーズ1（10ページ）

配置先: `dotnetdevinfra/`

`DNET_FrontPage.md` の「サービス」「DX」節の先頭から、\
サービス系 7 ページと DX 系 3 ページを移行した。添付ファイルは無し。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| サービス | [`DNET_Service.md`](DNET_Service) | `dotnetdevinfra/` | 2020-11-13 |
| 企画 | [`DNET_ServicePlanning.md`](DNET_ServicePlanning) | `dotnetdevinfra/` | 2020-11-13 |
| 価値 | [`DNET_ServiceValue.md`](DNET_ServiceValue) | `dotnetdevinfra/` | 2021-11-02 |
| 技術 | [`DNET_Technology.md`](DNET_Technology) | `dotnetdevinfra/` | 2023-11-22 |
| 見積 | [`DNET_ServiceEstimation.md`](DNET_ServiceEstimation) | `dotnetdevinfra/` | 2021-11-15 |
| 運用・保守 | [`DNET_ServiceOperationMaintenance.md`](DNET_ServiceOperationMaintenance) | `dotnetdevinfra/` | 2020-03-07 |
| 資格 | [`DNET_Qualification.md`](DNET_Qualification) | `dotnetdevinfra/` | 2024-03-21 |
| SaaS設計のポイント | [`DNET_SaaSDesignPoints.md`](DNET_SaaSDesignPoints) | `dotnetdevinfra/` | 2026-06-23 |
| DXのポイント | [`DNET_DXPoints.md`](DNET_DXPoints) | `dotnetdevinfra/` | 2023-01-23 |
| ユースケース検証（DX系） | [`DNET_UseCaseVerificationDX.md`](DNET_UseCaseVerificationDX) | `dotnetdevinfra/` | 2022-07-26 |

#### ファイル名の決定について

`DNET_FrontPage.md`（ロールバック前の移行で作成済み）と TODO.md の予約名が\
2 件で食い違っていた。TODO.md に「当該サイトの移行を再開する際は、これらの\
ファイル名で作成すること」と明記されており、また techinfoofmicrosofttech 側の\
移行済みページが既に予約名でプレースホルダを書いているため、\
**TODO.md の予約名を採用**し、`DNET_FrontPage.md` 側を修正した。

| 元ページ名 | FrontPage の記載 | TODO.md の予約 | 採用 |
| --- | --- | --- | --- |
| 技術 | `DNET_ServiceTechnology.md` | `DNET_Technology.md` | TODO.md |
| ユースケース検証（DX系） | `DNET_DXUseCases.md` | `DNET_UseCaseVerificationDX.md` | TODO.md |

#### `DNET_FrontPage.md` のその他の修正

「資格」の配下に挙げられていた 4 項目は、元 Wiki では独立ページではなく\
「資格」ページ内のアンカーだった（ロールバック前の移行が独立ページ名を\
与えてしまっていた）。実体に合わせて次のように修正した。

| FrontPage の記載 | 実体 |
| --- | --- |
| `DNET_QualificationManagement.md` | 「資格」ページ内のアンカー |
| `DNET_QualificationSecurity.md` | `SC` ページ（`DNET_SC.md`）へのリンク |
| `DNET_QualificationStrategy.md` | `ST` ページ（`DNET_ST.md`）へのリンク |
| `DNET_QualificationAnalyst.md` | `DS` ページ（`DNET_DS.md`）へのリンク |

### フェーズ2（10ページ）

配置先: `dotnetdevinfra/`

`DNET_FrontPage.md` の「DX」「BI / AI」節を移行した。添付ファイルは無し。\
`機械学習（machine learning）`（51KB）、`人工知能（AI）`（35KB）、\
`深層学習（deep learning）`（33KB）は当サイトでも大部のページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| DX設計のポイント | [`DNET_DXDesignPoints.md`](DNET_DXDesignPoints) | `dotnetdevinfra/` | 2022-07-26 |
| IoT | [`DNET_IoT.md`](DNET_IoT) | `dotnetdevinfra/` | 2022-07-26 |
| ビッグデータ | [`DNET_BigData.md`](DNET_BigData) | `dotnetdevinfra/` | 2022-07-26 |
| BI / AI | [`DNET_BIAI.md`](DNET_BIAI) | `dotnetdevinfra/` | 2026-05-13 |
| ビジネス インテリジェンス（BI） | [`DNET_BusinessIntelligence.md`](DNET_BusinessIntelligence) | `dotnetdevinfra/` | 2024-04-03 |
| 人工知能（AI） | [`DNET_ArtificialIntelligence.md`](DNET_ArtificialIntelligence) | `dotnetdevinfra/` | 2024-04-10 |
| 機械学習（machine learning） | [`DNET_MachineLearning.md`](DNET_MachineLearning) | `dotnetdevinfra/` | 2025-10-30 |
| 深層学習（deep learning） | [`DNET_DeepLearning.md`](DNET_DeepLearning) | `dotnetdevinfra/` | 2025-10-31 |
| 強化学習（Reinforcement Learning） | [`DNET_ReinforcementLearning.md`](DNET_ReinforcementLearning) | `dotnetdevinfra/` | 2026-04-10 |
| 生成系AI（Generative AI） | [`DNET_GenerativeAI.md`](DNET_GenerativeAI) | `dotnetdevinfra/` | 2026-07-23 |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_ArtificialIntelligence.md` | 「まだ持ってい。」で切れていた文を「まだ持っていない。」に補った |
| `DNET_DeepLearning.md` | 「層の深」→「層の深さ」、「SNACR」→「SNARC」、「ポップフィールドネットワーク」→「ホップフィールドネットワーク」 |
| `DNET_IoT.md` | 参考リンク【第7回】のURLが【第6回】と同一だったため `_07` に修正 |
| `DNET_SaaSDesignPoints.md` | 「Lets’s Encrypt」→「Let's Encrypt」 |

#### 元 Wiki 側のリンク切れ

`DNET_IoT.md` の「デジタルツイン」節から\
`index.php?人工知能（AI）：予測・診断・最適化` へリンクしていたが、\
当該ページはダンプに存在しない。移行メモを添えてリンクを外した。

#### 表の縦セル結合について

`機械学習（machine learning）` の「機械学習の分類」表は PukiWiki の\
縦セル結合（`|~|`）を使っていたが、GitHub Markdown では表現できないため\
空セルとし、移行メモを添えた。

### フェーズ3（10ページ・添付 3 点）

配置先: `dotnetdevinfra/`

`DNET_FrontPage.md` の「Linux」節 8 ページと「Java」節 2 ページを移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Linux | [`DNET_Linux.md`](DNET_Linux) | `dotnetdevinfra/` | 2020-03-21 |
| Linuxのディストリビューション | [`DNET_LinuxDistributions.md`](DNET_LinuxDistributions) | `dotnetdevinfra/` | 2021-04-15 |
| Linuxを触ってみる。 | [`DNET_TryLinux.md`](DNET_TryLinux) | `dotnetdevinfra/` | 2021-10-11 |
| Linuxの各種 基礎 | [`DNET_LinuxBasics.md`](DNET_LinuxBasics) | `dotnetdevinfra/` | 2024-11-19 |
| Linuxの各種 手順 | [`DNET_LinuxProcedures.md`](DNET_LinuxProcedures) | `dotnetdevinfra/` | 2025-08-04 |
| Docker | [`DNET_Docker.md`](DNET_Docker) | `dotnetdevinfra/` | 2026-05-21 |
| Open PaaS | [`DNET_OpenPaaS.md`](DNET_OpenPaaS) | `dotnetdevinfra/` | 2026-05-21 |
| Linux上で動くWindows | [`DNET_WindowsOnLinux.md`](DNET_WindowsOnLinux) | `dotnetdevinfra/` | 2020-02-28 |
| Java | [`DNET_Java.md`](DNET_Java) | `dotnetdevinfra/` | 2021-04-13 |
| Javaを書いてみる。 | [`DNET_TryJava.md`](DNET_TryJava) | `dotnetdevinfra/` | 2020-02-25 |

添付は `Javaを書いてみる。` の 3 点で、`DNET_TryJava_1.png`〜`_3.png` として取得した。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_TryJava.md` | 「イントラ・プロシキ」→「プロキシ」、「Oracke Java」→「Oracle Java」、「Adopt Open JDK」→「AdoptOpenJDK」。あわせて Eclipse Temurin への改称を補足した |
| `DNET_Docker.md` | 「先頭にsodoを付与」→「sudo」 |
| `DNET_LinuxDistributions.md` | 「日本のパシフィックハイテック日本国内パッケージ販売」の脱字を補い、CentOS Linux 7 の終息と AlmaLinux / Rocky Linux を補足した |
| `DNET_Java.md` | Java SE 15 で止まっていたため、LTS 17 / 21 / 25 を補足した |

#### 書きかけの節について

`Linuxの各種 基礎` の「Advanced」節、`Docker` の「ストレージ・ドライバ」など、見出しのみで本文が無い節が複数ある。原文どおり見出しを残し、移行メモを添えた。

### フェーズ4（10ページ）

配置先: `dotnetdevinfra/`

`DNET_FrontPage.md` の「OSS」節 6 ページ、「開発環境」節 2 ページ、フェーズ3 で積み残した Java 系 1 ページ、および「クラウド」を移行した。添付は無し。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Java有償化について調べてみた。 | [`DNET_JavaLicensing.md`](DNET_JavaLicensing) | `dotnetdevinfra/` | 2022-04-08 |
| OSS | [`DNET_OSS.md`](DNET_OSS) | `dotnetdevinfra/` | 2020-11-28 |
| OSSのライセンス | [`DNET_OSSLicense.md`](DNET_OSSLicense) | `dotnetdevinfra/` | 2021-03-19 |
| OSSの開発方法論 | [`DNET_OSSMethodology.md`](DNET_OSSMethodology) | `dotnetdevinfra/` | 2020-02-21 |
| OSSのビジネスモデル | [`DNET_OSSBusinessModel.md`](DNET_OSSBusinessModel) | `dotnetdevinfra/` | 2020-02-17 |
| OSSの導入事例 | [`DNET_OSSCaseStudy.md`](DNET_OSSCaseStudy) | `dotnetdevinfra/` | 2020-10-09 |
| セキュリティ脆弱性対策ツール | [`DNET_OSSSecurityTools.md`](DNET_OSSSecurityTools) | `dotnetdevinfra/` | 2020-11-11 |
| GitHub | [`DNET_GitHub.md`](DNET_GitHub) | `dotnetdevinfra/` | 2025-03-04 |
| 開発環境 | [`DNET_DevelopmentEnvironment.md`](DNET_DevelopmentEnvironment) | `dotnetdevinfra/` | 2021-02-17 |
| クラウド | [`DNET_Cloud.md`](DNET_Cloud) | `dotnetdevinfra/` | 2021-09-29 |

#### ファイル名の食い違い（2 件目）

フェーズ1 と同様、`DNET_FrontPage.md` と TODO.md の予約名が食い違っていたため、TODO.md の予約名を採用し FrontPage 側を修正した。

| 元ページ名 | FrontPage の記載 | TODO.md の予約 | 採用 |
| --- | --- | --- | --- |
| クロスプラットフォーム開発ツール | `DNET_CrossPlatformTools.md` | `DNET_CrossPlatformDevTools.md` | TODO.md |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_OSSLicense.md` | 「TLSのサポート」→「LTS」、引用中の「SPサービス」→「ASPサービス」 |
| `DNET_JavaLicensing.md` | 「今迄どうり」→「今迄どおり」。NFTC の期限付き無償提供と AdoptOpenJDK → Eclipse Temurin の改称を補足した |
| `DNET_OSSCaseStudy.md` | WhiteSource → Mend の改称、Black Duck Software の独立を補足した |

#### 表の結合セルについて

`OSSのライセンス` のマトリックス表と `セキュリティ脆弱性対策ツール` の比較表は、PukiWiki の横結合（`|>|`）・縦結合（`|~|`）による 2 段ヘッダだった。GitHub Markdown では表現できないため、ヘッダは 1 段にまとめ、縦結合は「〃」として移行メモを添えた。

### フェーズ5（10ページ・添付 28 点）

配置先: `dotnetdevinfra/`

`DNET_FrontPage.md` の「BI / AI」節に積み残していた LLM 系 8 ページと、「その他」節の 2 ページを移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| テキスト生成系（Transformer系） | [`DNET_TextGenerationTransformer.md`](DNET_TextGenerationTransformer) | `dotnetdevinfra/` | 2026-07-23 |
| LLMへの様々な質問例 | [`DNET_LLMQuestionExamples.md`](DNET_LLMQuestionExamples) | `dotnetdevinfra/` | 2026-04-06 |
| LLMのユースケース | [`DNET_LLMUseCases.md`](DNET_LLMUseCases) | `dotnetdevinfra/` | 2026-06-09 |
| LLMのPE | [`DNET_LLMPE.md`](DNET_LLMPE) | `dotnetdevinfra/` | 2026-07-02 |
| LLMのRAG | [`DNET_LLMRAG.md`](DNET_LLMRAG) | `dotnetdevinfra/` | 2026-04-08 |
| LLMのFT | [`DNET_LLMFT.md`](DNET_LLMFT) | `dotnetdevinfra/` | 2026-04-10 |
| LLMエージェント | [`DNET_LLMAgent.md`](DNET_LLMAgent) | `dotnetdevinfra/` | 2026-07-21 |
| 推論エージェント | [`DNET_ReasoningAgent.md`](DNET_ReasoningAgent) | `dotnetdevinfra/` | 2026-07-23 |
| Github上の成果物 | [`DNET_GitHubAchievements.md`](DNET_GitHubAchievements) | `dotnetdevinfra/` | 2026-05-21 |
| 某承用語集 | [`DNET_ApprovalGlossary.md`](DNET_ApprovalGlossary) | `dotnetdevinfra/` | 2025-04-04 |

添付は `テキスト生成系（Transformer系）` の 27 点と `LLMのRAG` の 1 点。本文の `#ref` 出現順に `_1`〜`_27` / `_1` として取得した。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_LLMPE.md` | 「規模言語モデル」→「大規模言語モデル」。平方完成の例の解が式と一致しないため修正（解の公式の例と取り違えと思われる） |
| `DNET_LLMRAG.md` | 「Retrireve」→「Retrieve」、「複座なネットワーク構造」→「複雑な」 |
| `DNET_LLMFT.md` | 「TLSのサポート」→「LTS」 |
| `DNET_LLMAgent.md` | 「前提スキーマがSON Schema」→「JSON Schema」 |
| `DNET_LLMQuestionExamples.md` | 「散見さた」「文字列か可能な」「立ち向かりながら」「真疑を扱う」の誤記を修正 |
| `DNET_LLMUseCases.md` | 「ブレークダウンが可能も得意」→「ブレークダウンも得意」、「文章構正」→「文章校正」 |
| `DNET_TextGenerationTransformer.md` | 「Pre-Training dejective」→「objective」 |
| `DNET_ReasoningAgent.md` | 「PRA定義」→「RPA定義」 |

#### 元 Wiki 側のリンク切れ

`推論エージェント` から `Reasoning Paradigms` / `Acting Paradigms` へリンクしていたが、いずれもダンプに存在しない。移行メモを添えてリンクを外し、[LLMエージェント](DNET_LLMAgent) の「推論・行動戦略（Reasoning & Acting Paradigms）」節を案内した。

#### 図表レイアウトについて

`テキスト生成系（Transformer系）` は PukiWiki の表組み（横結合 `|>|` を含む）で図とキャプションをレイアウトしていた。GitHub Markdown では表現できないため、図を縦に並べ、見出し的な説明文を各図の前に置く形に組み替え、移行メモを添えた。

### フェーズ6（10ページ）

配置先: `dotnetdevinfra/`

`DNET_FrontPage.md` の「開発環境」節（クラウド 4 ＋ ツール 5）と「その他」節の「リモワ関連」を移行した。添付は無し。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| AWSの評価環境を入手する | [`DNET_AWSTrialEnvironment.md`](DNET_AWSTrialEnvironment) | `dotnetdevinfra/` | 2025-03-03 |
| AWS上に素早く環境を構築する | [`DNET_AWSQuickSetup.md`](DNET_AWSQuickSetup) | `dotnetdevinfra/` | 2025-03-03 |
| GCEのSSDインスタンスで開発環境を作ってみた。 | [`DNET_GCEDevEnvironment.md`](DNET_GCEDevEnvironment) | `dotnetdevinfra/` | 2020-03-31 |
| VM起動後の開発環境のセットアップ | [`DNET_VMSetup.md`](DNET_VMSetup) | `dotnetdevinfra/` | 2023-07-31 |
| 統合開発環境 (IDE) | [`DNET_IDE.md`](DNET_IDE) | `dotnetdevinfra/` | 2022-02-28 |
| 言語等に依存しない汎用開発支援ツール | [`DNET_GeneralDevTools.md`](DNET_GeneralDevTools) | `dotnetdevinfra/` | 2026-04-24 |
| テスト・ツール類の歴史 | [`DNET_TestToolsHistory.md`](DNET_TestToolsHistory) | `dotnetdevinfra/` | 2021-02-18 |
| クロスプラットフォーム開発ツール | [`DNET_CrossPlatformDevTools.md`](DNET_CrossPlatformDevTools) | `dotnetdevinfra/` | 2021-06-16 |
| クラウド・インフラ自動化ツール | [`DNET_CloudAutomationTools.md`](DNET_CloudAutomationTools) | `dotnetdevinfra/` | 2021-04-26 |
| リモワ関連 | [`DNET_RemoteWork.md`](DNET_RemoteWork) | `dotnetdevinfra/` | 2021-06-14 |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_GCEDevEnvironment.md` | 「ネットワークキング」→「ネットワーキング」 |
| `DNET_TestToolsHistory.md` | 「自動化できるとから」→「自動化できるところから」 |
| `DNET_AWSQuickSetup.md` | 「有効しておく」→「有効にしておく」、「指定しているが」の脱字を補った |

### フェーズ7（10ページ・添付 3 点）

配置先: `dotnetdevinfra/`

`DNET_FrontPage.md` の「その他」節（翻訳・動画・子供向け）と「各種データ分析の例」の索引ページを移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 翻訳関連 | [`DNET_Translation.md`](DNET_Translation) | `dotnetdevinfra/` | 2024-07-22 |
| 動画関連 | [`DNET_Video.md`](DNET_Video) | `dotnetdevinfra/` | 2022-03-06 |
| 動画作成 | [`DNET_VideoCreation.md`](DNET_VideoCreation) | `dotnetdevinfra/` | 2024-09-03 |
| 動画編集 | [`DNET_VideoEditing.md`](DNET_VideoEditing) | `dotnetdevinfra/` | 2024-09-03 |
| 動画音声の翻訳 | [`DNET_VideoTranslation.md`](DNET_VideoTranslation) | `dotnetdevinfra/` | 2025-01-04 |
| 動画コンテンツ | [`DNET_VideoContent.md`](DNET_VideoContent) | `dotnetdevinfra/` | 2024-09-03 |
| 子供向けトピック | [`DNET_KidsTopics.md`](DNET_KidsTopics) | `dotnetdevinfra/` | 2023-02-21 |
| ゲームの作り方 | [`DNET_GameDevelopment.md`](DNET_GameDevelopment) | `dotnetdevinfra/` | 2023-02-21 |
| GIMPで絵を描く方法 | [`DNET_GIMPDrawing.md`](DNET_GIMPDrawing) | `dotnetdevinfra/` | 2025-03-10 |
| 各種データ分析の例 | [`DNET_DataAnalysisExamples.md`](DNET_DataAnalysisExamples) | `dotnetdevinfra/` | 2025-04-25 |

添付は `動画音声の翻訳` の 3 点で、`DNET_VideoTranslation_1.png`〜`_3.png` として取得した。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_VideoTranslation.md` | 「翻訳できるよが」→「翻訳できるが」、「若干課金されるがは」→「若干課金されるが」 |
| `DNET_GameDevelopment.md` | 「コードが合っても」→「コードが有っても」 |
| `DNET_VideoEditing.md` | 「同じでプラグイン・操作で」→「同じプラグイン・操作で」 |
| `DNET_GIMPDrawing.md` | 「変えれる」→「変えられる」、「違い連続していることが条件」の脱字を補った |

なお `各種データ分析の例` からリンクする 5 ページはフェーズ8 で移行する。

### フェーズ8（10ページ・添付 11 点）

配置先: `dotnetdevinfra/`

`各種データ分析の例` からリンクする 5 ページ（＋ 家族ページの `陰謀論の仕組み`）と、
参照数の多い TODO 予約ページ 4 件を移行した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| データ分析例 - マーケティング | [`DNET_DataAnalysisMarketing.md`](DNET_DataAnalysisMarketing) | `dotnetdevinfra/` | 2025-04-25 |
| データ分析例 - 施策の傾向 | [`DNET_DataAnalysisPolicy.md`](DNET_DataAnalysisPolicy) | `dotnetdevinfra/` | 2025-04-25 |
| データ分析例 - お金の話 | [`DNET_DataAnalysisMoney.md`](DNET_DataAnalysisMoney) | `dotnetdevinfra/` | 2026-06-14 |
| データ分析例 - コロワク系 | [`DNET_DataAnalysisCovidVaccine.md`](DNET_DataAnalysisCovidVaccine) | `dotnetdevinfra/` | 2025-04-25 |
| データ分析例 - 宇露戦争 | [`DNET_DataAnalysisUkraine.md`](DNET_DataAnalysisUkraine) | `dotnetdevinfra/` | 2026-02-12 |
| データ分析例 - 陰謀論の仕組み | [`DNET_DataAnalysisConspiracy.md`](DNET_DataAnalysisConspiracy) | `dotnetdevinfra/` | 2026-03-30 |
| 要素技術 | [`DNET_ElementalTechnologies.md`](DNET_ElementalTechnologies) | `dotnetdevinfra/` | 2023-06-21 |
| Linux OSの基礎的トピック | [`DNET_LinuxBasicTopics.md`](DNET_LinuxBasicTopics) | `dotnetdevinfra/` | 2020-02-27 |
| データ・パイプライン | [`DNET_DataPipeline.md`](DNET_DataPipeline) | `dotnetdevinfra/` | 2022-07-28 |
| データ解析 | [`DNET_DataAnalytics.md`](DNET_DataAnalytics) | `dotnetdevinfra/` | 2024-05-08 |

添付は 11 点。

| 移行先ファイル | 添付 |
| --- | --- |
| `DNET_DataAnalysisMoney.md` | `_1.png`（xauusd_cur.png）、`_2.png`（hoge.png） |
| `DNET_DataAnalysisUkraine.md` | `_1.jpg`（20220528_222244.jpg） |
| `DNET_DataAnalysisConspiracy.md` | `_1.png`（1.png）、`_2.jpg`（2.jpg）、`_3.jpg`（11.jpg）、`_4.jpg`（21.jpg）、`_5.png`（3.png） |
| `DNET_DataPipeline.md` | `_1.png`（無題.png）、`_2.png`（無題2.png）、`_3.png`（無題3.png） |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_DataAnalysisMarketing.md` | 「自出」→「出自」、「オプトエレクトニクス」→「オプトエレクトロニクス」、「ピーディーに」→「スピーディーに」 |
| `DNET_DataAnalysisPolicy.md` | 「一般可」→「一般化」、「着手次期」→「着手時期」、「Jupiter Notebook」→「Jupyter Notebook」 |
| `DNET_DataAnalysisMoney.md` | 「投棄に使えない」→「投機に使えない」、「関節的」→「間接的」、「日米間税交渉」→「日米関税交渉」、「消費制廃止」→「消費税廃止」、「資産・借金の現象」→「資産・借金の減少」 |
| `DNET_DataAnalysisUkraine.md` | 「領選挙」→「大統領選挙」、「自由投入党」→「自由党入党」、「リスアニア」→「リトアニア」、Jimmy Dore の Twitter リンクの表示名が「Jackson Hinkle」になっていたのを修正 |
| `DNET_DataAnalysisConspiracy.md` | 「リクス」→「リスク」、「アケメネス朝ルシア」→「アケメネス朝ペルシア」、「エプシタイン・ファイル」→「エプスタイン・ファイル」、安倍晋三銃撃事件「1922」→「2022」 |
| `DNET_DataAnalytics.md` | リフト値の式の括弧の対応が崩れていたため補った |

#### 移行メモ

- `データ分析例 - コロワク系` は元ページが見出しの骨格のみの書きかけで、
  「背景」「問題」「結果」「参考」の大半に本文が無い。構成をそのまま維持し 移行メモ に明記した。

- `データ解析` の「アソシエーション分析」の「データ」「計算方法」の項は元ページで「...」のまま。

- `データ分析例 - 陰謀論の仕組み` の冒頭の 4 画像は、PukiWiki の表組み（1 行 4 セル）で
  並べられていたため、ヘッダのない 4 列テーブルとして再現した。

- `データ分析例 - 宇露戦争` の「統一協会の問題」節から
  `データ分析例 - 宇露戦争 - 陰謀論の仕組み` という存在しないページへのリンクがあったため、
  正しい `データ分析例 - 陰謀論の仕組み` に張り替えた。

- `データ分析例 - 宇露戦争` の「軍事系」節で `Military Watch Magazine` が
  2 回重複して記載されていたため 1 件に統合した。

- 情勢分析系の 4 ページ（`宇露戦争` `コロワク系` `お金の話` `陰謀論の仕組み`）は
  元Wiki著者の個人的な見解・主張を含むため、内容は変更せず、その旨を 移行メモ に明記した。

- `データ分析例 - 宇露戦争` の子ページ 17 件（エンディング／イベント 1〜3／エピローグ／
  The Twitter Files ほか）は TODO.md に予約のみ行い、移行は次フェーズ以降とする。

### フェーズ9（10ページ・添付 4 点）

配置先: `dotnetdevinfra/`

`DNET_FrontPage.md` からのリンクは全て移行済みとなったため、以降は TODO.md の予約から
参照数の多いものを選ぶ。本フェーズはデータサイエンス／データ分析の幹となる 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| データサイエンス力 | [`DNET_DataScienceSkill.md`](DNET_DataScienceSkill) | `dotnetdevinfra/` | 2025-08-03 |
| データサイエンティスト | [`DNET_DataScientist.md`](DNET_DataScientist) | `dotnetdevinfra/` | 2023-02-26 |
| データ分析 | [`DNET_DataAnalysis.md`](DNET_DataAnalysis) | `dotnetdevinfra/` | 2023-10-03 |
| クロス集計分析 | [`DNET_CrossTabulationAnalysis.md`](DNET_CrossTabulationAnalysis) | `dotnetdevinfra/` | 2022-08-24 |
| ベイズ統計 | [`DNET_BayesianStatistics.md`](DNET_BayesianStatistics) | `dotnetdevinfra/` | 2024-04-26 |
| 統計解析 | [`DNET_StatisticalAnalysis.md`](DNET_StatisticalAnalysis) | `dotnetdevinfra/` | 2024-06-11 |
| EAI/ETL | [`DNET_EAIETL.md`](DNET_EAIETL) | `dotnetdevinfra/` | 2020-09-19 |
| NoSQL | [`DNET_NoSQL.md`](DNET_NoSQL) | `dotnetdevinfra/` | 2020-10-27 |
| 分散処理 | [`DNET_DistributedProcessing.md`](DNET_DistributedProcessing) | `dotnetdevinfra/` | 2021-03-19 |
| ハブ＆メッセージ・サービス | [`DNET_HubAndMessageService.md`](DNET_HubAndMessageService) | `dotnetdevinfra/` | 2022-07-28 |

添付は 4 点。

| 移行先ファイル | 添付 |
| --- | --- |
| `DNET_DataScienceSkill.md` | `_1.png`（無題.png） |
| `DNET_HubAndMessageService.md` | `_1.png`（無題1.png） |
| `DNET_BayesianStatistics.md` | `_1.jpg`（1.jpg） |
| `DNET_StatisticalAnalysis.md` | `_1.png`（ノルム.png） |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_DataScientist.md` | 「ジャイルによる」→「アジャイルによる」 |
| `DNET_HubAndMessageService.md` | 「幣部会」→「弊部会」 |
| `DNET_EAIETL.md` | 「47全銀システム」→「全銀システム」（前行の箇条書き番号の混入と判断） |
| `DNET_DistributedProcessing.md` | 「二時記憶」→「二次記憶」、「Linearlizability」→「Linearizability」、Eventual Consistency の説明「Lazyは、Strong Consistencyを保証する。」→「Eventual Consistency」（直前の記述と矛盾）、「返さない」の脱字、「ZABと比較する複雑な仕組」→「比較すると」、「定足数が同意があれば」→「定足数の同意があれば」 |
| `DNET_CrossTabulationAnalysis.md` | 「だだし」→「ただし」、「スタース・キーマ」→「スター・スキーマ」、「調査可能する」→「調査可能にする」、レコメンド応用２が 2 つ続いていたため後者を「レコメンド応用３」に |
| `DNET_DataAnalysis.md` | 「Algorism」→「Algorithm」、「季節製以外」→「季節性以外」、「[移動平均]を選択肢」→「選択し」、「図表を用いずには」→「用いずに」、「機会に格差」→「機会の格差」、「新しい者でも」→「新しい物でも」、「影響受ける」→「影響を受ける」、「工業製品がを海外に」→「工業製品を海外に」 |
| `DNET_BayesianStatistics.md` | 「1 - 20/10,000」→「1 - 20/100,000」（算出値 0.9998 と不整合）、「パタメタ学習」→「パラメタ学習」、括弧の対応が崩れていた式を補った |
| `DNET_StatisticalAnalysis.md` | 「y=γx1+βx2+αという単回帰」→「重回帰」、有意水準「0.01（10%）」→「0.01（1%）」、「McNemaの検定」→「McNemarの検定」、「仮定したいるため」→「仮定しているため」、「損失関数を小さくなったか」→「損失関数が小さくなったか」、「ランダムの選択し」→「ランダムに選択し」、「特微量」→「特徴量」、「らいし」→「らしい」、一般化線形モデルの「拡張された拡張」→「拡張」、一般化線形混合モデルの途切れた文末を整理 |

#### 移行メモ

- `DNET_DataAnalysis.md` の「定量分析 > プロセス」表と「分析の目的で分類」の 3 表は、
  元表が PukiWiki の縦横セル結合（`|>|` `|~|`）を多用していたため、
  結合セルを 〃 / － に置き換えて再現した。

- `DNET_StatisticalAnalysis.md` の「数量化理論Ⅰ類」のダミー変数表は、
  元表が「曜日」「天候」の 2 段ヘッダだったため 1 段に展開した。
  「ロジスティック回帰分析」の表も同様に「含有率：物質A」の形式に展開した。

- `DNET_StatisticalAnalysis.md` では「離散分布」「連続分布」の PukiWiki アンカが
  双方 `#r5c60594` で重複していたため、見出しごとの別アンカとして扱った。

- `DNET_DataAnalysis.md` の「アンケート」節の PPDAC のリンク先は
  `BI / AI` ページのアンカ `#ef5f4720` になっていたが、当該アンカは
  `データサイエンティスト` の「ビジネス力（イノベーション力）」節のものであるため、
  [`DNET_DataScientist.md`](DNET_DataScientist) に張り替えた。

- 数式・コード片は元ページの整形済みテキスト（行頭スペース）をそのまま
  フェンス付きコード ブロックに移した（アスキー・アートの罫線を含むため）。

### フェーズ10（10ページ・添付 21 点）

配置先: `dotnetdevinfra/`

AI / 機械学習 / 深層学習系の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| AIの活用例 | [`DNET_AIUseCases.md`](DNET_AIUseCases) | `dotnetdevinfra/` | 2024-04-10 |
| 言語処理（AI） | [`DNET_NLPAI.md`](DNET_NLPAI) | `dotnetdevinfra/` | 2025-10-31 |
| 画像処理とコンピュータビジョン（AI） | [`DNET_ImageProcessingCVAI.md`](DNET_ImageProcessingCVAI) | `dotnetdevinfra/` | 2024-05-15 |
| 画像処理とコンピュータビジョン | [`DNET_ImageProcessingCV.md`](DNET_ImageProcessingCV) | `dotnetdevinfra/` | 2023-06-23 |
| ニューラルネットワーク | [`DNET_NeuralNetwork.md`](DNET_NeuralNetwork) | `dotnetdevinfra/` | 2024-12-09 |
| 機械学習の理論 | [`DNET_MachineLearningTheory.md`](DNET_MachineLearningTheory) | `dotnetdevinfra/` | 2026-07-23 |
| ChatGPT | [`DNET_ChatGPT.md`](DNET_ChatGPT) | `dotnetdevinfra/` | 2026-06-29 |
| OSSのLLM | [`DNET_OSSLLM.md`](DNET_OSSLLM) | `dotnetdevinfra/` | 2025-10-31 |
| 深層学習のテクニック | [`DNET_DeepLearningTechniques.md`](DNET_DeepLearningTechniques) | `dotnetdevinfra/` | 2025-10-30 |
| 自己符号化器（AE：オートエンコーダ） | [`DNET_Autoencoder.md`](DNET_Autoencoder) | `dotnetdevinfra/` | 2026-07-23 |

添付は 21 点。

| 移行先ファイル | 添付 |
| --- | --- |
| `DNET_MachineLearningTheory.md` | `_1.png`（conditional_entropy.png） |
| `DNET_NeuralNetwork.md` | `_1.png`（step_graf.png）、`_2.png`（sigmoid_graf.png）、`_3.png`（温度パラメタ.png）、`_4.png`（tanh_graf.png）、`_5.png`（relu _graf.png）、`_6.png`（leaky_relu_graf.png） |
| `DNET_NLPAI.md` | `_1.png`（bm25.png）、`_2.png`（AdditiveCompositionality.png）、`_3.jpg`（one-hot_vector.jpg）、`_4.jpg`（distributed_representation.jpg）、`_5.png`（MatMul.png）、`_6.jpg`（w2vModel.jpg）、`_7.png`（CBOW.png）、`_8.png`（CBOW2.png）、`_9.png`（Skip-gram.png）、`_10.png`（Embedding.png）、`_11.png`（Embedding1.png）、`_12.png`（Embedding2.png）、`_13.png`（NegativeSampling.png）、`_14.png`（Gensim.png） |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_Autoencoder.md` | 「VEと異なり」→「AEと異なり」、「入力の情報を圧縮される」→「情報が圧縮される」、「構造の押し込む」→「構造に押し込む」 |
| `DNET_ImageProcessingCVAI.md` | 「磁気マーカーを埋込方式は」→「磁気マーカーの埋込方式は」 |
| `DNET_MachineLearningTheory.md` | 「情報理論の習得する」→「情報理論を習得する」 |
| `DNET_ChatGPT.md` | 「多用なタスク」→「多様なタスク」、見出し「ChatGP」→「ChatGPT」 |
| `DNET_ImageProcessingCV.md` | 単板式の比率「R=4/N, G=2/N, B=4/N」→ ベイヤー配列の「R=1/4, G=1/2, B=1/4」、「3版式」→「3板式」、イメージスキャナの「線状に配列したエリアイメージセンサ」→「ラインイメージセンサ」、「Potable Netwprk Graphics」→「Portable Network Graphics」、PNG/GIF の拡張子が双方「*.tif」→「*.png」「*.gif」、「レm化が大きい」→「劣化が大きい」、「(式数変更が無いなら)なし」→「(色数変更が無いなら)なし」、「色合いを返る」→「色合いを変える」、「数段回に制限」→「数段階に制限」、せん断変形の 2 項目が「鏡映変換」→「せん断変形」、「保管を行う」→「補間を行う」、「あるのもとし」→「あるものとし」、見出し「PPI（Integrated Performance Primitives）」→「IPP」 |
| `DNET_DeepLearningTechniques.md` | 「ガウス分布(（正規分布）」の括弧の乱れ、「経験則に選択された定数」→「経験則で選択された定数」、一様分布の式「1√(6/(m+n))」の余分な 1、「重みを初期値する」→「重みを初期化する」、「重みを初期値し」→「重みを初期化し」 |
| `DNET_NeuralNetwork.md` | ReLU 実装の `np.maximum(0, x)` → `np.maximum(0, x_1)`（引数名の不一致）、「く 0 部分」→「< 0 部分」、「どれだけ学習るか？」→「学習するか？」、「素早く学習官僚するものの」→「素早く学習完了するものの」、「メリットのは大きい」→「メリットは大きい」 |
| `DNET_NLPAI.md` | 「単語感の類似度」→「単語間の類似度」、「意味を負うことが難しい」→「意味を追うことが難しい」、「含まなたいめ」→「含まないため」、「つかている計画」→「つかっている計画」、BM25 の「検索クエリ : g = {g1, ...}」→「q = {q1, ...}」（式中の記号と不一致）、「精度が落ちないを事を確認」→「精度が落ちない事を確認」 |
| `DNET_OSSLLM.md` | 見出し「検環環境」→「検証環境」、稼働時間 60時間/月に対し「30/730 = 0.04ヵ月分」→「60/730 ≒ 0.08ヵ月分」、「cuDNNn」→「cuDNN」、バージョン確認の 2 例が双方「torch 2.7.0+cu...を想定」→ 後者を「torch 2.6.0+cu... を想定」（出力と不一致）、「Azureバッション」→「Azure Bastion」 |

#### 移行メモ

- `DNET_AIUseCases.md` の「ゴミ識別AI搭載自動運転クレーン」「画像認識による診断」
  「自動運転」「画像のパターン認識を使用し」のリンク先アンカ `#l5485c45` は
  `画像処理とコンピュータビジョン` ではなく `画像処理とコンピュータビジョン（AI）` の
  「パターン認識」節のものであるため、
  [`DNET_ImageProcessingCVAI.md`](DNET_ImageProcessingCVAI) に張り替えた。

- `DNET_ImageProcessingCV.md` の「OpenCVでサポートされるAPI」表は、
  元表が OS 行を横セル結合（`|>|`）で見出しにしていたため OS 列に展開し、
  結合セルを 〃 / － に置き換えた。

- `DNET_MachineLearningTheory.md` の「例題１」表は、
  「確率変数 Y」の行が縦セル結合（`|~|`）だったため各行に見出しを付与して展開した。

- `DNET_NLPAI.md` の word2vec 節の図表は、元が 2 列テーブル内に `#ref` と
  出典 URL を並べる構成だったため、画像テーブルと出典 URL に分けて再現した。

- `DNET_NLPAI.md` の「上記の学習手法の総称」は、元ページが「６パターン（2 * 3 = 6）」と
  しながら内訳が 2 項目のみで、損失関数高速化は本文では 3 種類挙げられている。
  ここでは元の記述をそのまま残し、移行メモで指摘した。

- `DNET_ChatGPT.md` の「深い考察」節の 6 項目は元ページの記述が途中で切れている
  （引用符が閉じていない）ため、そのまま移行し移行メモで指摘した。

- 数式・アスキーアート・コード片は元ページの整形済みテキスト（行頭スペース）を
  そのままフェンス付きコード ブロックに移した。

### フェーズ11（10ページ・添付 1 点）

配置先: `dotnetdevinfra/`

生産技術・マーケティング等のビジネス系 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 生産技術 | [`DNET_ProductionEngineering.md`](DNET_ProductionEngineering) | `dotnetdevinfra/` | 2026-04-08 |
| マーケティング | [`DNET_Marketing.md`](DNET_Marketing) | `dotnetdevinfra/` | 2022-12-22 |
| シェア | [`DNET_Share.md`](DNET_Share) | `dotnetdevinfra/` | 2023-01-23 |
| STPマーケティング | [`DNET_STPMarketing.md`](DNET_STPMarketing) | `dotnetdevinfra/` | 2021-07-09 |
| 基幹系 / 情報系システム | [`DNET_CoreAndInformationSystems.md`](DNET_CoreAndInformationSystems) | `dotnetdevinfra/` | 2020-03-04 |
| エンジニア / マネージャ | [`DNET_EngineerVsManager.md`](DNET_EngineerVsManager) | `dotnetdevinfra/` | 2020-03-13 |
| 顧客事業/ 自社事業 / 技術 | [`DNET_CustomerAndOwnBusiness.md`](DNET_CustomerAndOwnBusiness) | `dotnetdevinfra/` | 2020-04-22 |
| アーキテクチャ宇宙飛行士 | [`DNET_ArchitectureAstronaut.md`](DNET_ArchitectureAstronaut) | `dotnetdevinfra/` | 2023-11-22 |
| オープン・アーキテクチャ | [`DNET_OpenArchitecture.md`](DNET_OpenArchitecture) | `dotnetdevinfra/` | 2021-10-26 |
| GO/NOGO判定用事例データベース | [`DNET_GoNoGoCaseDatabase.md`](DNET_GoNoGoCaseDatabase) | `dotnetdevinfra/` | 2022-08-09 |

添付は 1 点。

| 移行先ファイル | 添付 |
| --- | --- |
| `DNET_Share.md` | `_1.png`（temp.png） |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_Marketing.md` | 「需要共有曲線」→「需要供給曲線」、「重点回帰分析」→「重回帰分析」、「需要決定湯押印」→「需要決定要因」、「大量供が容易」→「大量供給が容易」、「顧客購買意思決定のマジメント」→「マネジメント」 |
| `DNET_Share.md` | 「コンテキストを保管する」→「コンテキストを補完する」 |
| `DNET_OpenArchitecture.md` | 「オープン・アークテクチャ」→「オープン・アーキテクチャ」、「押しことが難しく」→「押すことが難しく」 |
| `DNET_GoNoGoCaseDatabase.md` | 「終止するケース」→「終始するケース」、「Long Time Support」→「Long Term Support」 |
| `DNET_ProductionEngineering.md` | 「熟練工が不要にした」→「熟練工を不要にした」、「高度経済経済成長」→「高度経済成長」、固定費の「産量にかかわらず」→「生産量にかかわらず」、「ソフトェア界隈的には」→「ソフトウェア界隈的には」、「企業が保有すリスク登録簿」→「保有するリスク登録簿」、「ソフトウェアはハードウェアはおまけから」→「ハードウェアのおまけから」、「フィードバッグの反映」→「フィードバックの反映」、7つのムダの「不良をつくる」→「不良をつくるムダ」 |

#### 移行メモ

- `DNET_Marketing.md` では「4C:買い手側の視点」と
  「4P（売り手側）、4C（買い手側）の対応」の PukiWiki アンカが
  双方 `#f27da188` で重複していたため、見出しごとの別アンカとして扱った。

- `DNET_Marketing.md` の 7Cs COMPASS MODEL の `w:Competitor` などの `w:` は
  PukiWiki の Wikipedia interwiki 記法の名残と判断し省いた。

- `DNET_Share.md` の JavaScript 界隈のリンク先は、
  DNET 側の `JavaScript`（`DNET_JavaScript.md`、TODO.md にフェーズ38 で予約済）を
  指すものと判断した（MS 側の `MS_JavaScript.md` ではない）。

- `DNET_ArchitectureAstronaut.md` から参照される MS 側ページは、
  `MS_ExcelAndExcelVBA` `MS_MiscDevelopmentTopics` `MS_TestAutomation`
  `MS_VisualStudioContents` `MS_ArchitectureDesign` `MS_DependencyInversionPrinciple`
  に張り替えた。

- `DNET_GoNoGoCaseDatabase.md` から参照される MS 側ページは、
  `MS_ADONETDataProvider` `MS_Dapper` `MS_EntityFramework` `MS_CICD`
  `MS_VisualStudioContents` に張り替えた。

- `DNET_ProductionEngineering.md` の Open棟梁 Wiki（opentouryo.osscons.jp）への
  リンクは、当該サイトの移行が未着手のため URL のまま残した。

### フェーズ12（10ページ・添付 38 点）

配置先: `dotnetdevinfra/`

深層学習の各種ニューラルネットワーク 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| パーセプトロン | [`DNET_Perceptron.md`](DNET_Perceptron) | `dotnetdevinfra/` | 2024-04-08 |
| ニューラルネットワーク（推論） | [`DNET_NeuralNetworkInference.md`](DNET_NeuralNetworkInference) | `dotnetdevinfra/` | 2024-04-08 |
| ニューラルネットワーク（学習） | [`DNET_NeuralNetworkTraining.md`](DNET_NeuralNetworkTraining) | `dotnetdevinfra/` | 2024-09-10 |
| 深層学習の誤差逆伝播法 | [`DNET_DeepLearningBackpropagation.md`](DNET_DeepLearningBackpropagation) | `dotnetdevinfra/` | 2025-10-31 |
| 畳み込みニューラルネットワーク（CNN） | [`DNET_CNN.md`](DNET_CNN) | `dotnetdevinfra/` | 2026-07-23 |
| 再帰型ニューラルネットワーク（RNN） | [`DNET_RNN.md`](DNET_RNN) | `dotnetdevinfra/` | 2026-07-23 |
| 長短期記憶ニューラルネットワーク（LSTM） | [`DNET_LSTM.md`](DNET_LSTM) | `dotnetdevinfra/` | 2026-07-23 |
| RNN Encoder-Decoder（Sequence-to-Sequence） | [`DNET_RNNEncoderDecoder.md`](DNET_RNNEncoderDecoder) | `dotnetdevinfra/` | 2026-07-23 |
| 敵対的生成ネットワーク（GAN） | [`DNET_GAN.md`](DNET_GAN) | `dotnetdevinfra/` | 2026-07-23 |
| 拡散モデル（Diffusion Model） | [`DNET_DiffusionModel.md`](DNET_DiffusionModel) | `dotnetdevinfra/` | 2026-07-23 |

添付は 38 点。

| 移行先ファイル | 添付 |
| --- | --- |
| `DNET_NeuralNetworkInference.md` | `_1.png`（simple.png）、`_2.png`（3tier.png）、`_3.png`（identity.png）、`_4.png`（softmax.png）、`_5.png`（batch1.png）、`_6.png`（batch2.png）、`_temp.pptx`（temp.pptx） |
| `DNET_NeuralNetworkTraining.md` | `_1.png`（learning.png）、`_2.png`（accuracy.png） |
| `DNET_DeepLearningBackpropagation.md` | `_1.png`〜`_3.png`（1.png〜3.png） |
| `DNET_CNN.md` | `_1.png`（ILSVRCbefore2017.png）、`_2.png`（ILSVRCafter2017.png）、`_3.png`（filter.png）、`_4.png`（ConvolutionalLayer.png）、`_5.png`（PoolingLayer.png） |
| `DNET_RNN.md` | `_1.png`（mlst_1403.png）、`_2.png`（rnn_dnn1.png）、`_3.png`（rnn_dnn2.png） |
| `DNET_LSTM.md` | `_1.png`〜`_4.png`（gru-overview-0〜3.png）、`_5.png`〜`_10.png`（lstm-overview-0〜5.png） |
| `DNET_RNNEncoderDecoder.md` | `_1.png`（Encoder-Decoder.png）、`_2.png`（Attention_RNN_Search1.png）、`_3.png`（Attention_RNN_Search2.png）、`_4.png`（Attention_RNN_Search0.png）、`_5.png`〜`_8.png`（Attention_RNN_Search3〜6.png） |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_Perceptron.md` | 「人口ニューロン」→「人工ニューロン」、「NADNゲート」→「NANDゲート」、活性化関数の説明「出力信号に変換する変数」→「変換する関数」、「組みわせた」→「組み合わせた」 |
| `DNET_NeuralNetworkInference.md` | 第三層の重み・バイアスの表記 W(2) → W(3)、行列式の `A(1) = x(1) W(1) + B(1)` → `X(1)`、「出力層が10個のする」→「10個とする」 |
| `DNET_NeuralNetworkTraining.md` | 勾配降下法の説明「最小（最大）値を出力する鞍点」→「最小（最大）値を出力するパラメタ」、「この指標を損失関数を呼び」→「損失関数と呼び」、行列の `vw31, vw32` → `w31, w32`、「1 行つづ取り出し」→「1 行ずつ取り出し」、2乗和誤差／多クラス交差エントロピー誤差の冒頭の壊れた文の修復、`grads` の子項目の番号 1-1〜1-4 → 2-1〜2-4 とキー `params[...]` → `grads[...]` |
| `DNET_DeepLearningBackpropagation.md` | 計算グラフの利点「最大の利点は順伝播できる点」→「逆伝播できる点」、乗算ノードの逆伝播 dL/dx・dL/dy に掛ける値の入れ違い（x↔y）、計算グラフの y 側の分母 dx → dy、「パイパー・パラメタ」→「ハイパー・パラメタ」 |
| `DNET_CNN.md` | 「YOCLACT」→「YOLACT」、ResNet の「154層」→「152層」（2箇所）、AlexNet の全結合層「2024*2」→「2048*2」および conv4/conv5 の 5*5,P=2 → 3*3,P=1、LeNet-5 の Avg Pooling S=1 → S=2 と出力 5*5*6 → 5*5*16、「MINST」→「MNIST」、「（SDGの）局所解」→「（SGDの）局所解」、「適当した場合」→「適用した場合」（4箇所）、閉じ括弧の欠落6箇所 |
| `DNET_RNN.md` | 「通り長期に渡る」→「長期に渡る」、「見れられる」→「見られる」、「連鎖率」→「連鎖律」、閉じ括弧の欠落3箇所 |
| `DNET_LSTM.md` | ゲート・ベクトルの計算式「x と ht-1 の Wx との全結合（xWx+ht-1Wx）」→「x と Wx、ht-1 と Wh との全結合（xWx+ht-1Wh）」 |
| `DNET_RNNEncoderDecoder.md` | 「ニ番目以降」（カタカナのニ）→「二番目以降」、「にについての説明」→「についての説明」、「直行する場合」→「直交する場合」、「すベキ的な情報」→「すべき的な情報」 |

#### 移行メモ

- 本フェーズの各ページは、元の PukiWiki では他ページ内アンカ（`#xxxxxxxx`）を
  多用していたが、GitHub Wiki では見出しから生成されるアンカが異なるため、
  既存の方針どおり「〜（`ページ名`の該当節を参照）」の形に置き換えた。

- `DNET_NeuralNetworkTraining.md` の「バッチ、ミニバッチ、オンライン学習」の表は、
  元の PukiWiki で最終行の後ろ２列が横結合（`|>|`）されていたため、
  ミニバッチ学習の欄に値を置き、オンライン学習の欄を 〃 とした。

- `DNET_NeuralNetworkTraining.md` の「2層NNのクラス」の変数・メソッドの表は、
  元の PukiWiki でセルの横結合を用いた２階層の表だったため、
  GitHub Wiki では単一のヘッダ行に整理した。

- `DNET_NeuralNetworkTraining.md` の「曲線の勾配計算」にあった「上記の例」のリンクは、
  元の PukiWiki のアンカが本ページ内に存在しない（削除された節を指す）ため、
  参照先の式 f(x0, x1) = x0² + x1² を直接記述した。

- `DNET_NeuralNetworkTraining.md` の「訓練データサイズをバッチサイズで割った値」は
  イテレーション数の説明であるため、バッチサイズの項からイテレーション数の項へ移した。

- `DNET_DeepLearningBackpropagation.md` の「逆伝播による勾配の自動計算」の連鎖律のリンクは、
  元の PukiWiki では本ページ内アンカ（`#w092a77a`）を指していたが、実体は
  「DS：数学的基礎 - 微分・偏微分」側の節であるため、そちらを参照先とした。

- `DNET_CNN.md` の ILSVRC の進展、`DNET_LSTM.md` の数式と構造、
  `DNET_RNN.md` の逆伝播、`DNET_RNNEncoderDecoder.md` の各図は、
  元の PukiWiki でセル内に画像を置いた表だったため、
  表内に画像を配置するか、画像と出典行に分けて書き出した。
  縦結合（`|~|`）は 〃、セル背景色（`BGCOLOR`）は太字に置き換えた。

- `DNET_LSTM.md` のチルダ付きの記号（\~ht、\~Ct）は Markdown の取り消し線記法と
  衝突するため、`\~` とエスケープして記述している。

- `DNET_NeuralNetworkInference.md` には図の元となる PowerPoint ファイルが
  添付されていたため、`DNET_NeuralNetworkInference_temp.pptx` として併置した。

### フェーズ13（10ページ・添付 7 点）

配置先: `dotnetdevinfra/`

言語処理・音声処理・画像処理（AI）と AI 周辺の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 言語処理 | [`DNET_LanguageProcessing.md`](DNET_LanguageProcessing) | `dotnetdevinfra/` | 2023-06-23 |
| 機械翻訳 | [`DNET_MachineTranslation.md`](DNET_MachineTranslation) | `dotnetdevinfra/` | 2024-07-22 |
| 音声処理 | [`DNET_SpeechProcessing.md`](DNET_SpeechProcessing) | `dotnetdevinfra/` | 2023-07-05 |
| 音声処理（AI） | [`DNET_SpeechProcessingAI.md`](DNET_SpeechProcessingAI) | `dotnetdevinfra/` | 2024-01-29 |
| 画像処理とコンピュータビジョン（物体識別） | [`DNET_ImageProcessingCVObjectID.md`](DNET_ImageProcessingCVObjectID) | `dotnetdevinfra/` | 2024-09-10 |
| 画像処理とコンピュータビジョン（物体検出） | [`DNET_ImageProcessingCVObjectDetection.md`](DNET_ImageProcessingCVObjectDetection) | `dotnetdevinfra/` | 2024-09-10 |
| 画像処理とコンピュータビジョン（領域検出） | [`DNET_ImageProcessingCVSegmentation.md`](DNET_ImageProcessingCVSegmentation) | `dotnetdevinfra/` | 2024-09-10 |
| 画像処理とコンピュータビジョン（特定領域検出） | [`DNET_ImageProcessingCVInstanceSeg.md`](DNET_ImageProcessingCVInstanceSeg) | `dotnetdevinfra/` | 2024-09-10 |
| 人工知能（AI）：ロボティクス | [`DNET_AIRobotics.md`](DNET_AIRobotics) | `dotnetdevinfra/` | 2024-04-10 |
| AIプロジェクトのマネジメント | [`DNET_AIProjectManagement.md`](DNET_AIProjectManagement) | `dotnetdevinfra/` | 2026-01-07 |

添付は 7 点。

| 移行先ファイル | 添付 |
| --- | --- |
| `DNET_SpeechProcessingAI.md` | `_1.png`（CausalConvolution.png）、`_2.gif`（DilatedCausalConvolution.gif）、`_3.png`（ResidualBlock.png）、`_4.png`（ResidualNet.png）、`_5.png`（WaveNet.png） |
| `DNET_ImageProcessingCVInstanceSeg.md` | `_1.png`（MaskR-CNN1.png）、`_2.png`（MaskR-CNN2.png） |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_LanguageProcessing.md` | 「同犠牲」→「同義性」、「深層構造の曖昧性」の例文 `The chickens are ready to eat.` の説明を「readyが『すでに』か？『今にも』か？」→「鶏が『食べる』のか？鶏が『食べられる』のか？」、閉じ括弧の欠落4箇所 |
| `DNET_SpeechProcessing.md` | A/D変換（標本化／量子化／符号化）と音素の説明の閉じ括弧の欠落 |
| `DNET_SpeechProcessingAI.md` | 「text to speach」→「text to speech」、「読みあげらる」→「読みあげられる」、「一定の時間感覚で」→「一定の時間間隔で」、「出ててくるか？」→「出てくるか？」、「（問診など」の閉じ括弧 |
| `DNET_MachineTranslation.md` | 見出し「ルールベース機械翻訳（RMT）」→「（RbMT）」、「用例ベース機械翻訳（EMT）」→「（EbMT）」、「2015年： Google TranslateがNMTを採用」→「2016年」（同ページの「2016年にNMTに移行するまで」と矛盾）、「セマンティック・ストラクチャー」→「シンタクティック・ストラクチャー（統語構造）」、「始めてのNMTの試作機」→「初めての」 |
| `DNET_AIRobotics.md` | 「ロボット・マニュピレーター」→「ロボット・マニピュレーター」、「エンコード・デコート　モデル」→「エンコード・デコード　モデル」、閉じ括弧の欠落6箇所、康熙部首の文字（⼊⼒・関節⾓度）を通常の漢字（入力・関節角度）に置換 |
| `DNET_AIProjectManagement.md` | 「Spork（ビジネスユニット）」→「Spoke（ビジネスユニット）」（Hub and Spoke 型）、「変化駆手法」→「変化駆動型手法」、「教師データを用意してしてトライ」→「用意してトライ」、「公募精度」→「公募制度」、「テスト与えられたテストケースの集合により」→「与えられたテストケースの集合により」、混同行列の表・「（✕：業務委託」・「（DeepSaucer」の閉じ括弧の欠落、「撮影方法等）」の余分な閉じ括弧の除去 |

#### 移行メモ

- `DNET_ImageProcessingCVObjectDetection.md`、`DNET_ImageProcessingCVSegmentation.md`、
  `DNET_ImageProcessingCVInstanceSeg.md` は、元の PukiWiki のページが
  目次と参考のみで本文が未執筆だったため、その旨を移行メモに記した。

- `DNET_ImageProcessingCVInstanceSeg.md` は本文から参照されていない
  Mask R-CNN の図が 2 点添付されていたため、「添付図（Mask R-CNN）」の節を設けて併置した。

- `DNET_SpeechProcessingAI.md` の「HMM（隠れマルコフモデル）」の組合せ最適化の図は、
  元の PukiWiki ではセルの横結合（`|>|`）と `&br;` を用いた表だったため、
  コード ブロックの流れ図として書き出した。
  「Residual Block / Residual Net」の表の最下段にあった WaveNet 全体図と出典 URL は
  表の下に書き出した。

- `DNET_AIRobotics.md` の PukiWiki 取り消し線（`%%言語・%%`）は
  Markdown の `~~言語・~~` に置き換えた。

- 本フェーズでも、元の PukiWiki の他ページ内アンカ（`#xxxxxxxx`）は
  既存の方針どおり「〜（`ページ名`の該当節を参照）」の形に置き換えた。

### フェーズ14（10ページ・添付 7 点）

配置先: `dotnetdevinfra/`

PMP / OPM とその周辺（生産技術側のプログラム・マネジメント）の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| PMP | [`DNET_PMP.md`](DNET_PMP) | `dotnetdevinfra/` | 2024-10-07 |
| PMP：共通 | [`DNET_PMPCommon.md`](DNET_PMPCommon) | `dotnetdevinfra/` | 2022-07-22 |
| PMP：共通 - 組織的プロジェクト・マネジメント（OPM） | [`DNET_PMPOPM.md`](DNET_PMPOPM) | `dotnetdevinfra/` | 2022-12-01 |
| PMP：共通 - OPM - ポートフォリオ・マネジメント | [`DNET_PMPOPMPortfolioManagement.md`](DNET_PMPOPMPortfolioManagement) | `dotnetdevinfra/` | 2022-12-01 |
| PMP：共通 - OPM - プログラム・マネジメント | [`DNET_PMPOPMProgramManagement.md`](DNET_PMPOPMProgramManagement) | `dotnetdevinfra/` | 2020-10-29 |
| PMP：品質マネジメント | [`DNET_PMPQualityManagement.md`](DNET_PMPQualityManagement) | `dotnetdevinfra/` | 2022-04-18 |
| プロジェクト選定委員会運営 | [`DNET_ProjectSelectionCommittee.md`](DNET_ProjectSelectionCommittee) | `dotnetdevinfra/` | 2021-11-26 |
| スタック＆コラボレーション | [`DNET_StackAndCollaboration.md`](DNET_StackAndCollaboration) | `dotnetdevinfra/` | 2021-11-02 |
| バリューチェーン分析 | [`DNET_ValueChainAnalysis.md`](DNET_ValueChainAnalysis) | `dotnetdevinfra/` | 2021-03-01 |
| 認知バイアスのパターン | [`DNET_CognitiveBiasPatterns.md`](DNET_CognitiveBiasPatterns) | `dotnetdevinfra/` | 2022-08-09 |

添付は 7 点。

| 移行先ファイル | 添付 |
| --- | --- |
| `DNET_ValueChainAnalysis.md` | `_1.png`（temp1.png）、`_2.png`（temp2.png） |
| `DNET_StackAndCollaboration.md` | `_1.png`（無題0.png）、`_2.png`（無題1.png）、`_3.png`（無題2.png）、`_4.png`（無題X.png）、`_5.png`（無題.png） |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_PMP.md` | 「計画駆動型（ウォーターフォール型」の閉じ括弧 |
| `DNET_PMPCommon.md` | 「変化駆手法」→「変化駆動型手法」、「PMーとしての役割」→「PMとしての役割」、「ローリング・ウェーブ計画方」→「計画法」、「フィードバッグ」→「フィードバック」、「スケーリングの要員」→「要因」、「計画的駆動形手法」→「計画駆動型手法」、「リスク発生の確立」→「確率」、「ステークホルダー・エンゲージメント活度」→「活動」、「リクスと報酬」→「リスクと報酬」、「再優先度付」→「再優先度付け」、見出し「要素成果物（中間生成物」と「（？？」の閉じ括弧 |
| `DNET_PMPOPM.md` | 「プロジェクトマネジメント・プロセスを対象した成熟度モデル」→「対象とした」、「プログラムマネジメント標準 第4版 (日本語版」の閉じ括弧 |
| `DNET_PMPOPMProgramManagement.md` | 「非対称」→「非対象」（直前の「対象」と対）、「その板」→「その他」、「外部リスクが増え振れ、且つ幅も大きい」→「外部リスクが増え、且つ振れ幅も大きい」、「こちらのは、」→「こちらは、」、「しかも、することがある。」→「しかも、以下のようなことがある。」、閉じ括弧の欠落 |
| `DNET_PMPOPMPortfolioManagement.md` | 戦略マップの「Cache」→「Cash」、「高業績者の行動特性などと訳さる」→「訳される」、「以下のの4つの頭文字」→「以下の4つ」、「弱みをを最小化し」→「弱みを最小化し」、7S・「（リソース・アロケーション」・「（意思決定ポイント」などの閉じ括弧、「コンピテンシ」の参考リンクのラベルを URL に合わせ「コンピテンシー - Wikipedia」に修正 |
| `DNET_PMPQualityManagement.md` | シックスシグマの「（平均値標、標準偏差σ）」→「（平均値μ、標準偏差σ）」、「下方管理限線（LCL）」→「下方管理限界線（LCL）」、「無作為にサンプルの抽出行い」→「抽出を行い」、「一つづつではなく」→「一つずつではなく」、「トヨタ生産方式を融合手法」→「融合した手法」、「下記の決定して遵守する方法」→「下記を決定して」、行頭の余分な `'`、見出し「品質マネジメント（品質保証（QA」「品質コントロール（品質管理（QC」の閉じ括弧 |
| `DNET_ProjectSelectionCommittee.md` | 「フィードバッグ」→「フィードバック」、「具体的のある一覧」→「具体性のある一覧」、「大きく異る」→「大きく異なる」、「教訓登簿」→「教訓登録簿」、「どのようにし」→「どのようにして」 |
| `DNET_StackAndCollaboration.md` | 「プロジェクトの差 別化ポイント」→「差別化ポイント」 |
| `DNET_CognitiveBiasPatterns.md` | 「人・物・事にのみを基準として」→「人・物・事のみを基準として」、「ツァイガルニク効果（…ゼイガルニック効果」の閉じ括弧 |

#### 移行メモ

- `DNET_PMP.md` の「マトリックス」の表は、元の PukiWiki では各プロセス名が
  それぞれの詳細ページの節アンカへリンクしていたが、GitHub Wiki では
  アンカが再現できないため、表中のプロセス名は素のテキストとし、
  参照先ページを表の直前に一覧として書き出した。

- `DNET_PMPOPMPortfolioManagement.md` の VRIO分析「競争優位の状態」の表は、
  元の PukiWiki で Value〜Organization 列が横結合（`|>|`）されていたため、
  VRIO の判定順に沿って各列を Yes / No / －（不問）に展開した。

- 5 Forcesモデル、戦略への展開のモデル、ポートフォリオのモデル、戦略マップ、
  バリューチェーンの図、PMプロセスの入出力の図は、元の PukiWiki で
  罫線文字と結合セルを使って図として組まれた表だったため、
  コード ブロックの図として書き出した。

- その他の表も、横結合（`|>|`）の見出しは「A＼B」の形の単一ヘッダ行に、
  縦結合（`|~|`）は 〃、セル背景色（`BGCOLOR`）は太字、`&br;` は `<br>` に置き換えた。

- `DNET_PMPQualityManagement.md` の「成果物（プロダクト / サービス / 所産）」のリンクは、
  元の PukiWiki のアンカ（`#d2910c2d`）が同ページ内に存在しない
  （定義側の節は `PMP：共通` にある）ため、素のテキストとした。

- `DNET_PMPOPMProgramManagement.md` の「知識エリア」の見出し行は、元の PukiWiki で
  「プログラム \*\*\* マネジメント」（`***` は各知識エリア名の差し込み位置）と
  書かれていたが、Markdown の水平線記法と衝突するため
  「プログラム ○○ マネジメント（○○ に以下が入る）」と書き換えた。

- `DNET_StackAndCollaboration.md` は本文から参照されていない添付図（`無題.png`）が
  あったため、「付図」の節を設けて併置した。

- `DNET_AIRobotics.md` 同様、PukiWiki 取り消し線（`%%...%%`）は
  Markdown の `~~...~~` に置き換えた。

- Open棟梁 Wiki（opentouryo.osscons.jp）へのリンクは、
  当該サイトの移行が未着手のため URL のまま残した。

- 本フェーズで新たに参照された PMP 配下のページ 20 件を TODO.md に予約した。

### フェーズ15（10ページ・添付なし）

配置先: `dotnetdevinfra/`

PMP のプロセス群（立上・計画・終結）・環境・役割・試験・PDU と、PMI の上位資格 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| PMP：環境 | [`DNET_PMPEnvironment.md`](DNET_PMPEnvironment) | `dotnetdevinfra/` | 2019-02-18 |
| PMP：役割 | [`DNET_PMPRoles.md`](DNET_PMPRoles) | `dotnetdevinfra/` | 2019-03-08 |
| PMP：立上 | [`DNET_PMPInitiating.md`](DNET_PMPInitiating) | `dotnetdevinfra/` | 2019-02-27 |
| PMP：計画 | [`DNET_PMPPlanning.md`](DNET_PMPPlanning) | `dotnetdevinfra/` | 2019-03-10 |
| PMP：終結 | [`DNET_PMPClosing.md`](DNET_PMPClosing) | `dotnetdevinfra/` | 2019-03-07 |
| PMP：変更点 | [`DNET_PMPChanges.md`](DNET_PMPChanges) | `dotnetdevinfra/` | 2022-07-22 |
| PMP：試験 | [`DNET_PMPExam.md`](DNET_PMPExam) | `dotnetdevinfra/` | 2021-02-04 |
| PMP：PDU | [`DNET_PMPPDU.md`](DNET_PMPPDU) | `dotnetdevinfra/` | 2022-08-26 |
| PgMP | [`DNET_PgMP.md`](DNET_PgMP) | `dotnetdevinfra/` | 2020-11-02 |
| PfMP | [`DNET_PfMP.md`](DNET_PfMP) | `dotnetdevinfra/` | 2020-11-02 |

添付は無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_PMPExam.md` | 「受験者のPM知識と理解度を図る」→「測る」 |
| `DNET_PMPChanges.md` | 「傾向と新たな実務敢行」→「実務慣行」、「変化駆手法」→「変化駆動型手法」、「『グローバル調達』のついての記述」→「についての記述」、削除された「調達終結」の見出し「実行 * 調達マネジメント」→「終結 * 調達マネジメント」（リンク先も削除プロセスも終結プロセス群） |
| `DNET_PMPRoles.md` | 見出し「コンピテンシー（PMIタレント・トライアングル」の閉じ括弧、リーダーシップ・スタイルの表のヘッダ「項番」→「スタイル」、「継続的な優先度付」「適切な優先度付方法」→「優先度付け」「優先度付け方法」 |
| `DNET_PMPInitiating.md` | 「経営者の戦略的目標とのマッピンク」→「マッピング」、ファシリテーション技法の「開示のマネジメント」→「会議のマネジメント」、ベネフィット・マネジメント計画書の「戦略との成功性」→「戦略との整合性」・「前提知識」→「前提条件」、「関与度と影響度のグリッド」の説明を見出しに合わせ「参加レベル（関与度）と影響力（影響度）に基づいて」に修正 |
| `DNET_PMPPlanning.md` | 「(p) フィードバッグ」→「フィードバック」、「フェーズの開始（時に新しいステークホルダーが特定されることがあるので、そ）の度に実行。」→「フェーズの開始時に新しいステークホルダーが特定されることがあるので、その度に実行。」 |
| `DNET_PMPClosing.md` | 「PMBOKにはそう書はいてない」→「そう書いてない」、「教訓の特定・収取」→「教訓の特定・収集」（2箇所） |

#### 移行メモ

- `DNET_PMPInitiating.md`、`DNET_PMPPlanning.md`、`DNET_PMPClosing.md` の
  ITTO の表は、元の PukiWiki で各項目がそれぞれの詳細ページの節アンカへ
  リンクしていたが、GitHub Wiki ではアンカが再現できないため、
  表中の項目は素のテキストとし、参照先ページを表の直前に一覧として書き出した。
  縦結合（`|~|`）は 〃、`&br;` は `<br>` に置き換えた。

- `DNET_PMPPlanning.md` の ITTO の 12 行目（原価）の知識エリアのリンクだけが
  「PMP：計画 - 原価」を指しており他の行（いずれも「PMP：共通」の知識エリアの節）と
  不統一だったが、表中を素のテキストとしたため、この不統一は解消されている。

- `DNET_PMPInitiating.md` の権力／関心度のグリッドとステークホルダー可能性グリッドは、
  元の PukiWiki で整形済みテキストとして書かれていたため、コード ブロックとした。

- 元の PukiWiki で同一アンカを共有していた見出しが以下にあったが、
  GitHub Wiki では見出しから別々のアンカが生成されるため、そのまま移行した。

  - `PMP：試験` の「テクニック」と「共通、環境、役割」（`#k8dee1f0`）
  - `PMP：PDU` の「PMコンピテンシー」と「アジャイル関連」（`#ie9ea882`）
  - `PMP：立上` の「プロジェクト憲章」と「公式化と発行」（`#c6b11201`）

- 本フェーズで新たに参照された PMP 試験配下などのページ 8 件を TODO.md に予約した。

### フェーズ16（10ページ・添付なし）

配置先: `dotnetdevinfra/`

スマホ／フロントエンド（ハイブリッドアプリと JavaScript 周辺）の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| スマホ | [`DNET_Smartphone.md`](DNET_Smartphone) | `dotnetdevinfra/` | 2021-06-16 |
| スマホネイティブ | [`DNET_SmartphoneNative.md`](DNET_SmartphoneNative) | `dotnetdevinfra/` | 2021-06-16 |
| ハイブリッドアプリ | [`DNET_HybridApp.md`](DNET_HybridApp) | `dotnetdevinfra/` | 2021-06-16 |
| (MV*) UIフレームワーク | [`DNET_MVStarUIFramework.md`](DNET_MVStarUIFramework) | `dotnetdevinfra/` | 2021-06-16 |
| JavaScript | [`DNET_JavaScript.md`](DNET_JavaScript) | `dotnetdevinfra/` | 2021-04-14 |
| npm | [`DNET_npm.md`](DNET_npm) | `dotnetdevinfra/` | 2021-04-08 |
| Cordova (PhoneGap) | [`DNET_Cordova.md`](DNET_Cordova) | `dotnetdevinfra/` | 2021-06-08 |
| ReactNative | [`DNET_ReactNative.md`](DNET_ReactNative) | `dotnetdevinfra/` | 2021-05-24 |
| Electron | [`DNET_Electron.md`](DNET_Electron) | `dotnetdevinfra/` | 2021-06-15 |
| PWA（Progressive Web Apps） | [`DNET_PWA.md`](DNET_PWA) | `dotnetdevinfra/` | 2021-12-21 |

添付は無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_Smartphone.md` | 「接続（ネットワーク」の閉じ括弧 |
| `DNET_HybridApp.md` | 「利用しない機能があらかじめ有効にしない。」→「利用しない機能はあらかじめ有効にしない。」、末尾の空の箇条書き項目（`--`）を削除 |
| `DNET_MVStarUIFramework.md` | 「AngularJSをの開発者によって開発され」→「AngularJSの開発者によって開発され」、参考 URL 末尾の PukiWiki 改行記法（`~`）を除去 |
| `DNET_npm.md` | 「Node.js 上で動作するライブラリを管理するためのもだが」→「〜ためのものだが」、devDependencies の説明「`--save-dev` オプションを使用した際に dependencies で保存される」→「devDependencies で保存される」（直前の dependencies の説明と矛盾） |
| `DNET_Cordova.md` | jQuery Mobile の `$(document).bind("bobileinit", ...)` → `"mobileinit"`、「ソースの外だし」の `<src script=""></src>` → `<script src=""></script>`、「デプロイしデバックできる」→「デバッグできる」、「およびデプロイするサービス（と、サーバー」の閉じ括弧、HTML 実体参照（`&lt;`）の復元 |
| `DNET_Electron.md` | Qiita の記事名の HTML 実体参照 `&amp;` → `&` |
| `DNET_PWA.md` | 「ホーム画面インストールして」→「ホーム画面にインストールして」、「各Storeに乗るように推められている」→「勧められている」 |

#### 移行メモ

- `DNET_Cordova.md` の iOS スプラッシュスクリーンのファイル名に含まれる `~` が
  Markdown の取り消し線記法と衝突するため、表中はコード スパンで記述した。

- `DNET_PWA.md` の「プラットフォーム」にある
  「Androidでも、ブラウザによる。（主なブラウザだとSafariが未対応）」は、
  Safari が Android のブラウザではないため記述として整合しないが、
  著者の意図を測りかねるため原文のまま残し、その旨をページの移行メモに記した。

- 元の PukiWiki で同一アンカを共有していた見出しが `npm` にあったが
  （「bowerとの連携」と「webpackとの連携」が `#aab94c1b`）、
  GitHub Wiki では見出しから別々のアンカが生成されるため、そのまま移行した。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの以下のファイルに張り替えた。

  - `MS_ASPNETModernization` `MS_TypeScript`（`DNET_JavaScript.md`）
  - `MS_SPAAndMPA` `MS_SinglePageApplication`（`DNET_MVStarUIFramework.md`）
  - `MS_CordovaToolsExtension`（`DNET_npm.md`、`DNET_Cordova.md`）
  - `MS_MigrationToASPNETCore` `MS_CodePush`
    `MS_UserAgentOAuthBestPractice` `MS_OpenIDOAuth`（`DNET_Cordova.md`）
  - `MS_ReactNativeForWindows`（`DNET_ReactNative.md`）
  - `MS_WebAuthenticationAPI` `MS_ClickOnce`（`DNET_PWA.md`）

- MS 側の `MS_UWP.md` / `MS_Xamarin.md` にあった
  「Node.js（JavaScript：`DNET_JavaScript.md`）」形式のプレースホルダも
  `[JavaScript](DNET_JavaScript)` に変換した。

- 本フェーズで新たに参照されたページ 35 件を TODO.md に予約した。

### フェーズ17（10ページ・添付なし）

配置先: `dotnetdevinfra/`

コンテナ・インフラと分散処理の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Dockerファイル | [`DNET_Dockerfile.md`](DNET_Dockerfile) | `dotnetdevinfra/` | 2026-05-21 |
| Dockerコンポーズ | [`DNET_DockerCompose.md`](DNET_DockerCompose) | `dotnetdevinfra/` | 2026-05-21 |
| Kubernetes | [`DNET_Kubernetes.md`](DNET_Kubernetes) | `dotnetdevinfra/` | 2021-03-03 |
| nginx | [`DNET_nginx.md`](DNET_nginx) | `dotnetdevinfra/` | 2020-03-16 |
| Git | [`DNET_Git.md`](DNET_Git) | `dotnetdevinfra/` | 2025-05-26 |
| .NET Core on Linuxのポイント | [`DNET_DotNetCoreOnLinux.md`](DNET_DotNetCoreOnLinux) | `dotnetdevinfra/` | 2020-12-08 |
| .NET Coreのインストールとデプロイ | [`DNET_DotNetCoreInstallDeploy.md`](DNET_DotNetCoreInstallDeploy) | `dotnetdevinfra/` | 2020-12-08 |
| 分散処理：ストリーム系 | [`DNET_DistributedProcessingStream.md`](DNET_DistributedProcessingStream) | `dotnetdevinfra/` | 2020-12-21 |
| Apache Spark | [`DNET_ApacheSpark.md`](DNET_ApacheSpark) | `dotnetdevinfra/` | 2022-03-02 |
| Spark SQL | [`DNET_SparkSQL.md`](DNET_SparkSQL) | `dotnetdevinfra/` | 2022-01-25 |

添付は無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_Dockerfile.md` | 命令一覧の「作業ディレクトリ指定する」→「作業ディレクトリを指定する」、「コンテナを終了時の」→「コンテナ終了時の」 |
| `DNET_DockerCompose.md` | 個別削除の構文がサブコマンド名を欠いていた（`docker-compose [Option] [ServiceName...]`）ため `docker-compose rm [Option] [ServiceName...]` に修正、`-timeout(-t)` → `--timeout(-t)` |
| `DNET_Kubernetes.md` | 「リソースで分類」冒頭の「に分類されます。」に主語を補い「以下に分類される。」、「マシンリソースを超えたリソースを割当を行う場合」→「リソースの割当を行う場合」、「Komposeと同じだが、開発元が社」→「開発元が別の会社。」 |
| `DNET_DotNetCoreInstallDeploy.md` | 「将来的に解消得する可能性はある」→「解消する可能性はある」 |
| `DNET_DistributedProcessingStream.md` | 「（差分計算」「（状態変化の検知」の閉じ括弧 |
| `DNET_ApacheSpark.md` | 「パーティション数はが何か？によって決まる。」→「以下のいずれであるかによって決まる。」、「限り多くの操作を〜」→「できる限り多くの操作を〜」、「二時記憶」→「二次記憶」、「基本はScalarで実装する。」→「Scala」、「パーテョション」→「パーティション」、「[RDD]抽象化した各種の実装」→「RDDを抽象化した各種の実装」 |
| `DNET_SparkSQL.md` | 「wordと言うaliasの列名を設定する」→「wordsと言うaliasの列名」（直後のコード `.Alias("words")` と不一致） |

#### 移行メモ

- `DNET_ApacheSpark.md` の「分散処理」にあった処理とデータの関係の図は、
  元の PukiWiki が Qiita 上の外部画像を `#ref` で直接参照していたため、
  画像の埋め込みではなく引用元記事へのリンクとした。

- `DNET_ApacheSpark.md` の「コンポーネント」の表は、横結合・縦結合を用いた
  積み上げ図だったため結合部分を 〃 に置き換えた
  （MLlib が 2 列にあるのは RDD ベースと DataFrame ベースの 2 つを指すため原文どおり）。

- `DNET_DistributedProcessingStream.md` の ETL のリンク先が
  `http://eai/ETL#eed58b6f` という不正な URL だったため、
  同 Wiki の「EAI/ETL」ページ（`DNET_EAIETL`）に張り替えた。

- 元の PukiWiki で同一アンカを共有していた見出しが `nginx` にあったが
  （「インストール」と「設定」が `#zb31aab0`）、
  GitHub Wiki では見出しから別々のアンカが生成されるため、そのまま移行した。

- 「.NET Core on Linux」（親ページ）と「.NET Core on Linuxのポイント」は
  別ページであるため、前者を `DNET_DotNetCoreOnLinuxOverview.md` として TODO.md に予約し、
  `DNET_LinuxProcedures.md` の見出しのプレースホルダをそちらへ張り替えた。
  同様に `MS_MigrationToDotNet6.md` の「nginxでASP.NET Coreをホストする」も
  `DNET_NginxHostASPNETCore.md` に張り替えた。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの以下のファイルに張り替えた。

  - `MS_C10kProblem`（`DNET_nginx.md`）
  - `MS_DotNetCoreDockerfile`（`DNET_Dockerfile.md`）
  - `MS_DockerForWindows` `MS_VSToolsForDocker`
    `MS_VSKubernetesTools`（`DNET_DockerCompose.md`）
  - `MS_DockerDesktopForWindows` `MS_AKS`（`DNET_Kubernetes.md`）
  - `MS_DotNetCoreDeployment` `MS_ASPNETCoreDeployment`（`DNET_DotNetCoreInstallDeploy.md`）
  - `MS_DotNetForApacheSpark`（`DNET_ApacheSpark.md`）
  - `MS_DotNetForApacheSparkTutorial` `MS_LINQ`
    `MS_AzureDatabricksTutorial`（`DNET_SparkSQL.md`）

- 本フェーズで新たに参照されたページ 17 件を TODO.md に予約した。

### フェーズ18（10ページ・添付なし）

配置先: `dotnetdevinfra/`

コンテナ（Docker / Kubernetes 周辺）と分散処理の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Dockerコマンド | [`DNET_DockerCommand.md`](DNET_DockerCommand) | `dotnetdevinfra/` | 2026-05-21 |
| Dockerレジストリ | [`DNET_DockerRegistry.md`](DNET_DockerRegistry) | `dotnetdevinfra/` | 2026-05-21 |
| コンテナの標準仕様 | [`DNET_ContainerStandards.md`](DNET_ContainerStandards) | `dotnetdevinfra/` | 2021-02-19 |
| Kompose | [`DNET_Kompose.md`](DNET_Kompose) | `dotnetdevinfra/` | 2021-02-01 |
| Compose on Kubernetes | [`DNET_ComposeOnKubernetes.md`](DNET_ComposeOnKubernetes) | `dotnetdevinfra/` | 2021-02-01 |
| Kubernetesの構築 | [`DNET_KubernetesSetup.md`](DNET_KubernetesSetup) | `dotnetdevinfra/` | 2021-03-03 |
| 分散処理：データ収集・格納系 | [`DNET_DistributedProcessingCollect.md`](DNET_DistributedProcessingCollect) | `dotnetdevinfra/` | 2020-11-29 |
| 分散処理：分散（バッチ）系 | [`DNET_DistributedProcessingBatch.md`](DNET_DistributedProcessingBatch) | `dotnetdevinfra/` | 2020-11-29 |
| Hadoop | [`DNET_Hadoop.md`](DNET_Hadoop) | `dotnetdevinfra/` | 2020-11-17 |
| PySpark | [`DNET_PySpark.md`](DNET_PySpark) | `dotnetdevinfra/` | 2022-06-06 |

添付は無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_DockerCommand.md` | `docker image rm` の `--no-prun` → `--no-prune`、`docker container ls` の `--all(-a)` の説明「すべてのイメージ」→「すべてのコンテナ（停止中を含む）」、`docker image pull` の `-all(-a)`（ハイフン1つ）→ `--all-tags(-a)`、ログアウトの構文 `docker login [Server]` → `docker logout [Server]`、`docker container rm` の `--volume(-v)` の空欄の説明を補完、`stop` / `restart` の `--time(-t)` を「停止までの猶予時間（秒）」に、「Mosquito」→「Mosquitto」 |
| `DNET_DockerRegistry.md` | 「Docker Trusted Registry」の節が実際には OSS の公式イメージ `registry` を指していたため、DTR（現 Mirantis Secure Registry）との関係を補足 |
| `DNET_ContainerStandards.md` | 「cgropus」→「cgroups」、「external-provisoner」→「external-provisioner」、「ブラグイン」→「プラグイン」、「name servers」→「nameservers」、「kubeletとが通信する」→「kubeletと通信する」、「問い合わせに対応3つのサービス」→「〜に対応する3つのサービス」、「ネットワーク設定が標準入力とする」→「〜を標準入力とする」、「IPアドレスが割り当てる」→「〜が割り当てられる」、「CRI-O をv4.0からデフォルトに採用する予定」→ 採用済みのため「採用した」 |
| `DNET_Kompose.md` | 「インストールするらいし」→「らしい」、「マニフェストを書た方が良い」→「書いた方が良い」、WSL のパス `mnt/c/...` → `/mnt/c/...`、参考の見出し「kx.io」→ 記載 URL に合わせ「kompose.io」 |
| `DNET_ComposeOnKubernetes.md` | 「マニュフェスト」→「マニフェスト」、本文が無かった見出し「コンポーズ・ファイルの作成」に参照先を補完、Compose on Kubernetes の開発終了に関する注記を追加 |
| `DNET_KubernetesSetup.md` | 見出し「プロタクト」→「プロダクト」、「クラスタて化」→「クラスタ化」、「Egdeコンピューティング」→「Edgeコンピューティング」、「ワンコマンドでK8sが実行環境を作る」→「K8sの実行環境を作る」 |
| `DNET_DistributedProcessingCollect.md` | 「Logsatsh」→「Logstash」、「データ生成元 → HadoopのHDFS, etc. 部の課題」の文意を整理 |
| `DNET_Hadoop.md` | 「MRv2」で「MapReduceジョブが停止した場合、JobTrackerを再起動して〜」とあったが MRv2 に JobTracker は存在せず同ページの記述と矛盾するため「ジョブ毎の ApplicationMaster が再起動される」に修正、「汎用化したコンテナ単位でリソースを割り当てるので、」で途切れていた文を補完、「分析クエリような処理」→「分析クエリのような処理」、「コモディティサーバはでは」→「コモディティサーバでは」、「YARN上でMapReduce上が動作し」→「YARN上でMapReduceが動作し」、「クエリを低い（レイテンシ）で実行可能」→「低い遅延（レイテンシ）で実行可能」、「計算リソースの管理する基盤システム」→「計算リソースを管理する基盤システム」、「NodeManagerヘの」（カタカナのヘ）→「への」、余分な閉じ括弧を除去 |
| `DNET_PySpark.md` | ハロー・ワールドの実行結果 `\|Test\|` がコード `SELECT "Test1" as c1` と不一致のため `\|Test1\|` に修正、「セルの分割 > 列に分割」のコードが `c2` を上書きして `c3` / `c4` を追加する内容で直後の実行結果（`c2`=XXX のまま `d1` / `d2` / `d3` を追加）と矛盾していたためコードを `d1` / `d2` / `d3` に修正、「行に分割」の説明「分割したデータを列に追加し」→「行に展開し」、Parquet を出力する箇所の見出し「CSV出力」→「ファイル出力」 |

#### 移行メモ

- 元の PukiWiki はページ内に同名の見出しが多数あり、GitHub Wiki では
  見出しからアンカが自動生成されて衝突するため、括弧で文脈を補って一意にした
  （`DNET_DockerCommand.md` の「調査」「削除」「作成」「一覧」「停止」、
  `DNET_Hadoop.md` の「Hadoop MapReduce」「Hadoop YARN」「特性」「構成」「処理系」「機能」、
  `DNET_KubernetesSetup.md` の「概要」「ツール」、
  `DNET_ContainerStandards.md` の「, etc.」など）。

- `DNET_DockerCommand.md` では「コンテナの削除」と「イメージの削除」が
  元の PukiWiki でアンカ（`#d49250e8`）まで重複しており、
  「イメージの一括削除」へのリンクが「コンテナの一括削除」に飛んでいたため、
  リンクを正しい節へ張り替えた。

- `DNET_KubernetesSetup.md` の「マスタ」「ノード」への `#x3a054be` /
  `#w630aafb` というページ内アンカは、元ページに対応する見出しが無く
  解決できなかったため、[Kubernetes](DNET_Kubernetes) の該当節への参照に置き換えた。

- `DNET_Hadoop.md` の「目的別 / プロダクト > 分散（バッチ）系」への
  `分散処理#jb20d368` / `#ked24982` は、実体が
  [分散処理：分散（バッチ）系](DNET_DistributedProcessingBatch) の節だったため、
  そちらへ張り替えた。

- `DNET_DistributedProcessingCollect.md` / `DNET_DistributedProcessingBatch.md` は、
  元の PukiWiki が「概要」に本文のない見出しを索引として並べていたため、
  箇条書きのリンクにまとめた。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）および
  .NET 開発基盤部会 Wiki への URL リンクは、移行済み・予約済みのファイル名に張り替えた。

  - `MS_DockerForWindows` `MS_Mosquitto`（`DNET_DockerCommand.md`）
  - `MS_DockerForWindows` `MS_ContainerChain`（`DNET_DockerRegistry.md`）
  - `MS_AKSSecureReference`（`DNET_ContainerStandards.md`）
  - `MS_DockerDesktopForWindows`（`DNET_ComposeOnKubernetes.md`）
  - `MS_FgCF` `MS_AzureWAFSecurity` `MS_DockerForWindows`（`DNET_KubernetesSetup.md`）
  - `MS_WSLToWSL2` `MS_DotNetForApacheSparkTutorial`
    `MS_AzureDatabricksTutorial` `MS_DockerForWindows` `DNET_NcCommand`（`DNET_PySpark.md`）

- 本フェーズの移行により、`MS_AzureNotebook.md` / `MS_AzureMachineLearning.md` /
  `MS_DotNetForApacheSparkTutorial.md` の「PySpark」への予約リンクを実リンクに変更した。

- 本フェーズで新たに参照されたページ 10 件を TODO.md に予約した。

### フェーズ19（10ページ・添付なし）

配置先: `dotnetdevinfra/`

PMP の計画プロセス群（範囲 / 時間 / 原価 / リスク / 資源）と関連技法の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| PMP：計画 - 範囲 | [`DNET_PMPPlanningScope.md`](DNET_PMPPlanningScope) | `dotnetdevinfra/` | 2019-08-12 |
| PMP：計画 - 時間 | [`DNET_PMPPlanningTime.md`](DNET_PMPPlanningTime) | `dotnetdevinfra/` | 2019-08-10 |
| PMP：計画 - 原価 | [`DNET_PMPPlanningCost.md`](DNET_PMPPlanningCost) | `dotnetdevinfra/` | 2020-03-12 |
| PMP：計画 - リスク | [`DNET_PMPPlanningRisk.md`](DNET_PMPPlanningRisk) | `dotnetdevinfra/` | 2020-11-06 |
| PMP：計画 - 資源 | [`DNET_PMPPlanningResource.md`](DNET_PMPPlanningResource) | `dotnetdevinfra/` | 2019-03-07 |
| PMP：アーンド・バリュー（EV） | [`DNET_PMPEarnedValue.md`](DNET_PMPEarnedValue) | `dotnetdevinfra/` | 2019-03-07 |
| PMP：コミュニケーション・マネジメント | [`DNET_PMPCommunicationManagement.md`](DNET_PMPCommunicationManagement) | `dotnetdevinfra/` | 2019-03-10 |
| PMP：グループ意思決定技法 | [`DNET_PMPGroupDecision.md`](DNET_PMPGroupDecision) | `dotnetdevinfra/` | 2021-11-25 |
| PMP：チーム・マネジメント | [`DNET_PMPTeamManagement.md`](DNET_PMPTeamManagement) | `dotnetdevinfra/` | 2020-01-26 |
| PMP：利益測定法（意思決定モデル） | [`DNET_PMPProfitMeasurement.md`](DNET_PMPProfitMeasurement) | `dotnetdevinfra/` | 2019-10-21 |

添付は無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_PMPPlanningScope.md` | 「プロダクト分析」の「プロダクトの最終結果がプロダクトであるとき」→「プロジェクトの最終結果が〜」、「立ち上げプロセス群れ」→「立ち上げプロセス群」、「合意されてた基準」→「合意された基準」、「短な、要求事項を特定可能な情報」→「簡潔な、〜」、「相互作用の視覚化する」→「相互作用を視覚化する」、「含まれれている情報」→「含まれている情報」、「労働市場状況によ左右される」→「により左右される」、ラベルとリンク先が食い違っていた「プロダクト・スコープ記述書」→「プロジェクト・スコープ記述書の構成要素」 |
| `DNET_PMPPlanningTime.md` | CPM の「フロート = 最遅終了日 - 最早開始日」が同ページの「フロート 0 のCPでは最遅終了日 = 最早終了日」と整合しないため「= 最遅終了日 - 最早終了日」に修正、復路計算の「前のアクティビティの最遅開始日の前日」→「後続のアクティビティの〜」、見出し「GEAT（Graphical Evaluative Review Technique）」→ 本文の記述どおり「GERT（Graphical Evaluation and Review Technique）」、「こてにより」→「これにより」、「制度が劣る」「制度は高い」→「精度」、「悪条件化での」→「悪条件下での」、「ハード依存症」→「ハード依存関係」、「タクス」→「タスク」、「WBSの要素分解所なり」→「〜と同様で」 |
| `DNET_PMPPlanningCost.md` | 「責任を追うことがある」→「責任を負うことがある」、「正味現在価値（内部収益率」（括弧が閉じていない）→「正味現在価値、内部収益率」、「CA - > 会計システム」→「CA -> 会計システム」 |
| `DNET_PMPPlanningRisk.md` | 「期待金額価値（EVM）」→ EMV（EVM はアーンド・バリュー・マネジメント）、「収集されたデーの有用性」→「データ」、「インビュー」→「インタビュー」、「リスクの影響でるまで期間」→「リスクの影響が出るまでの期間」、「リスクの発生前後が検出容易性」→「〜の検出容易性」、リスク・パラメタ「接続度」の説明「リスク型のリスクに関連している度合い」→「他のリスクに関連している度合い」、「優先順位の低いが監視」→「優先順位は低いが監視」、「特的目的会社」→「特別目的会社」、「関すリスク予測」→「関するリスク予測」 |
| `DNET_PMPPlanningResource.md` | 契約タイプの略語 FFP「Fixed Firm Price」→「Firm Fixed Price」、FPIF「Fixed Plus Incentive Fee」→「Fixed Price Incentive Fee」、「Requset For Informattion」→「Request For Information」、「どの実現するか？」→「どのように実現するか？」、「リクス」→「リスク」（2箇所）、「調達専門化」→「調達専門家」、「段階的詳細家により」→「段階的詳細化により」、「働らかない」→「働かない」、「ルールの遵守する責任の共有」→「ルールを遵守する〜」 |
| `DNET_PMPEarnedValue.md` | コスト差異（CV）の判定「0 以上(AC <= EV)であればスケジュール的に良好」→ CV はコストの指標のため「コスト的に良好」、「何れの指揮も先頭はEVである」→「何れの式も」、「ベースラインと実績と比較し」→「〜を比較し」、TSPI の 2 式（PD 基準／ED 基準）と PD の定義を補足 |
| `DNET_PMPCommunicationManagement.md` | 「フィードバッグ・応答」→「フィードバック・応答」、「好ましくない態度（敵意・不振）」→「（敵意・不信）」 |
| `DNET_PMPGroupDecision.md` | 本文が空だった「概要」に位置付けを補完、「参加者アイディアが連鎖する」→「参加者のアイディアが連鎖する」、「偏見要因の特定と克服し、あらゆる不一致の解決する」→「偏見要因を特定・克服し、あらゆる不一致を解決する」 |
| `DNET_PMPTeamManagement.md` | 見出し「コンフリクトを避ける要因」が本文（高ストレス環境・あいまいな役割 等）と矛盾するため「コンフリクトを招く要因」に、「協調性のあるオープン（≒ 公式）な対話」が直前の「なるべく非公式に解決する」と矛盾するため「（≒ 率直）」に、「コンティンジェンシー理論（Y＋衛星）」→「Y＋衛生」、「価値観 / 規範 / 新年など」→「信念など」、「ウイリアム・オオウチ」→「ウィリアム・オオウチ」、「デイビット・マクレランド」→「デイビッド・マクレランド」、パーソナリティ表の番号（6 を飛ばして 5 → 7）を 1〜11 に振り直し |
| `DNET_PMPProfitMeasurement.md` | 割引キャッシュ・フローの投資判断の大小が逆（「流入 < 流出ならば投資を行い」）で直前の「現在価値が高い方がイイ」・NPV の説明と矛盾するため入れ替え、得点モデルの Pj2「見込利益」重み 4 × 得点 3 = 13 → 12（合計 53 → 52）、「資本にかかるコスト」のリンク先が自ノードを指していたため「株主資本コスト」「負債コスト」に張り替え、「ァイナンス理論」→「ファイナンス理論」、「賃借科・火災保険科」→「賃借料・火災保険料」、「経理管理者方針」→「経営管理者の方針」、負債コストの「支払利息や、発行費用及び支払利息」の重複を整理 |

#### 移行メモ

- ITTO（インプット・アウトプット）の表は、元の PukiWiki ではセル内が
  すべてページ内・ページ間リンクで埋まっていて GitHub Wiki では可読性を損なうため、
  セルの内容をプレーンテキストとし、参照先ページを表の直上に列挙する形に統一した。
  セルの縦結合（`~`）は 〃 に、ヘッダの横結合（`>`）は列の展開に置き換えた。

- 元の PukiWiki は各プロセスに「インプット」「プロセス（ツールと技法）」
  「アウトプット」「専門家の判断」「プロジェクト文書更新版」などの同名見出しを
  繰り返しており、GitHub Wiki では見出しからアンカが自動生成されて衝突するため、
  括弧で文脈を補って一意にした。

- `DNET_PMPPlanningTime.md` では、「プロセス（ツールと技法）」配下の見出しの多くが
  本文を持たず「ツールと技法」節を指すだけだったため、箇条書きのリンクにまとめた。

- PMBOK 第6版で削除された項目（アクティビティ資源見積、クリティカル・チェーン法、
  プロセス改善計画書、品質チェックリスト）の見出しは、打ち消し線ではアンカが
  不安定になるため「（PMBOK 第6版で削除）」という表記に改めた（表中の打ち消し線はそのまま）。

- `DNET_PMPPlanningScope.md` で頻出する「成果物（プロダクト / サービス / 所産）」は、
  元の PukiWiki では出現の都度 [PMP：共通](DNET_PMPCommon) へのリンクだったが、
  数が多く可読性を損なうため、冒頭に一度だけ参照先を示す形にした。

- `DNET_PMPPlanningRisk.md` の「リスク発生確率・影響度査定」「発生確率・影響度マトリックス」の
  表は、ヘッダが横結合＋縦結合の 3 行構成だったため、ヘッダ 1 行＋重み行に展開した。

- 本フェーズで新たに参照されたページは、すべて TODO.md に予約済みだったため追加は無い。

### フェーズ20（10ページ・添付なし）

配置先: `dotnetdevinfra/`

PMP の実行・監視・制御プロセス群と、環境 / OPM の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| PMP：実行 | [`DNET_PMPExecuting.md`](DNET_PMPExecuting) | `dotnetdevinfra/` | 2022-07-22 |
| PMP：実行 - 資源 | [`DNET_PMPExecutingResource.md`](DNET_PMPExecutingResource) | `dotnetdevinfra/` | 2019-02-27 |
| PMP：実行 - 調達 | [`DNET_PMPExecutingProcurement.md`](DNET_PMPExecutingProcurement) | `dotnetdevinfra/` | 2019-02-16 |
| PMP：実行 - その他 | [`DNET_PMPExecutingOther.md`](DNET_PMPExecutingOther) | `dotnetdevinfra/` | 2020-08-25 |
| PMP：監視・制御 | [`DNET_PMPMonitoringControl.md`](DNET_PMPMonitoringControl) | `dotnetdevinfra/` | 2022-07-22 |
| PMP：監視・制御 - その他 | [`DNET_PMPMonitoringOther.md`](DNET_PMPMonitoringOther) | `dotnetdevinfra/` | 2019-03-07 |
| PMP：監視・制御 - コミュニケーション、ステークホルダー | [`DNET_PMPMonitoringComm.md`](DNET_PMPMonitoringComm) | `dotnetdevinfra/` | 2019-02-18 |
| PMP：監視・制御 - 調達 | [`DNET_PMPMonitoringProcurement.md`](DNET_PMPMonitoringProcurement) | `dotnetdevinfra/` | 2019-03-08 |
| PMP：環境 - 組織のシステム | [`DNET_PMPEnvOrgSystems.md`](DNET_PMPEnvOrgSystems) | `dotnetdevinfra/` | 2019-02-27 |
| PMP：共通 - OPM - プログラム・ライフサイクル | [`DNET_PMPOPMProgramLifecycle.md`](DNET_PMPOPMProgramLifecycle) | `dotnetdevinfra/` | 2021-11-15 |

添付は無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_PMPExecuting.md` | 「既存に知識から」→「既存の知識から」、「形式知の暗黙知の両方」→「形式知と暗黙知の両方」、「把握したな生の観測値」→「把握した生の観測値」、「暗黙知や形式知の共有する条件」→「〜を共有する条件」、「インプット・アプトプット」→「インプット・アウトプット」 |
| `DNET_PMPExecutingResource.md` | 「重要な役割と果す」→「重要な役割を果たす」、「他社への影響力」→「他者への影響力」（機能部門マネージャや内部組織も対象のため）、「専門知識・労働力を利用が可能」→「〜の利用が可能」、「信頼と調和の構築し得る」→「〜を構築し得る」、「目的チーム・メンバが、」→「目的：チーム・メンバが、」、「要因スキル」→「要員スキル」 |
| `DNET_PMPExecutingProcurement.md` | 入札説明会の「明確な共通理解を得られるよう構成に取り扱う」→「公正に取り扱う」、「契約履歴保証」→「契約履行保証」、「広告と広告」（項目は 広告 / 公告）→「広告と公告」、「序、以下を実施する。」→「次いで、以下を実施する。」 |
| `DNET_PMPExecutingOther.md` | 「文書分析」の説明「品質管理(QA)プロセスのアウトプット」→ QA は品質保証のため「品質保証(QA)プロセスの〜」、品質改善ツールの「PCDA」→「PDCA」、「解決策の有効検証」→「解決策の有効性検証」、「資格資料の影響力」→「視覚資料の影響力」、「教訓と振返」→「教訓と振り返り」、「反応を理解に役立つ」→「反応の理解に役立つ」、アウトプットの見出し「プロジェクト・マネジメント計画書」「プロジェクト文書」を ITTO に合わせ「〜更新版」に統一 |
| `DNET_PMPMonitoringControl.md` | 「変更要求のソース」の「調達の実行」のリンク先が「PMP：実行 - その他」だったため [PMP：実行 - 調達](DNET_PMPExecutingProcurement) に張り替え、「作業パフォーマンス報告書」から「承認済み変更要求」へのリンクが「PMP：実行」のインプット節を指していたため本ページの該当節へ張り替え、統合変更管理の専門家の判断「法令及び調達」→「法務及び調達」、「課題への対処（処置）の認識する」→「〜を認識する」、「確立されてた後は」→「確立された後は」、「通知される・」→「通知される。」、「ボイス・メース」→「ボイス・メール」、「オンライン・コミュニティ形成合アプリ」→「〜形成アプリ」 |
| `DNET_PMPMonitoringOther.md` | 「不適合の修正項スト削減」→「修正コスト削減」、「異なるテストが必要にな鵜r。」→「必要になる。」、「スケジュール・リスクを特的出来る」→「特定出来る」、「プロジェクトの性質時間予算などの制約条件」→「性質・時間・予算などの〜」、「チェックシート（タリー・シート」の閉じ括弧を補完 |
| `DNET_PMPMonitoringComm.md` | 「テークホルダーの関与度」→「ステークホルダーの関与度」、「予防処理」→「予防処置」、「振り返り（レトロスペクティブ」の閉じ括弧を補完 |
| `DNET_PMPMonitoringProcurement.md` | 「契約締結前であれば、契約の変更管理条項に従って〜改定できる」は締結前には変更管理条項が適用されないため「契約終結前であれば」に修正、「重要姓」→「重要性」、「義務図ける」→「義務付ける」、「要求事項を満たしてる」→「満たしている」、「補償に合意に達しない」→「補償で合意に達しない」、「調達作業範囲記述の作業」→「調達作業範囲記述書の作業」 |
| `DNET_PMPEnvOrgSystems.md` | 「弱いマトリックス型」の評価表で「業務要員」が「フルタイム」となっていたが、同型の「PMの役割：パートタイム」および機能型・バランス型の記載と整合しないため「パートタイム」に修正、「連略レベル」→「戦略レベル」、「パランス」→「バランス」、「一貫性を持ってマネジメントさせる」→「マネジメントされる」、PMO の「目的」が「教訓を保管し、」で途切れていたため「以下を担う。」を補完 |
| `DNET_PMPOPMProgramLifecycle.md` | 「フェーズ事に書く」→「フェーズ毎に書く」、「カバナンス・アクティビティ」→「ガバナンス・アクティビティ」、「資源化可用性」→「資源の可用性」、「「恩恵」「便益」などを意味する意味」→「〜を意味する語」、「セットアップ（計画）」の流れ図の 4 箇所の閉じ括弧を補完 |

#### 移行メモ

- ITTO（インプット・アウトプット）の表は、フェーズ19 と同様に、
  セルの内容をプレーンテキストとし、参照先ページを表の直上に列挙する形に統一した。
  ヘッダの横結合（`>`）は「分野」列として展開し、セルの縦結合（`~`）は 〃 に置き換えた。

- 各プロセスで「インプット」「プロセス（ツールと技法）」「アウトプット」
  「データ分析」「監査」「会議」「変更要求」「プロジェクト・マネジメント計画書更新版」
  「プロジェクト文書更新版」「その他」などの同名見出しが繰り返されており、
  GitHub Wiki ではアンカが衝突するため、括弧でプロセス名を補って一意にした。
  1 ページに 7 プロセスを含む `DNET_PMPMonitoringOther.md` が最大。

- `DNET_PMPMonitoringControl.md` の「各種フロー」では
  「↓ ↓ ↓（…）」という記号だけの見出しが並んでいたが、GitHub Wiki では
  アンカが不安定になるため、見出しには段階の名称を与え、矢印は本文の先頭に置いた。

- 打ち消し線を含む見出し（`%%人的%%資源のコントロール` など）は、
  アンカが不安定になるため打ち消し線を外し、注記で第6版の変更を示した
  （表中の打ち消し線はそのまま）。

- `DNET_PMPExecutingResource.md` の「付録」は、見出しだけが残り本文が
  [PMP：チーム・マネジメント](DNET_PMPTeamManagement) へ移動済みだったため、
  移動先を示す箇条書きにまとめた。

- `DNET_PMPOPMProgramLifecycle.md` の「参考」の 2 つのリンクは
  Open 棟梁 Wiki（opentouryo.osscons.jp）の「開発基盤のプログラム・マネジメント」
  ページへのアンカだった。当該サイトは未移行のため、
  予約ファイル名（`OTR_DevInfraProgramManagement.md`）で示し、TODO.md に登録した。

- 本フェーズで新たに参照されたページは、上記 1 件（opentouryo 側）のみ。

### フェーズ21（10ページ・添付なし）

配置先: `dotnetdevinfra/`

Kubernetes / コンテナ基盤の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Helm Charts | [`DNET_HelmCharts.md`](DNET_HelmCharts) | `dotnetdevinfra/` | 2021-02-01 |
| Rancher Charts | [`DNET_RancherCharts.md`](DNET_RancherCharts) | `dotnetdevinfra/` | 2021-02-01 |
| kubectl | [`DNET_Kubectl.md`](DNET_Kubectl) | `dotnetdevinfra/` | 2021-02-01 |
| Kubernetesの運用 | [`DNET_KubernetesOperation.md`](DNET_KubernetesOperation) | `dotnetdevinfra/` | 2021-03-03 |
| Kubernetesの監視 | [`DNET_KubernetesMonitoring.md`](DNET_KubernetesMonitoring) | `dotnetdevinfra/` | 2021-03-03 |
| Kubernetesのインストール | [`DNET_KubernetesInstall.md`](DNET_KubernetesInstall) | `dotnetdevinfra/` | 2021-02-18 |
| OpenShift | [`DNET_OpenShift.md`](DNET_OpenShift) | `dotnetdevinfra/` | 2020-04-20 |
| Dockerのネットワーク設定 | [`DNET_DockerNetworking.md`](DNET_DockerNetworking) | `dotnetdevinfra/` | 2021-10-13 |
| Docker Hub | [`DNET_DockerHub.md`](DNET_DockerHub) | `dotnetdevinfra/` | 2021-04-26 |
| Cloud Foundry | [`DNET_CloudFoundry.md`](DNET_CloudFoundry) | `dotnetdevinfra/` | 2020-06-18 |

添付は無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_HelmCharts.md` | 「リソース群ひとまとめにしたもの」→「リソース群をひとまとめにしたもの」、「リソースマニフェストで置き換えらる」→「置き換えられる」。Tiller が Helm 3 で廃止されている旨を補足 |
| `DNET_RancherCharts.md` | 見出しだけで本文が無かった「Charts」に一文を補完 |
| `DNET_Kubectl.md` | 「マニュフェスト・ファイル」→「マニフェスト・ファイル」 |
| `DNET_KubernetesOperation.md` | 元ページが見出しのみのプレースホルダ状態だったため、その旨を明記し関連ページへのポインタを補完 |
| `DNET_KubernetesMonitoring.md` | Heapster が Kubernetes 1.13 で廃止されている旨を補足 |
| `DNET_KubernetesInstall.md` | 「各種設定」冒頭「K8sインストール後の設定手順」のリンクが自ノードを指していたため「インストール」へ張り替え、参考見出しの「Kuberentesクラスタ」→「Kubernetesクラスタ」 |
| `DNET_OpenShift.md` | 「抽象レイヤを提供しポッドグループ化する」→「ポッドをグループ化する」、「Dockerファイルを使用にせずに」→「使用せずに」、「Dockerイメージ使用してDockerを実行する準備」→「Dockerイメージを使用して〜」、本文が無かった見出し「Dockerファイル」「Dockerレジストリ」に参照先を補完 |
| `DNET_DockerNetworking.md` | 概要の「内部通信の話（外部公開は、を使用）。」が目的語を欠いていたため、本文の記述に合わせ「外部公開は、ポートマッピング（NAPT）を使用」とした。本文が無かった見出し「Dockerコンポーズ」に一文を補完 |
| `DNET_DockerHub.md` | 「単体使い」の冒頭が 2 つの箇条書きに分断され末尾が「登録できるが、」で途切れていたため 1 文にまとめて結び、本文の無い見出し「...」を除去 |
| `DNET_CloudFoundry.md` | 参考リンク「Cloud FoundryがDocker互換の〜Diegoを立ち上げ、DEAを廃棄へ｜TechCrunch Japan」の URL が同ページ内の別記事（Impress クラウド Watch）と同一で記事名と一致しないため、URL を掲載せずその旨を注記 |

#### 移行メモ

- 同名の見出し（`DNET_KubernetesMonitoring.md` の「ツール」「ポイント」、
  `DNET_DockerNetworking.md` の「参考」、`DNET_CloudFoundry.md` の
  「参考」「アーキテクチャ」「Diego」、`DNET_OpenShift.md` の「概要」）が
  複数あり、GitHub Wiki ではアンカが衝突するため、括弧で文脈を補って一意にした。

- `DNET_KubernetesInstall.md` の「初期設定」「その他の手順（RBAC / Dashboard）」
  「kubectlの有効化」は、見出しのみで本文が無い手順名だったため箇条書きにまとめた。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの以下のファイルに張り替えた。

  - `MS_Token`（`DNET_Kubectl.md`）
  - `MS_AKS`（`DNET_DockerHub.md`）
  - `MS_NetworkDeviceList` `MS_WSLToWSL2`
    `MS_DockerForWindowsNetwork`（`DNET_DockerNetworking.md`）

- Open 棟梁 Wiki（opentouryo.osscons.jp）の「部会メモ」へのリンクは、
  当該サイトが未移行のため予約ファイル名（`OTR_MeetingMemo.md`）で示した。

- 本フェーズで新たに参照されたページ 5 件を TODO.md に予約した。

### フェーズ22（10ページ・添付なし）

配置先: `dotnetdevinfra/`

分散処理・ストリーム処理のプロダクト 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Elasticsearch | [`DNET_Elasticsearch.md`](DNET_Elasticsearch) | `dotnetdevinfra/` | 2023-06-23 |
| Apache Kafka | [`DNET_ApacheKafka.md`](DNET_ApacheKafka) | `dotnetdevinfra/` | 2021-10-14 |
| Apache NiFi | [`DNET_ApacheNiFi.md`](DNET_ApacheNiFi) | `dotnetdevinfra/` | 2021-01-26 |
| Spark Structured Streaming | [`DNET_SparkStructuredStreaming.md`](DNET_SparkStructuredStreaming) | `dotnetdevinfra/` | 2021-12-06 |
| Spark Streaming | [`DNET_SparkStreaming.md`](DNET_SparkStreaming) | `dotnetdevinfra/` | 2021-10-14 |
| Apache Storm | [`DNET_ApacheStorm.md`](DNET_ApacheStorm) | `dotnetdevinfra/` | 2020-11-29 |
| Apache Samza | [`DNET_ApacheSamza.md`](DNET_ApacheSamza) | `dotnetdevinfra/` | 2020-10-27 |
| Apache Hive | [`DNET_ApacheHive.md`](DNET_ApacheHive) | `dotnetdevinfra/` | 2020-11-13 |
| Apache HBase | [`DNET_ApacheHBase.md`](DNET_ApacheHBase) | `dotnetdevinfra/` | 2020-04-07 |
| Apache Kudu | [`DNET_ApacheKudu.md`](DNET_ApacheKudu) | `dotnetdevinfra/` | 2020-09-19 |

添付は無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_Elasticsearch.md` | 「Logsatsh」→「Logstash」（本文・参考リンク）、「親子関連のデータは別の Index にはできない Type で分けで、」が文として繋がっておらず助詞も誤っていたため「〜にはできないため、Type で分けて、」に整えた |
| `DNET_ApacheKafka.md` | 「Miller Maker」→「MirrorMaker」、「レプリケーションLeader / Follower型レプリケーション」（語の重複）→「Leader / Follower型レプリケーション」、「これらのメリックを収集」→「メトリックを収集」、「Logsatsh, Beats」→「Logstash, Beats」 |
| `DNET_ApacheNiFi.md` | FBP 用語対応表の 2 行目「Processor」の FBP 用語が 1 行目（FlowFile）と同じ「Information Packet」になっていたが、FBP では処理ノードにあたるため「Black Box Process」に修正。「Attirbutes」→「Attributes」、「複数のファイルシステム格納場所を指定するできる。」→「指定できる。」、「CEPも実は単純な事（SEP）しかシていない」→「しかしていない」、冒頭「戻る」の閉じ括弧を補完 |
| `DNET_SparkStructuredStreaming.md` | ファイルソースのコード例で行末コメントが改行で分断され `format("csv").load(...)` がコードのように見えていたため 1 行のコメントにまとめた。ソケット ソースの `// Read text from socket` がコードブロックの外にあったためブロック内に収めた。入力ソースの「ソースのレート」→「レート ソース」 |
| `DNET_ApacheHive.md` | 「以下の5つの主要コンポーネント」とありながら列挙は 4 項目のみだったため件数を書かない表現に改めた |
| `DNET_ApacheHBase.md` | 本文中の HDFS へのリンクが `#l2a0cd99`（[Hadoop](DNET_Hadoop) 側のアンカ）を本ページ内アンカとして参照しており解決できなかったため、[Hadoop](DNET_Hadoop) の該当節への参照に置き換えた |

#### 移行メモ

- 本文の無い見出しは箇条書きにまとめた
  （`DNET_SparkStreaming.md` の「属性の選択やフィルタ」「エンリッチメント」、
  `DNET_ApacheHive.md` の「コンポーネント」配下 4 項目、
  `DNET_ApacheNiFi.md` の「監視」「データの起源・出所」配下）。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_Elasticsearch.md` の「Elasticsearch」「Elastic Stack」、
  `DNET_SparkStructuredStreaming.md` の「その他」、
  `DNET_ApacheNiFi.md` の「その他」「step by step的な」「Qiita」「nifi.apache.org」「MiNiFi」）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの以下のファイルに張り替えた。

  - `MS_Mail` `MS_Certificate` `MS_AzureEventHubs`（`DNET_ApacheKafka.md`）
  - `MS_AzureStreamAnalytics`（`DNET_SparkStructuredStreaming.md`）

- `DNET_ApacheNiFi.md` の「API Gateway」は、本 Wiki
  （dotnetdevelopmentinfrastructure）側にも同名ページが存在するため、
  予約ファイル名（`DNET_APIGateway.md`）で示した
  （マイクロソフト系技術情報 Wiki の [API Gateway](MS_APIGateway) とは別ページ）。

- 本フェーズで新たに参照されたページ 8 件を TODO.md に予約した。

### フェーズ23（10ページ・添付7点）

配置先: `dotnetdevinfra/`

Python 本体と、データ分析系ライブラリ（NumPy / Pandas / Matplotlib / scikit-learn）、
実行環境（Jupyter Notebook / JupyterLab）の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Python | [`DNET_Python.md`](DNET_Python) | `dotnetdevinfra/` | 2025-10-31 |
| Pythonファースト・ステップ | [`DNET_PythonFirstStep.md`](DNET_PythonFirstStep) | `dotnetdevinfra/` | 2025-10-29 |
| Pythonセカンド・ステップ | [`DNET_PythonSecondStep.md`](DNET_PythonSecondStep) | `dotnetdevinfra/` | 2025-10-14 |
| Pythonサード・ステップ | [`DNET_PythonThirdStep.md`](DNET_PythonThirdStep) | `dotnetdevinfra/` | 2025-10-14 |
| Jupyter Notebook | [`DNET_JupyterNotebook.md`](DNET_JupyterNotebook) | `dotnetdevinfra/` | 2025-07-08 |
| JupyterLab | [`DNET_JupyterLab.md`](DNET_JupyterLab) | `dotnetdevinfra/` | 2025-10-14 |
| NumPy | [`DNET_NumPy.md`](DNET_NumPy) | `dotnetdevinfra/` | 2025-10-30 |
| Pandas | [`DNET_Pandas.md`](DNET_Pandas) | `dotnetdevinfra/` | 2025-10-30 |
| Matplotlib | [`DNET_Matplotlib.md`](DNET_Matplotlib) | `dotnetdevinfra/` | 2025-10-30 |
| scikit-learn | [`DNET_ScikitLearn.md`](DNET_ScikitLearn) | `dotnetdevinfra/` | 2022-12-04 |

添付ファイル（7 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| Pythonファースト・ステップ | VSCode.png | `DNET_PythonFirstStep_1.png` |
| Jupyter Notebook | 無題.png | `DNET_JupyterNotebook_1.png` |
| Pandas | temp.csv | `DNET_Pandas_temp.csv` |
| Pandas | temp.xlsx | `DNET_Pandas_temp.xlsx` |
| Matplotlib | sin_Matplotlib.png | `DNET_Matplotlib_1.png` |
| Matplotlib | SinAndCos_Matplotlib.png | `DNET_Matplotlib_2.png` |
| Matplotlib | img_Matplotlib.png | `DNET_Matplotlib_3.png` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_Python.md` | 「本項ではPython 3を取り扱ってる。」→「取り扱っている。」、「仮想環境い（virtualenv）」→「仮想環境（virtualenv）」 |
| `DNET_PythonFirstStep.md` | bool型の「偽 : Frue」→「False」。比較演算子「< =」（半角スペース混入）→「<=」。クラスのインポート構文「from import モジュール名 import クラス名」→「from モジュール名 import クラス名」。`def hello(object): print("hello " + object + "!")` の実行結果が「hoge hello!」→「hello hoge!」。`del hoge[0]` 直後の `len` が 4 のまま→ 3。「集合」の説明「C#のListに近い」は順序も重複も持たない集合の説明と矛盾するため「C#のHashSetに近い」。文字列の繰り返しの例で変数名が `X` と `x` に割れていたため `x` に統一。「WLS2/Linux上で」→「WSL2/Linux上で」 |
| `DNET_JupyterNotebook.md` | 参考リンクの表題「Ubuntu22.04にJpyter Lab環境構築」→「Jupyter Lab」 |
| `DNET_JupyterLab.md` | 「新extensionが追加かのうになった」→「追加可能になった」 |
| `DNET_NumPy.md` | 「Ａ行列の列数とＢ行列の行数が一致ししている」（2 箇所）→「一致している」 |
| `DNET_Pandas.md` | 「SS ⇔ DF型変換」の 2 項目のラベルが逆だったため入れ替えた（「アクセスの所で説明済み」なのは DataFrame から Series を取り出す DF → SS、`pd.DataFrame(pd.Series(...))` は SS → DF）。「集計操作」も同様に、行方向（axis=0）の集計結果は「集計行」、列方向（axis=1）の集計結果は「集計列」として追加されるのにラベルが逆だったため入れ替え、あわせて見出し「行方向に集系」→「行方向に集計」。`df.iloc[:,[m:n]]` は Python の構文として誤りのため `df.iloc[:, m:n]`。「要列名付与」→「列名付与」。`df.tail(2)` の説明が「先頭２行を出力（明示）」→「後尾２行」。条件が `>=` の例の説明「5より大きい」「30より大きい」→「5以上」「30以上」 |
| `DNET_Matplotlib.md` | 三次関数の式「y=x^3+x^2x+x+1」→コード `0.01*(x**3+x**2+x+1)` に合わせて「y=x^3+x^2+x+1」（2 箇所）。y 座標を生成する行のコメント「#x座標」→「#y座標」。散布図の「データ１」で生成した変数は x1 / y1 なのに表示例が x2 / y2 だったため x1 / y1 に修正。ヒストグラムの階層別表示で cls 列の値は 0/1/2 なのに `zip([1,2,3], ...)` だったため `zip([0,1,2], ...)` に修正 |
| `DNET_ScikitLearn.md` | アルゴリズムの列挙にあった「DBSCA」→「DBSCAN」 |

#### 移行メモ

- 本文の無い見出しは箇条書きにまとめた
  （`DNET_Python.md` の「step by step的な」「環境構築履歴メモ」、
  `DNET_PythonFirstStep.md` の「命名規則」、
  `DNET_JupyterNotebook.md` の「使用例」、
  `DNET_NumPy.md` の「信号処理」配下、
  `DNET_ScikitLearn.md` の「機能」配下 6 項目）。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_PythonFirstStep.md` の「インストール」「クラス」「インタプリタ」、
  `DNET_NumPy.md` の「生成」「確認」「算術計算」「統計計算」「置換」「要素の追加」「計算方法」、
  `DNET_Pandas.md` の「生成」「アクセス」「インデックス」「抽出」「コピー」「NumPyから」、
  `DNET_Matplotlib.md` の「データの生成」「データの可視化」「データの描画」「準備」）。
  また `DNET_JupyterNotebook.md` / `DNET_JupyterLab.md` では
  「インストール」配下の見出しがページ名と重複するため
  「Jupyter Notebook のインストール」「JupyterLab のインストール」とした。

- 元 Wiki の「戻る」の並びで、自ページ名が HTML 実体参照
  （`&#74;upyterLab` / `&#78;umPy` / `&#80;andas` / `&#77;atplotlib`）で
  書かれていたが、PukiWiki のページ内リンク自動生成を避けるための記法と
  思われるため、通常の文字列に戻した。

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた
  （`DNET_Pandas.md` → [機械学習（machine learning）](DNET_MachineLearning) /
  [Matplotlib](DNET_Matplotlib)、
  `DNET_Matplotlib.md` → [統計解析](DNET_StatisticalAnalysis) / [Pandas](DNET_Pandas)）。
  同一ページ内のアンカは見出しから生成されるアンカに張り替えた。

- `DNET_Pandas.md` の添付 2 点（temp.csv / temp.xlsx）は元 Wiki の本文から
  参照されていなかったが、CSV / Excel 読込のサンプル・データと思われるため、
  「CSVから」「Excelから」の節から参照した。

- `DNET_PythonThirdStep.md` の「scikit-learn」は、元 Wiki ではリンク先が
  「データマイニング（DM）- Python」ページだったため、そちらを参照先としつつ、
  単独ページ（[scikit-learn](DNET_ScikitLearn)）へのリンクも併記した。

- `DNET_Matplotlib.md` では、元 Wiki の「sin関数グラフ」と「sin, cos関数グラフ」が
  同一のアンカ（`#m6ad31a6`）を持っていたが、GitHub Wiki では見出しごとに
  別のアンカが生成されるため、そのまま移行した。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの以下のファイルに張り替えた。

  - `MS_PythonOnWindows` `MS_EnvironmentVariables` `MS_ProxySettings`（`DNET_Python.md`）
  - `MS_VisualStudioCode`（`DNET_PythonFirstStep.md`）

- 本フェーズの 10 ページが移行されたことにより、既存 16 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 35 箇所を Markdown リンクに張り替えた。

- 本フェーズで新たに参照された「LangFlowのファースト・ステップ」を TODO.md に予約した。

### フェーズ24（10ページ・添付5点）

配置先: `dotnetdevinfra/`

データマイニング（DM）系と DS（データサイエンス）の数学的基礎 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| データマイニング（DM）- Python | [`DNET_DataMiningPython.md`](DNET_DataMiningPython) | `dotnetdevinfra/` | 2026-05-13 |
| データマイニング（DM）- Python - DL | [`DNET_DataMiningPythonDL.md`](DNET_DataMiningPythonDL) | `dotnetdevinfra/` | 2026-05-13 |
| データマイニング（DM）- Python - DNN | [`DNET_DataMiningPythonDNN.md`](DNET_DataMiningPythonDNN) | `dotnetdevinfra/` | 2026-05-13 |
| データマイニング（DM）- Python - RNN | [`DNET_DataMiningPythonRNN.md`](DNET_DataMiningPythonRNN) | `dotnetdevinfra/` | 2026-05-13 |
| データマイニング（DM）- DataSet | [`DNET_DataMiningDataSet.md`](DNET_DataMiningDataSet) | `dotnetdevinfra/` | 2026-05-13 |
| データマイニング（DM）- Excel | [`DNET_DataMiningExcel.md`](DNET_DataMiningExcel) | `dotnetdevinfra/` | 2026-05-13 |
| DS | [`DNET_DS.md`](DNET_DS) | `dotnetdevinfra/` | 2023-11-06 |
| DS：数学的基礎 - 微分・偏微分 | [`DNET_DSMathDifferentiation.md`](DNET_DSMathDifferentiation) | `dotnetdevinfra/` | 2023-11-09 |
| DS：数学的基礎 - 確率・統計 | [`DNET_DSMathProbability.md`](DNET_DSMathProbability) | `dotnetdevinfra/` | 2023-11-09 |
| DS：数学的基礎 - 微分・積分 | [`DNET_DSMathCalculus.md`](DNET_DSMathCalculus) | `dotnetdevinfra/` | 2023-11-09 |

添付ファイル（5 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| データマイニング（DM）- Python | n_ice+vs+temp.xlsx | `DNET_DataMiningPython_n_ice+vs+temp.xlsx` |
| DS：数学的基礎 - 微分・偏微分 | graf.png | `DNET_DSMathDifferentiation_1.png` |
| DS：数学的基礎 - 微分・偏微分 | gradient_1d.png | `DNET_DSMathDifferentiation_2.png` |
| DS：数学的基礎 - 微分・偏微分 | gradient_2d.png | `DNET_DSMathDifferentiation_3.png` |
| DS：数学的基礎 - 微分・積分 | kasoku1.jpg | `DNET_DSMathCalculus_1.jpg` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_DataMiningPython.md` | **概要が KNIME の説明（「ドイツのコンスタンツ大学で作られたOSS」「GUI、データ分析の一連の流れを実行できる」「日本語版は無いため表記は英語」）になっていた**ため、ページ内容（Python によるデータマイニング）に沿った概要に書き改めた。`model_cubic.fit(x_train_quad, y_train)` → `x_train_cubic`、`x_cubic = np.hstack((x_cubic, x2_org))` → `x1_cubic`、`np.arange(上限, 下限, 間隔)` → `np.arange(下限, 上限, 間隔)`、未定義の `ratio = y_prop / y_pred` → `y_true`、`porter_stem()` の except 節の未定義変数 `stem_ls` → `words`、2値分類のデータ準備の `print(x3.shape)` → `print(x2.shape)`。主成分分析「4を指定するなら、yに4列を残しておく」→「xに4列」、累積寄与率のコードが通常の寄与率と同一だったため `np.cumsum(...)` に修正。TF-IDF の DF「すべての文書の中でその単語が出現した回数」→「すべての文書のうち、その単語が出現した文書の数」。`ElasticNet` のコメント「多項式回帰のLASSO回帰」→「多項式回帰のElastic Net回帰」。「分類機」→「分類器」、「クラスタリングを正解率を計算する」→「クラスタリングの正解率」、「各トピックに関連性する単語」→「関連する単語」 |
| `DNET_DataMiningPythonRNN.md` | `LSTM（units, batch_input_shape=batch_size, time_step, input_dim））` の括弧を整理。「回帰の損失関数は誤差二乗和」→ `mean_squared_error` は「平均二乗誤差（MSE）」 |
| `DNET_DataMiningPythonDL.md` | Adam の `beta_2` の説明「AdaGradのrho」→ AdaGrad に rho は無く指数移動平均の係数は RMSprop で導入されたものなので「RMSpropのrho」 |
| `DNET_DataMiningDataSet.md` | CIFAR10 / CIFAR100 の「10種（100種）のカテゴリの**それぞれに** 50,000枚のtrain・10,000枚のtest」→ カテゴリ全体での枚数のため「〜からなる、」。Keras の MNIST は 28x28 画像のため「8x8」を修正（8x8 は scikit-learn の `load_digits()`）。BMI「肥満度（体重kg/身長m）^2」→「体重kg / (身長m)^2」。「少し小さデータセット」→「少し小さいデータセット」。糖尿病データセットは、コード（`load_diabetes()`：回帰用）と説明の表（Pima Indians Diabetes：2クラス分類）が別物のため補足で明示 |
| `DNET_DataMiningExcel.md` | 自由度の式 `((COUNTA(...) - 1)` と `CHIDIST(..., 自由度))` の括弧を修正。クラスタ分析の「⑨ 変化が収束するまで④～⑨を繰り返す」→ ⑨ 自体が繰り返しの指示のため「④～⑧」 |
| `DNET_DS.md` | 参考の「E検定とは」→ リンク先（`/certificate/engineer/`）および本文と整合しないため「E資格とは」。「情報処理安全確保士（SC）」→「情報処理安全確保支援士」 |
| `DNET_DSMathDifferentiation.md` | 「ラフの接線の傾き」→「グラフの接線の傾き」、「連鎖率」→「連鎖律」（2 箇所）。ネイピア数の導出 `a^(x-dx) - a^x` → 導関数の定義に従い `a^(x+dx) - a^x`（`e^x` の式も同様）。「y=logea^xの微分」の公式 `dy/dx = logea・x` は直後の導出（逆関数の微分値の逆数）と矛盾するため `dy/dx = 1/(logea・x)`。例2 の偏微分の分母 `dx0` / `dx1` → `∂x0` / `∂x1`。Python 実装の先頭に紛れ込んでいた `numerical_diff` の文字列を除去 |
| `DNET_DSMathProbability.md` | 「不確実性を扱う学問（で）。」→「〜学問。」。P(Ā) の式の分子 `n(A)` → `n(Ā)`。順列 `nPr = n * (n-1) * ... * (n-r-1)` → 最終項は `(n-r+1)`。条件付き確率・同時確率の例「雨が降っていて、且つ、条件下で交通事故に遭う確率」の「条件下で」は衍字のため除去。「2を3に変更したサイコロ」は続く「偶数の出る場合の数：2, 2, 4, 6」「2は2回数えるので」と整合しないため「3を2に変更したサイコロ」。「散らばり度ありの数値化」→「散らばり度合いの数値化」、「インフレンザ」→「インフルエンザ」 |
| `DNET_DSMathCalculus.md` | 「時間と距離は非線形の２次間数になる」→「２次関数」。「円のみかんの場合の「直連続した三角形」」の「直」は衍字のため除去 |

#### 移行メモ

- 本文の無い見出しは箇条書きにまとめ、未記載である旨を明示した
  （`DNET_DataMiningPythonDNN.md` の「回帰」「分類」、
  `DNET_DataMiningDataSet.md` の Keras データセット 4 件、
  `DNET_DSMathDifferentiation.md` の「全微分」「実際の計算」配下、
  `DNET_DataMiningPython.md` の「正規化」「展開」）。
  `DNET_DataMiningExcel.md` の「基本操作」「データ読込」（元は「...」のみ）には
  前後の文脈から分かる範囲の説明を補った。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_DS.md` の「難易度」「出題範囲」「実施概要」「受験費用」「申し込み」「試験対策」（G検定／E資格）、
  `DNET_DataMiningDataSet.md` の「アイリス・データセット」「ワイン・データセット」
  「乳がんデータセット」「糖尿病データセット」（scikit-learn／UCI）と「IMDB映画レビュー感情分類」、
  `DNET_DSMathDifferentiation.md` の「概要」「公式」「導出」、
  `DNET_DataMiningPython.md` の「特徴量の選択とエンジニアリング」）。

- 元 Wiki の「戻る」の並びで DataSet が HTML 実体参照（`&#68;ataSet`）で
  書かれていたが、PukiWiki のページ内リンク自動生成を避けるための記法と
  思われるため、通常の文字列に戻した。

- `DNET_DS.md` では、元 Wiki で「微分・偏微分」「確率・統計」「線形代数」の
  リンク先が「DS：数学的基礎」ページ内のアンカだったが、
  そのアンカ自体が各専用ページへのリンクを持つ見出しだったため、
  各専用ページを直接指すようにした。

- 最新化の補足を追記した。
  - `load_boston()` は scikit-learn 1.2 で削除（`DNET_DataMiningDataSet.md`）
  - `CountVectorizer.get_feature_names()` は 1.2 で削除（`DNET_DataMiningPython.md`）
  - Keras の `lr=` は非推奨で `learning_rate=`（`DNET_DataMiningPythonDL.md`）

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの
  [Azure Machine Learningチュートリアル](MS_AzureMachineLearningTutorial)
  に張り替えた（`DNET_DataMiningPythonDL.md`）。

- 添付のうち `n_ice+vs+temp.xlsx`（気温とアイスの販売数）と `gradient_2d.png` は
  元 Wiki の本文から参照されていなかったが、前者は単回帰分析用のサンプル・データと
  判断して当該節から参照し、後者もファイルとして取得した。

- 本フェーズの 10 ページが移行されたことにより、既存 25 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 62 箇所を Markdown リンクに張り替えた。

- 本フェーズで新たに参照された「DS：数学的基礎」「DS：数学的基礎 - 線形代数」を
  TODO.md に予約した。

### フェーズ25（10ページ・添付なし）

配置先: `dotnetdevinfra/`

スマホ（Android / iOS）とクロスプラットフォーム開発、プッシュ通知・mBaaS の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Flutter | [`DNET_Flutter.md`](DNET_Flutter) | `dotnetdevinfra/` | 2022-02-04 |
| Android | [`DNET_Android.md`](DNET_Android) | `dotnetdevinfra/` | 2021-05-29 |
| iOS | [`DNET_iOS.md`](DNET_iOS) | `dotnetdevinfra/` | 2019-08-28 |
| Android Studio | [`DNET_AndroidStudio.md`](DNET_AndroidStudio) | `dotnetdevinfra/` | 2021-03-30 |
| Androidのデバッグ | [`DNET_AndroidDebugging.md`](DNET_AndroidDebugging) | `dotnetdevinfra/` | 2022-08-04 |
| Android (FCM) | [`DNET_AndroidFCM.md`](DNET_AndroidFCM) | `dotnetdevinfra/` | 2021-06-09 |
| iOS (APNs) | [`DNET_iOSAPNs.md`](DNET_iOSAPNs) | `dotnetdevinfra/` | 2021-06-08 |
| プッシュ通知 | [`DNET_PushNotification.md`](DNET_PushNotification) | `dotnetdevinfra/` | 2021-06-08 |
| mBaaS | [`DNET_mBaaS.md`](DNET_mBaaS) | `dotnetdevinfra/` | 2021-09-29 |
| ReactNative vs Flutter | [`DNET_ReactNativeVsFlutter.md`](DNET_ReactNativeVsFlutter) | `dotnetdevinfra/` | 2021-04-13 |

添付は無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_Flutter.md` | 概要の「独事描画」→「独自描画」、要素の概要図の「PageSate」→「PageState」。「Flutter for Desktop」の説明「Mac、Windows、Linux上で動作するFlutterアプリを開発するための」で文が途切れていたため「〜開発するための仕組み。」とした。Dart のサンプル・コードでコメント行の 1 つが `/`（スラッシュ 1 つ）で始まっていたため `//` に修正。「Widget」の箇条書きにあった空の項目を除去 |
| `DNET_Android.md` | 「-android-versionCode」は直後の記述（`android:versionName`）と揃わないため「android:versionCode」に修正。参考の「minSdkVersionとtargetSdkVersionの関係」と「android:versionCodeの最大値＋管理しやすい設定値」に同一の URL が記載されている（元 Wiki のとおり。後者はリンク先が異なる可能性あり） |
| `DNET_AndroidStudio.md` | 「Oracke Javaは有償」→「Oracle Java」、「ビルドの用途でしか着かたことがない」→「使ったことがない」、「画面のザイズ：dp」→「画面のサイズ」。「Analyze Data Flow」の「to Here」「from Here」の説明末尾にあった対応の無い閉じ括弧を除去。「デバッガ」の参考にあった空の箇条書きを除去 |
| `DNET_AndroidFCM.md` | 「Firebase Cloud Messaging 略称。」→「〜 の略称。」、「登録後、以下の手順は示される。」→「〜 が示される。」。Qiita の記事名「AndroidのPush通知を試してみよう [サーバー知識不要」の閉じ括弧を補完 |
| `DNET_PushNotification.md` | 「（Nativeからに〜サーバに直アクセス）」の「に」は衍字のため除去。「グループを作成依頼を〜サーバに送信して、」→「グループの作成依頼を」 |
| `DNET_mBaaS.md` | Parse の説明の「mBaas」→「mBaaS」 |
| `DNET_ReactNativeVsFlutter.md` | `[[Swift]]` はリンク先のページが元 Wiki 側に存在しない（リンク切れ）ため、プレーン・テキストとした |

#### 移行メモ

- 本文の無い見出しは箇条書きにまとめ、未記載である旨を明示した
  （`DNET_iOS.md` の「iOS OS」配下 4 件、
  `DNET_iOSAPNs.md` の「詳細」、
  `DNET_AndroidStudio.md` の「Gradle Script」、
  `DNET_mBaaS.md` の「kinvey」「Appiaries」「BaasBox」「Apache Usergrid」）。
  `DNET_AndroidDebugging.md` の「デバッガ（ツール）」配下と
  `DNET_AndroidFCM.md` の「注：ハイブリッド、クロスプラットフォーム系」配下にあった
  見出し名の無い空見出しは除去した。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_Android.md` の「概要」、
  `DNET_AndroidStudio.md` の「参考」「その他」「初心者必見！10時間で作るはじめてのAndroidアプリ」、
  `DNET_Flutter.md` の「その他」「フォルダ」「Widget」、
  `DNET_mBaaS.md` の「その他」「参考」「概要」、
  `DNET_PushNotification.md` の「初期化」「通知の送信」）。

- 最新化の補足を追記した。
  - レガシーな FCM HTTP API（サーバーキー認証）は 2024年6月に廃止され、
    現在は HTTP v1 API（OAuth 2.0 アクセス・トークン）を使用する（`DNET_AndroidFCM.md`）
  - Azure DocumentDB → Azure Cosmos DB、Azure Active Directory → Microsoft Entra ID、
    Google Cloud Messaging → Firebase Cloud Messaging（`DNET_mBaaS.md`）

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの以下のファイルに張り替えた。

  - `MS_WindowsForms` `MS_XAML`（`DNET_Flutter.md`）
  - `MS_DotNetCoreOnWSL`（`DNET_AndroidDebugging.md`）
  - `MS_DotNetAndSmartphone`（`DNET_iOSAPNs.md` / `DNET_AndroidFCM.md`）
  - `MS_OAuthPKCE`（`DNET_PushNotification.md`）

- `DNET_Flutter.md` の「Dart言語」のリンク先は、元 Wiki では
  同 Wiki の「JavaScript」ページ内のアンカだったため、
  移行済みの [JavaScript](DNET_JavaScript)（本 Wiki 側）の該当節を指すようにした。

- 本フェーズの 10 ページが移行されたことにより、既存 19 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 56 箇所を Markdown リンクに張り替えた。

- 本フェーズで新たに参照された 8 ページ（「Androidのエミュレータ」「Androidの実機」
  「Android Debug Bridge (adb)」「Flutter - ビルドとデプロイ」
  「Flutterのファースト／セカンド／サード／4thステップ」）を TODO.md に予約した。

### フェーズ26（10ページ・添付1点）

配置先: `dotnetdevinfra/`

JavaScript / React / Node.js 系のフロントエンド 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| React | [`DNET_React.md`](DNET_React) | `dotnetdevinfra/` | 2026-04-10 |
| Reactのファースト・ステップ | [`DNET_ReactFirstStep.md`](DNET_ReactFirstStep) | `dotnetdevinfra/` | 2026-04-20 |
| Reactのセカンド・ステップ | [`DNET_ReactSecondStep.md`](DNET_ReactSecondStep) | `dotnetdevinfra/` | 2026-04-20 |
| Node.js | [`DNET_NodeJs.md`](DNET_NodeJs) | `dotnetdevinfra/` | 2020-04-16 |
| npmのコマンド | [`DNET_NpmCommands.md`](DNET_NpmCommands) | `dotnetdevinfra/` | 2021-04-08 |
| HTML/CSS/JavaScript | [`DNET_HTMLCSSJavaScript.md`](DNET_HTMLCSSJavaScript) | `dotnetdevinfra/` | 2019-08-24 |
| JavaScriptライブラリの作り方 | [`DNET_JavaScriptLibraryDevelopment.md`](DNET_JavaScriptLibraryDevelopment) | `dotnetdevinfra/` | 2020-08-25 |
| JavaScript の HTTP Client | [`DNET_JavaScriptHTTPClient.md`](DNET_JavaScriptHTTPClient) | `dotnetdevinfra/` | 2021-05-21 |
| Vue.js | [`DNET_VueJs.md`](DNET_VueJs) | `dotnetdevinfra/` | 2026-03-26 |
| WebAssembly | [`DNET_WebAssembly.md`](DNET_WebAssembly) | `dotnetdevinfra/` | 2026-05-21 |

添付ファイル（1 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| Reactのファースト・ステップ | Debug.png | `DNET_ReactFirstStep_1.png` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_React.md` | 「React自信にデザインの機能はない」→「React自身に」、「JSXタグは頭文字を大文字になる」→「頭文字が大文字になる」、「React 要素作成する仮想DOM」→「React 要素を作成する仮想DOM」。「ｎクラス、インポート（１ファイルに複数定義されている場合。」の閉じ括弧を補完 |
| `DNET_ReactFirstStep.md` | 「デバッグ実行の開始の開始前に、npm startを実行しておく。」は「開始」が重複していたため「デバッグ実行の開始前に、」 |
| `DNET_ReactSecondStep.md` | 手順２「実行」の「mapDispatchToPropsで、コレを考慮した設定にする必要があった。」は、直後のコードが `mapStateToProps` の定義のため「mapStateToProps」に修正。手順１「Reducer修正」のポイントにあった空の箇条書きを除去 |
| `DNET_NpmCommands.md` | 「npx githhub:ユーザー名/リポジトリ名」→「github:」。「GitHubやGistで公開されている実行」→「〜公開されているものを実行」 |
| `DNET_HTMLCSSJavaScript.md` | 「Mobile Backend as a Service（MBaas）」→「mBaaS」 |
| `DNET_JavaScriptLibraryDevelopment.md` | 概要の「最近、のJavaScriptモジュール以下のような文字列が入っていたりして」は助詞が崩れていたため「最近のJavaScriptモジュールには、以下のような文字列が〜」。参考の記事名の先頭にあった「# 」を除去（「CommonJS と ES6の import/export で迷うなら」と「javascript - Home does not contain an export named Home - Stack Overflow」に同一の URL が記載されている点は元 Wiki のとおり） |
| `DNET_JavaScriptHTTPClient.md` | 「JSON文字列へのデシリアライズ処理には JSON.stringify() を使用する」は、`JSON.stringify()` がシリアライズ（JSON 文字列化）を行うメソッドのため「シリアライズ処理」に修正。参考の「Differences between contentType and dataType in jQuery ajax function」は URL の位置に同じ表題が入っておりリンク先が不明のため、その旨を注記 |
| `DNET_VueJs.md` | 「hashbang（#!）分割されたURLを提供している」→「hashbang（#!）で分割されたURL」 |
| `DNET_WebAssembly.md` | 「マイクロソフトの新しいSAPフレームワークである Blazor」の「SAP」→「SPA」 |

#### 移行メモ

- 本文の無い見出しは箇条書きにまとめ、未記載である旨を明示した
  （`DNET_NodeJs.md` の「パッケージ・マネージャ」「サーバ・サイド開発」
  「クライアント・サイド開発」配下、
  `DNET_React.md` の「Pointer Events」「getDerivedStateFromError」「Css in JS」の概要と
  「データ連携」「step by step 的な」配下、
  `DNET_JavaScriptHTTPClient.md` の axios / xhr の「サンプル」、
  `DNET_JavaScriptLibraryDevelopment.md` の ES2015 Module「通常のクラス」、
  `DNET_HTMLCSSJavaScript.md` の「詳細」「その他」配下）。
  `DNET_ReactFirstStep.md` の「0からreact習得記 まとめ」「React初心者のまとめ」
  「今からはじめるReact.js」は見出しと本文が 1 行ずつ交互に並ぶ構成だったため
  箇条書きにまとめた。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_React.md` の「特徴」「Css in JS」「参考」「Qiita」「概要」「props」
  「componentWillReceiveProps」、
  `DNET_ReactFirstStep.md` の「インストール」「実行」「概要」「参考」「Component」「CSS」「サンプル」、
  `DNET_ReactSecondStep.md` の手順ごとの「インストール」「デバッグ設定」「実装」「実行」
  「サンプル」「参考」「Store作成」「Reducer作成（仮）」「Reduxの組込」「Component作成」
  「Action作成」「Reducer修正」「Container作成」「Component修正」「プロジェクトの準備」、
  `DNET_NpmCommands.md` の「パッケージ」「グローバル・パッケージ」「npx」「概要」、
  `DNET_JavaScriptLibraryDevelopment.md` の「CommonJS」「ES2015 Module」「※ AMD」、
  `DNET_JavaScriptHTTPClient.md` の「サンプル」「クロスドメイン」「参考」、
  `DNET_NodeJs.md` の「概要」）。

- 最新化の補足を追記した。
  - Deno は 2020年5月に 1.0、2024年10月に 2.0 がリリースされ、
    元 Wiki 記載時点の「プロトタイプモード」ではない（`DNET_NodeJs.md`）

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの以下のファイルに張り替えた。

  - `MS_XAML` `MS_ASPNETCoreSPATemplate` `MS_ASPNETCoreReactTemplate`
    `MS_ASPNETCoreReactReduxTemplate`（`DNET_React.md` / `DNET_ReactFirstStep.md` /
    `DNET_ReactSecondStep.md`）
  - `MS_ASPNETCore`（`DNET_ReactFirstStep.md` / `DNET_ReactSecondStep.md`）
  - `MS_CORS` `MS_JSONParseExperiments`（`DNET_JavaScriptHTTPClient.md`）
  - `MS_Blazor`（`DNET_WebAssembly.md`）

- 元 Wiki で「JavaScript」ページ内のアンカを指していたリンク
  （`Node.js` / `CommonJS` / `ES2015` / `TypeScript` / `Browserify` / `webpack` など）は、
  本 Wiki 側の移行済みページ [JavaScript](DNET_JavaScript) の該当節を指すようにした。

- `DNET_ReactFirstStep.md` の見出し「手順１」などは全角数字のため、
  ページ内アンカも全角数字（`#手順１`）で記述している。

- 本フェーズの 10 ページが移行されたことにより、既存 26 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 63 箇所を Markdown リンクに張り替えた。

- 本フェーズで新たに参照された 9 ページ（「Flux」「Hooks」「Reactのサード・ステップ」
  「Reactの4thステップ」「Reactの5thステップ」「Reactのファースト・ステップ２」
  「Reactのセカンド・ステップ２」「Promise (JavaScript)」「開発者ツールによるデバッグ」）を
  TODO.md に予約した。

### フェーズ27（10ページ・添付2点）

配置先: `dotnetdevinfra/`

データマイニング（DM）系と DS 数学的基礎の残り、および機械翻訳サービス 10 ページ。
これでデータマイニング（DM）系と DS：数学的基礎はすべて移行済みとなった。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| データマイニング（DM）- CRISP-DM | [`DNET_DataMiningCRISPDM.md`](DNET_DataMiningCRISPDM) | `dotnetdevinfra/` | 2026-05-13 |
| データマイニング（DM）- KNIME | [`DNET_DataMiningKNIME.md`](DNET_DataMiningKNIME) | `dotnetdevinfra/` | 2026-05-13 |
| データマイニング（DM）- Python - CNN | [`DNET_DataMiningPythonCNN.md`](DNET_DataMiningPythonCNN) | `dotnetdevinfra/` | 2026-05-13 |
| TensorFlow・Keras | [`DNET_TensorFlowKeras.md`](DNET_TensorFlowKeras) | `dotnetdevinfra/` | 2025-07-21 |
| Kaggle | [`DNET_Kaggle.md`](DNET_Kaggle) | `dotnetdevinfra/` | 2025-08-03 |
| Kaggle - Competitions - Getting Started | [`DNET_KaggleGettingStarted.md`](DNET_KaggleGettingStarted) | `dotnetdevinfra/` | 2025-10-30 |
| DS：数学的基礎 | [`DNET_DSMathBasics.md`](DNET_DSMathBasics) | `dotnetdevinfra/` | 2024-04-02 |
| DS：数学的基礎 - 線形代数 | [`DNET_DSMathLinearAlgebra.md`](DNET_DSMathLinearAlgebra) | `dotnetdevinfra/` | 2024-04-05 |
| Google翻訳 | [`DNET_GoogleTranslate.md`](DNET_GoogleTranslate) | `dotnetdevinfra/` | 2024-09-03 |
| DeepL翻訳 | [`DNET_DeepLTranslate.md`](DNET_DeepLTranslate) | `dotnetdevinfra/` | 2024-12-09 |

添付ファイル（2 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| データマイニング（DM）- CRISP-DM | タイトルなし.png | `DNET_DataMiningCRISPDM_1.png` |
| DS：数学的基礎 - 線形代数 | matrix-det3-1024x608.png | `DNET_DSMathLinearAlgebra_1.png` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_DataMiningCRISPDM.md` | **混同行列の指標表で precision と recall の和名が入れ替わっていた**ため、計算式に合わせて「precision（適合率、陽性反応的中率）= TP/(TP+FP)」「recall（再現率、感度）= TP/(TP+FN)」に修正。**ROC曲線の説明で TPR と FPR の式が入れ替わっていた**ため「TPR = TP/(TP+FN)」「FPR = FP/(FP+TN)」に修正。「AUC（area under）」→「AUC（Area Under the Curve）」。「Data Under Standing」→「Data Understanding」。「単一代入量」→「単一代入法」（対になる「多重代入法」に合わせて）。「RMSE = √MSLE」→「RMSLE = √MSLE」。「Local Interpretable Model-agnostic Explainations」→「Explanations」、「解釈可能し易い線形回帰モデル」→「解釈し易い」、「モデルの解釈し説明を行う」→「モデルを解釈し」、「セキュリエィ・エンジニア」→「セキュリティ・エンジニア」。データの構築の例「IBM値」は文脈（平均値や差から特徴量を算出）から「BMI値」の誤記と判断して修正 |
| `DNET_DataMiningKNIME.md` | 決定木分析のノード名「Decision Tree Learner Predictor」は同節の結果確認の記述および KNIME の実際のノード名と整合しないため「Decision Tree Predictor」に修正。参考の「日経クロステック（xTECH） - 無料ツールで始めるデータ分析入門」に日立産業制御ソリューションズの URL が記載されていた（コピー＆ペーストの誤りと思われる）ため除去 |
| `DNET_DataMiningPythonCNN.md` | `# プーリング増`（コメント）→「プーリング層」（3 箇所）。`top_model.add(Flatten(input_shape=inputs.output_shape[1:]))` の未定義変数 `inputs` → `base_model`。`hub.Keras.Layer` → `hub.KerasLayer`。「調整てfitを行う」→「調整して」、`get_augmented()` のコメント「# 左右度回転」→「# 回転」、「Opencv」→「OpenCV」 |
| `DNET_Kaggle.md` | 「Competetion」→「Competition」（見出し・本文）。「私用での目的にのみに制限しています」の助詞の重複を整理 |
| `DNET_KaggleGettingStarted.md` | 特徴量の表の「地位とと関係し」→「地位と関係し」。Age の「欠損値はから推定」は語句が欠落していたため「欠損値は他の特徴量から推定」 |
| `DNET_DSMathBasics.md` | 「微分・積分」という見出しが 2 つあり、片方（アンカ `#t5b67cdf`）はリンク先が「DS：数学的基礎 - 線形代数」になっていた。「線形代数」の見出しが別に存在すること、および [DS](DNET_DS) 側からこのアンカが「線形代数」として参照されていることから、重複した誤りの見出しと判断して除去 |
| `DNET_DSMathLinearAlgebra.md` | 2行2列の逆行列の公式の係数 `1/(ab-cd)` は行列式が `ad-bc` のため `1/(ad-bc)` に修正。固有値の計算過程 `(λ - x)(d - y) = 0` は直前の式・直後の結論と整合しないため `(λ - x)(λ - y) = 0` に修正。`𝛬^n = 𝑉^-1 A^n 𝑉𝛬` は直後の導出と合わないため `𝛬^n = 𝑉^-1 A^(n-1) 𝑉𝛬` に修正。「ベクトルの変Bに変換している」の「の変」は衍字、「コレを立てに並べると」→「縦に並べると」、「正規直行性」→「正規直交性」。「UV直交行列を単位行列にすると転置すると逆行列になる。」は文が崩れていたため「U・V（直交行列）は転置が逆行列になる（𝑈^T𝑈 = 𝐼、𝑉^T𝑉 = 𝐼）。」に整えた |
| `DNET_TensorFlowKeras.md` | 「男女を判別するモデルを作成（VGG16を転移学習」など閉じ括弧の欠落を補完 |

#### 移行メモ

- `DNET_DataMiningCRISPDM.md` の一変量要約・二変量要約の表は、元 Wiki で
  セル結合（`|>|` / `|~|`）を使っていた。GitHub の表はセル結合ができないため、
  横結合は列を展開し、縦結合は「〃」で表現した。

- 本文の無い見出しは箇条書きにまとめ、未記載である旨を明示した
  （`DNET_DSMathLinearAlgebra.md` の「概要」、
  `DNET_DataMiningKNIME.md` の「Extension」、
  `DNET_DeepLTranslate.md` の「歴史」「特徴」「テキスト機械翻訳」、
  `DNET_KaggleGettingStarted.md` の「住宅価格予測（House Prices）」配下）。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_TensorFlowKeras.md` の「概要」「言語」「特徴」、
  `DNET_DSMathLinearAlgebra.md` の「計算方法」、
  `DNET_KaggleGettingStarted.md` の Titanic / House Prices で重複する各見出し）。

- 最新化の補足を追記した。
  - `keras.utils.np_utils.to_categorical` は `keras.utils.to_categorical` に移動、
    `SGD(lr=...)` は非推奨で `SGD(learning_rate=...)`（`DNET_DataMiningPythonCNN.md`）

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの
  [Azure Machine Learningのアルゴリズム・モデル](MS_AzureMachineLearningAlgorithms)
  に張り替えた（`DNET_DataMiningCRISPDM.md`）。

- `DNET_TensorFlowKeras.md` の「Azure Machine Learning」は、元 Wiki で
  同ページ内に存在しないアンカ（`#e9f9e334`）を指していたため、
  [Azure Machine Learningチュートリアル](MS_AzureMachineLearningTutorial) に張り替えた。
  同様に `DNET_DSMathLinearAlgebra.md` の「逆行列」も存在しないアンカ（`#w69521bd`）を
  指していたため、同ページの「逆行列」の節に張り替えた。

- `DNET_GoogleTranslate.md` の本文中にあった自ページへのリンク（`[[Google翻訳]]`）は
  プレーン・テキストにした。

- 本フェーズの 10 ページが移行されたことにより、既存 27 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 95 箇所を Markdown リンクに張り替えた。

- 本フェーズで新たに参照された「Kaggle - Notebook (Kernel)」を TODO.md に予約した。

### フェーズ28（10ページ・添付なし）

配置先: `dotnetdevinfra/`

フロントエンド（React 周辺のアーキテクチャ、言語仕様、HTML/CSS）10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Redux | [`DNET_Redux.md`](DNET_Redux) | `dotnetdevinfra/` | 2026-04-15 |
| Flux | [`DNET_Flux.md`](DNET_Flux) | `dotnetdevinfra/` | 2018-06-29 |
| Hooks | [`DNET_Hooks.md`](DNET_Hooks) | `dotnetdevinfra/` | 2020-01-30 |
| Dart | [`DNET_Dart.md`](DNET_Dart) | `dotnetdevinfra/` | 2021-06-30 |
| Express | [`DNET_Express.md`](DNET_Express) | `dotnetdevinfra/` | 2019-07-17 |
| ECMAScript | [`DNET_ECMAScript.md`](DNET_ECMAScript) | `dotnetdevinfra/` | 2019-11-04 |
| HTML | [`DNET_HTML.md`](DNET_HTML) | `dotnetdevinfra/` | 2018-02-01 |
| CSS | [`DNET_CSS.md`](DNET_CSS) | `dotnetdevinfra/` | 2017-03-31 |
| WebView | [`DNET_WebView.md`](DNET_WebView) | `dotnetdevinfra/` | 2018-03-17 |
| HTML5 JavaScript API | [`DNET_HTML5JavaScriptAPI.md`](DNET_HTML5JavaScriptAPI) | `dotnetdevinfra/` | 2021-06-15 |

添付は無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_Redux.md` | 「アプリケーションに必ず1つしか設けらない。」→「設けられない。」。「Fluxとの違い」の節にある Store / Dispatcher のリンクは、元 Wiki では同ページ内アンカ（`#p3c60442` / `#o1ac7ccf`）として書かれていたが、実際には [Flux](DNET_Flux) ページ側のアンカのため、同ページの該当節への参照に置き換えた。「定義（actions.js」「定義（reducer.js」の閉じ括弧の欠落を補完 |
| `DNET_Dart.md` | ラムダ式の説明にあった全角の「＄」を、直後のコード例に合わせて半角の `$` とした。「ワンライナー（右辺に式」「無名関数（右辺にコードブロック（クロージャ」の閉じ括弧を補完 |
| `DNET_Express.md` | 概要のリンクは同ページ内に存在しないアンカ（`#q9fc6e24`。元 Wiki の「JavaScript」ページ側のアンカ）を指していたため [Node.js](DNET_NodeJs) に張り替えた |
| `DNET_ECMAScript.md` | 「ECMA : European Computer Manufacture Association」→ 正式名称「European Computer Manufacturers Association」。`[[Javascript]]`（小文字 s）はリンク先のページが元 Wiki 側に存在しない（リンク切れ）ため、移行済みの [JavaScript](DNET_JavaScript) を指すようにした |
| `DNET_CSS.md` | 「CSS2仕様書の定義が不明瞭で非互換が生じたた記述」の「た」の重複を除去。「タグのstyle属性に直接各場合は」→「直接書く場合は」 |
| `DNET_WebView.md` | iOS の節の書き出しが「Android WebViewには、」となっていたが、列挙されているのは iOS の WebView（UIWebView / WKWebView / SFSafariViewController）のため「iOSには、」に修正。「iOS（ネイティブ→HTML）」の本文は UIWebView の `stringByEvaluatingJavaScriptFromString` を説明しているが、コード例は WKWebView の `evaluateJavaScript:` になっている（元 Wiki の記載どおり） |
| `DNET_HTML5JavaScriptAPI.md` | 参考の「列処理を実現！Web Workersを使いこなそう」→「並列処理を実現！」。記事一覧の先頭にあった衍字「~」を除去 |
| `DNET_Express.md`（補足） | 「HTMLを返す。」の例は、`clientPath` に `client` ディレクトリを指定しているのにコンテンツの配置が `server/hoge.html` になっている（元 Wiki の記載どおり） |

#### 移行メモ

- 本文の無い見出しは統合・箇条書きにまとめ、未記載である旨を明示した
  （`DNET_Redux.md` の「Saga > 詳細」、
  `DNET_CSS.md` の「体系」配下、
  `DNET_HTML5JavaScriptAPI.md` の「Geolocation」「Drag and Drop」「History」、
  `DNET_WebView.md` の iOS 配下の「簡易ブラウザ開発」「プロキシ」「その他」および
  デバッグ・セキュリティ・バージョン間の差異の各「iOS」）。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_Redux.md` の「概要」「参考」「詳細」「その他」、
  `DNET_Express.md` の「サーバを設定」「コンテンツの配置」「サーバを実行」「サーバにアクセス」、
  `DNET_ECMAScript.md` の「参考」、
  `DNET_HTML.md` の「バージョン」「その他」「参考」、
  `DNET_CSS.md` の「CSS3」「CSS2」「その他」「概要」「参考」、
  `DNET_WebView.md` の「Android」「iOS」「WebView」ほか、
  `DNET_Hooks.md` の参考の「React」→「React（公式）」）。

- `DNET_HTML.md` では、HTML タグの記述が GitHub Wiki でタグとして解釈されないよう、
  本文中は `\<` / `\>` でエスケープした（コードブロック内はそのまま）。
  また「JavaScript API」の節に、本 Wiki 側で移行済みの
  [HTML5 JavaScript API](DNET_HTML5JavaScriptAPI) へのリンクを補った。

- 補足を追記した。
  - CSS3 以降、擬似要素は `::before` / `::after` のようにコロン 2 つで書くことが
    推奨されている（`DNET_CSS.md`）

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの以下のファイルに張り替えた。

  - `MS_ASPNETCoreReactReduxTemplate`（`DNET_Redux.md`）
  - `MS_LINQ` `MS_ReactiveExtensions`（`DNET_Dart.md`）
  - `MS_WebAuthenticationAPI`（`DNET_HTML5JavaScriptAPI.md`）

- 自ページへのリンク（`DNET_CSS.md` の `[[CSS]]`）はプレーン・テキストにした。

- 本フェーズの 10 ページが移行されたことにより、既存 19 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 38 箇所を Markdown リンクに張り替えた。

- 本フェーズで新たに参照された 6 ページ（「async/await (JavaScript)」「CSS3」
  「CSSのレイアウト」「CSSのスタイル」「Private-Use URI Scheme Redirection」
  「WebRTC」）を TODO.md に予約した。

### フェーズ29（10ページ・添付なし）

配置先: `dotnetdevinfra/`

LLM 系（OpenAI / LangChain / LlamaIndex / Hugging Face / コーディング・エージェント）と
ノーコード・ローコードの 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| OpenAI | [`DNET_OpenAI.md`](DNET_OpenAI) | `dotnetdevinfra/` | 2026-06-29 |
| OpenAI API | [`DNET_OpenAIAPI.md`](DNET_OpenAIAPI) | `dotnetdevinfra/` | 2026-06-29 |
| OpenAI Agents SDK | [`DNET_OpenAIAgentsSDK.md`](DNET_OpenAIAgentsSDK) | `dotnetdevinfra/` | 2026-02-14 |
| LangChain | [`DNET_LangChain.md`](DNET_LangChain) | `dotnetdevinfra/` | 2025-12-11 |
| LlamaIndex | [`DNET_LlamaIndex.md`](DNET_LlamaIndex) | `dotnetdevinfra/` | 2025-10-30 |
| Hugging Face | [`DNET_HuggingFace.md`](DNET_HuggingFace) | `dotnetdevinfra/` | 2026-01-19 |
| LLM系ツール | [`DNET_LLMTools.md`](DNET_LLMTools) | `dotnetdevinfra/` | 2026-07-23 |
| Claude Code | [`DNET_ClaudeCode.md`](DNET_ClaudeCode) | `dotnetdevinfra/` | 2026-07-29 |
| Claude Cowork | [`DNET_ClaudeCowork.md`](DNET_ClaudeCowork) | `dotnetdevinfra/` | 2026-07-21 |
| ノーコード・ローコード | [`DNET_NoCodeLowCode.md`](DNET_NoCodeLowCode) | `dotnetdevinfra/` | 2021-09-27 |

添付は無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_LlamaIndex.md` | 「インデックス評価」の表と本文で、VectorStoreIndex のリンクが KnowledgeGraphIndex のアンカ（`#w9b9cec0`）を指していたため、同節の VectorStoreIndex を指すよう修正。「以上期以降の部分は、NLSQLTableQueryEngineと同じ。」の「以上期」は衍字のため除去。「Retreiver」→「Retriever」、「NeburaGraph」→「NebulaGraph」 |
| `DNET_HuggingFace.md` | `[[Google Colaboratory]]` はリンク先のページが元 Wiki 側に存在しない（リンク切れ）ためプレーン・テキストとした |
| `DNET_ClaudeCode.md` / `DNET_ClaudeCowork.md` | 参考の `[[Claude Design]]` はリンク先のページが元 Wiki 側に存在しない（リンク切れ）ためプレーン・テキストとした |
| `DNET_NoCodeLowCode.md` | 「（過去形」「（未来形」の閉じ括弧の欠落を補完 |
| `DNET_LangChain.md` | 「可能になります」など文体の揺れは元 Wiki のまま。末尾の本文の無い見出し「...」は除去 |

#### 移行メモ

- 元 Wiki で HTML 実体参照で書かれていた語（`&#79;penAI` / `&#76;angChain` /
  `Vector&#83;tore&#73;ndex` など）は、PukiWiki のページ内リンク自動生成を
  避けるための記法と思われるため、通常の文字列に戻した。

- 本文の無い見出しは箇条書きにまとめ、未記載である旨を明示した
  （`DNET_ClaudeCode.md` / `DNET_ClaudeCowork.md` の「概要」、
  `DNET_LLMTools.md` の「サーバ（モデル）」「クライアント」「開発系ツール」
  「ローコード系ツール」配下）。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_LlamaIndex.md` の「Loading」「Indexing」「Storing」「Querying」「Evaluation」
  「VectorStoreIndex」「PropertyGraphIndex」「SummaryIndex」、
  `DNET_LangChain.md` の「LCEL」「LangSmith」「LangGraph」「LangFlow」「実装」、
  `DNET_LLMTools.md` の「サーバ（モデル）」「クライアント」「Ollama」「Hugging Face」
  「OpenAI」「LangChain」「LlamaIndex」「Dify」「FlowiseAI」「LangFlow」「余談：ユースケース」、
  `DNET_NoCodeLowCode.md` の「ノーコード」「ローコード」）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの以下のファイルに張り替えた。

  - `MS_AzureOpenAIService`（`DNET_OpenAI.md` / `DNET_OpenAIAPI.md` / `DNET_LLMTools.md`）
  - `MS_AzureAI900`（`DNET_LlamaIndex.md`）
  - `MS_GitHubCopilotCLI` `MS_GitHubCLI`（`DNET_ClaudeCode.md`）
  - `MS_DevelopmentSupportTools` `MS_DevelopmentSupportToolTypes`
    `MS_DevSupportToolCodeGen` `MS_RPA`（`DNET_NoCodeLowCode.md`）

- 本 Wiki（dotnetdevelopmentinfrastructure.osscons.jp）への URL リンクは、
  移行先のファイル名（予約名）に置き換えた
  （`DNET_OpenAIAgentsSDK.md` の The Complete Agentic AI Engineering Course (2025)、
  `DNET_LangChain.md` の LLM Engineering：Master AI、Large Language Models＆Agents）。

- 本フェーズの 10 ページが移行されたことにより、既存 17 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 36 箇所を Markdown リンクに張り替えた。
  この張り替えで `DNET_TextGenerationTransformer.md` の見出し文字列が変わり、
  同ページ内のアンカ参照が外れたため、あわせて修正した。

- 本フェーズで新たに参照された 7 ページ（「LangSmith」「LangFlow」「LLMチャット系ツール」
  「FlowiseAI」「OpenAI Codex」「Google Antigravity」「Cursor」）を TODO.md に予約した。

### フェーズ30（10ページ・添付4点）

配置先: `dotnetdevinfra/`

LLM ツール（ローカル実行・エージェント・フレームワーク・ローコード・チャットUI）10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Ollama | [`DNET_Ollama.md`](DNET_Ollama) | `dotnetdevinfra/` | 2025-08-03 |
| LangGraph | [`DNET_LangGraph.md`](DNET_LangGraph) | `dotnetdevinfra/` | 2026-02-14 |
| LangSmith | [`DNET_LangSmith.md`](DNET_LangSmith) | `dotnetdevinfra/` | 2025-09-11 |
| LangFlow | [`DNET_LangFlow.md`](DNET_LangFlow) | `dotnetdevinfra/` | 2025-12-01 |
| FlowiseAI | [`DNET_FlowiseAI.md`](DNET_FlowiseAI) | `dotnetdevinfra/` | 2025-05-07 |
| Dify | [`DNET_Dify.md`](DNET_Dify) | `dotnetdevinfra/` | 2026-05-17 |
| CrewAI | [`DNET_CrewAI.md`](DNET_CrewAI) | `dotnetdevinfra/` | 2026-02-14 |
| AutoGen | [`DNET_AutoGen.md`](DNET_AutoGen) | `dotnetdevinfra/` | 2026-02-14 |
| MCP（Model Context Protocol） | [`DNET_MCP.md`](DNET_MCP) | `dotnetdevinfra/` | 2026-06-17 |
| LLMチャット系ツール | [`DNET_LLMChatTools.md`](DNET_LLMChatTools) | `dotnetdevinfra/` | 2025-12-17 |

添付ファイル（4 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| LangFlow | LangFlow.png | `DNET_LangFlow_1.png` |
| LangFlow | LangFlow2.png | `DNET_LangFlow_2.png` |
| LangFlow | LangFlow_log1.png | `DNET_LangFlow_3.png` |
| LangFlow | LangFlow_log2.png | `DNET_LangFlow_4.png` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_Ollama.md` | 見出し・本文の「Window」→「Windows」に統一 |
| `DNET_LangGraph.md` | 「Human-in-theLoop」→「Human-in-the-Loop」 |
| `DNET_CrewAI.md` | 「crewai create crew debatew」の末尾の「w」は衍字のため除去 |
| `DNET_AutoGen.md` | 「２つのエージェントにジャンケンせさ、」→「じゃんけんさせ、」 |
| `DNET_Dify.md` | 見出し・本文の「ナレッッジ」→「ナレッジ」 |
| `DNET_LLMChatTools.md` | 「LI互換性は派生的メリット」は、続く「標準出力をst.xxxに置き換えれば、CLIを迅速にWeb化できる。」から「CLI互換性」の誤記と判断して修正。RAG を追加したサンプル・コードの `return reply` のインデントが 1 段ずれていたため揃えた |
| `DNET_FlowiseAI.md` | 「GUIでのワークフロー設計」の直下にあった見出し「D&DでLLMアプリを設計可能。」は見出しではなく前者の説明文と判断して本文にまとめた。「インデックス管理: 」は後続の記述が無かったためコロンを除去（「自動インデックス化機能：ユーザーの関心に基づいて。」は元 Wiki の時点で文が途中で終わっている） |
| `DNET_LangFlow.md` | 「Basic Prompting」（`#g09d13bc`）と「DataStax」（`#u10d2861`）のリンクは、同ページ内に存在しないアンカを指していたためプレーン・テキストとした。`[[LangFlowファースト・ステップ的な]]` / `[[LangFlowファーストステップ的な]]` はリンク先のページが元 Wiki 側に存在しない（リンク切れ）ため同様にプレーン・テキストとした |
| `DNET_LangSmith.md` | 元 Wiki は見出しのみ（「概要」「詳細」「参考」がいずれも空）のページ。「概要」には [LangChain](DNET_LangChain) 側の説明を転記し、残りは未記載である旨を明示 |

#### 移行メモ

- 元 Wiki で HTML 実体参照で書かれていた語（`&#76;angGraph` / `&#76;angFlow` /
  `&#67;rewAI` / `&#65;utoGen`）は、PukiWiki のページ内リンク自動生成を
  避けるための記法と思われるため、通常の文字列に戻した。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_Ollama.md` の「Windows」「Linux」、
  `DNET_LangFlow.md` の「インストール」「基本的」「RAG系」「機能的」「バンドル」
  「RAG」「Agent」「その他」、
  `DNET_LLMChatTools.md` の「インストール」「動作確認」および各プロダクト名）。

- `DNET_MCP.md` で `[[Claude Code>Master Vibe Coding with AI Coding Agents：Claude Code...]]` と
  書かれていたリンクは、本 Wiki 側で移行済みの [Claude Code](DNET_ClaudeCode) と、
  リンク先だった Udemy コースのページ（予約名）の両方を示すようにした。

- 本 Wiki（dotnetdevelopmentinfrastructure.osscons.jp）への URL リンクは、
  移行先のファイル名（予約名）に置き換えた
  （`DNET_LangGraph.md` / `DNET_CrewAI.md` / `DNET_AutoGen.md` の
  The Complete Agentic AI Engineering Course (2025)）。
  元 Wiki ではページ内アンカで個別の節を指していたが、
  GitHub Wiki では再現できないため「該当節」の参照に置き換えた。

- 本フェーズの 10 ページが移行されたことにより、既存 9 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 31 箇所を Markdown リンクに張り替えた。
  あわせて `DNET_LLMTools.md` の LangFlow の参照先を、
  [LangChain](DNET_LangChain) の該当節から [LangFlow](DNET_LangFlow) 本体に変更した。

- 本フェーズで新たに参照された 3 ページ（「LangFlowのセカンド・ステップ」
  「LangFlowのサード・ステップ」「LangFlowの4thステップ」）を TODO.md に予約した。

### フェーズ31（10ページ・添付1点）

配置先: `dotnetdevinfra/`

React の step by step の続き（サード〜5th、および Vite 版のファースト／セカンド）と、
CSS のレイアウト／スタイル系（CSS3・Bootstrap）＋ webpack の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Reactのサード・ステップ | [`DNET_ReactThirdStep.md`](DNET_ReactThirdStep) | `dotnetdevinfra/` | 2026-04-20 |
| Reactの4thステップ | [`DNET_React4thStep.md`](DNET_React4thStep) | `dotnetdevinfra/` | 2026-04-20 |
| Reactの5thステップ | [`DNET_React5thStep.md`](DNET_React5thStep) | `dotnetdevinfra/` | 2026-04-20 |
| Reactのファースト・ステップ２ | [`DNET_ReactFirstStep2.md`](DNET_ReactFirstStep2) | `dotnetdevinfra/` | 2026-04-24 |
| Reactのセカンド・ステップ２ | [`DNET_ReactSecondStep2.md`](DNET_ReactSecondStep2) | `dotnetdevinfra/` | 2026-04-20 |
| CSS3 | [`DNET_CSS3.md`](DNET_CSS3) | `dotnetdevinfra/` | 2017-04-14 |
| CSSのレイアウト | [`DNET_CSSLayout.md`](DNET_CSSLayout) | `dotnetdevinfra/` | 2017-03-31 |
| CSSのスタイル | [`DNET_CSSStyle.md`](DNET_CSSStyle) | `dotnetdevinfra/` | 2017-03-31 |
| Bootstrap | [`DNET_Bootstrap.md`](DNET_Bootstrap) | `dotnetdevinfra/` | 2017-03-30 |
| webpack | [`DNET_Webpack.md`](DNET_Webpack) | `dotnetdevinfra/` | 2020-08-25 |

添付ファイル（1 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| Reactの4thステップ | 無題.png | `DNET_React4thStep_1.png` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_ReactThirdStep.md` | 見出し・本文の「JOSN-RPC」→「JSON-RPC」 |
| `DNET_React4thStep.md` | 「mapStateToProps, mapDispatchToPropsを定義ぜず、」→「定義せず、」。元 Wiki では「手順１」と「手順２」の見出しに同じアンカ（`#l1074ab3`）が振られており、「子のContainer」からの「手順１」参照は実際には「子のComponent」を指していたため、そちらへのリンクとした |
| `DNET_ReactFirstStep2.md` | 「上手く行かなことが多かった」→「上手く行かないことが多かった」。「ChromeのF12で「Application」の「Element」」は、Chrome DevTools では「Elements」が「Application」の下ではなく独立したパネルであるため「ChromeのF12（DevTools）で「Elements」パネル」に修正。生成AIの出力を貼り付けた際にコード先頭へ言語名が混入していた箇所（`css@import "tailwindcss";`）は言語名を除去しコード・フェンスの言語指定に移した |
| `DNET_ReactSecondStep2.md` | プロンプト中の「追加フィアルの構成」→「追加ファイルの構成」。同じく言語名の混入（`tsximport { StrictMode } ...`、`tsx// 追加するインポート`）を修正。「Provider で App 全体を囲みます。」は元 Wiki では整形済みテキスト（コード）の一部になっていたが説明文であるため本文に戻した |
| `DNET_CSS3.md` | 「Javascript」→「JavaScript」。グリッドの Properties の「子要素が自動的にフレックスアイテムになる」は Flexbox の説明の流用のため「グリッドアイテム」に修正。グリッドアイテム側のプロパティ名 `grid-columns:` / `grid-rows:` は CSS Grid の仕様上 `grid-column:` / `grid-row:` が正しいため修正 |
| `DNET_CSSLayout.md` | 「親ブロックボックスの描写領域」→「描画領域」。「スタックさせるフローを実装が可能になる」→「フローの実装が可能になる」。見出し「display: table-cell;、display:table-cell;」は同じ値が 2 回書かれていたが、本文が「親要素に display:table; と子要素に display:table-cell; を指定する」であることから「display:table; と display:table-cell;」の誤記と判断して修正。`margin` による上下中央揃えは通常フローでは成立しない（`margin-top`/`bottom` の `auto` は 0 として扱われる）ため補足を追加 |
| `DNET_Bootstrap.md` | グリッドの幅の段階（544px 区切り）と `xl` プレフィックスは、参照先の Bootstrap 3 の仕様ではなく Bootstrap 4 alpha の値であるため、本文はそのままとし補足を追加 |
| `DNET_CSSStyle.md` | 元 Wiki は「概要」以外が本文の無い見出しのみのページ。「基本」は未記載である旨を明示した |

#### 移行メモ

- 元 Wiki の `[[Webpack]]`（先頭大文字、`DNET_ReactFirstStep2.md` の Vite の節）は
  元 Wiki 側にページの実体が無いリンク切れだったため、
  実在する [webpack](DNET_Webpack) へのリンクとした。

- 本文の無い見出し（`DNET_React5thStep.md` の「手順２」の「参考」と末尾の「参考」、
  `DNET_CSS3.md` のメディアクエリの「Properties」「アコーディオンメニュー」
  「モーダルウィンドウ」、`DNET_CSSLayout.md` の「横並べ」配下と「その他」配下、
  `DNET_CSSStyle.md` の「CSS3のスタイル」「Bootstrapのスタイル」）は、
  除去するか箇条書きにまとめた。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_ReactThirdStep.md` の「ポイント」「参考」ほか、
  `DNET_React4thStep.md` の「前提」「トレードオフ」「方針」「モジュール化」
  「サンプルの実装」「Component と Container」、
  `DNET_React5thStep.md` の「共通」「その他」「参考」「IIS」「ASP.NET Core」「Express」、
  `DNET_ReactFirstStep2.md` の「インストール」「設定」、
  `DNET_CSS3.md` の「Standards and Drafts」「Properties」「参考」、
  `DNET_CSSLayout.md` の「参考」「position プロパティ」）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [OAuth 2.0 for Browser-Based Apps](MS_OAuthForBrowserBasedApps) に張り替えた
  （`DNET_React5thStep.md` の PKCE の記述）。
  元 Wiki ではページ内アンカで個別の節を指していたが、
  GitHub Wiki では再現できないため「該当節」の参照に置き換えた。

- 本フェーズの 10 ページが移行されたことにより、既存 10 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 32 箇所を Markdown リンクに張り替えた
  （`DNET_CSS.md` / `DNET_JavaScript.md` / `DNET_React.md` / `DNET_ReactFirstStep.md` /
  `DNET_ReactSecondStep.md` / `DNET_Hooks.md` / `DNET_npm.md` /
  `DNET_SaaSDesignPoints.md` / `DNET_Smartphone.md` /
  `MS_ASPNETCoreReactTemplate.md`）。

- 本フェーズで新たに参照された 1 ページ（「Reactのサード・ステップ２」）を TODO.md に予約した。

### フェーズ32（10ページ・添付なし）

配置先: `dotnetdevinfra/`

Git / GitHub 系 10 ページ（Git の基本・コマンド・GUI ツール、GitHub の使い方・フロー・
CI / CD・セキュリティ、および GitHub クローンの GitLab・GitBucket）。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Gitの基本 | [`DNET_GitBasics.md`](DNET_GitBasics) | `dotnetdevinfra/` | 2025-05-16 |
| Gitコマンド | [`DNET_GitCommands.md`](DNET_GitCommands) | `dotnetdevinfra/` | 2025-05-24 |
| GitのGUIツール | [`DNET_GitGUITools.md`](DNET_GitGUITools) | `dotnetdevinfra/` | 2025-05-23 |
| Github - フロー関連 | [`DNET_GithubFlow.md`](DNET_GithubFlow) | `dotnetdevinfra/` | 2025-02-21 |
| Github - CI / CD関連 | [`DNET_GithubCICD.md`](DNET_GithubCICD) | `dotnetdevinfra/` | 2024-06-05 |
| Githubの使い方 | [`DNET_GithubUsage.md`](DNET_GithubUsage) | `dotnetdevinfra/` | 2025-03-06 |
| GitBucket | [`DNET_GitBucket.md`](DNET_GitBucket) | `dotnetdevinfra/` | 2022-08-10 |
| GitLab | [`DNET_GitLab.md`](DNET_GitLab) | `dotnetdevinfra/` | 2025-03-04 |
| GitHub Dependabot | [`DNET_GitHubDependabot.md`](DNET_GitHubDependabot) | `dotnetdevinfra/` | 2020-11-11 |
| GitHub Code Scanning (CodeQL) | [`DNET_GitHubCodeScanning.md`](DNET_GitHubCodeScanning) | `dotnetdevinfra/` | 2020-11-11 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_GitBasics.md` | 「追跡されてない (untraced)」は Git の用語としては `untracked` が正しいため修正。「従ってGitHub」は、続く箇条書きが Git 自体の性質（分散開発が可能・コンフリクトが発生し得る・手動マージ）であることから「従ってGitでは」の誤記と判断して修正。ヘッダの無い表には「用語 / 説明」のヘッダを補った |
| `DNET_GitCommands.md` | 「git commit を実行するまでは変更がは実際に記録されない。」→「変更が実際に」。「.gitignore. で指定したファイル」→「.gitignore で指定したファイル」。「ブランチを最新の `main` ブランチに追従させる（の最新の状態に適用し直す。）」は括弧内の主語が欠落していたため「（`main` の最新の状態に適用し直す）。」とした。HTML 実体参照（`&lt;commit&gt;`）は `` `<commit>` `` に戻した |
| `DNET_GithubFlow.md` | 生成AIの出力を貼り付けた際に残った、行末の閉じられていない強調記号（`**`）を除去（「特徴（GitHub Flow）」「適用シーン（Git Flow）」の各項目）。比較表の 1 列目のヘッダが空欄だったため「項目」を補った |
| `DNET_GitBucket.md` | 「サービス版は、BitBucketと呼ぶらしい。」は誤り（GitBucket と Bitbucket は名称が似ているだけの別製品で、GitBucket に SaaS 版は無い）。作者の記述は残したうえで補足を加えた |
| `DNET_GitHubDependabot.md` | 2020 年時点の記述のため、旧 dependabot.com（Dependabot Preview）の終了と GitHub 本体への統合（`.github/dependabot.yml`、`/security/dependabot`）について補足を加えた |
| `DNET_GitHubCodeScanning.md` | 2020 年（正式リリース時点）の記述のため、対象言語の追加・既定のセットアップ（default setup）・LGTM のサービス終了について補足を加えた |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所
  （`DNET_GitGUITools.md` / `DNET_GithubCICD.md` / `DNET_GithubUsage.md`）は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。

- 元 Wiki で HTML 実体参照で書かれていた語（`&#71;itBucket` / `&#71;itLab`）は、
  PukiWiki のページ内リンク自動生成を避けるための記法と思われるため、
  通常の文字列に戻した。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_GitCommands.md` の「インストール」「clone」「開発」「確認」「branch」
  「ステージング」「commit」「概要」「注意点」、
  `DNET_GithubFlow.md` の「特徴」「ブランチ構成」「適用シーン」「GitHub Flow」「git-flow」、
  `DNET_GithubUsage.md` の「基本機能」）。
  なお元 Wiki でも `Gitコマンド` の「git reset」と「git reset --hard」の見出しに
  同じアンカ（`#y5c171a9`）が振られていた。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [GitHub Actions](MS_GitHubActions) / [GitHub Copilot](MS_GitHubCopilot) /
  [GitHub 資格](MS_GitHubCertification) / [OSSホスティング・サービス](MS_OSSHostingService) /
  [GitLab](MS_GitLab) / [CI/CD](MS_CICD) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 9 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 23 箇所を Markdown リンクに張り替えた
  （`DNET_Git.md` / `DNET_GitHub.md` / `DNET_DockerHub.md` /
  `DNET_OSSSecurityTools.md` / `DNET_DataAnalysisMarketing.md` /
  `DNET_TestToolsHistory.md` / `MS_GitHubFoundationsHandsOn.md` /
  `MS_GitLab.md` ほか）。
  あわせて `MS_GitLab.md` の移行メモにあった「リンク先を予約ファイル名
  `DNET_GitLab.md` に置き換えた」という記述を、実リンクに張り替えた旨に更新した。

- 本フェーズで新たに参照された 10 ページ（「rebase」「git-gui」「TortoiseGit」
  「GitHub Desktop」「Github - ユースケース」「Github - Pull Request関連」
  「Github - Issue、Label、Milestone関連」「Github - Markdown関連」
  「Github - Security関連」「'Bump handlebars from X to Y in Z' と言う PR」）を
  TODO.md に予約した。
  なお「Git」「GitHub」は既に [Git](DNET_Git) / [GitHub](DNET_GitHub) として
  移行済みであったため、予約ではなく実リンクとした。

### フェーズ33（10ページ・添付なし）

配置先: `dotnetdevinfra/`

フェーズ32 の Git / GitHub 系から参照されていた 10 ページ
（rebase、GUI ツール各種、GitHub の Issue / Pull Request / Markdown / Security 関連）。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| rebase | [`DNET_Rebase.md`](DNET_Rebase) | `dotnetdevinfra/` | 2019-10-04 |
| git-gui | [`DNET_GitGui.md`](DNET_GitGui) | `dotnetdevinfra/` | 2025-05-23 |
| TortoiseGit | [`DNET_TortoiseGit.md`](DNET_TortoiseGit) | `dotnetdevinfra/` | 2025-05-23 |
| GitHub Desktop | [`DNET_GitHubDesktop.md`](DNET_GitHubDesktop) | `dotnetdevinfra/` | 2025-05-23 |
| Github - ユースケース | [`DNET_GithubUseCases.md`](DNET_GithubUseCases) | `dotnetdevinfra/` | 2025-03-04 |
| Github - Pull Request関連 | [`DNET_GithubPullRequest.md`](DNET_GithubPullRequest) | `dotnetdevinfra/` | 2020-03-19 |
| Github - Issue、Label、Milestone関連 | [`DNET_GithubIssueLabelMilestone.md`](DNET_GithubIssueLabelMilestone) | `dotnetdevinfra/` | 2019-09-25 |
| Github - Markdown関連 | [`DNET_GithubMarkdown.md`](DNET_GithubMarkdown) | `dotnetdevinfra/` | 2018-02-22 |
| Github - Security関連 | [`DNET_GithubSecurity.md`](DNET_GithubSecurity) | `dotnetdevinfra/` | 2020-11-11 |
| 'Bump handlebars from X to Y in Z' と言う PR | [`DNET_BumpHandlebarsPR.md`](DNET_BumpHandlebarsPR) | `dotnetdevinfra/` | 2020-11-11 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_BumpHandlebarsPR.md` | 「Brunch」（複数箇所）→「Branch」に修正 |
| `DNET_GithubPullRequest.md` | 「Milestone」の「同様にと同様に」の重複を除去。元 Wiki の「CONTRIBUTING.md」の見出しは同ページ内に存在しないアンカ（`#w5998e01`）を指していたが、当該アンカは [Github - Markdown関連](DNET_GithubMarkdown) 側の見出しのものであるため、そちらへの参照に置き換えた。空だった「概要」にはページの位置付けを示す 1 行を補った |
| `DNET_GithubIssueLabelMilestone.md` | `[[Issue>#gbff806f]]` は同ページ内に存在しないアンカを指していたためプレーン・テキストとした |
| `DNET_Rebase.md` | `--[[rebase]]フラグ` は `--rebase` オプションの記述に自ページへのリンクが掛かっていたものであるため、プレーン・テキスト（`` `--rebase` フラグ ``）とした |
| `DNET_GitHubDesktop.md` | 「Mac / Windows / Linux版が揃っている。」について、GitHub が公式に配布しているのは macOS 版と Windows 版のみで Linux 版はコミュニティによるフォーク（shiftkey/desktop）である旨の補足を加えた。元 Wiki の「詳細」節は見出しのみで本文が無い（書きかけ）ページ |
| `DNET_GitGui.md` | 元ページ名は「git-gui」だが本文中の表記が「Git GUI」であるため、見出しは「Git GUI（git-gui）」とした |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所
  （`DNET_GithubSecurity.md` / `DNET_GithubPullRequest.md`）は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 元 Wiki で HTML 実体参照で書かれていた語（`&#84;ortoiseGit`）は、
  PukiWiki のページ内リンク自動生成を避けるための記法と思われるため、
  通常の文字列に戻した。

- 同名の見出し（`DNET_Rebase.md` の「良い点」「悪い点」）が複数あり
  GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [資格情報マネージャー](MS_CredentialManager) に張り替えた
  （`DNET_TortoiseGit.md`）。

- Open 棟梁 Wiki（opentouryo.osscons.jp）への URL リンクは、
  移行先のファイル名（予約名）に置き換えた（`DNET_GithubUseCases.md`）。

- 本フェーズの 10 ページが移行されたことにより、既存 8 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 17 箇所を Markdown リンクに張り替えた
  （`DNET_GitBasics.md` / `DNET_GitCommands.md` / `DNET_GitGUITools.md` /
  `DNET_GitGui.md` / `DNET_GitHubDesktop.md` / `DNET_GitLab.md` /
  `DNET_GitHubDependabot.md` / `DNET_GithubUsage.md`）。

- 本フェーズで新たに参照された 5 ページを TODO.md に予約した。
  - `dotnetdevinfra`：「SourceTree」「Pull Requestのコンフリクトの解消」
    「PublicとPrivate Repository間でPull Requestを送信する。」
  - `opentouryo`（未移行サイト）：「リリース情報」
    「IE11対応（ダイアログ表示機能）の差分取込の方法」

### フェーズ34（10ページ・添付なし）

配置先: `dotnetdevinfra/`

.NET Core / ASP.NET Core を Linux 上で動かす系（インストールとデプロイ、nginx でのホスト、
コンテナ化）と、Web サーバ・サーバレス系の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| ASP.NET Coreのインストールとデプロイ | [`DNET_ASPNETCoreInstallDeploy.md`](DNET_ASPNETCoreInstallDeploy) | `dotnetdevinfra/` | 2020-12-08 |
| .NET Core on Linux | [`DNET_DotNetCoreOnLinuxOverview.md`](DNET_DotNetCoreOnLinuxOverview) | `dotnetdevinfra/` | 2026-05-26 |
| nginxでASP.NET Coreをホストする | [`DNET_NginxHostASPNETCore.md`](DNET_NginxHostASPNETCore) | `dotnetdevinfra/` | 2018-04-27 |
| ASP.NET Coreをスクラッチでコンテナ化する際の手順 | [`DNET_ASPNETCoreContainerSteps.md`](DNET_ASPNETCoreContainerSteps) | `dotnetdevinfra/` | 2026-05-26 |
| ASP.NET Coreをコンテナ化する際の設定ポリシー | [`DNET_ASPNETCoreContainerPolicy.md`](DNET_ASPNETCoreContainerPolicy) | `dotnetdevinfra/` | 2026-05-26 |
| Apache | [`DNET_Apache.md`](DNET_Apache) | `dotnetdevinfra/` | 2020-03-16 |
| Apache vs nginx | [`DNET_ApacheVsNginx.md`](DNET_ApacheVsNginx) | `dotnetdevinfra/` | 2020-03-16 |
| Drawbridge | [`DNET_Drawbridge.md`](DNET_Drawbridge) | `dotnetdevinfra/` | 2020-03-21 |
| サーバレス・アーキテクチャ | [`DNET_Serverless.md`](DNET_Serverless) | `dotnetdevinfra/` | 2020-04-24 |
| FaaS | [`DNET_FaaS.md`](DNET_FaaS) | `dotnetdevinfra/` | 2020-11-07 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_ASPNETCoreContainerSteps.md` | 生成AIの出力を貼り付けた際にコード先頭へコード・ブロックの言語名が混入していた箇所（`dockerfile# ビルドステージ`）は言語名を除去しコード・フェンスの言語指定に移した。「そのネットワークの「定義」する。」→「そのネットワークを「定義」する。」。「Dockerコマンドによるコンテナ起動」が 2 回連続していたが、2 つ目は `docker compose up -d` の説明であるため「Dockerコンポーズによるコンテナ起動」に修正 |
| `DNET_ASPNETCoreContainerPolicy.md` | 「ケースをサンプルリング」→「サンプリング」、「大きく異る」→「大きく異なる」 |
| `DNET_NginxHostASPNETCore.md` | 「実⾏されている」に混入していた異体字（U+2F9F）を通常の「行」に修正。「時間オプションさらに絞り込む」→「時間オプションでさらに絞り込む」 |
| `DNET_FaaS.md` | 「ツール」へのページ内アンカ（`#j12dcd6e`）は同ページ内に存在しないアンカだったため、文脈上これに対応すると考えられる「その他」（各種 FaaS プロダクトの一覧）へのリンクとした |
| `DNET_Apache.md` | 元 Wiki は「概要」「詳細」「参考」の見出しのみで本文が無い（書きかけ）ページ。位置付けが分かる 1 行と関連ページを補い、「詳細」は未記載である旨を明示した |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた
  （`DNET_ASPNETCoreInstallDeploy.md` / `DNET_DotNetCoreOnLinuxOverview.md` /
  `DNET_NginxHostASPNETCore.md` / `DNET_ASPNETCoreContainerSteps.md` /
  `DNET_ApacheVsNginx.md` / `DNET_Drawbridge.md` /
  `DNET_Serverless.md` / `DNET_FaaS.md`）。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_ASPNETCoreInstallDeploy.md` の CentOS / Ubuntu 各節、
  `DNET_ASPNETCoreContainerSteps.md` の「ソース」「解説」「Dockerファイル」、
  `DNET_ASPNETCoreContainerPolicy.md` の「プロジェクト構成」「appsettings.json」
  「docker-compose.yml」、`DNET_NginxHostASPNETCore.md` の「手順」）。
  なお `DNET_ASPNETCoreContainerPolicy.md` では、同ページ内から参照されていた
  参考の見出し「OSSコンソーシアム」を「OSSCコンソーシアム」と表記して一意にした。
  また元 Wiki では `ASP.NET Coreのインストールとデプロイ` の
  「Webサーバ上で動作させる。」と「WindowsのIIS上で動作させる。」の見出しに
  同じアンカ（`#z2a7b525`）が振られていた。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [ASP.NET Coreのデプロイ](MS_ASPNETCoreDeployment) /
  [.NET Coreのデプロイ](MS_DotNetCoreDeployment) /
  [ASP.NET CoreのWebサーバ](MS_ASPNETCoreWebServer) /
  [WSL上での.NET Core開発](MS_DotNetCoreOnWSL) /
  [Windows Subsystem for Linux](MS_WSL) /
  [Visual Studio Tools for Docker](MS_VSToolsForDocker) /
  [.NET CoreのDockerfile](MS_DotNetCoreDockerfile) /
  [.NET CoreのDockerコンテナ化](MS_DotNetCoreDockerization) /
  [コンテナのチェーン](MS_ContainerChain) /
  [SameSite属性の件](MS_SameSiteAttribute) /
  [Docker for Windowsのネットワーク設定](MS_DockerForWindowsNetwork) /
  [Azure Functions](MS_AzureFunctions) に張り替えた。

- Open 棟梁 Wiki（opentouryo.osscons.jp）への URL リンクは、
  移行先のファイル名（予約名 `OTR_DockerSupport.md`）に置き換えた
  （`DNET_ASPNETCoreContainerPolicy.md`）。

- 本フェーズの 10 ページが移行されたことにより、既存 20 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 34 箇所を Markdown リンクに張り替えた
  （`DNET_LinuxProcedures.md` / `DNET_DotNetCoreInstallDeploy.md` /
  `DNET_DotNetCoreOnLinux.md` / `DNET_nginx.md` / `DNET_Docker.md` /
  `DNET_GitHubAchievements.md` / `DNET_SaaSDesignPoints.md` /
  `DNET_WindowsOnLinux.md` / `DNET_Linux.md` / `DNET_mBaaS.md` /
  `DNET_Cloud.md` / `DNET_DataPipeline.md` / `DNET_React5thStep.md` /
  `MS_AzureAPIManagement.md` ほか）。

- 本フェーズで新たに予約したページは無し
  （参照先の `DNET_NginxInstall.md` / `DNET_NginxConfig.md` /
  `DNET_OpenShiftSecondStep.md` / `DNET_SQLServerOnLinux.md` /
  `DNET_Wine.md` / `DNET_APIGateway.md` / `OTR_DockerSupport.md` は
  いずれも TODO.md に登録済み）。

### フェーズ35（10ページ・添付3点）

配置先: `dotnetdevinfra/`

Linux / WSL / VM の環境セットアップ系 10 ページ
（WSL2・Azure 上の Ubuntu、開発環境セットアップ、vi、nc、パッケージ管理、プロキシ設定ほか）。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| WSL2 Ubuntu 24.04 LTS 2025/1/21 | [`DNET_WSL2Ubuntu2404LTS.md`](DNET_WSL2Ubuntu2404LTS) | `dotnetdevinfra/` | 2025-12-01 |
| Ubuntu 24.04 on Azure via Bastion 2025/2/27 | [`DNET_Ubuntu2404OnAzureBastion.md`](DNET_Ubuntu2404OnAzureBastion) | `dotnetdevinfra/` | 2025-07-12 |
| WindowsユーザがLinuxに乗り換える際に、知っておくとイイ情報集。 | [`DNET_LinuxForWindowsUsers.md`](DNET_LinuxForWindowsUsers) | `dotnetdevinfra/` | 2024-11-19 |
| VM起動後の開発環境のセットアップ（Windows） | [`DNET_DevEnvSetupWindows.md`](DNET_DevEnvSetupWindows) | `dotnetdevinfra/` | 2020-11-27 |
| VM起動後の開発環境のセットアップ（Linux） | [`DNET_DevEnvSetupLinux.md`](DNET_DevEnvSetupLinux) | `dotnetdevinfra/` | 2026-06-01 |
| vi | [`DNET_Vi.md`](DNET_Vi) | `dotnetdevinfra/` | 2024-11-19 |
| nc (netcat) コマンド | [`DNET_NcCommand.md`](DNET_NcCommand) | `dotnetdevinfra/` | 2021-09-28 |
| パッケージ管理システム | [`DNET_PackageManagementSystem.md`](DNET_PackageManagementSystem) | `dotnetdevinfra/` | 2020-07-15 |
| Linux OSの設計思想 | [`DNET_LinuxDesignPhilosophy.md`](DNET_LinuxDesignPhilosophy) | `dotnetdevinfra/` | 2021-02-19 |
| プロキシの設定方法 | [`DNET_ProxySettings.md`](DNET_ProxySettings) | `dotnetdevinfra/` | 2025-10-29 |

添付ファイル（3 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| VM起動後の開発環境のセットアップ（Linux） | 1.png | `DNET_DevEnvSetupLinux_1.png` |
| VM起動後の開発環境のセットアップ（Linux） | 2.png | `DNET_DevEnvSetupLinux_2.png` |
| VM起動後の開発環境のセットアップ（Linux） | 3.png | `DNET_DevEnvSetupLinux_3.png` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_WSL2Ubuntu2404LTS.md` | 「Jupiter」→「Jupyter」。「実体はただのフォルダらいし」→「らしい」。仮想環境名の表記が `.python3_venv` / `.python3-venv` / `python3_venv` で揺れていたため、実際に作成しているディレクトリ名 `.python3_venv` に統一 |
| `DNET_Ubuntu2404OnAzureBastion.md` | 「AzureC CLI」→「Azure CLI」。「SCSIコントローラ1二接続されているのがOSディスク」は直前の記述と矛盾し、かつ Azure VM では OS ディスクがコントローラ 0 に接続されるため「SCSIコントローラ0に接続されているのがOSディスク」に修正。`az vm disk attach` の `-g $AzureBastionRG` を、上に列挙された環境変数名に合わせて `-g $azureBastionRgName` に修正。マウント例の `/dev/sdc1` を前後の記述に合わせて `/dev/sdx1` に修正 |
| `DNET_LinuxForWindowsUsers.md` | 「ボリューム(volume group)」→「ボリューム・グループ(volume group)」。「シェルはシェルは自分自身をfork」の重複を除去 |
| `DNET_DevEnvSetupLinux.md` | 「接続からRDPを選択肢、」→「選択し、」。git config の 2 行目は `user.email` の設定であるのにコメントが「[任意のユーザ名]」だったため「[任意のメールアドレス]」に修正。docker-compose.yml のポート指定の全角コロン（`"5000：5000"`）を半角に修正。「確認（sodo無」→「sudo無」 |
| `DNET_Vi.md` | 置換の表の由来欄で `s` / `S` が「Replace の r」、`cw` / `cf` / `C` も「Replace の r」となっていたため、それぞれ「Substitute の s」「Change の c」に修正（`~` は特定の英単語に由来しないため「－」）。「編集操作」の「行1, 行2」「&,」を削除コマンド `:行1, 行2 d` / `&` に整えた。「ノーマル・モード」の説明中の「編集モード」はリンク先が「挿入モード」であるため統一 |
| `DNET_PackageManagementSystem.md` | 「アカウント管理（複数アカウントのグループ化の機能は持っている。」の閉じ括弧の欠落を補った |
| `DNET_LinuxDesignPhilosophy.md` | 見出し「展開が用意」→「展開が容易」 |
| `DNET_ProxySettings.md` | 「通常のプロシキ」→「通常のプロキシ」。「複数のキーチェーンがある。。」の句点の重複を除去。「ツール事の手順」→「ツール毎の手順」。`update-ca-certificates` の実行例の先頭に混入していた `text`（コード・ブロック言語名と思われる）を除去。APT の `sudo tee ... <<EOF` の例はヒアドキュメントの終端（`EOF`）が欠落していたため補った |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 元 Wiki の打ち消し線記法（`%%〜%%`）は Markdown の `~~〜~~` に、
  `&color(red){〜};` は太字に置き換えた
  （`DNET_WSL2Ubuntu2404LTS.md` / `DNET_DevEnvSetupWindows.md`）。

- 元 Wiki の縦方向セル結合（`|~|`）は GitHub の表では表現できないため
  「〃」に置き換えた（`DNET_Vi.md`）。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_WSL2Ubuntu2404LTS.md` の「準備」「設定」「インストール」「起動」、
  `DNET_DevEnvSetupLinux.md` の「手順」「参考」「初期設定」「RDS」、
  `DNET_LinuxForWindowsUsers.md` の「Windows」「Linux」「メモリ管理」、
  `DNET_PackageManagementSystem.md` の「NuGet」「npm」「Docker Hub」、
  `DNET_ProxySettings.md` の「認証プロキシ」）。

- 元 Wiki では LangFlow が [LangChain](DNET_LangChain) ページ内の節への
  リンクになっていたが、本 Wiki では [LangFlow](DNET_LangFlow) が
  独立したページとして移行済みのため、そちらへのリンクに変更した
  （`DNET_WSL2Ubuntu2404LTS.md`）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [WSL → WSL2](MS_WSLToWSL2) / [Azure Bastion](MS_AzureBastion) /
  [Windows OSの設計思想](MS_WindowsOSDesignPhilosophy) / [ファイルシステム](MS_FileSystem) /
  [仮想アドレス空間の確保のAPI](MS_VirtualAddressSpaceAPI) /
  [Windows Terminal](MS_WindowsTerminal) / [PowerShell Core](MS_PowerShellCore) /
  [Hyper-V](MS_HyperV) / [Windows Subsystem for Linux](MS_WSL) /
  [MySQL + Connector/NET](MS_MySQLConnectorNET) / [PostgreSQL + NpgSql](MS_PostgreSQLNpgsql) /
  [Oracle11gXE + ODP.NET Managed Driver](MS_Oracle11gXEODPNET) / [SQL Server](MS_SQLServer) /
  [IIS](MS_IIS) / [Visual Studio](MS_VisualStudio) / [MS_NuGetMSB3086](MS_NuGetMSB3086) /
  [ASP.NET Coreのデプロイ](MS_ASPNETCoreDeployment) /
  [ASP.NET Coreの分散キャッシュ](MS_ASPNETCoreDistributedCache) / [Azure CLI](MS_AzureCLI) /
  [Azure Kubernetes Service (AKS)](MS_AKS) / [Visual Studio Code](MS_VisualStudioCode) /
  [CSharp for Visual Studio Code](MS_CSharpForVSCode) /
  [Visual Studio Tools for Docker](MS_VSToolsForDocker) /
  [Windows 10のパッケージ・マネージャ](MS_WindowsPackageManager) / [NuGet](MS_NuGet) /
  [.NET言語](MS_DotNetLanguages) /
  [Windows 自動パラメタとチューニング](MS_WindowsAutoTuning) /
  [プロキシの設定方法](MS_ProxySettings) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 22 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 38 箇所を Markdown リンクに張り替えた
  （`DNET_Linux.md` / `DNET_LinuxBasics.md` / `DNET_LinuxBasicTopics.md` /
  `DNET_LinuxProcedures.md` / `DNET_TryLinux.md` / `DNET_Python.md` /
  `DNET_PythonFirstStep.md` / `DNET_OSSLLM.md` / `DNET_OpenAIAPI.md` /
  `DNET_LangFlow.md` / `DNET_LLMFT.md` / `DNET_Git.md` / `DNET_GithubUsage.md` /
  `DNET_DockerHub.md` / `DNET_npm.md` / `DNET_PySpark.md` /
  `DNET_SaaSDesignPoints.md` / `DNET_ApacheKafka.md` /
  `DNET_ContainerStandards.md` / `MS_DotNetForApacheSparkTutorial.md` ほか）。

- 本フェーズで新たに予約したページは無し
  （参照先の `DNET_LinuxDesktopEnv.md` / `DNET_Nano.md` /
  `DNET_UnattendedUpgrades.md` / `DNET_ClamAV.md` / `DNET_EnvVarSettings.md` /
  `DNET_RDBMSDockerCompose.md` / `DNET_NoSQLDockerCompose.md` は
  いずれも TODO.md に登録済み）。

### フェーズ36（10ページ・添付1点）

配置先: `dotnetdevinfra/`

スマホ（Android / iOS）の開発・デバッグ・デプロイ系と、
その周辺（Xcode、Firebase、Sign in with Apple、Cordova の config.xml、専用端末化）10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Android開発 | [`DNET_AndroidDevelopment.md`](DNET_AndroidDevelopment) | `dotnetdevinfra/` | 2020-04-01 |
| Androidのデプロイ | [`DNET_AndroidDeployment.md`](DNET_AndroidDeployment) | `dotnetdevinfra/` | 2021-03-30 |
| iOS開発 | [`DNET_iOSDevelopment.md`](DNET_iOSDevelopment) | `dotnetdevinfra/` | 2020-02-26 |
| iOSのデバッグ | [`DNET_iOSDebugging.md`](DNET_iOSDebugging) | `dotnetdevinfra/` | 2021-03-30 |
| iOSのデプロイ | [`DNET_iOSDeployment.md`](DNET_iOSDeployment) | `dotnetdevinfra/` | 2020-10-22 |
| Xcode | [`DNET_Xcode.md`](DNET_Xcode) | `dotnetdevinfra/` | 2020-02-21 |
| Firebase | [`DNET_Firebase.md`](DNET_Firebase) | `dotnetdevinfra/` | 2021-09-29 |
| Sign in with Apple | [`DNET_SignInWithApple.md`](DNET_SignInWithApple) | `dotnetdevinfra/` | 2019-08-28 |
| Cordova - config.xml | [`DNET_CordovaConfigXml.md`](DNET_CordovaConfigXml) | `dotnetdevinfra/` | 2021-05-27 |
| 専用端末化 | [`DNET_KioskMode.md`](DNET_KioskMode) | `dotnetdevinfra/` | 2020-03-12 |

添付ファイル（1 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| Sign in with Apple | AppleID.png | `DNET_SignInWithApple_1.png` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_AndroidDevelopment.md` | 「HAXMA installer」→「HAXM installer」（Intel HAXM のインストーラ） |
| `DNET_AndroidDeployment.md` | Google Play の配信形式が APK から Android App Bundle（AAB）へ、署名が Play App Signing へ移行している点、および「提供元不明のアプリ」の一括設定が Android 8.0 で廃止されインストール元アプリごとの許可に変更されている点を補足 |
| `DNET_iOSDeployment.md` | サイドローディングの方法が Debug / AdHoc / In-House の 3 つ挙げられているのに「の2つの方法がある。」となっていたため「の3つの方法がある。」に修正。In-House の前提の「配布用 証明書（）」は括弧内が空だったためサマリ表に合わせて「（In House and Ad Hoc）」とした。「外部機器ｍ，MBaaS」→「外部機器、MBaaS」。配布用 Provisioning Profile の作成手順で Apple Developer Enterprise Program の選択が「[Development]->[Distribution]->…」となっていたが、直前の記述と同様に「[Distribution]->…」の誤記と判断して修正。あわせて、現在は Member Center が Apple Developer サイトに統合され、配布方法も App Store Connect / TestFlight・Ad Hoc・Enterprise・Custom Apps の整理になっている旨を補足 |
| `DNET_Firebase.md` | 「passowrd認証」→「password認証」。Crash Reporting が Crashlytics に統合され、Dynamic Links も終了告知済みである旨を補足。`[[iOS (FCM)]]` はリンク先のページが元 Wiki 側に存在しない（リンク切れ）ためプレーン・テキストとした |
| `DNET_SignInWithApple.md` | 「Apple IDこのApple IDによる外部ログイン」の重複を除去。「メールボックの実態はなく」→「メールボックスの実態はなく」。見出し「各種パラメタ、」の末尾の読点を除去 |
| `DNET_CordovaConfigXml.md` | iOS の Platform 構成の表で項番が `%` になっていた FadeSplashScreen の行を「5」に修正。同表の BackupWebStorage の説明末尾にあった「デフォルトはfalse（自動再生を許可しない）。」は直前行からの混入と判断して除去（既定値は `cloud`） |
| `DNET_KioskMode.md` | iOS の「Single App Mode」（MDM / Apple Configurator で監視モードの端末に適用）と「アクセスガイド」（単体端末で使える機能）は別機能である旨を補足 |
| `DNET_Xcode.md` | 元 Wiki は各節が「...。」のみの書きかけページ。位置付けが分かる 1 行と参考リンクを補い、未記載である旨を明示 |
| `DNET_iOSDebugging.md` | 元 Wiki は「概要」と「エミュレータ」の冒頭以外が見出しのみの書きかけページ。本文の無い見出しは箇条書きにまとめ、その旨を明示 |
| `DNET_iOSDevelopment.md` | 「環境設定等」は元 Wiki でも見出しのみで本文が無い |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 元 Wiki の縦方向セル結合（`|~|`）は GitHub の表では表現できないため「〃」に、
  `&br;` は `<br>` に、`&color(red){〜};` は太字に置き換えた
  （`DNET_iOSDeployment.md` / `DNET_CordovaConfigXml.md`）。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_iOSDeployment.md` の「前提」「デプロイ方法」「アーカイブ」「取得」「登録」
  「作成」「PCに登録」「開発用」「配布用」ほか、
  `DNET_AndroidDeployment.md` の「概要」「(例)」、
  `DNET_CordovaConfigXml.md` の「Android」「iOS」「参考」「Androidの場合」「iOSの場合」）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [PKCS](MS_PKCS) / [ClickOnce](MS_ClickOnce) /
  [認証基盤](MS_AuthenticationInfrastructure) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 17 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 33 箇所を Markdown リンクに張り替えた
  （`DNET_Android.md` / `DNET_AndroidDebugging.md` / `DNET_AndroidFCM.md` /
  `DNET_AndroidStudio.md` / `DNET_iOS.md` / `DNET_iOSAPNs.md` /
  `DNET_Cordova.md` / `DNET_Flutter.md` / `DNET_IDE.md` / `DNET_WebView.md` /
  `DNET_mBaaS.md` / `DNET_Cloud.md` / `DNET_SmartphoneNative.md` /
  `DNET_SaaSDesignPoints.md` ほか）。

- 本フェーズで新たに参照された 3 ページ（「ReactNative - ビルドとデプロイ」
  「iOSの実機」「iOSのエミュレータ」）を TODO.md に予約した。

### フェーズ37（10ページ・添付2点）

配置先: `dotnetdevinfra/`

Linux 周辺（nginx のインストール／設定、デスクトップ環境、nano、環境変数、
ウィルス対策・自動更新、Wine、SQL Server on Linux）と、Git GUI ツールの SourceTree の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| nginxのインストール | [`DNET_NginxInstall.md`](DNET_NginxInstall) | `dotnetdevinfra/` | 2018-04-27 |
| nginxの設定 | [`DNET_NginxConfig.md`](DNET_NginxConfig) | `dotnetdevinfra/` | 2020-10-27 |
| Linuxのデスクトップ環境 | [`DNET_LinuxDesktopEnv.md`](DNET_LinuxDesktopEnv) | `dotnetdevinfra/` | 2025-07-12 |
| nano | [`DNET_Nano.md`](DNET_Nano) | `dotnetdevinfra/` | 2024-11-19 |
| 環境変数の設定方法 | [`DNET_EnvVarSettings.md`](DNET_EnvVarSettings) | `dotnetdevinfra/` | 2025-07-21 |
| ClamAV | [`DNET_ClamAV.md`](DNET_ClamAV) | `dotnetdevinfra/` | 2025-07-11 |
| UnattendedUpgrades | [`DNET_UnattendedUpgrades.md`](DNET_UnattendedUpgrades) | `dotnetdevinfra/` | 2025-07-11 |
| Wine | [`DNET_Wine.md`](DNET_Wine) | `dotnetdevinfra/` | 2020-02-28 |
| SQL Server on Linux | [`DNET_SQLServerOnLinux.md`](DNET_SQLServerOnLinux) | `dotnetdevinfra/` | 2020-03-16 |
| SourceTree | [`DNET_SourceTree.md`](DNET_SourceTree) | `dotnetdevinfra/` | 2025-05-23 |

添付ファイル（2 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| nginxのインストール | ubuntu_nginx_install.png | `DNET_NginxInstall_1.png` |
| nginxのインストール | ubuntu_nginx_check.png | `DNET_NginxInstall_2.png` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_NginxInstall.md` | プロキシ設定の例が `http://ユーザID:パスワード@http://プロキシ:ポート` と `http://` が重複していたため修正。空だった「概要」に位置付けの 1 行を補った。あわせて `apt-key` が Ubuntu 22.04 以降で非推奨であること、`xenial`（16.04）がサポート終了していることを補足 |
| `DNET_LinuxDesktopEnv.md` | KDE の「GUIルールキットにQtを採用」→「GUIツールキット」。Budgie の「開発を続けてられてきた」→「開発を続けられてきた」 |
| `DNET_Nano.md` | 「GUI時代の仕様を寄せたnano」→「GUI時代の仕様に寄せたnano」 |
| `DNET_EnvVarSettings.md` | 概要の「Linux環境で環境を設定する方法。」は主題から「環境変数を設定する方法。」の脱字と判断して修正。HTML 実体参照（`&#126;`）のチルダを `~` に戻した。「読み込み順番」は、bash のログインシェルでは `~/.bash_profile` / `~/.bash_login` / `~/.profile` のいずれか 1 つだけが読み込まれること、`~/.bashrc` はそこから明示的に呼ばれた場合に読み込まれること、`/etc/bashrc`（Debian/Ubuntu では `/etc/bash.bashrc`）は対話的な非ログインシェルで `~/.bashrc` より先に読まれることを補足 |
| `DNET_ClamAV.md` | 「だたし、Linux＋OSS」→「ただし」。見出し「clamdcan」→「clamdscan」（本文のコマンドも `clamdscan`） |
| `DNET_SQLServerOnLinux.md` | SQL Server 2019 以降、Linux 版のプロセス分離が Drawbridge ベースの SQLPAL から Linux ネイティブ寄りの実装へ置き換えられている旨を補足 |
| `DNET_SourceTree.md` | 元 Wiki は「概要」以外が見出しのみの書きかけページ。本文の無い見出しは箇条書きにまとめ、空だった「参考」に公式サイトへのリンクを補った |
| `DNET_UnattendedUpgrades.md` | 元 Wiki に「参考」節が無かったため、Debian Wiki / Ubuntu Server ドキュメントへのリンクを補った |
| `DNET_NginxConfig.md` | 本文の無い見出し（「include」）は、未記載である旨を明示した |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所
  （`DNET_NginxInstall.md` の「CentOSのインストール」「Ubuntuのインストール」、
  `DNET_Wine.md` の「Drawbridge」）は、GitHub Wiki では見出しからアンカが
  生成されるため、箇条書きにまとめた。

- 元 Wiki で HTML 実体参照で書かれていた語（`Source&#84;ree`）は、
  PukiWiki のページ内リンク自動生成を避けるための記法と思われるため、
  通常の文字列に戻した。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_NginxConfig.md` の「編集方法」、`DNET_ClamAV.md` の「インストール」、
  `DNET_LinuxDesktopEnv.md` の「設定手順」「その他」）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [Microsoft Office](MS_MicrosoftOffice) / [SQL Server](MS_SQLServer) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 18 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 33 箇所を Markdown リンクに張り替えた
  （`DNET_nginx.md` / `DNET_ASPNETCoreInstallDeploy.md` /
  `DNET_NginxHostASPNETCore.md` / `DNET_LinuxProcedures.md` /
  `DNET_LinuxBasics.md` / `DNET_LinuxForWindowsUsers.md` / `DNET_Vi.md` /
  `DNET_DevEnvSetupLinux.md` / `DNET_WSL2Ubuntu2404LTS.md` /
  `DNET_Ubuntu2404OnAzureBastion.md` / `DNET_ProxySettings.md` /
  `DNET_GitGUITools.md` / `DNET_WindowsOnLinux.md` / `DNET_Drawbridge.md` ほか）。

- 本フェーズで新たに予約したページは無し
  （参照先の `DNET_CentOSInstall.md` / `DNET_UbuntuInstall.md` /
  `DNET_GTKPlus.md` / `DNET_AntiVirus.md` は
  いずれも TODO.md に登録済み）。

### フェーズ38（10ページ・添付なし）

配置先: `dotnetdevinfra/`

NoSQL の類型（KVS / 列指向 / ドキュメント指向 / 時系列）と Cassandra、
データレイク系（Apache Hudi / Delta Lake）、
コンテナ関連（OpenShift セカンド・ステップ、RDBMS / NoSQL の Docker コンポーズ化）の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| OpenShiftセカンド・ステップ | [`DNET_OpenShiftSecondStep.md`](DNET_OpenShiftSecondStep) | `dotnetdevinfra/` | 2020-01-30 |
| 各種RDBMSをDockerコンポーズ化する。 | [`DNET_RDBMSDockerCompose.md`](DNET_RDBMSDockerCompose) | `dotnetdevinfra/` | 2020-12-15 |
| 各種NoSQLをDockerコンポーズ化する。 | [`DNET_NoSQLDockerCompose.md`](DNET_NoSQLDockerCompose) | `dotnetdevinfra/` | 2020-04-27 |
| Cassandra | [`DNET_Cassandra.md`](DNET_Cassandra) | `dotnetdevinfra/` | 2020-04-07 |
| NoSQL - 列（カラム）指向型 | [`DNET_NoSQLColumn.md`](DNET_NoSQLColumn) | `dotnetdevinfra/` | 2020-09-19 |
| NoSQL - KVS型 | [`DNET_NoSQLKVS.md`](DNET_NoSQLKVS) | `dotnetdevinfra/` | 2020-09-19 |
| NoSQL - ドキュメント指向型 | [`DNET_NoSQLDocument.md`](DNET_NoSQLDocument) | `dotnetdevinfra/` | 2020-09-05 |
| NoSQL - 時系列型 | [`DNET_NoSQLTimeSeries.md`](DNET_NoSQLTimeSeries) | `dotnetdevinfra/` | 2021-05-07 |
| Apache Hudi | [`DNET_ApacheHudi.md`](DNET_ApacheHudi) | `dotnetdevinfra/` | 2020-09-19 |
| Delta Lake | [`DNET_DeltaLake.md`](DNET_DeltaLake) | `dotnetdevinfra/` | 2020-11-29 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_OpenShiftSecondStep.md` | 環境変数の一覧の `DOTNET_CONFIGURATION` の説明が「デバッグモード（Release）/リリースモード（Debug）」と入れ替わっていたため「リリースモード（Release）/デバッグモード（Debug）」に修正 |
| `DNET_NoSQLColumn.md` | 「集計が行われるもの対して有用。」→「ものに対して有用。」。Publickey の記事タイトルの先頭 1 文字が欠落していた 2 件（「ンメモリデータベースで…」「ラム型データベースはなぜ…」）を「イン…」「カラム…」に補った |
| `DNET_DeltaLake.md` | 元 Wiki は「概要」「詳細」が空だったため、位置付けが分かる 1 行を補い、「詳細」は未記載である旨を明示 |
| `DNET_NoSQLTimeSeries.md` | 「特徴」「用例」は元 Wiki でも見出しのみで本文が無いため、未記載である旨を明示 |
| `DNET_NoSQLKVS.md` | 「用例（KVSイネーブラ型）」は元 Wiki でも見出しのみで本文が無い |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_OpenShiftSecondStep.md` の「概要」「テンプレートからデプロイする。」
  「Image Streams + GitソースURIからデプロイする。」、
  `DNET_RDBMSDockerCompose.md` の「構築」「実行」「参考」「MySQL」「PostgreSQL」「SQL Server」、
  `DNET_NoSQLColumn.md` / `DNET_NoSQLKVS.md` の「特徴」「用例」「プロダクト」
  「アーキテクチャ」）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [ASP.NET Coreの開発](MS_ASPNETCoreDevelopment) /
  [Microsoft Azure IoT](MS_AzureIoT) /
  [Azure Databricks](MS_AzureDatabricks) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 15 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 26 箇所を Markdown リンクに張り替えた
  （`DNET_NoSQL.md` / `DNET_ApacheHBase.md` / `DNET_ApacheKudu.md` /
  `DNET_Elasticsearch.md` / `DNET_MachineLearning.md` / `DNET_OpenShift.md` /
  `DNET_DockerCompose.md` / `DNET_DevEnvSetupWindows.md` /
  `DNET_DotNetCoreInstallDeploy.md` / `DNET_ASPNETCoreInstallDeploy.md` /
  `DNET_DistributedProcessing.md` / `DNET_LangFlow.md` /
  `DNET_RNNEncoderDecoder.md` / `MS_AzureTimeSeriesInsights.md` ほか）。
  この張り替えにより `DNET_NoSQL.md` の見出しテキスト（したがってアンカ）も
  変化したが、当該アンカを指す参照は無いことをアンカ検証で確認済み。

- 本フェーズで新たに参照された 2 ページ（「OracleをDockerコンポーズ化する。」
  「Redis Cache」）を TODO.md に予約した。

### フェーズ39（10ページ・添付1点）

配置先: `dotnetdevinfra/`

IoT / 電子工作系 10 ページ（電子工作、Raspberry Pi / Raspbian、Arduino、
エッジ・コンピューティング、デバイス認証、Node-RED、MiNiFi、QRコード）。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 電子工作 | [`DNET_Electronics.md`](DNET_Electronics) | `dotnetdevinfra/` | 2021-06-24 |
| Raspberry Pi | [`DNET_RaspberryPi.md`](DNET_RaspberryPi) | `dotnetdevinfra/` | 2021-05-01 |
| Rasbian | [`DNET_Raspbian.md`](DNET_Raspbian) | `dotnetdevinfra/` | 2021-05-01 |
| Arduino Wiring sketches | [`DNET_ArduinoWiringSketches.md`](DNET_ArduinoWiringSketches) | `dotnetdevinfra/` | 2017-07-14 |
| IoT Edge Computing | [`DNET_IoTEdgeComputing.md`](DNET_IoTEdgeComputing) | `dotnetdevinfra/` | 2021-05-09 |
| IoTデバイスの認証 | [`DNET_IoTDeviceAuthentication.md`](DNET_IoTDeviceAuthentication) | `dotnetdevinfra/` | 2021-07-14 |
| Apple Pi | [`DNET_ApplePi.md`](DNET_ApplePi) | `dotnetdevinfra/` | 2021-09-06 |
| Node-RED | [`DNET_NodeRED.md`](DNET_NodeRED) | `dotnetdevinfra/` | 2021-10-03 |
| MiNiFi | [`DNET_MiNiFi.md`](DNET_MiNiFi) | `dotnetdevinfra/` | 2020-11-17 |
| QRコード | [`DNET_QRCode.md`](DNET_QRCode) | `dotnetdevinfra/` | 2022-06-02 |

添付ファイル（1 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| QRコード | QrCode.zip | `DNET_QRCode_QrCode.zip` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_Electronics.md` | ダイオードの「特性」で「逆方向（のI-V）特性」が 2 回連続していたが、1 つ目は順方向電圧（VF）の説明であるため「順方向（のI-V）特性」に修正。ツェナーダイオードの「降伏電圧がを低くなるように」→「降伏電圧が低くなるように」。オームの法則の式の `I` の説明が「電気抵抗」になっていたため「電流」に修正。合成抵抗の式が同じ抵抗を 2 回参照し、かつ並列側の括弧が正しくなかったため「抵抗1 + 抵抗2 = 直列接続の合成抵抗」「1 / ( ( 1 / 抵抗1 ) + ( 1 / 抵抗2 ) ) = 並列接続の合成抵抗」に修正。AQM0802 の初期化手順の「26.3μmsec以上待機」→「26.3μsec以上待機」 |
| `DNET_Raspbian.md` | 「autostart」の説明にあった `[[Raspbian Buster#hcef2f3f]]` は `>` を欠いた記法で、リンク先の「Raspbian Buster」というページも元 Wiki 側に存在しない。アンカ `#hcef2f3f` は本ページの「Buster」の見出しであるため、同ページ内の Buster へのリンクとした |
| `DNET_ArduinoWiringSketches.md` | 「実行可能なプログラムを作るために2つの関数しか定義する。」→「2つの関数しか定義しない。」 |
| `DNET_ApplePi.md` | 配線表の赤外線LEDのポートが「GPIO1 3」と分かれていたため「GPIO 13」に修正 |
| `DNET_QRCode.md` | `[[ZXing>#s7a7537c]]` は同ページ内に存在しないアンカを指していたため、実在する ZXing の節へのリンクとした |

#### 移行メモ

- 元 Wiki の `[[IoT]]` は、リンク解決の優先順ではマイクロソフト系技術情報 Wiki 側の
  同名ページになるが、本フェーズのページはいずれも開発基盤部会 Wiki 側であるため、
  [IoT](DNET_IoT) にリンクした。同様に `DNET_NodeRED.md` の `[[JavaScript]]` も
  [JavaScript](DNET_JavaScript) にリンクした。

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 元 Wiki の横方向セル結合（`|>|`）は GitHub の表では表現できないため、
  `DNET_Electronics.md` の BME280 の仕様表は「# / 項目 / 値」の 3 列に整理した。
  モーターの表は先頭列・末尾列のヘッダが空欄だったため「種類」「説明」を補った。
  縦方向セル結合（`|~|`）は「〃」に、`&br;` は `<br>` に、
  打ち消し線（`%%〜%%`）は `~~〜~~` に置き換えた。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_RaspberryPi.md` / `DNET_Raspbian.md` の「参考」「OSイメージ」、
  `DNET_ArduinoWiringSketches.md` の「Arduino」「Wiring」、
  `DNET_IoTDeviceAuthentication.md` の「クライアント証明書」「IDベース暗号」、
  `DNET_IoTEdgeComputing.md` の「N某社」「H某社」、
  `DNET_NodeRED.md` の「ローカル」「その他」「参考」「Node-RED」、
  `DNET_QRCode.md` の「Native」「Web」）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [Windows 10 IoT Core](MS_Windows10IoTCore) /
  [.NET Core On Rasbian](MS_DotNetCoreOnRaspbian) /
  [Mono On Rasbian](MS_MonoOnRaspbian) / [.NET On Rasbian](MS_DotNetOnRaspbian) /
  [PuTTY](MS_PuTTY) / [SSH](MS_SSH) /
  [OAuth 2.0 Device Flow](MS_OAuthDeviceFlow) /
  [Microsoft Azure IoT](MS_AzureIoT) / [Azure IoT Hub](MS_AzureIoTHub) /
  [Azure Event Hubs](MS_AzureEventHubs) / [Azureのストレージ](MS_AzureStorage) /
  [IoT関連の通信プロトコル](MS_IoTCommunicationProtocols) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 17 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 37 箇所を Markdown リンクに張り替えた
  （`DNET_IoT.md` / `DNET_OSS.md` / `DNET_EAIETL.md` / `DNET_ApacheNiFi.md` /
  `DNET_DataPipeline.md` / `DNET_DXPoints.md` / `DNET_Kompose.md` /
  `DNET_KubernetesSetup.md` / `DNET_LinuxDistributions.md` /
  `DNET_SaaSDesignPoints.md` / `DNET_TensorFlowKeras.md` /
  `MS_IoT.md` / `MS_DotNetMicroFramework.md` /
  `MS_ASPNETCoreIdentity.md` ほか）。

- 本フェーズで新たに参照された 6 ページ（「LattePanda」「Docker On Rasbian」
  「Sense HAT」「Wio」「高度午前 - コンピューター・システム - コンピュータ」
  「SORACOM」）を TODO.md に予約した。

### フェーズ40（10ページ・添付99点）

配置先: `dotnetdevinfra/`

Linux のインストール手順（VirtualBox 上の Ubuntu / CentOS）、OpenShift ファースト・ステップ、
Raspbian 上の Docker / Node-RED、電子工作のハードウェア（Wio / LattePanda / Sense HAT）ほか 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Ubuntuのインストール | [`DNET_UbuntuInstall.md`](DNET_UbuntuInstall) | `dotnetdevinfra/` | 2018-05-22 |
| CentOSのインストール | [`DNET_CentOSInstall.md`](DNET_CentOSInstall) | `dotnetdevinfra/` | 2020-10-13 |
| OpenShiftファースト・ステップ | [`DNET_OpenShiftFirstStep.md`](DNET_OpenShiftFirstStep) | `dotnetdevinfra/` | 2021-06-16 |
| AntiVirus | [`DNET_AntiVirus.md`](DNET_AntiVirus) | `dotnetdevinfra/` | 2018-05-22 |
| Docker On Rasbian | [`DNET_DockerOnRaspbian.md`](DNET_DockerOnRaspbian) | `dotnetdevinfra/` | 2022-09-12 |
| Node-RED On Rasbian | [`DNET_NodeREDOnRaspbian.md`](DNET_NodeREDOnRaspbian) | `dotnetdevinfra/` | 2022-09-12 |
| Kitematic | [`DNET_Kitematic.md`](DNET_Kitematic) | `dotnetdevinfra/` | 2019-10-17 |
| Wio | [`DNET_Wio.md`](DNET_Wio) | `dotnetdevinfra/` | 2021-04-28 |
| LattePanda | [`DNET_LattePanda.md`](DNET_LattePanda) | `dotnetdevinfra/` | 2017-07-14 |
| Sense HAT | [`DNET_SenseHAT.md`](DNET_SenseHAT) | `dotnetdevinfra/` | 2020-10-09 |

添付ファイル（99 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| Ubuntuのインストール | 1.png 〜 48.png（本文から参照される 40 点） | `DNET_UbuntuInstall_1.png` 〜 `DNET_UbuntuInstall_40.png` |
| CentOSのインストール | 1.png 〜 53.png（49 点） | `DNET_CentOSInstall_1.png` 〜 `DNET_CentOSInstall_49.png` |
| OpenShiftファースト・ステップ | 1.png 〜 10.png（10 点） | `DNET_OpenShiftFirstStep_1.png` 〜 `DNET_OpenShiftFirstStep_10.png` |

※ 添付画像は本文中に現れる順で `_1` から連番を振り直した
（見出し・代替テキストの番号は元 Wiki の手順番号のまま）。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_UbuntuInstall.md` | 「Ubentu Serverをインストール」→「Ubuntu Server」。手順47 の `/etc/network/interface` → `/etc/network/interfaces`、手順48 の `/etc/host.allow` → `/etc/hosts.allow`。手順47 の IP `192.16.56.100` は前後の記述（`192.168.56.0/24`）から `192.168.56.100` の誤記と判断して修正。コメント `# secondory` → `# secondary`。`lshw –class` / `shutdown –r now` の全角ダッシュを半角ハイフンに修正。`# PermitRootLogin no` はコメント化されていて設定として機能しないため `PermitRootLogin no` とした。手順48 の画像参照は行頭に半角空白が入っており元 Wiki 上で画像として展開されていなかったが、手順48 の図であるため画像として配置した |
| `DNET_CentOSInstall.md` | 手順28 の閉じ括弧のみの「日本語」を選択し → 開き括弧を補った。手順35 のカーネル名「3.10.0-693.e17.x86_64」→「…el7…」。手順37 の「nutuiで」→「nmtuiで」。手順40・42・43 の「IPv4 CONFIGRATION」→「IPv4 CONFIGURATION」、2 行目は IPv6 の項目のため「IPv6 CONFIGURATION：Ignore」。手順44 の「ENterキー」→「Enterキー」。`# PermitRootLogin no` を `PermitRootLogin no` に、再起動対象を CentOS 7 の実ユニット名 `sshd` に修正。元 Wiki の手順43 には図が置かれていなかったが、ページに添付されている `43.png` は手順43 の図であるため当該箇所に配置した。手順54・56 は手順52 と同じ図の再掲だったため、重複配置を避けて手順52 への参照とした。`[[CentOSの構築]]` はリンク先が元 Wiki 側に存在しない（リンク切れ）ためプレーン・テキストとした |
| `DNET_OpenShiftFirstStep.md` | 「"jboss-eap70-opensshift"」→「"jboss-eap70-openshift"」。`oc login … –insecure-skip-tls-verify=true` / `oc new-app … –p GIT_URI=…` の全角ダッシュを半角ハイフンに修正 |
| `DNET_NodeREDOnRaspbian.md` | Dockerfile の `RUN npm node-red-node-pi-gpiod` はサブコマンドが欠落していたため `RUN npm install node-red-node-pi-gpiod` とした |
| `DNET_Kitematic.md` | Kitematic は Docker Desktop から切り離され現在はアーカイブ扱い（開発終了）である旨を補足 |
| `DNET_AntiVirus.md` | 「一覧」は元 Wiki では本文の無い見出しの並びだったため箇条書きにまとめた |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- `DNET_OpenShiftFirstStep.md` では、元 Wiki が `oc` コマンドや用語
  （プロジェクト / サービス / テンプレート / ポッド）に逐一
  [OpenShift](DNET_OpenShift) / [Kubernetes](DNET_Kubernetes) のページ内アンカへの
  リンクを張っていたが、GitHub Wiki では再現できないため、
  「演習」の冒頭にまとめて参照を置き、本文中はプレーン・テキストとした。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_DockerOnRaspbian.md` の「インストール」「最新化」「自動起動」「その他」、
  `DNET_OpenShiftFirstStep.md` の「プロジェクトのビルド」「エンドポイントにアクセス」）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [.NET On Rasbian](MS_DotNetOnRaspbian) /
  [.NET Core On Rasbian](MS_DotNetCoreOnRaspbian) /
  [Windows Subsystem for Linux](MS_WSL) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 10 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 26 箇所を Markdown リンクに張り替えた
  （`DNET_LinuxProcedures.md` / `DNET_NginxInstall.md` / `DNET_ClamAV.md` /
  `DNET_Docker.md` / `DNET_Raspbian.md` / `DNET_Electronics.md` /
  `DNET_IoT.md` / `DNET_NodeRED.md` / `DNET_OpenShift.md` /
  `DNET_OpenShiftSecondStep.md`）。

- 本フェーズで新たに参照された 3 ページ（「Wio Node」「Wio LTE」「Wio Terminal」）を
  TODO.md に予約した。

- あわせて、同一の元ページに対して 2 通りの予約ファイル名が残っていた 3 件を整理した
  （「人工知能（AI）」`DNET_AI.md` → 移行済みの [人工知能（AI）](DNET_ArtificialIntelligence)、
  「VM起動後の開発環境のセットアップ（Linux）」`DNET_VMSetupLinux.md` →
  [VM起動後の開発環境のセットアップ（Linux）](DNET_DevEnvSetupLinux)、
  「VM起動後の開発環境のセットアップ（Windows）」`DNET_VMSetupWindows.md` →
  [VM起動後の開発環境のセットアップ（Windows）](DNET_DevEnvSetupWindows)）。
  参照元 6 箇所を実リンクに張り替え、TODO.md の重複行 3 行を削除した。

### フェーズ41（10ページ・添付なし）

配置先: `dotnetdevinfra/`

データストア系（MongoDB / Redis / Oracle のコンテナ化、NoSQL のグラフ型、
Apache Flume / Drill）と、ストレージ・API Gateway・CDN・構築の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| MongoDB | [`DNET_MongoDB.md`](DNET_MongoDB) | `dotnetdevinfra/` | 2020-07-15 |
| Redis Cache | [`DNET_RedisCache.md`](DNET_RedisCache) | `dotnetdevinfra/` | 2020-07-15 |
| OracleをDockerコンポーズ化する。 | [`DNET_OracleDockerCompose.md`](DNET_OracleDockerCompose) | `dotnetdevinfra/` | 2020-12-16 |
| ストレージ | [`DNET_Storage.md`](DNET_Storage) | `dotnetdevinfra/` | 2019-05-18 |
| Apache Flume | [`DNET_ApacheFlume.md`](DNET_ApacheFlume) | `dotnetdevinfra/` | 2020-11-29 |
| Apache Drill | [`DNET_ApacheDrill.md`](DNET_ApacheDrill) | `dotnetdevinfra/` | 2020-10-27 |
| NoSQL - グラフ型 | [`DNET_NoSQLGraph.md`](DNET_NoSQLGraph) | `dotnetdevinfra/` | 2020-09-28 |
| API Gateway | [`DNET_APIGateway.md`](DNET_APIGateway) | `dotnetdevinfra/` | 2021-06-11 |
| CDN（Content Delivery Network） | [`DNET_CDN.md`](DNET_CDN) | `dotnetdevinfra/` | 2021-04-02 |
| 構築 | [`DNET_ServiceConstruction.md`](DNET_ServiceConstruction) | `dotnetdevinfra/` | 2020-03-16 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_MongoDB.md` | `set PATH=...` の例で閉じ二重引用符が欠落していたため補った |
| `DNET_RedisCache.md` | 「CLIツールが標準で付属のしているので」→「標準で付属しているので」。`redis-cli.exe` のパス先頭に混入していた不可視文字（U+202A）を除去 |
| `DNET_OracleDockerCompose.md` | 「Git Bushを起動」→「Git Bashを起動」（概要では「Git Bash」と表記） |
| `DNET_ApacheFlume.md` | 戻るの並びの「Logsatsh」→「Logstash」 |
| `DNET_APIGateway.md` | 「★の数が多いモノをビックアップ。」→「ピックアップ。」 |
| `DNET_CDN.md` | さくらのナレッジの連載で「第5回」が 2 つ並んでいたため後者を「第6回」に修正 |
| `DNET_ServiceConstruction.md` | 元 Wiki の「概要」は空だったため位置付けの 1 行を補った。`[[Apacheのインストール]]` はリンク先が元 Wiki 側に存在しない（リンク切れ）ためプレーン・テキストとした |
| `DNET_Storage.md` / `DNET_NoSQLGraph.md` | 本文の無い見出しは、その旨を明示するか箇条書きにまとめた |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_MongoDB.md` / `DNET_RedisCache.md` の「実行」「参考」）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [Visual Studio Tools for Docker](MS_VSToolsForDocker) /
  [Oracle11gXE + ODP.NET Managed Driver](MS_Oracle11gXEODPNET) /
  [XML](MS_XML) / [JSON](MS_JSON) / [RPC](MS_RPC) / [REST](MS_REST) / [gRPC](MS_gRPC) /
  [Azure API Management](MS_AzureAPIManagement) /
  [HTTP/2について調べてみた。](MS_HTTP2) / [AzureのCDN](MS_AzureCDN) /
  [キャッシュ・コントロールのHTTPヘッダ](MS_HTTPCacheControlHeaders) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 20 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 26 箇所を Markdown リンクに張り替えた
  （`DNET_NoSQL.md` / `DNET_NoSQLDocument.md` / `DNET_NoSQLKVS.md` /
  `DNET_NoSQLDockerCompose.md` / `DNET_RDBMSDockerCompose.md` /
  `DNET_ApacheNiFi.md` / `DNET_ApacheKafka.md` / `DNET_DistributedProcessing.md` /
  `DNET_DistributedProcessingCollect.md` / `DNET_SparkStreaming.md` /
  `DNET_BigData.md` / `DNET_Hadoop.md` / `DNET_FaaS.md` / `DNET_Serverless.md` /
  `DNET_SaaSDesignPoints.md` / `DNET_Service.md` /
  `DNET_CloudAutomationTools.md` / `MS_CDN.md` ほか）。
  あわせて `DNET_ApacheNiFi.md` の移行メモにあった「予約ファイル名で示し
  TODO.md に登録した」という記述を、実リンクに張り替えた旨に更新した。

- 本フェーズで新たに参照された 1 ページ（「Kong」）を TODO.md に予約した。

### フェーズ42（10ページ・添付なし）

配置先: `dotnetdevinfra/`

IDE / ツールキット（Eclipse / IntelliJ IDEA / AppCode / GTK+）、ライブラリ
（OpenCV / PyTorch）、設計まわりの読み物（オレオレ・フレームワーク / なんとか原則 /
クリーン・アーキテクチャ / 技術的負債）の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Eclipse | [`DNET_Eclipse.md`](DNET_Eclipse) | `dotnetdevinfra/` | 2020-05-04 |
| IntelliJ IDEA | [`DNET_IntelliJIDEA.md`](DNET_IntelliJIDEA) | `dotnetdevinfra/` | 2020-02-25 |
| AppCode | [`DNET_AppCode.md`](DNET_AppCode) | `dotnetdevinfra/` | 2020-02-25 |
| GTK+ | [`DNET_GTKPlus.md`](DNET_GTKPlus) | `dotnetdevinfra/` | 2020-09-02 |
| OpenCV | [`DNET_OpenCV.md`](DNET_OpenCV) | `dotnetdevinfra/` | 2023-06-20 |
| PyTorch | [`DNET_PyTorch.md`](DNET_PyTorch) | `dotnetdevinfra/` | 2025-07-21 |
| オレオレ・フレームワーク | [`DNET_OreOreFramework.md`](DNET_OreOreFramework) | `dotnetdevinfra/` | 2020-11-27 |
| なんとか原則 | [`DNET_VariousPrinciples.md`](DNET_VariousPrinciples) | `dotnetdevinfra/` | 2020-03-13 |
| クリーン・アーキテクチャ | [`DNET_CleanArchitecture.md`](DNET_CleanArchitecture) | `dotnetdevinfra/` | 2021-06-14 |
| 技術的負債 | [`DNET_TechnicalDebt.md`](DNET_TechnicalDebt) | `dotnetdevinfra/` | 2020-06-24 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_TechnicalDebt.md` | 「概要」直下の見出し「期限」は、内容（1992年ウォード・カニンガムによる）から「起源」の誤記と判断して修正。「ファクタリングにとどまらず、リアーキテクティングも含まれる。」→「リファクタリングにとどまらず、〜」（直前が「より深い洞察へ向かうリファクタリング」であるため）。「開発ールの営業に使われる可能性がある。」→「開発ツールの営業〜」 |
| `DNET_CleanArchitecture.md` | 「Controller」を指すページ内リンクのアンカ（`#bc3fe389`）が実際の見出しのアンカ（`#m1c9b02b`）と一致しておらず元 Wiki 上でリンク切れになっていたため、正しい見出しへのリンクとした |
| `DNET_IntelliJIDEA.md` | 「以下の製品の基盤」の直後が空だったため、後続の節を指すよう「以下のプラグインの製品の基盤」とした |
| `DNET_OpenCV.md` | ラッパーライブラリの「Python」の節が空だったため、同一ページ内で言及されている opencv-python への参照を補った。`Mat` クラスの表の `at<T>(x, y)` は HTML タグとして解釈されるため実体参照で記述 |
| `DNET_AppCode.md` | AppCode は 2022 年 12 月に開発終了が発表され 2023 年末でサポート終了である旨を補足 |
| `DNET_PyTorch.md` | 2022 年 9 月に PyTorch Foundation へ移管された点、影響元の Chainer が 2019 年 12 月に開発を終了している点を補足 |
| `DNET_GTKPlus.md` | GTK はバージョン 4 以降、名称から「+」が外れている旨を補足 |
| `DNET_AppCode.md` / `DNET_PyTorch.md` | 元 Wiki で「詳細」が見出しのみだったため、その旨を明示した |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_OreOreFramework.md` の「車輪の再開発」「低品質なプロダクト」「ニッチ プロダクト」、
  `DNET_CleanArchitecture.md` の「概要」「参考」、
  `DNET_TechnicalDebt.md` の「その他」、
  `DNET_VariousPrinciples.md` の「参考」、
  `DNET_Eclipse.md` の「Android開発」）。

- `DNET_CleanArchitecture.md` では、元 Wiki が「DI」「DI + IoC」
  「最小構成の依存性反転原則」について逐一 `依存性反転原則` ページのアンカへ
  リンクを張っていたが、当該ページが未移行であり、かつ GitHub Wiki では
  アンカを再現できないため、冒頭にまとめて参照を置き本文中はプレーン・テキストとした。

- `DNET_VariousPrinciples.md` の「技術的負債」は、元 Wiki では
  [技術](DNET_Technology) ページの該当節を指していたが、
  独立したページ [技術的負債](DNET_TechnicalDebt) があるためそちらに張り替えた。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [C#](MS_CSharp) / [Gtk#](MS_GtkSharp) /
  [デザイン・パターン](MS_DesignPatterns) に張り替えた。

- Open 棟梁 Wiki（opentouryo.osscons.jp）へのリンク（`DNET_OreOreFramework.md` の
  「ランタイム・フレームワーク」「開発基盤」）は、当該サイトが未移行のため URL のままとした。

- 本フェーズの 10 ページが移行されたことにより、既存 17 ファイルの
  予約ファイル名表記（`` `DNET_Xxx.md` ``）計 30 箇所を Markdown リンクに張り替えた
  （`DNET_AndroidDevelopment.md` / `DNET_AndroidStudio.md` /
  `DNET_ArchitectureAstronaut.md` / `DNET_DataMiningPythonCNN.md` /
  `DNET_DeepLearning.md` / `DNET_IDE.md` / `DNET_ImageProcessingCV.md` /
  `DNET_LinuxDesktopEnv.md` / `DNET_ProductionEngineering.md` /
  `DNET_Technology.md` / `DNET_TensorFlowKeras.md` / `DNET_TryJava.md` /
  `DNET_iOSDevelopment.md` / `MS_DevelopmentSupportTools.md` /
  `MS_FrameworkFeatures.md` / `MS_GtkSharp.md` / `MS_Windows10IoTCore.md`）。

- 本フェーズで新たに参照された 8 ページ（「Eclipse Theia」「YAGNI(You ain't gonna need it)」
  「KISS(Keep it simple stupid)」「コンポーネントの原則」
  「Method Chain と Fluent Interface」「SOLID(SRP, OCP, LSP, ISP, DIP)」
  「GRASP(General Responsibility Assignment Software Pattern)」
  「OAOO(Once And Only Once)」）を TODO.md に予約した。
  あわせて、既存の予約行「Dry (Don't repeat yourself)」を、
  元ページ名どおりの「Dry(Don't repeat yourself)」に修正した。

### フェーズ43（10ページ・添付なし）

配置先: `dotnetdevinfra/`

フェーズ42 の「なんとか原則」「Eclipse」から参照される各原則ページ
（依存性反転原則 / DRY / YAGNI / KISS / OAOO / SOLID / GRASP / コンポーネントの原則 /
Method Chain と Fluent Interface）と Eclipse Theia の 10 ページ。
これによりフェーズ42 で予約した 8 件はすべて解消した。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 依存性反転原則 | [`DNET_DependencyInversionPrinciple.md`](DNET_DependencyInversionPrinciple) | `dotnetdevinfra/` | 2020-03-05 |
| Dry(Don't repeat yourself) | [`DNET_DRY.md`](DNET_DRY) | `dotnetdevinfra/` | 2020-02-09 |
| YAGNI(You ain't gonna need it) | [`DNET_YAGNI.md`](DNET_YAGNI) | `dotnetdevinfra/` | 2020-02-09 |
| KISS(Keep it simple stupid) | [`DNET_KISS.md`](DNET_KISS) | `dotnetdevinfra/` | 2020-02-09 |
| OAOO(Once And Only Once) | [`DNET_OAOO.md`](DNET_OAOO) | `dotnetdevinfra/` | 2020-03-13 |
| SOLID(SRP, OCP, LSP, ISP, DIP) | [`DNET_SOLID.md`](DNET_SOLID) | `dotnetdevinfra/` | 2020-02-09 |
| GRASP(General Responsibility Assignment Software Pattern) | [`DNET_GRASP.md`](DNET_GRASP) | `dotnetdevinfra/` | 2020-03-11 |
| コンポーネントの原則 | [`DNET_ComponentPrinciples.md`](DNET_ComponentPrinciples) | `dotnetdevinfra/` | 2020-03-10 |
| Method Chain と Fluent Interface | [`DNET_MethodChainFluentInterface.md`](DNET_MethodChainFluentInterface) | `dotnetdevinfra/` | 2020-03-13 |
| Eclipse Theia | [`DNET_EclipseTheia.md`](DNET_EclipseTheia) | `dotnetdevinfra/` | 2020-11-11 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_SOLID.md` | 見出し「開放閉鎖の原則（Open–closed principle」の閉じ括弧を補った。「よりメンテナナンス性を」→「よりメンテナンス性を」、「インターフェイスに実装るとアレ」→「〜に実装するとアレ」、「必要に応じてにインターフェース継承する」→「必要に応じてインターフェースを継承する」 |
| `DNET_GRASP.md` | 「大幅な設計変更が合っても」→「大幅な設計変更があっても」 |
| `DNET_ComponentPrinciples.md` | 「SAP:Stable Absstractions Principle」→「Stable Abstractions Principle」。「（netではビルドエラーになる）」→「（.NET ではビルドエラーになる）」 |
| `DNET_DRY.md` | 「こちらは本来は“OAOO(Once And Only Once)原則と呼ばれるものである。」の閉じられていない開き二重引用符（“）を除去 |
| `DNET_EclipseTheia.md` | 「が、翌々 考えると」→「が、よくよく考えると」。本文で言及されている Atom が 2022 年 12 月にアーカイブ済みである旨を補足 |
| `DNET_DependencyInversionPrinciple.md` | マイクロソフト系技術情報 Wiki 側の同名ページ [依存性反転原則](MS_DependencyInversionPrinciple) は本ページへの案内のみで、実体は本ページ側にある旨を明記 |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 元 Wiki が「参考」節のマイクロソフト系技術情報 Wiki リンクにページ内アンカを振り、
  本文からそのアンカを参照していた箇所は、参照先の実ページへ直接張り替えた
  （`DNET_DependencyInversionPrinciple.md` の「DI」「IoC」→ [DI](MS_DI) / [IoC](MS_IoC)、
  `DNET_SOLID.md` の「依存性逆転」→
  [IoC、AOP → DI → 依存性反転原則](MS_IoCAOPDI)）。
  `DNET_SOLID.md` にはあわせて本 Wiki の
  [依存性反転原則](DNET_DependencyInversionPrinciple) への参照を補った。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [DI](MS_DI) / [IoC](MS_IoC) /
  [IoC、AOP → DI → 依存性反転原則](MS_IoCAOPDI) /
  [デザイン・パターン](MS_DesignPatterns) /
  [Visual Studio Code](MS_VisualStudioCode) に張り替えた。

- Open 棟梁 Wiki（opentouryo.osscons.jp）へのリンク（`DNET_DRY.md` の「Open棟梁」）は、
  当該サイトが未移行のため URL のままとした。

- 本フェーズの 10 ページが移行されたことにより、既存 6 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 14 箇所を Markdown リンクに張り替えた
  （`DNET_VariousPrinciples.md` / `DNET_CleanArchitecture.md` /
  `DNET_OreOreFramework.md` / `DNET_Eclipse.md` / `MS_FrameworkFeatures.md`）。
  あわせて、これらの移行メモから「未移行のため予約ファイル名で示した」旨の記述を削除し、
  リダイレクト専用ページ `MS_DependencyInversionPrinciple.md` の移行メモも、
  移動先が移行済みである旨に更新した。

- 本フェーズで新たに参照されたページ（`DNET_EclipseTheia.md` の「Atom」）は、
  既に TODO.md に予約済みのため追加は行っていない。

### フェーズ44（10ページ・添付2点）

配置先: `dotnetdevinfra/`

JavaScript の言語まわり（宣言とデータ型 / 比較 / イベント / JSON / スレッド / エフェクト /
デバッグ）と、非同期処理（Promise / async/await）、開発者ツールによるデバッグの 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| JavaScriptの宣言とデータ型 | [`DNET_JavaScriptDeclarationAndTypes.md`](DNET_JavaScriptDeclarationAndTypes) | `dotnetdevinfra/` | 2018-03-01 |
| JavaScriptの比較処理 | [`DNET_JavaScriptComparison.md`](DNET_JavaScriptComparison) | `dotnetdevinfra/` | 2018-03-01 |
| JavaScriptのイベント処理 | [`DNET_JavaScriptEvents.md`](DNET_JavaScriptEvents) | `dotnetdevinfra/` | 2018-02-01 |
| JavaScriptのJSON処理 | [`DNET_JavaScriptJSON.md`](DNET_JavaScriptJSON) | `dotnetdevinfra/` | 2018-03-01 |
| JavaScriptのスレッド処理 | [`DNET_JavaScriptThreading.md`](DNET_JavaScriptThreading) | `dotnetdevinfra/` | 2021-04-14 |
| JavaScriptのエフェクト処理 | [`DNET_JavaScriptEffects.md`](DNET_JavaScriptEffects) | `dotnetdevinfra/` | 2021-04-14 |
| JavaScriptのデバッグ | [`DNET_JavaScriptDebug.md`](DNET_JavaScriptDebug) | `dotnetdevinfra/` | 2018-09-10 |
| Promise (JavaScript) | [`DNET_PromiseJavaScript.md`](DNET_PromiseJavaScript) | `dotnetdevinfra/` | 2021-04-07 |
| async/await (JavaScript) | [`DNET_AsyncAwaitJavaScript.md`](DNET_AsyncAwaitJavaScript) | `dotnetdevinfra/` | 2021-04-05 |
| 開発者ツールによるデバッグ | [`DNET_DevToolsDebugging.md`](DNET_DevToolsDebugging) | `dotnetdevinfra/` | 2018-07-19 |

添付ファイル（2 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| 開発者ツールによるデバッグ | CSSdebug1.png | `DNET_DevToolsDebugging_1.png` |
| 開発者ツールによるデバッグ | CSSdebug2.png | `DNET_DevToolsDebugging_2.png` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_JavaScriptJSON.md` | 「正当なJavaScriptコードであるとは限りらないため。」→「〜限らないため。」。「JSON オブジェクトは古いブラウザで使用できなので」→「〜使用できないので」 |
| `DNET_AsyncAwaitJavaScript.md` | 「便宜所、非同期処理を含まない。」→「便宜上、〜」（2 箇所） |
| `DNET_JavaScriptThreading.md` | 概要の「setTimeout」「setInterval」「Web Workers」へのページ内リンクは、アンカ ID が実際の見出しのものと一致しておらず元 Wiki 上でリンク切れになっていたため、正しい見出しへのリンクとした |
| `DNET_JavaScriptDeclarationAndTypes.md` | 「特殊文字」の表は、元 Wiki では先頭に見出しのみで中身が空の列（`#`）があったため落とし、エスケープ文字はコード表記に統一した |
| `DNET_JavaScriptDebug.md` | IE11 が 2022 年 6 月にサポート終了し Edge の IE モードに置き換えられた点、Edge が 2020 年 1 月に Chromium ベースへ移行した点を補足 |
| `DNET_JavaScriptDebug.md` / `DNET_JavaScriptDeclarationAndTypes.md` | 本文の無い見出し（「例外処理」「ログ出力」「エスケープ」）は、その旨を明示した |
| `DNET_DevToolsDebugging.md` | 末尾の「参考」が見出しのみだったため、[JavaScriptのデバッグ](DNET_JavaScriptDebug) への参照を置いた |
| `DNET_JavaScriptEffects.md` | 「HTML5のcanvas要素とAPI」が見出しのみだったため 1 行を補った |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
  言語を指定したフェンス付きコードブロックにした。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_JavaScriptComparison.md` の「参考」）。

- `DNET_JavaScriptThreading.md` の「非同期」節は、元 Wiki では本文の無い見出し 3 つが
  リンクとして並んでいるだけだったため、「非同期の実装方式」の箇条書きにまとめた。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [async/await](MS_AsyncAwait) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 6 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 14 箇所を Markdown リンクに張り替えた
  （`DNET_JavaScript.md` / `DNET_HTML5JavaScriptAPI.md` / `DNET_HTMLCSSJavaScript.md` /
  `DNET_JavaScriptHTTPClient.md` / `DNET_NodeJs.md` / `DNET_Dart.md`）。

- 本フェーズで新たに参照された 1 ページ（「Web Workers (JavaScript)」）を TODO.md に予約した。
  「jQuery」「Polyfill (JavaScript)」は既に予約済みのため追加は行っていない。

### フェーズ45（10ページ・添付なし）

配置先: `dotnetdevinfra/`

JavaScript のツール・パッケージ管理まわり（Deno / Polyfill / bower / Yarn /
Gulp / Grunt / jQuery / npm パッケージの開発と公開・プライベート・リポジトリ・
トラブルシュート）の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Deno | [`DNET_Deno.md`](DNET_Deno) | `dotnetdevinfra/` | 2020-07-03 |
| Polyfill (JavaScript) | [`DNET_PolyfillJavaScript.md`](DNET_PolyfillJavaScript) | `dotnetdevinfra/` | 2018-03-01 |
| bower | [`DNET_bower.md`](DNET_bower) | `dotnetdevinfra/` | 2020-01-27 |
| Yarn | [`DNET_Yarn.md`](DNET_Yarn) | `dotnetdevinfra/` | 2019-09-12 |
| Gulp | [`DNET_Gulp.md`](DNET_Gulp) | `dotnetdevinfra/` | 2018-07-30 |
| Grunt | [`DNET_Grunt.md`](DNET_Grunt) | `dotnetdevinfra/` | 2018-08-02 |
| jQuery | [`DNET_jQuery.md`](DNET_jQuery) | `dotnetdevinfra/` | 2018-05-07 |
| npmパッケージの開発と公開 | [`DNET_NpmPackagePublish.md`](DNET_NpmPackagePublish) | `dotnetdevinfra/` | 2020-08-25 |
| npmプライベート・リポジトリ | [`DNET_NpmPrivateRepository.md`](DNET_NpmPrivateRepository) | `dotnetdevinfra/` | 2020-02-04 |
| npmのトラブルシュート | [`DNET_NpmTroubleshooting.md`](DNET_NpmTroubleshooting) | `dotnetdevinfra/` | 2020-01-31 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_Deno.md` | 「概要」末尾にあった空の箇条書き（`-` のみの行）を削除。「プロトタイプモードであり、実際の作業にまだ使用すべきではない。」は発表当時の記述であり、Deno 1.0（2020-05）・2.0（2024-10）が公開済みである旨を補足 |
| `DNET_Yarn.md` | 元 Wiki は見出しの骨組みのみでほとんどの節に本文が無いため、その旨を各節に明示。Yarn 2 以降（Berry）で機能が拡張されている旨を補足 |
| `DNET_Grunt.md` | 本文の無い見出し（`grunt-contrib-cssmin` / `grunt-contrib-uglify`）はその旨を明示。引用元の「pacage.json」は原文ママとし、その旨を注記 |
| `DNET_NpmPrivateRepository.md` | GitHub Package Registry が現在は GitHub Packages という名称である旨を補足 |
| `DNET_NpmTroubleshooting.md` | `david` が現在メンテナンスされておらず、`npm outdated` / `npm update` や [GitHub Dependabot](DNET_GitHubDependabot) を使うのが一般的である旨を補足 |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- `DNET_bower.md` / `DNET_Yarn.md` の「基本的なコマンド」は、元 Wiki では
  本文の無い見出しがページ内リンクとして 3 つ並んでいるだけだったため、
  箇条書きにまとめた。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_Deno.md` の「概要」、`DNET_bower.md` の「インストール」「参考」、
  `DNET_Yarn.md` の「インストール」、`DNET_Grunt.md` の「プラグイン」）。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、フェンス付きコードブロックにした。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [FIDO](MS_FIDO) / [Web Authentication API](MS_WebAuthenticationAPI) /
  [NuGetパッケージの開発と公開](MS_NuGetPackageDevelopment) /
  [NuGetプライベート・リポジトリ](MS_NuGetPrivateRepository) /
  [TypeScript](MS_TypeScript) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 5 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 19 箇所を Markdown リンクに張り替えた
  （`DNET_JavaScript.md` / `DNET_npm.md` / `DNET_JavaScriptLibraryDevelopment.md` /
  `DNET_JavaScriptEvents.md` / `DNET_JavaScriptEffects.md`）。
  あわせて、フェーズ44 で作成した 3 ファイルの移行メモから
  「未移行のため予約ファイル名で示した」旨の記述を削除した。

- 本フェーズで新たに TODO.md に予約したページは無い。

### フェーズ46（10ページ・添付なし）

配置先: `dotnetdevinfra/`

スマホ開発まわり（位置情報 / センサー類 / アプリケーション間通信 / デプロイ /
エミュレータ / 実機開発 / 自己署名証明書）と、Cordova のビルドとデプロイ・Plugin、
React Native for Web の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 位置情報 | [`DNET_Geolocation.md`](DNET_Geolocation) | `dotnetdevinfra/` | 2019-02-19 |
| スマホのセンサー類 | [`DNET_SmartphoneSensors.md`](DNET_SmartphoneSensors) | `dotnetdevinfra/` | 2018-12-21 |
| アプリケーション間通信 | [`DNET_InterAppCommunication.md`](DNET_InterAppCommunication) | `dotnetdevinfra/` | 2021-06-05 |
| スマホネイティブのデプロイ | [`DNET_SmartphoneNativeDeploy.md`](DNET_SmartphoneNativeDeploy) | `dotnetdevinfra/` | 2020-02-25 |
| スマホのエミュレータ | [`DNET_SmartphoneEmulator.md`](DNET_SmartphoneEmulator) | `dotnetdevinfra/` | 2021-03-30 |
| スマホの実機開発 | [`DNET_SmartphoneRealDevice.md`](DNET_SmartphoneRealDevice) | `dotnetdevinfra/` | 2021-03-30 |
| スマホの自己署名証明書の許容 | [`DNET_SmartphoneSelfSignedCert.md`](DNET_SmartphoneSelfSignedCert) | `dotnetdevinfra/` | 2021-06-02 |
| Cordova - ビルドとデプロイ | [`DNET_CordovaBuildDeploy.md`](DNET_CordovaBuildDeploy) | `dotnetdevinfra/` | 2020-03-10 |
| Cordova - Plugin | [`DNET_CordovaPlugin.md`](DNET_CordovaPlugin) | `dotnetdevinfra/` | 2020-02-27 |
| React Native for Web | [`DNET_ReactNativeForWeb.md`](DNET_ReactNativeForWeb) | `dotnetdevinfra/` | 2020-09-02 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_SmartphoneSelfSignedCert.md` | 「user：/system/etc/security/cacerts以下に追加した証明書」は原文ママとしつつ、Android の user CA ストアが実際には `/data/misc/user/0/cacerts-added` であり `/system/etc/security/cacerts` はシステム CA 側のパスである旨を注記 |
| `DNET_CordovaPlugin.md` | 表中の `git-wip-us.apache.org` が現在は使われておらず GitHub 管理である旨、`cordova-plugin-whitelist` が Cordova Android 10 以降コアに統合された旨を補足。「Messeaging」は原文ママとして注記 |
| `DNET_SmartphoneNativeDeploy.md` | Windows Store が現在は Microsoft Store という名称である旨を補足 |
| `DNET_SmartphoneEmulator.md` | Microsoft 提供の Android エミュレータ（Visual Studio Emulator for Android）は提供終了であり、現在は Android Studio 同梱の Android Emulator が標準である旨を補足 |
| `DNET_ReactNativeForWeb.md` | 元 Wiki は「情報、殆ど無い。」のみのため、React Native の API を Web（DOM）上で動かすライブラリで Expo for Web の基盤である旨を補足 |
| 各ページ | 本文の無い見出し（「軍事用途」「Windowsのデプロイ」「iOS」ほか多数）は、その旨を明示した |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_CordovaBuildDeploy.md` の「Android」「iOS」「ビルド」「インストール」「起動」、
  `DNET_CordovaPlugin.md` の「Androidの場合、」「iOSの場合、」「既定で有効」
  「各種プラグインの追加」「プラグイン」「参考」、
  `DNET_SmartphoneSelfSignedCert.md` の「iOS」「Android」）。

- `<widget>` / `<successFunction>` などの山括弧は、そのままでは HTML タグとして
  解釈されるため、実体参照（`&lt;` / `&gt;`）で記述した。

- `DNET_CordovaPlugin.md` の表の縦方向のセル結合（`|~|`）は「〃」に置き換えた。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、フェンス付きコードブロックにした。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [OAuth 2.0 for Native Apps](MS_OAuthForNativeApps) /
  [OAuth PKCE](MS_OAuthPKCE) / [CodePush](MS_CodePush) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 11 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 22 箇所を Markdown リンクに張り替えた
  （`DNET_Smartphone.md` / `DNET_SmartphoneNative.md` / `DNET_mBaaS.md` /
  `DNET_Cordova.md` / `DNET_CordovaConfigXml.md` / `DNET_ReactNative.md` /
  `DNET_Flutter.md` / `DNET_AndroidDeployment.md` / `DNET_iOSDeployment.md` /
  `DNET_iOSDebugging.md` ほか）。

- 本フェーズで新たに参照された 1 ページ（「Claimed Https Scheme URI Redirection」）を
  TODO.md に予約した。「Private-Use URI Scheme Redirection」
  「Lets’s Encrypt」「Dynamic DO!.jp」は既に予約済みのため追加は行っていない。

### フェーズ47（10ページ・添付2点）

配置先: `dotnetdevinfra/`

Android / iOS のエミュレータ・実機・adb、React Native と Flutter のビルドとデプロイ、
Flutter の step by step（其の一〜其の三）の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Androidのエミュレータ | [`DNET_AndroidEmulator.md`](DNET_AndroidEmulator) | `dotnetdevinfra/` | 2021-06-02 |
| Androidの実機 | [`DNET_AndroidRealDevice.md`](DNET_AndroidRealDevice) | `dotnetdevinfra/` | 2020-10-13 |
| Android Debug Bridge (adb) | [`DNET_ADB.md`](DNET_ADB) | `dotnetdevinfra/` | 2022-08-04 |
| iOSのエミュレータ | [`DNET_iOSEmulator.md`](DNET_iOSEmulator) | `dotnetdevinfra/` | 2020-02-26 |
| iOSの実機 | [`DNET_iOSRealDevice.md`](DNET_iOSRealDevice) | `dotnetdevinfra/` | 2020-02-26 |
| ReactNative - ビルドとデプロイ | [`DNET_ReactNativeBuildDeploy.md`](DNET_ReactNativeBuildDeploy) | `dotnetdevinfra/` | 2020-09-02 |
| Flutter - ビルドとデプロイ | [`DNET_FlutterBuildDeploy.md`](DNET_FlutterBuildDeploy) | `dotnetdevinfra/` | 2021-04-09 |
| Flutterのファースト・ステップ | [`DNET_FlutterFirstStep.md`](DNET_FlutterFirstStep) | `dotnetdevinfra/` | 2026-04-24 |
| Flutterのセカンド・ステップ | [`DNET_FlutterSecondStep.md`](DNET_FlutterSecondStep) | `dotnetdevinfra/` | 2026-04-24 |
| Flutterのサード・ステップ | [`DNET_FlutterThirdStep.md`](DNET_FlutterThirdStep) | `dotnetdevinfra/` | 2026-04-24 |

添付ファイル（2 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| Flutter - ビルドとデプロイ | device.png | `DNET_FlutterBuildDeploy_1.png` |
| Flutterのファースト・ステップ | FlutterInspector.png | `DNET_FlutterFirstStep_1.png` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_FlutterFirstStep.md` | `sendRequest()` の async/await 版の `on Exception caach (error)` は `catch` の誤記のため修正。元 Wiki で「チェック（１）」「チェック（２）」に同一のアンカ ID が振られていた点は、見出しから生成されるアンカで解消 |
| `DNET_FlutterBuildDeploy.md` | 「署名」節のページ内リンク「デバッグ」のアンカ（`#pa7c976e`）は [Cordova - ビルドとデプロイ](DNET_CordovaBuildDeploy) 側のアンカで本ページには存在せず、元 Wiki 上でリンク切れになっていたため、本ページの「デバッグ」節へのリンクとした |
| `DNET_AndroidEmulator.md` | Visual Studio Emulator for Android が提供終了である旨、Intel HAXM が 2023 年に非推奨となり AEHD / WHPX が用いられる旨を補足 |
| `DNET_iOSEmulator.md` | iOS には公式のエミュレータが無く Xcode 同梱の iOS Simulator を使用する（Mac が必須）旨を補足。「戻る」の 2 つ目が元 Wiki で「Androidのデプロイ」を指しており内容と対応していない点は元 Wiki のまま残した |
| `DNET_iOSRealDevice.md` / `DNET_ReactNativeBuildDeploy.md` / `DNET_iOSEmulator.md` | 元 Wiki が見出しの骨組みのみで本文がほとんど無いため、その旨を各節に明示した |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_AndroidEmulator.md` の「Android Virtual Device (AVD)」
  「Visual Studio Emulator for Android」「参考」、
  `DNET_FlutterBuildDeploy.md` / `DNET_ReactNativeBuildDeploy.md` の
  「Android」「iOS」「ビルド」「インストール」「起動」、
  Flutter 各ステップの「参考」「Qiita」「その他」「パッケージの追加」「パッケージの利用」）。

- `Map<String, String>` などの山括弧は、そのままでは HTML タグとして
  解釈される箇所があるため、本文中では実体参照（`&lt;` / `&gt;`）で記述した。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
  言語（dart / kotlin / swift / xml / yaml / groovy / powershell）を指定した
  フェンス付きコードブロックにした。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [Hyper-V](MS_HyperV) / [Docker for Windows](MS_DockerForWindows) /
  [WSL → WSL2](MS_WSLToWSL2) / [Visual Studio Code](MS_VisualStudioCode) /
  [AppAuth](MS_AppAuth) / [IISのSSL設定](MS_IISSSLSettings) /
  [HttpClientの類の使い方](MS_HttpClientUsage) /
  [CIBA(Client Initiated Backchannel Authentication)](MS_CIBA) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 8 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 22 箇所を Markdown リンクに張り替えた
  （`DNET_SmartphoneEmulator.md` / `DNET_SmartphoneRealDevice.md` /
  `DNET_AndroidDebugging.md` / `DNET_AndroidDeployment.md` /
  `DNET_iOSDeployment.md` / `DNET_Flutter.md` / `DNET_ReactNative.md` /
  `DNET_FlutterSecondStep.md`）。

- 本フェーズで新たに参照された 2 ページ（「Bluestacks」「Flutterの5thステップ」）を
  TODO.md に予約した。

### フェーズ48（10ページ・添付なし）

配置先: `dotnetdevinfra/`

Flutter / React の step by step 続き（Flutterの4thステップ / ファースト・ステップ２ /
Reactのサード・ステップ２）と、Web 系（Web Workers / WebRTC / WWWブラウザ /
セッション分離 / CSP / Private-Use URI Scheme / HTTPキャッシュ）の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Flutterの4thステップ | [`DNET_Flutter4thStep.md`](DNET_Flutter4thStep) | `dotnetdevinfra/` | 2026-04-24 |
| Flutterのファースト・ステップ２ | [`DNET_FlutterFirstStep2.md`](DNET_FlutterFirstStep2) | `dotnetdevinfra/` | 2026-04-23 |
| Reactのサード・ステップ２ | [`DNET_ReactThirdStep2.md`](DNET_ReactThirdStep2) | `dotnetdevinfra/` | 2026-04-20 |
| Web Workers (JavaScript) | [`DNET_WebWorkersJavaScript.md`](DNET_WebWorkersJavaScript) | `dotnetdevinfra/` | 2021-04-14 |
| WebRTC | [`DNET_WebRTC.md`](DNET_WebRTC) | `dotnetdevinfra/` | 2021-04-14 |
| WWWブラウザ | [`DNET_WWWBrowser.md`](DNET_WWWBrowser) | `dotnetdevinfra/` | 2020-02-10 |
| WWWブラウザのセッション等を別にする。 | [`DNET_BrowserSessionSeparation.md`](DNET_BrowserSessionSeparation) | `dotnetdevinfra/` | 2019-11-25 |
| Content-Security-Policy | [`DNET_ContentSecurityPolicy.md`](DNET_ContentSecurityPolicy) | `dotnetdevinfra/` | 2019-05-16 |
| Private-Use URI Scheme Redirection | [`DNET_PrivateUseURIScheme.md`](DNET_PrivateUseURIScheme) | `dotnetdevinfra/` | 2022-03-28 |
| HTTPキャッシュのコントロール | [`DNET_HTTPCacheControl.md`](DNET_HTTPCacheControl) | `dotnetdevinfra/` | 2021-04-01 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_BrowserSessionSeparation.md` | 「不明（モダンブラウザではサポートされていない可能性が高い」（3 箇所）の閉じ括弧を補った。現在の Chrome / Edge はブラウザ内の「プロファイル」機能でセッションを分離できる旨を補足 |
| `DNET_WWWBrowser.md` | Internet Explorer が 2022 年 6 月にサポート終了し Trident も役目を終えた旨、User-Agent Client Hints が Chromium 系で利用可能になり UA Reduction も進行中である旨を補足 |
| `DNET_WebRTC.md` | WebRTC が 2021 年 1 月に W3C 勧告（WebRTC 1.0）となり標準化が完了している旨を補足 |
| `DNET_FlutterFirstStep2.md` | 引用されている生成コードの `colorScheme: .fromSeed(...)` / `mainAxisAlignment: .center` は原文（AI 出力の貼り付け）ママとし、Dart としての正しい記法を注記 |
| `DNET_ReactThirdStep2.md` | 「修正内容」で `crudSample2Slice.ts` と `crudSampleSlice` の表記が混在している点は原文ママとして注記 |
| `DNET_ContentSecurityPolicy.md` | 原文は本文を持たずリダイレクトのみ。マイクロソフト系技術情報 Wiki 側にも同名ページ（[Content-Security-Policy](MS_ContentSecurityPolicy)）が移行済みである旨を明記 |
| `DNET_WebWorkersJavaScript.md` | 概要の「前述の」は [JavaScriptのスレッド処理](DNET_JavaScriptThreading) から本文を引き写した名残であり、原文ママとした |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_BrowserSessionSeparation.md` の「IE」「Edge」「Chrome」「Firefox」、
  `DNET_WWWBrowser.md` の「参考」、`DNET_Flutter4thStep.md` の
  「参考」「Qiita」「, etc.」、`DNET_FlutterFirstStep2.md` の「Layout」「pages」）。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、フェンス付きコードブロックにした。
  `DNET_FlutterFirstStep2.md` / `DNET_ReactThirdStep2.md` の
  「プロンプト」中にコードブロックが入れ子になっている箇所は、
  外側を 4 個のバッククォートで囲んだ。

- `GlobalKey<FormState>` / `<meta>` などの山括弧は、そのままでは HTML タグとして
  解釈されるため、本文中では実体参照（`&lt;` / `&gt;`）で記述した。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [.NETコントロールのカスタマイズ方法](MS_DotNetControlCustomization) /
  [セキュリティ強化のHTTPヘッダ](MS_SecurityHTTPHeaders) /
  [IEバージョンアップ情報](MS_IEUpgradeInfo) / [つながらない！](MS_ConnectionFailure) /
  [AzureのCDN](MS_AzureCDN) /
  [キャッシュ・コントロールのHTTPヘッダ](MS_HTTPCacheControlHeaders) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 20 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 26 箇所を Markdown リンクに張り替えた
  （`DNET_Flutter.md` / `DNET_FlutterSecondStep.md` / `DNET_FlutterThirdStep.md` /
  `DNET_React.md` / `DNET_ReactFirstStep2.md` / `DNET_ReactSecondStep2.md` /
  `DNET_JavaScriptThreading.md` / `DNET_HTML5JavaScriptAPI.md` /
  `DNET_HTMLCSSJavaScript.md` / `DNET_Share.md` / `DNET_QRCode.md` /
  `DNET_WebView.md` / `DNET_InterAppCommunication.md` /
  `DNET_SaaSDesignPoints.md` / `MS_AzureADTenantCreation.md` ほか）。

- 本フェーズで新たに参照された 3 ページ
  （「WWWブラウザの［×］ボタンのイベントをハンドルする。」
  「Flutterのセカンド・ステップ２」「Flutterのサード・ステップ２」）を
  TODO.md に予約した。

### フェーズ49（10ページ・添付1点）

配置先: `dotnetdevinfra/`

Flutter の step by step 残り（セカンド／サード・ステップ２・5thステップ）と、
ブラウザ／アプリ間連携の残り（Claimed Https Scheme URI Redirection、［×］ボタン）、
Bluestacks / Atom / Unity / Let's Encrypt / Dynamic DO!.jp の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Flutterのセカンド・ステップ２ | [`DNET_FlutterSecondStep2.md`](DNET_FlutterSecondStep2) | `dotnetdevinfra/` | 2026-05-08 |
| Flutterのサード・ステップ２ | [`DNET_FlutterThirdStep2.md`](DNET_FlutterThirdStep2) | `dotnetdevinfra/` | 2026-05-12 |
| Flutterの5thステップ | [`DNET_Flutter5thStep.md`](DNET_Flutter5thStep) | `dotnetdevinfra/` | 2026-04-24 |
| Claimed Https Scheme URI Redirection | [`DNET_ClaimedHttpsSchemeURI.md`](DNET_ClaimedHttpsSchemeURI) | `dotnetdevinfra/` | 2022-03-28 |
| WWWブラウザの［×］ボタンのイベントをハンドルする。 | [`DNET_BrowserCloseButtonEvent.md`](DNET_BrowserCloseButtonEvent) | `dotnetdevinfra/` | 2019-12-20 |
| Bluestacks | [`DNET_Bluestacks.md`](DNET_Bluestacks) | `dotnetdevinfra/` | 2020-02-21 |
| Atom | [`DNET_Atom.md`](DNET_Atom) | `dotnetdevinfra/` | 2020-06-26 |
| Unity | [`DNET_Unity.md`](DNET_Unity) | `dotnetdevinfra/` | 2018-12-28 |
| Lets’s Encrypt | [`DNET_LetsEncrypt.md`](DNET_LetsEncrypt) | `dotnetdevinfra/` | 2021-05-29 |
| Dynamic DO!.jp | [`DNET_DynamicDOjp.md`](DNET_DynamicDOjp) | `dotnetdevinfra/` | 2021-06-14 |

添付ファイル（1 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| WWWブラウザの［×］ボタンのイベントをハンドルする。 | 無題.png | `DNET_BrowserCloseButtonEvent_1.png` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_LetsEncrypt.md` | ページ名の「Lets’s Encrypt」は元 Wiki のページ名ママ（正しくは「Let's Encrypt」）である旨を注記。EV インジケータ（アドレスバーの組織名表示）は Chrome 77 / Firefox 70（2019 年）以降削除されている旨、2025 年から有効期間 6 日のオプションもある旨を補足 |
| `DNET_Atom.md` | 「Atom自体は継続される模様。」は 2018 年当時の記述であり、GitHub が 2022 年 6 月に開発終了を発表し同年 12 月にアーカイブした（後継はコミュニティ・フォークの Pulsar）旨を補足 |
| `DNET_BrowserCloseButtonEvent.md` | 本文の「こように」は原文ママ（「このように」の脱字と思われる）。`event.returnValue` への代入は現在非推奨であり、ユーザ操作の無いページではダイアログ自体が抑制される旨を補足 |
| `DNET_FlutterThirdStep2.md` | 本文の「変更したたタメ」は原文ママ |
| `DNET_FlutterSecondStep2.md` | 「AppConfig」の「使用」のコード先頭にある `dartimport 'package:...` は原文ママ（生成 AI の出力を貼った際に言語名 `dart` が混入したものと思われる）である旨を注記 |
| `DNET_Unity.md` | 元 Wiki は「概要」1 行のみのため、AR/VR・映像制作・シミュレーション等でも使われる点、C# をスクリプト言語とする点を補足 |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_Bluestacks.md` の「HTTP Debug Proxy」「参考」、
  `DNET_Flutter5thStep.md` の「概要」「参考」「Qiita」、
  `DNET_FlutterThirdStep2.md` の「インストール」）。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、フェンス付きコードブロックにした。
  ブロックの中に ``` を含むプロンプト（`DNET_FlutterSecondStep2.md`）は、
  外側を 4 個のバッククォートで囲んだ。

- `DNET_Bluestacks.md` の Visual Studio ビルド出力（229 行）は、
  途中の「・・・ここが非常に遅い・・・」の行も含め、原文どおりブロック内に残した。

- `DNET_Flutter5thStep.md` の打ち消し線は、`~~…~~` だと行末の `~` が
  PukiWiki の改行記法と紛らわしいため `<del>…</del>` に置き換えた。

- `DNET_LetsEncrypt.md` の `&color(red){...};` による赤字強調は、太字に置き換えた。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [Visual Studio Code](MS_VisualStudioCode) /
  [CIBA(Client Initiated Backchannel Authentication)](MS_CIBA) /
  [ASP.NET Coreのデプロイ](MS_ASPNETCoreDeployment) /
  [IISのSSL設定](MS_IISSSLSettings) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 18 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 27 箇所を Markdown リンクに張り替えた
  （`DNET_Flutter.md` / `DNET_FlutterFirstStep.md` / `DNET_FlutterSecondStep.md` /
  `DNET_FlutterThirdStep.md` / `DNET_Flutter4thStep.md` /
  `DNET_FlutterFirstStep2.md` / `DNET_FlutterThirdStep2.md` /
  `DNET_FlutterSecondStep2.md` / `DNET_IDE.md` / `DNET_WWWBrowser.md` /
  `DNET_InterAppCommunication.md` / `DNET_PrivateUseURIScheme.md` /
  `DNET_SaaSDesignPoints.md` / `DNET_SmartphoneSelfSignedCert.md` /
  `DNET_AndroidEmulator.md` ほか）。

- 本フェーズで新たに TODO.md に予約したページは無い。

### フェーズ50（10ページ・添付なし）

配置先: `dotnetdevinfra/`

パブリック・クラウド（AWS / GCP）の主要ページと、
インフラ自動化ツール（Terraform / Ansible / cloud-init）の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Amazon Web Services | [`DNET_AWS.md`](DNET_AWS) | `dotnetdevinfra/` | 2021-04-26 |
| AWS CLI | [`DNET_AWSCLI.md`](DNET_AWSCLI) | `dotnetdevinfra/` | 2020-10-29 |
| AWS CloudFormation | [`DNET_AWSCloudFormation.md`](DNET_AWSCloudFormation) | `dotnetdevinfra/` | 2021-04-26 |
| AWS IAM | [`DNET_AWSIAM.md`](DNET_AWSIAM) | `dotnetdevinfra/` | 2020-10-30 |
| Amazon EC2 | [`DNET_AmazonEC2.md`](DNET_AmazonEC2) | `dotnetdevinfra/` | 2020-09-16 |
| Google Cloud Platform | [`DNET_GCP.md`](DNET_GCP) | `dotnetdevinfra/` | 2020-06-12 |
| Google Compute Engine | [`DNET_GCE.md`](DNET_GCE) | `dotnetdevinfra/` | 2020-02-06 |
| Terraform | [`DNET_Terraform.md`](DNET_Terraform) | `dotnetdevinfra/` | 2020-04-28 |
| Ansible | [`DNET_Ansible.md`](DNET_Ansible) | `dotnetdevinfra/` | 2026-07-20 |
| cloud-init | [`DNET_CloudInit.md`](DNET_CloudInit) | `dotnetdevinfra/` | 2020-03-16 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_AWSCLI.md` | `aws --v` は原文ママ（正式には `aws --version`）である旨と、現在は AWS CLI v2 が推奨（v1 は 2024 年以降メンテナンスモード）である旨を補足 |
| `DNET_AWSIAM.md` | 現在 AWS は長期のアクセスキーを持つ IAM ユーザではなく IAM Identity Center（旧 AWS SSO）や IAM ロールによる一時認証情報の利用を推奨している旨を補足 |
| `DNET_Terraform.md` | 「ライセンスは、Mozilla Public License 2.0」は当時の記述で、2023 年 8 月に BUSL 1.1 へ変更された旨と、MPL のままのフォーク OpenTofu がある旨を補足 |
| `DNET_GCP.md` | GCP が 2022 年以降ブランド名として Google Cloud に統一された旨、「Container Engine」が現 GKE、「Cloud Datastore」が現 Firestore in Datastore mode である旨を補足 |
| `DNET_Ansible.md` | Ansible 2.10 以降モジュール群がコレクションとして `ansible-core` から分離された旨を補足 |
| `DNET_CloudInit.md` | cloud-init は主要ディストリビューションのクラウド・イメージに標準搭載されており、本文の「下火」は独立したツールとして話題に上る機会が少ないという趣旨と読める旨を補足 |
| `DNET_AWSCloudFormation.md` | 元 Wiki は「戻る」と「参考」以外に本文が無いため、IaC サービスである旨と [Terraform](DNET_Terraform) が同種である旨を補足 |
| `DNET_GCP.md` / `DNET_AWS.md` ほか | 本文の無い見出し（サービス名の並び）は、その旨を明示した |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。
  本文の無い見出しがリンクとして並ぶだけの節（`DNET_AWS.md` の「その他」、
  `DNET_AmazonEC2.md` の「開発環境」）は、箇条書きにまとめた。

- 同名の見出し（`DNET_AWS.md` の「その他」）が衝突するため、
  括弧で文脈を補って一意にした。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [Azure CLI](MS_AzureCLI) /
  [OpenID / OAuth / OpenID Connect](MS_OpenIDOAuth) /
  [Azure サービス プリンシパル](MS_AzureServicePrincipal) に張り替えた。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
  フェンス付きコードブロックにした。

- 本フェーズの 10 ページが移行されたことにより、既存 5 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 11 箇所を Markdown リンクに張り替えた
  （`DNET_Cloud.md` / `DNET_CloudAutomationTools.md` / `DNET_AWSQuickSetup.md` /
  `DNET_AWSTrialEnvironment.md` / `DNET_GCEDevEnvironment.md`）。

- 本フェーズで新たに参照された 2 ページ（「Amazon WorkSpaces」「AWSのIAMユーザの作成」）を
  TODO.md に予約した。

### フェーズ51（10ページ・添付なし）

配置先: `dotnetdevinfra/`

構成管理ツール（Chef / Puppet / Packer）、コンテナ（Podman）、LINEのPaaS、
開発者向けユーティリティ集（十徳ナイフ系 / CyberChef / DevToys / DevUtils /
Notepad++のプラグイン群）の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Chef | [`DNET_Chef.md`](DNET_Chef) | `dotnetdevinfra/` | 2026-07-20 |
| Puppet | [`DNET_Puppet.md`](DNET_Puppet) | `dotnetdevinfra/` | 2026-07-20 |
| Packer | [`DNET_Packer.md`](DNET_Packer) | `dotnetdevinfra/` | 2020-03-16 |
| LINEのPaaS | [`DNET_LINEPaaS.md`](DNET_LINEPaaS) | `dotnetdevinfra/` | 2021-09-29 |
| Podman | [`DNET_Podman.md`](DNET_Podman) | `dotnetdevinfra/` | 2025-12-10 |
| CyberChef | [`DNET_CyberChef.md`](DNET_CyberChef) | `dotnetdevinfra/` | 2025-09-09 |
| DevToys | [`DNET_DevToys.md`](DNET_DevToys) | `dotnetdevinfra/` | 2025-09-09 |
| DevUtils | [`DNET_DevUtils.md`](DNET_DevUtils) | `dotnetdevinfra/` | 2025-09-09 |
| Notepad++のプラグイン群 | [`DNET_NotepadPlusPlugins.md`](DNET_NotepadPlusPlugins) | `dotnetdevinfra/` | 2025-09-09 |
| 十徳ナイフ系 | [`DNET_SwissArmyKnifeTools.md`](DNET_SwissArmyKnifeTools) | `dotnetdevinfra/` | 2025-09-09 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_Podman.md` | 元 Wiki には「Rootless の質が違う」節（およびその下の「Docker Rootless」）が 2 箇所あり、同一のアンカ ID（`#k5b5d52a` / `#u0277a17`）が重複して振られていた。2 つ目は内容が途中で切れた重複と思われるが、本文はそのまま残し見出しに「（再掲）」を補って一意にした |
| `DNET_NotepadPlusPlugins.md` | 参考の公式サイト URL 末尾の余分な閉じ括弧（`https://notepad-plus-plus.org/)`）を除去 |
| `DNET_Chef.md` | Chef が 2020 年に Progress Software に買収され現在は Progress Chef である旨、コミュニティ・フォークの Cinc がある旨を補足 |
| `DNET_Puppet.md` | Puppet が 2022 年に Perforce に買収された旨、OSS 版の扱いが 2025 年以降変更されコミュニティ・フォークの OpenVox がある旨を補足 |
| `DNET_Packer.md` | 「ライセンスは、Mozilla Public License 2.0」は当時の記述で、2023 年 8 月に BUSL 1.1 へ変更された旨を補足 |
| `DNET_DevToys.md` | DevToys 2.0 以降クロスプラットフォーム化されている旨を補足 |
| `DNET_LINEPaaS.md` | 運営会社が LINEヤフー株式会社となっている旨、LINE CLOVA が 2023 年にサービス終了している旨を補足 |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所
  （`DNET_SwissArmyKnifeTools.md` の全節ほか）は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。

- 「戻る」の並びに自ページが含まれる箇所は、その旨を補ってプレーン・テキストとした。
  `DNET_CyberChef.md` / `DNET_DevToys.md` / `DNET_DevUtils.md` では、
  元 Wiki が自動リンクを避けるために HTML 実体参照
  （`&#67;yberChef` / `&#68;evToys` / `&#68;evUtils`）で書いていた箇所である。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_Podman.md` の「Docker」「Podman」「Docker Rootless」）。

- 元 Wiki の表は GitHub の表に変換した（`DNET_Podman.md` の比較表・共存可否表）。

- PukiWiki の `+` による番号付きリストは Markdown の番号付きリストに、
  `*XXX*` による強調は `**XXX**`（太字）にした。行末の余分な半角空白は除去した。

- 元 Wiki の見出しに振られていた独自アンカ（`DNET_DevToys.md` の `[#features]` など）は、
  GitHub Wiki では見出しからアンカが生成されるため落とした。

- 本フェーズの 10 ページが移行されたことにより、既存 7 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 14 箇所を Markdown リンクに張り替えた
  （`DNET_CloudAutomationTools.md` / `DNET_GeneralDevTools.md` / `DNET_Cloud.md` /
  `DNET_Docker.md` / `DNET_Ansible.md` / `DNET_Chef.md` / `DNET_Puppet.md`）。

- 本フェーズで新たに参照された 1 ページ（「LINE」）を TODO.md に予約した。

### フェーズ52（10ページ・添付なし）

配置先: `dotnetdevinfra/`

Hadoop / ビッグデータ・エコシステム（Hadoop Streaming / Sqoop / Fluentd/Embulk /
Asakusa Framework / ZooKeeper / Tez / Impala / Pig）と、
Spark・Kafka のチュートリアルの 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Hadoop Streaming | [`DNET_HadoopStreaming.md`](DNET_HadoopStreaming) | `dotnetdevinfra/` | 2020-11-29 |
| Apache Sparkチュートリアル | [`DNET_ApacheSparkTutorial.md`](DNET_ApacheSparkTutorial) | `dotnetdevinfra/` | 2021-10-15 |
| Apache Sqoop | [`DNET_ApacheSqoop.md`](DNET_ApacheSqoop) | `dotnetdevinfra/` | 2020-11-29 |
| Fluentd/Embulk | [`DNET_FluentdEmbulk.md`](DNET_FluentdEmbulk) | `dotnetdevinfra/` | 2021-12-27 |
| Asakusa Framework | [`DNET_AsakusaFramework.md`](DNET_AsakusaFramework) | `dotnetdevinfra/` | 2020-05-29 |
| Apache ZooKeeper | [`DNET_ApacheZooKeeper.md`](DNET_ApacheZooKeeper) | `dotnetdevinfra/` | 2020-10-27 |
| Apache Tez | [`DNET_ApacheTez.md`](DNET_ApacheTez) | `dotnetdevinfra/` | 2020-10-27 |
| Apache Impala | [`DNET_ApacheImpala.md`](DNET_ApacheImpala) | `dotnetdevinfra/` | 2020-10-27 |
| Kafkaチュートリアル | [`DNET_KafkaTutorial.md`](DNET_KafkaTutorial) | `dotnetdevinfra/` | 2021-10-20 |
| Apache Pig | [`DNET_ApachePig.md`](DNET_ApachePig) | `dotnetdevinfra/` | 2020-11-13 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_ApacheImpala.md` | 「Catalog Server（catalogd）」と「Impala Daemon（impalad）」の説明が入れ替わっている（正しくは impalad が各 DataNode 上で起動される SQL 処理の中核、catalogd がクラスタ上で 1 つだけ起動されるメタデータ管理デーモン）。原文はそのまま残し注記した。Apache Sentry が 2020 年に Apache Attic 入りしている旨も補足 |
| `DNET_ApacheSqoop.md` | Apache Sqoop が 2021 年 6 月に Apache Attic 入り（開発終了）である旨を補足。「Logsatsh」は原文ママ |
| `DNET_ApachePig.md` | Apache Pig が 2025 年に Apache Attic 入り（開発終了）である旨を補足 |
| `DNET_KafkaTutorial.md` | Kafka 3.x 以降 KRaft モードが標準となり Kafka 4.0（2025 年）で ZooKeeper モードが削除された旨、`--zookeeper` が廃止され `--bootstrap-server` を使う旨を補足 |
| `DNET_HadoopStreaming.md` | Hadoop Streaming は標準入出力を介して任意の言語で MapReduce を書く仕組みであり、いわゆるストリーム処理系ではない旨を注記（本文の分類は元 Wiki の位置付け） |
| `DNET_ApacheTez.md` | 「〜記述することが可能）⁠。」の閉じ括弧のみが残っている点と行末の不可視文字（U+2060）は原文ママ |
| `DNET_AsakusaFramework.md` | 「Aasakusafw/asakusafw」は原文ママ |
| `DNET_FluentdEmbulk.md` | Fluentd が CNCF の Graduated プロジェクトであり Fluent Bit も広く使われている旨を補足 |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・他ページのアンカへのリンクになっていた箇所は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 「戻る」の並びに自ページが含まれる箇所は、その旨を補ってプレーン・テキストとした。

- `DNET_ApachePig.md` の打ち消し線は、`~~…~~` だと行末の `~` が
  PukiWiki の改行記法と紛らわしいため `<del>…</del>` に置き換えた。
  「戻る」の階層表現にある `'>`（PukiWiki の整形無効化）は原文ママとした。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
  フェンス付きコードブロックにした。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [Azure Databricksチュートリアル](MS_AzureDatabricksTutorial) /
  [Azure Event Hubsチュートリアル](MS_AzureEventHubsTutorial) /
  [Kafka .NET クライアント](MS_KafkaDotNetClient) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 14 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 27 箇所を Markdown リンクに張り替えた
  （`DNET_Hadoop.md` / `DNET_ApacheHive.md` / `DNET_ApacheSpark.md` /
  `DNET_SparkSQL.md` / `DNET_SparkStreaming.md` / `DNET_PySpark.md` /
  `DNET_JupyterNotebook.md` / `DNET_DistributedProcessing.md` /
  `DNET_DistributedProcessingBatch.md` / `DNET_DistributedProcessingCollect.md` /
  `DNET_DistributedProcessingStream.md` ほか）。

- 本フェーズで新たに参照された 1 ページ（「Asakusa Frameworkファースト・ステップ」）を
  TODO.md に予約した。

### フェーズ53（10ページ・添付28点）

配置先: `dotnetdevinfra/`

Apache NiFi（ファースト／セカンド・ステップ、Processor、ExecuteScript Processor）、
Cloud Foundry（ファースト／セカンド・ステップ）、OpenShiftの設定画面、
Amazon S3 / RCFile / Kong の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Apache NiFiファースト・ステップ | [`DNET_ApacheNiFiFirstStep.md`](DNET_ApacheNiFiFirstStep) | `dotnetdevinfra/` | 2020-02-21 |
| Apache NiFiセカンド・ステップ | [`DNET_ApacheNiFiSecondStep.md`](DNET_ApacheNiFiSecondStep) | `dotnetdevinfra/` | 2021-01-12 |
| Apache NiFi - Processor | [`DNET_ApacheNiFiProcessor.md`](DNET_ApacheNiFiProcessor) | `dotnetdevinfra/` | 2020-05-04 |
| Apache NiFi - ExecuteScript Processor | [`DNET_ApacheNiFiExecuteScript.md`](DNET_ApacheNiFiExecuteScript) | `dotnetdevinfra/` | 2018-07-13 |
| Amazon S3 | [`DNET_AmazonS3.md`](DNET_AmazonS3) | `dotnetdevinfra/` | 2020-09-16 |
| RCFile | [`DNET_RCFile.md`](DNET_RCFile) | `dotnetdevinfra/` | 2020-09-11 |
| OpenShiftの設定画面 | [`DNET_OpenShiftSettings.md`](DNET_OpenShiftSettings) | `dotnetdevinfra/` | 2018-06-20 |
| Cloud Foundryファースト・ステップ | [`DNET_CloudFoundryFirstStep.md`](DNET_CloudFoundryFirstStep) | `dotnetdevinfra/` | 2021-04-05 |
| Cloud Foundryセカンド・ステップ | [`DNET_CloudFoundrySecondStep.md`](DNET_CloudFoundrySecondStep) | `dotnetdevinfra/` | 2021-04-05 |
| Kong | [`DNET_Kong.md`](DNET_Kong) | `dotnetdevinfra/` | 2021-06-24 |

添付ファイル（28 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| Apache NiFiファースト・ステップ | 1.png / 2-1.png / 2-2.png / 3.png 〜 11.png（12 点） | `DNET_ApacheNiFiFirstStep_1.png` 〜 `DNET_ApacheNiFiFirstStep_12.png` |
| Apache NiFiセカンド・ステップ | 1-1.png / 1-2.png / 2-2.png / 3-2.png / 3-3.png / 4-1.png / 4-2.png / 5-2.png / 6-2.png（9 点） | `DNET_ApacheNiFiSecondStep_1.png` 〜 `DNET_ApacheNiFiSecondStep_9.png` |
| Apache NiFiセカンド・ステップ | Lab1/Lab2/Lab3-NiFi-Learn-Ropes.xml、CreateWebAPI.xml、ScrapingImplementation.xml、ExecuteSQLSample.xml、16302-trafficlocs-data-for-simulator.zip（7 点） | `DNET_ApacheNiFiSecondStep_` + 元のファイル名 |
| Apache NiFi - Processor | SQLFromJSON.xml | `DNET_ApacheNiFiProcessor_SQLFromJSON.xml` |
| Cloud Foundryファースト・ステップ | 1.png / 2.png / 3.png（3 点） | `DNET_CloudFoundryFirstStep_1.png` 〜 `DNET_CloudFoundryFirstStep_3.png` |

※ 添付画像は本文中に現れる順で `_1` から連番を振り直した
（見出し・代替テキストの番号は元 Wiki の手順番号のまま）。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_ApacheNiFiSecondStep.md` | 元 Wiki の「RDBMS処理を実装してみる。」で「Processorを追加する。」と「Connectionで接続する。」に同一のアンカ ID（`#t52d0467`）が重複して振られていた点を注記（GitHub Wiki では見出しからアンカが生成されるため問題にならない）。「Controller Serviceとは、コチラを参照。」のリンク先（`ApacheNiFi`）は元 Wiki 側にページの実体が無い（リンク切れ）ため注記に変更 |
| `DNET_ApacheNiFiProcessor.md` | 本文からは参照されていないが元ページに添付されていた `SQLFromJSON.xml` を「添付ファイル」節として配置 |
| `DNET_RCFile.md` | 現在の Hadoop / Spark エコシステムでは ORC・Parquet が主流であり RCFile は歴史的な位置付けである旨を補足 |
| `DNET_OpenShiftSettings.md` | `<application-name>` などの山括弧は HTML タグとして解釈されるため実体参照で記述 |
| 各ページ | 本文の無い見出し（`DNET_Kong.md` の「キャッシング」「ログ」ほか）は、その旨を明示した |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした。
  特に `DNET_ApacheNiFiSecondStep.md` は「準備」「Processorを追加する。」
  「Connectionで接続する。」「Processorを設定する。」「データフローを実行する。」が
  章ごとに繰り返されるため、すべての小見出しに章名を補った。
  `DNET_ApacheNiFiFirstStep.md`（「データフロー」「ポイント」「動作確認」ほか）、
  `DNET_CloudFoundryFirstStep.md`（「リソースの作成」「アプリケーションの動作確認」）、
  `DNET_CloudFoundrySecondStep.md`（「ソースコードの取得」ほか）も同様。

- 「戻る」の並びに自ページが含まれる箇所は、その旨を補ってプレーン・テキストとした。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
  フェンス付きコードブロックにした。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [ASP.NET Coreの開発](MS_ASPNETCoreDevelopment) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 9 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 17 箇所を Markdown リンクに張り替えた
  （`DNET_ApacheNiFi.md` / `DNET_ApacheHive.md` / `DNET_CloudFoundry.md` /
  `DNET_CloudFoundrySecondStep.md` / `DNET_OpenShift.md` /
  `DNET_OpenShiftFirstStep.md` / `DNET_SparkStreaming.md` / `DNET_APIGateway.md` ほか）。

- 本フェーズで新たに参照された 2 ページ
  （「Apache NiFi - RDBMS系のProcessor」「Apache NiFi - ビッグデータ系のProcessor」）を
  TODO.md に予約した。

### フェーズ54（10ページ・添付1点）

配置先: `dotnetdevinfra/`

LangFlow の step by step（ファースト〜4th）、AI コーディング・エージェント
（OpenAI Codex / Google Antigravity / Cursor）、Kaggle Notebook /
Google Colaboratory / NoSQL - HTAP の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| LangFlowのファースト・ステップ | [`DNET_LangFlowFirstStep.md`](DNET_LangFlowFirstStep) | `dotnetdevinfra/` | 2025-12-01 |
| LangFlowのセカンド・ステップ | [`DNET_LangFlowSecondStep.md`](DNET_LangFlowSecondStep) | `dotnetdevinfra/` | 2025-06-25 |
| LangFlowのサード・ステップ | [`DNET_LangFlowThirdStep.md`](DNET_LangFlowThirdStep) | `dotnetdevinfra/` | 2025-06-24 |
| LangFlowの4thステップ | [`DNET_LangFlow4thStep.md`](DNET_LangFlow4thStep) | `dotnetdevinfra/` | 2025-06-26 |
| OpenAI Codex | [`DNET_OpenAICodex.md`](DNET_OpenAICodex) | `dotnetdevinfra/` | 2026-07-21 |
| Google Antigravity | [`DNET_GoogleAntigravity.md`](DNET_GoogleAntigravity) | `dotnetdevinfra/` | 2026-07-21 |
| Cursor | [`DNET_Cursor.md`](DNET_Cursor) | `dotnetdevinfra/` | 2026-07-21 |
| Kaggle - Notebook (Kernel) | [`DNET_KaggleNotebook.md`](DNET_KaggleNotebook) | `dotnetdevinfra/` | 2022-12-19 |
| Google Colaboratory | [`DNET_GoogleColaboratory.md`](DNET_GoogleColaboratory) | `dotnetdevinfra/` | 2025-10-14 |
| NoSQL - HTAP | [`DNET_NoSQLHTAP.md`](DNET_NoSQLHTAP) | `dotnetdevinfra/` | 2020-09-08 |

添付ファイル（1 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| Google Colaboratory | mount.png | `DNET_GoogleColaboratory_1.png` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_KaggleNotebook.md` | 「使えるメモリが通常16GBから16GBに3GB減る。」は数値が同じで意味を成さない（「16GBから13GBに」の誤記と読める）。見出し「のダウンロードとアップロード」の先頭欠落、「（先頭に[!]が要らない模様。」の閉じ括弧欠落もあわせて注記（本文は原文ママ） |
| `DNET_GoogleColaboratory.md` | 「ココからコード・ファイルは開けいない」「優先度が低いことある」「CU消費量：… T4 ≒ 2/時間）、…」の閉じ括弧のみが残っている点は原文ママとして注記 |
| `DNET_LangFlowFirstStep.md` | 元 Wiki の「クイック・スタート２」にあった、リンク先がページではない Markdown リンク（`▶` の行）は、リンクとして機能しないため全角括弧のプレーン・テキストに置き換えた |
| `DNET_OpenAICodex.md` / `DNET_GoogleAntigravity.md` / `DNET_Cursor.md` | 元 Wiki は見出しの骨組みのみで本文が無いため、その旨を各節に明示した |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・他ページのアンカへのリンクになっていた箇所は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 「戻る」の並びにある自ページは、元 Wiki では自動リンクを避けるために
  HTML 実体参照（`&#76;angFlow…`）で書かれていたが、
  その旨を補ってプレーン・テキストとした。

- 同名の見出しが章ごとに繰り返され GitHub Wiki でアンカが衝突するため、
  節名・章名を括弧で補って一意にした
  （`DNET_LangFlowFirstStep.md` の「テンプレート選択」「作成の手順」
  「[Playground]で実行」、`DNET_LangFlow4thStep.md` の「SSEモード」「Stdioモード」）。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
  フェンス付きコードブロックにした。ブロック内に ``` を含むプロンプトは、
  外側を 4 個のバッククォートで囲んだ。

- PukiWiki の `+` による番号付きリストは Markdown の番号付きリストに、
  元 Wiki の表は GitHub の表に変換した。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [GitHub Copilot CLI](MS_GitHubCopilotCLI) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 9 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 18 箇所を Markdown リンクに張り替えた
  （`DNET_LangFlow.md` / `DNET_MCP.md` / `DNET_Python.md` / `DNET_ClaudeCode.md` /
  `DNET_Kaggle.md` / `DNET_KaggleGettingStarted.md` / `DNET_DataScienceSkill.md` /
  `DNET_NoSQL.md` ほか）。

- 本フェーズで新たに TODO.md に予約したページは無い。

#### 検査スクリプトの修正（本フェーズ）

`DNET_LangFlowFirstStep.md` には、プロンプトを引用したコードブロックの中に
Markdown 記法（画像記法やリンク記法）が含まれる。
検査スクリプト（`verify97.py` / `dnetchk.py`）はコードブロック内も走査していたため
これらをリンク切れ・画像欠落として誤検出していた。
アンカ検査（`anch.py`）と同様にフェンス付きコードブロックを読み飛ばすよう修正した
（入れ子のフェンスに対応するため、開始フェンスのバッククォート数を記憶して
同じ長さのフェンスで閉じる方式とした）。
この修正により、リポジトリ全体のリンク切れの計上値は 15 → 10 に減っている
（減った 5 件はいずれもコードブロック内の記述に対する誤検出）。

### フェーズ55（10ページ・添付なし）

配置先: `dotnetdevinfra/`

エージェント間プロトコル（A2A / ACP）と拡張機構（Agent Skills / Agent Plugins）、
推論エージェント製品（Microsoft Scout / OSS系）、
チャットUI 3 分類（SaaS系 / プロダクト系 / OSS系）、コーディング向けLLM の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| A2A（Agent2Agent Protocol） | [`DNET_A2A.md`](DNET_A2A) | `dotnetdevinfra/` | 2026-06-17 |
| ACP（Agent Communication Protocol） | [`DNET_ACP.md`](DNET_ACP) | `dotnetdevinfra/` | 2026-06-17 |
| Agent Plugins | [`DNET_AgentPlugins.md`](DNET_AgentPlugins) | `dotnetdevinfra/` | 2026-06-17 |
| Agent Skills | [`DNET_AgentSkills.md`](DNET_AgentSkills) | `dotnetdevinfra/` | 2026-06-17 |
| Microsoft Scout | [`DNET_MicrosoftScout.md`](DNET_MicrosoftScout) | `dotnetdevinfra/` | 2026-07-21 |
| OSS系：OpenClaw、OpenWork、Zapier | [`DNET_OSSAgentProducts.md`](DNET_OSSAgentProducts) | `dotnetdevinfra/` | 2026-07-21 |
| OSS系チャットUI | [`DNET_OSSChatUI.md`](DNET_OSSChatUI) | `dotnetdevinfra/` | 2026-06-29 |
| SaaS系チャットUI | [`DNET_SaaSChatUI.md`](DNET_SaaSChatUI) | `dotnetdevinfra/` | 2026-06-29 |
| プロダクト系チャットUI | [`DNET_ProductChatUI.md`](DNET_ProductChatUI) | `dotnetdevinfra/` | 2026-06-29 |
| コーディング向けLLM | [`DNET_CodingLLM.md`](DNET_CodingLLM) | `dotnetdevinfra/` | 2025-07-31 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_A2A.md` | A2A が Google により 2025 年に公開され同年 Linux Foundation に移管されている旨を補足 |
| `DNET_SaaSChatUI.md` | 「ファイク・ニュース」は原文ママ（「フェイク・ニュース」と思われる）として注記 |
| 各ページ | 本文の無い見出し（「詳細」「参考」ほか）は、その旨を明示した |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・他ページのアンカへのリンクになっていた箇所は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 「戻る」の並びに自ページが含まれる箇所は、その旨を補ってプレーン・テキストとした。
  `DNET_OSSAgentProducts.md` は、元 Wiki が自動リンクを避けるために
  HTML 実体参照（`&#79;penClaw` / `&#79;penWork`）で書いていた箇所である。

- 元 Wiki の表は GitHub の表に変換した（`DNET_SaaSChatUI.md` の比較表）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [GitHub Copilot](MS_GitHubCopilot) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 13 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 31 箇所を Markdown リンクに張り替えた
  （`DNET_LLMAgent.md` / `DNET_MCP.md` / `DNET_ReasoningAgent.md` /
  `DNET_TextGenerationTransformer.md` / `DNET_ChatGPT.md` / `DNET_OpenAI.md` /
  `DNET_LLMTools.md` / `DNET_LLMChatTools.md` / `DNET_OSSLLM.md` /
  `DNET_ClaudeCowork.md` ほか）。
  あわせて `DNET_LLMAgent.md` のページ内リンク 1 箇所を、
  張り替え後の見出しに合わせて修正した。

- 同一の元ページに対して 2 通りの予約ファイル名が残っていた 3 件を整理した
  （「オリジナル・コンテンツ（イキナリLLMコーディング・エージェント）」
  `DNET_LLMCodingAgentOriginal.md` → `DNET_LLMCodingAgent.md`、
  「生成AIを活用した設計書のブレークダウン」
  `DNET_GenAIDesignBreakdown.md` → `DNET_DesignDocBreakdownWithAI.md`、
  「Master Vibe Coding with AI Coding Agents：Claude Code...」
  `DNET_UdemyVibeCoding.md` → `DNET_MasterVibeCoding.md`）。
  参照元 3 ファイルを修正し、TODO.md の重複行 3 行を削除した。

- 本フェーズで新たに TODO.md に予約したページは無い。

### フェーズ56（10ページ・添付なし）

配置先: `dotnetdevinfra/`

生成AIの活用（プログラミング / システム開発 / 設計書のブレークダウン /
コーディング・エージェント / 議事録自動作成）、Hugging Face の Trainer 2 種、
ONNX / AIのアルゴリズム・モデル / BI・AI シミュレーションの 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 生成AIを活用したプログラミング | [`DNET_GenAIProgramming.md`](DNET_GenAIProgramming) | `dotnetdevinfra/` | 2026-07-12 |
| 生成AIを活用したシステム開発 | [`DNET_GenAISystemDevelopment.md`](DNET_GenAISystemDevelopment) | `dotnetdevinfra/` | 2026-07-27 |
| 生成AIを活用した設計書のブレークダウン | [`DNET_DesignDocBreakdownWithAI.md`](DNET_DesignDocBreakdownWithAI) | `dotnetdevinfra/` | 2026-07-03 |
| オリジナル・コンテンツ（イキナリLLMコーディング・エージェント） | [`DNET_LLMCodingAgent.md`](DNET_LLMCodingAgent) | `dotnetdevinfra/` | 2026-07-27 |
| LLMによる議事録自動作成について | [`DNET_LLMMinutesAutoGeneration.md`](DNET_LLMMinutesAutoGeneration) | `dotnetdevinfra/` | 2025-09-26 |
| huggingface/transformers Trainer | [`DNET_HFTransformersTrainer.md`](DNET_HFTransformersTrainer) | `dotnetdevinfra/` | 2026-01-19 |
| huggingface/trl SFTTrainer | [`DNET_HFTRLSFTTrainer.md`](DNET_HFTRLSFTTrainer) | `dotnetdevinfra/` | 2026-01-19 |
| ONNX | [`DNET_ONNX.md`](DNET_ONNX) | `dotnetdevinfra/` | 2022-06-03 |
| AIのアルゴリズム・モデル | [`DNET_AIAlgorithmsAndModels.md`](DNET_AIAlgorithmsAndModels) | `dotnetdevinfra/` | 2024-04-10 |
| BI / AI - シミュレーション | [`DNET_BIAISimulation.md`](DNET_BIAISimulation) | `dotnetdevinfra/` | 2026-05-13 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_ONNX.md` | 元 Wiki の「IR」への PukiWiki リンクは、その名前のページが 3 サイトのダンプいずれにも存在せず（リンク切れ）、文脈から同一ページ内の「IR」節を指すと読めるため同節へのリンクとした。「ai.onnx（Default」の閉じ括弧欠落は原文ママ。ONNX が 2019 年に Linux Foundation 配下となった旨も補足 |
| `DNET_AIAlgorithmsAndModels.md` | 元ページの本文は「あああ」の 1 行のみ（未記載のプレースホルダ状態）で「戻る」も無いため、その旨を記す構成とした |
| `DNET_BIAISimulation.md` | 「物造りのから人間活動を含む」は原文ママ |
| `DNET_LLMCodingAgent.md` | 「自動化スキル」のリンク先（`スキル`）は元 Wiki 側にページの実体が無い（リンク切れ）ため注記に変更 |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しの記法を整理し、リンクは本文側に置いた。

- 「戻る」の並びに自ページが含まれる箇所は、その旨を補ってプレーン・テキストとした。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_GenAIProgramming.md` の「Vibe ～」「Vibe Coding」「Vibe Engineering」、
  `DNET_GenAISystemDevelopment.md` の「CI/CDパイプラインの構築」「Linux構築」
  「OAuth2/OIDCアーキテクチャ開発」「PaaS、CaaSのIaC」「稼働環境」「開発環境」、
  `DNET_LLMCodingAgent.md` の「使える機能」「利用の流れ」）。

- PukiWiki の表は GitHub の表に、`&br;` は `<br>` に変換した
  （`DNET_DesignDocBreakdownWithAI.md` で 11 表・`DNET_HFTRLSFTTrainer.md` で 1 表）。
  元 Wiki 側でヘッダ行（`|…|h`）が無い表は、ヘッダを空欄として出力した。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
  フェンス付きコードブロックにした。

- 本フェーズの 10 ページが移行されたことにより、既存 9 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 20 箇所を Markdown リンクに張り替えた
  （`DNET_LLMUseCases.md` / `DNET_ReasoningAgent.md` / `DNET_MCP.md` /
  `DNET_LLMFT.md` / `DNET_HuggingFace.md` / `DNET_DeepLearning.md` /
  `DNET_BIAI.md` / `MS_GitHubCopilotCodingAgent.md` ほか）。

- 本フェーズで新たに参照された 1 ページ
  （「オリジナル・コンテンツ（イキナリLLMからスタートしたい）」）を TODO.md に予約した。

#### 検査スクリプトの修正（本フェーズ）

`verify97.py` の破損スキャン（`[[` / 行末 `~` / `&br;` / `#contents` / `#ref(`）を、
リンク検査と同様にフェンス付きコードブロックを読み飛ばす対象に変更した。
コードやコマンド出力の中に現れる `[[`（例：`tensor([[...`）などを
PukiWiki 記法の残りとして誤検出していたため。
あわせて、台帳である TODO.md / DONE.md 自身を破損スキャンの対象外とした
（移行メモで PukiWiki 記法を引用しているため）。
これらの修正により、リポジトリ全体の破損スキャンの計上値は 81 → 71 に減っている
（減った分はいずれもコードブロック内の記述、および台帳の引用に対する誤検出）。

### フェーズ57（10ページ・添付なし）

配置先: `dotnetdevinfra/`

Linux の各種手順（チューニング / SELinux / ファイアウォール /
クライアント証明書のオフロード / SHIRASAGI ハンズオン）、OWASP ZAP、
IoT 系（IFTTT / Webサービス連携ツール / CPUアーキテクチャ / センサー）の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Linuxのチューニング | [`DNET_LinuxTuning.md`](DNET_LinuxTuning) | `dotnetdevinfra/` | 2020-02-27 |
| SELinuxの無効化 | [`DNET_SELinuxDisable.md`](DNET_SELinuxDisable) | `dotnetdevinfra/` | 2021-01-18 |
| ファイアウォールの設定方法 | [`DNET_FirewallSettings.md`](DNET_FirewallSettings) | `dotnetdevinfra/` | 2021-01-18 |
| クライアント証明書の認証を中間層にオフロードする。 | [`DNET_ClientCertOffload.md`](DNET_ClientCertOffload) | `dotnetdevinfra/` | 2019-05-16 |
| SHIRASAGIハンズオン参加 | [`DNET_ShirasagiHandsOn.md`](DNET_ShirasagiHandsOn) | `dotnetdevinfra/` | 2017-10-27 |
| OWASP ZAP (Zed Attack Proxy) | [`DNET_OWASPZAP.md`](DNET_OWASPZAP) | `dotnetdevinfra/` | 2020-11-11 |
| IFTTT | [`DNET_IFTTT.md`](DNET_IFTTT) | `dotnetdevinfra/` | 2021-09-30 |
| 複数のWebサービスを連携させるツール | [`DNET_WebServiceIntegrationTools.md`](DNET_WebServiceIntegrationTools) | `dotnetdevinfra/` | 2019-05-12 |
| CPUアーキテクチャ | [`DNET_CPUArchitecture.md`](DNET_CPUArchitecture) | `dotnetdevinfra/` | 2021-04-13 |
| センサー | [`DNET_Sensor.md`](DNET_Sensor) | `dotnetdevinfra/` | 2020-04-28 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_OWASPZAP.md` | Paros の説明中にある「OWASP ZAP」への PukiWiki リンクは、アンカ ID がページ内のどの見出しにも対応しておらず元 Wiki 上でリンク切れだったため、プレーン・テキストとした。本ツールが 2023 年に OWASP を離れ Checkmarx 支援の ZAP として運営されている旨も補足 |
| `DNET_WebServiceIntegrationTools.md` | Microsoft Flow が 2019 年に Power Automate へ改称した旨、myThings が 2019 年にサービス終了した旨を補足 |
| `DNET_IFTTT.md` | IFTTT の「レシピ」が 2016 年の刷新で「アプレット」に改称された旨を補足 |
| `DNET_ClientCertOffload.md` | 末尾の「X-SSL-Client-\*\*」は Markdown の強調と解釈されないようエスケープした |
| 各ページ | 本文の無い見出しは、その旨を明示した |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_FirewallSettings.md` の「無効化」「個別設定」、
  `DNET_OWASPZAP.md` の「概要」「参考」、
  `DNET_CPUArchitecture.md` の「x86」「x64」「x86-64」）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [ASP.NET＋クライアント証明書](MS_ASPNETClientCert) に張り替えた。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
  フェンス付きコードブロックにした。

- 本フェーズの 10 ページが移行されたことにより、既存 9 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 15 箇所を Markdown リンクに張り替えた
  （`DNET_IoT.md` / `DNET_LinuxProcedures.md` / `DNET_LinuxBasicTopics.md` /
  `DNET_TryLinux.md` / `DNET_OSSSecurityTools.md` / `DNET_Raspbian.md` /
  `DNET_WebServiceIntegrationTools.md` ほか）。

- 本フェーズで新たに参照された 1 ページ
  （「高度午前 - コンピューター・システム - ハードウェア」）を TODO.md に予約した。

#### 変換ツールの整備（フェーズ56・57）

本フェーズ群では、コード・表・ページ内アンカの多い大きなページが続いたため、
スクラッチ領域の PukiWiki → Markdown 変換ツールを整備した。

- `pw2md.py`：見出し・箇条書き・行頭空白のプレフォーマット・ブロック・行末 `~` を変換。
  ブロック内に ``` を含む場合は外側を 4 個のバッククォートで囲む。
- `fin.py`：`[[…]]` リンクの解決、`#ref` の画像連番化、`&ref` の添付リンク化、
  継続行のインデント調整。同一ページ内アンカは後段用のマーカーとして残す。
- `tbl.py`：PukiWiki の表（`|…|` / `|…|h`）を GitHub の表に変換し、`&br;` を `<br>` に置換。
- `fixhead.py`：見出しそのものがリンクになっている箇所を、
  プレーン・テキストの見出し＋直下の箇条書きリンクに分解。
- `selfanc.py`：同一ページ内アンカのマーカーを、見出しから生成される
  GitHub のアンカへ解決する。元の `[#xxxxxxxx]` は見出しの出現順で対応付けるため、
  同名見出しの括弧付き一意化を行った後の見出しにも正しく解決できる。

適用順は「変換 → 同名見出しの一意化 → 見出しリンクの分解 → 同一ページ内アンカの解決」。
この順序でないとアンカがずれるため、本フェーズで作成したページは
すべてこの順で作り直して整合を確認している。

### フェーズ58（10ページ・添付なし）

配置先: `dotnetdevinfra/`

IoT デバイス（Wio Node / Wio LTE / Wio Terminal / SORACOM / IoTデバイスの通信）と、
AWS（Amazon WorkSpaces / IAMユーザの作成 / SaaS Boost）、LINE / OSS-DB の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Wio Node | [`DNET_WioNode.md`](DNET_WioNode) | `dotnetdevinfra/` | 2021-04-28 |
| Wio LTE | [`DNET_WioLTE.md`](DNET_WioLTE) | `dotnetdevinfra/` | 2021-04-28 |
| Wio Terminal | [`DNET_WioTerminal.md`](DNET_WioTerminal) | `dotnetdevinfra/` | 2021-04-28 |
| SORACOM | [`DNET_SORACOM.md`](DNET_SORACOM) | `dotnetdevinfra/` | 2020-04-09 |
| IoTデバイスの通信 | [`DNET_IoTDeviceCommunication.md`](DNET_IoTDeviceCommunication) | `dotnetdevinfra/` | 2021-07-06 |
| Amazon WorkSpaces | [`DNET_AmazonWorkSpaces.md`](DNET_AmazonWorkSpaces) | `dotnetdevinfra/` | 2021-04-26 |
| AWSのIAMユーザの作成 | [`DNET_AWSIAMUserCreation.md`](DNET_AWSIAMUserCreation) | `dotnetdevinfra/` | 2020-10-30 |
| AWS SaaS Boost | [`DNET_AWSSaaSBoost.md`](DNET_AWSSaaSBoost) | `dotnetdevinfra/` | 2020-12-08 |
| LINE | [`DNET_LINE.md`](DNET_LINE) | `dotnetdevinfra/` | 2021-09-29 |
| OSS-DB | [`DNET_OSSDB.md`](DNET_OSSDB) | `dotnetdevinfra/` | 2018-02-05 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_LINE.md` | 「みんな使ってるLINE（メッセージ送受信にしか使ってない。」「（QRコード決済」の閉じ括弧欠落は原文ママ。運営会社が LINEヤフー株式会社となっている旨を補足 |
| `DNET_SORACOM.md` | 「グローバルeSIMデータ通信サービス（Soracom Mobile」の閉じ括弧欠落は原文ママ |
| `DNET_AmazonWorkSpaces.md` | 現在は WorkSpaces Personal / WorkSpaces Pools に整理され、ストリーミングプロトコルは PCoIP のほか WSP（DCV）も選択できる旨を補足 |
| `DNET_AWSIAMUserCreation.md` | 現在 AWS は IAM Identity Center による一時認証情報の利用を推奨している旨を補足 |
| `DNET_OSSDB.md` | MySQL の全文検索が 5.6 以降 InnoDB でも利用でき、既定のストレージエンジンが 5.5 以降 InnoDB である旨を補足 |
| 各ページ | 本文の無い見出しは、その旨を明示した |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・他ページのアンカへのリンクになっていた箇所は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 「戻る」の並びに自ページが含まれる箇所は、その旨を補ってプレーン・テキストとした。

- 同名の見出し（`DNET_OSSDB.md` の「概要」）が衝突するため、
  括弧で文脈を補って一意にした。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [Azure Bastion](MS_AzureBastion) /
  [ADO.NETデータプロバイダ](MS_ADONETDataProvider) に張り替えた。

- Open 棟梁 Wiki（opentouryo.osscons.jp）へのリンク（`DNET_AWSSaaSBoost.md` の
  「Open棟梁のV2サービス開発基盤」）は、当該サイトが未移行のため URL のままとした。

- 本フェーズの 10 ページが移行されたことにより、既存 8 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 15 箇所を Markdown リンクに張り替えた
  （`DNET_Wio.md` / `DNET_IoT.md` / `DNET_IoTEdgeComputing.md` / `DNET_IFTTT.md` /
  `DNET_AWS.md` / `DNET_AWSIAM.md` / `DNET_AWSCLI.md` / `DNET_SaaSDesignPoints.md` /
  `DNET_LINEPaaS.md`）。

- 本フェーズで新たに参照された 3 ページ
  （「Grove System」「キャッシュレス決済サービス」「認証サービス」）を TODO.md に予約した。

### フェーズ59（10ページ・添付1点）

配置先: `dotnetdevinfra/`

GitHub の Pull Request 関連 2 ページ、Apache NiFi の Processor 2 分類、
Asakusa Framework ファースト・ステップ、Glade Interface Designer、
Spark MLlib、チャット、eKYC、通知プロバイダの 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Pull Requestのコンフリクトの解消 | [`DNET_PullRequestConflict.md`](DNET_PullRequestConflict) | `dotnetdevinfra/` | 2019-10-04 |
| PublicとPrivate Repository間でPull Requestを送信する。 | [`DNET_PullRequestPublicPrivate.md`](DNET_PullRequestPublicPrivate) | `dotnetdevinfra/` | 2019-10-04 |
| Apache NiFi - RDBMS系のProcessor | [`DNET_ApacheNiFiRDBMSProcessor.md`](DNET_ApacheNiFiRDBMSProcessor) | `dotnetdevinfra/` | 2018-07-13 |
| Apache NiFi - ビッグデータ系のProcessor | [`DNET_ApacheNiFiBigDataProcessor.md`](DNET_ApacheNiFiBigDataProcessor) | `dotnetdevinfra/` | 2021-03-19 |
| Asakusa Frameworkファースト・ステップ | [`DNET_AsakusaFrameworkFirstStep.md`](DNET_AsakusaFrameworkFirstStep) | `dotnetdevinfra/` | 2021-04-05 |
| Glade Interface Designer | [`DNET_GladeInterfaceDesigner.md`](DNET_GladeInterfaceDesigner) | `dotnetdevinfra/` | 2020-10-01 |
| Spark MLlib | [`DNET_SparkMLlib.md`](DNET_SparkMLlib) | `dotnetdevinfra/` | 2022-11-10 |
| チャット | [`DNET_Chat.md`](DNET_Chat) | `dotnetdevinfra/` | 2017-10-20 |
| eKYC（electronic Know Your Customer） | [`DNET_eKYC.md`](DNET_eKYC) | `dotnetdevinfra/` | 2021-02-10 |
| 通知プロバイダ | [`DNET_NotificationProvider.md`](DNET_NotificationProvider) | `dotnetdevinfra/` | 2020-05-28 |

添付ファイル（1 点）

| 元ページ名 | 元の添付ファイル名 | 出力ファイル |
| --- | --- | --- |
| Apache NiFi - RDBMS系のProcessor | SQLFromJSON.xml | `DNET_ApacheNiFiRDBMSProcessor_SQLFromJSON.xml` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_SparkMLlib.md` | 「Redge回帰」は原文ママ（正しくは Ridge 回帰） |
| `DNET_eKYC.md` | 概要の「eKYC（Know Your Customer）」は原文ママ（ページ名のとおり electronic Know Your Customer の略） |
| `DNET_AsakusaFrameworkFirstStep.md` | さくらのナレッジの連載で「（2）」が 2 つ並んでいるのは原文ママ |
| `DNET_GladeInterfaceDesigner.md` | 現在の WSL2 は WSLg により GUI アプリケーションを直接実行できる旨を補足 |
| 各ページ | 本文の無い見出しは、その旨を明示した |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_PullRequestConflict.md` の「方法」「特徴」、`DNET_Chat.md` の「参考」）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [Microsoft Bot Framework](MS_BotFramework) /
  [Microsoft Cognitive Services](MS_MicrosoftCognitiveServices) /
  [Azure Functions](MS_AzureFunctions) / [WSL → WSL2](MS_WSLToWSL2) /
  [Mono Develop](MS_MonoDevelop) /
  [OpenID Connect for Identity Assurance](MS_OIDCIdentityAssurance) に張り替えた。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
  フェンス付きコードブロックにした。

- 本フェーズの 10 ページが移行されたことにより、既存 11 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 16 箇所を Markdown リンクに張り替えた
  （`DNET_GithubPullRequest.md` / `DNET_ApacheNiFiProcessor.md` /
  `DNET_ApacheNiFiSecondStep.md` / `DNET_AsakusaFramework.md` / `DNET_GTKPlus.md` /
  `DNET_ApacheSpark.md` / `DNET_SaaSDesignPoints.md` / `DNET_PushNotification.md` /
  `DNET_mBaaS.md` / `MS_BotFramework.md` ほか）。

- 本フェーズで新たに参照された 4 ページ
  （「Asakusa Frameworkセカンド・ステップ」「次世代認証基盤」「メール送信」「SMS送信」）を
  TODO.md に予約した。

#### 変換ツールの修正（本フェーズ）

`pw2md.py` が、空白だけの行を含むプレフォーマット・ブロックで
無限ループする不具合があったため、ブロックが空になった場合は
その行をそのまま出力して次へ進むよう修正した。

### フェーズ60（10ページ・添付なし）

配置先: `dotnetdevinfra/`

IPA 高度試験の 3 区分（SC / SM / ST）と、SC の「脆弱性」「対策技術 - 防御・侵入検知」
「法制度 - 知的財産権を保護するための法律」、ST の「BSCとKPI・KGI」「CSF・KPI・KGI」、
データサイエンス系の「テスト分野の理論体系（DS）」、
部会運営の「施策の訴求ポイント（例）」の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| SC | [`DNET_SC.md`](DNET_SC) | `dotnetdevinfra/` | 2024-10-07 |
| SM | [`DNET_SM.md`](DNET_SM) | `dotnetdevinfra/` | 2021-02-13 |
| ST | [`DNET_ST.md`](DNET_ST) | `dotnetdevinfra/` | 2021-02-04 |
| SC：脆弱性 | [`DNET_SecurityVulnerabilities.md`](DNET_SecurityVulnerabilities) | `dotnetdevinfra/` | 2021-01-14 |
| SC：対策技術 - 防御・侵入検知 | [`DNET_SCDefenseIDS.md`](DNET_SCDefenseIDS) | `dotnetdevinfra/` | 2022-08-25 |
| SC：法制度 - 知的財産権を保護するための法律 | [`DNET_SCIPLaw.md`](DNET_SCIPLaw) | `dotnetdevinfra/` | 2020-02-12 |
| ST：BSCとKPI・KGI | [`DNET_STBSCKPIKGI.md`](DNET_STBSCKPIKGI) | `dotnetdevinfra/` | 2022-06-01 |
| ST：CSF・KPI・KGI | [`DNET_STCSFKPIKGI.md`](DNET_STCSFKPIKGI) | `dotnetdevinfra/` | 2022-04-25 |
| テスト分野の理論体系（DS） | [`DNET_TestTheoryDS.md`](DNET_TestTheoryDS) | `dotnetdevinfra/` | 2022-05-17 |
| 施策の訴求ポイント（例） | [`DNET_PolicyAppealPoints.md`](DNET_PolicyAppealPoints) | `dotnetdevinfra/` | 2021-11-25 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_SC.md` | 「登録セキスぺ」→「登録セキスペ」（片仮名の「ペ」） |
| `DNET_ST.md` | 書き掛けの「科目免除又」→「科目免除」 |
| `DNET_SecurityVulnerabilities.md` | 書き掛けの「踏み台利」→「踏み台利用」。「外部DNSには内部のソーン情報を登録しない。」→「ゾーン情報」。書き掛けの見出し「脆弱性の」は、配下が脆弱性そのものの説明であるため「脆弱性の詳細」とした |
| `DNET_SCDefenseIDS.md` | パケット・フィルタリング型ファイアウォールの「特徴」の「フィルタリング機能が原始的であるため、…ACLの設定ミスも発生し難い。」は、直前の「結果的にACLの設定が難しい。」および「その他、様々なファイアウォール」の「特徴」（高機能なので設定し易く、設定ミスも発生し難い）との対比から「発生し易い。」の誤記と判断して正した。「検証する見たいな話しッポイ。」→「検証する、みたいな話ッポイ。」 |
| `DNET_SCIPLaw.md` | 「平成14/7/3 工業所有権 → 工業所有権、」→「工業所有権 → 産業財産権」。特許法の法改正の見出し「2017年」は本文の「（平成27年）度特許法改正」と一致しないため「2015年」に正した。著作権法の 2019/1/1 施行分の「2012/5/18成立」→「2018/5/18成立」。あわせて、著作権の保護期間が 2018/12/30 から原則「死後70年」であること、意匠権の存続期間が 2020/4/1 施行の改正で「出願日から25年」になったこと、特許権の「医薬品は5年」が延長登録による最大 5 年の延長を指すことを補足した |
| `DNET_TestTheoryDS.md` | 「NEAP（全米学力調査）」→「NAEP（全米学力調査）」。「企業名と商品　サービス名」（全角空白区切り）→「企業名と商品・サービス名」。ブランドジャパン BtoC の「際立った構成がある」は原文ママ（調査項目としては「際立った個性がある」の可能性がある旨を注記） |
| `DNET_SM.md` / `DNET_ST.md` / `DNET_STBSCKPIKGI.md` / `DNET_PolicyAppealPoints.md` | 本文の無い見出しは、その旨を明示するか適宜まとめた |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_SC.md` の「概要（ISMS）」、
  `DNET_SecurityVulnerabilities.md` の「脆弱性（ネットワーク）」「対策（DNS）」など、
  `DNET_SCDefenseIDS.md` の「種類（F/W）」「設定項目（その他のF/W）」
  「限界・課題（IDS）」など、
  `DNET_SCIPLaw.md` の「概要（特許法）」「法改正（著作権法）」「2019年（特許法）」など）。
  `DNET_SCDefenseIDS.md` では「トラステッドOS」の見出しが 2 階層で重複していたため、
  上位を「トラステッドOS / セキュアOS」とした。

- `DNET_SCDefenseIDS.md` の「NIDSとHIDSの比較」「検知の分類と対応するアクション」は、
  元 Wiki が結合セル（`>` / `~`）を多用した表だったが、
  GitHub Wiki では再現できないため、セルの内容を展開し、
  番号列を「1-1」のような表記に直して平坦な表にした。
  あわせて「NIDSとHIDSの比較」は、基本項目と「検知可能な攻撃」の 2 つの表に分割した。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [VPN](MS_VPN) / [メール](MS_Mail) / [DNSサーバ](MS_DNSServer) /
  [認証基盤](MS_AuthenticationInfrastructure) /
  [ネットワークの基礎編](MS_NetworkBasics) /
  [ネットワーク機器一覧](MS_NetworkDeviceList) /
  [監視・パケット解析編](MS_NetworkMonitoringAndPacketAnalysis) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、既存 12 ファイルの
  予約ファイル名表記（`` `DNET_○○.md` ``）計 19 箇所を Markdown リンクに張り替えた
  （`DNET_Qualification.md` / `DNET_FrontPage.md` / `DNET_DS.md` /
  `DNET_DataAnalysis.md` / `DNET_DataScientist.md` / `DNET_StatisticalAnalysis.md` /
  `DNET_MachineLearning.md` / `DNET_AIProjectManagement.md` / `DNET_OSSLicense.md` /
  `DNET_OSSSecurityTools.md` / `DNET_ProjectSelectionCommittee.md` /
  `MS_AzureWAFSecurity.md`）。
  あわせて `DNET_Qualification.md` の見出しになっていたリンク（「データアナリスト」）を
  プレーン・テキストの見出し＋直下のリンクに直した。

- 本フェーズで新たに参照された 15 ページ
  （「SC：試験」「SC：登録」「SC：基礎」「SC：法制度」「SC：対策技術」
  「SC：システム開発」「SC：マネジメント」「SC：対策技術 - ホストの要塞化」
  「SC：対策技術 - 認証・アクセス制御」「SM：試験」「ST：試験」「ST：基礎」
  「ST：経営戦略立案プロセス」「ST：投資効果」
  「高度午前 - サービス・マネジメント - サービス・マネジメント」）を TODO.md に予約した。

- あわせて、同一の元ページに対して 2 通りの予約ファイル名が残っていた 3 件を整理した。
  - 「SC：対策技術 - 防御・侵入検知」`DNET_SecurityCountermeasureDefense.md`
    → 本フェーズで移行した [SC：対策技術 - 防御・侵入検知](DNET_SCDefenseIDS)
  - 「SC（セキュリティ管理／ISMS）」`DNET_SecurityManagement.md` → [SC](DNET_SC)
  - 「SM（サービス管理／ITIL）」`DNET_ServiceManagement.md` → [SM](DNET_SM)

  参照元 3 箇所（`DNET_AIProjectManagement.md` / `MS_AzureWAFSecurity.md` の 2 箇所）を
  実リンクに張り替え、TODO.md の重複行 3 行を削除した。

### フェーズ61（10ページ・添付なし）

配置先: `dotnetdevinfra/`

情報処理安全確保支援士（SC）の試験・登録と、基礎・法制度・対策技術・システム開発、
対策技術のホストの要塞化、および SM / ST の試験・基礎の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| SC：試験 | [`DNET_SCExam.md`](DNET_SCExam) | `dotnetdevinfra/` | 2023-06-02 |
| SC：登録 | [`DNET_SCRegistration.md`](DNET_SCRegistration) | `dotnetdevinfra/` | 2022-11-29 |
| SC：基礎 | [`DNET_SCBasics.md`](DNET_SCBasics) | `dotnetdevinfra/` | 2021-02-13 |
| SC：法制度 | [`DNET_SCLaw.md`](DNET_SCLaw) | `dotnetdevinfra/` | 2021-01-14 |
| SC：対策技術 | [`DNET_SCCountermeasures.md`](DNET_SCCountermeasures) | `dotnetdevinfra/` | 2021-01-14 |
| SC：システム開発 | [`DNET_SCSystemDevelopment.md`](DNET_SCSystemDevelopment) | `dotnetdevinfra/` | 2021-01-14 |
| SC：対策技術 - ホストの要塞化 | [`DNET_SCHostHardening.md`](DNET_SCHostHardening) | `dotnetdevinfra/` | 2020-10-14 |
| SM：試験 | [`DNET_SMExam.md`](DNET_SMExam) | `dotnetdevinfra/` | 2021-02-13 |
| ST：試験 | [`DNET_STExam.md`](DNET_STExam) | `dotnetdevinfra/` | 2022-04-25 |
| ST：基礎 | [`DNET_STBasics.md`](DNET_STBasics) | `dotnetdevinfra/` | 2022-04-25 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_SCExam.md` | 勉強方法の１年計画の 2 つ目「午前Ⅰ対策に３ヶ月」は、リンク先が午前Ⅱ対策のアンカだったため「午前Ⅱ対策」に正した。「設問を呼んでから」→「設問を読んでから」 |
| `DNET_SCRegistration.md` | 「登録セキスぺ」→「登録セキスペ」（片仮名の「ペ」） |
| `DNET_SCBasics.md` | 「BCMはBPC策定のためのマネジメント」→「BCP策定のための」。「債務分離」→「職務分離」。「サーバで実行し画面の未転送する」→「画面のみを転送する」。リモートデスクトップ サービスの略号「RSD」→「RDS」（2 箇所） |
| `DNET_SCLaw.md` | 「情報セキュリティ・マネジメント・システム - 般概要及び用語」→「一般概要及び用語」。「認定するための国内企画」→「国内規格」。ISO/IEC 27000:2018 のリンク先が「SM：法制度 - ISO/IEC 20000 及び ITIL」になっていたが、ISMS 側の規格であるため [SC](DNET_SC) の該当節への参照に改めた |
| `DNET_SCHostHardening.md` | 「複数文字種をしようしていない。」→「使用していない。」。「推測困難なパスワードの設定」の箇条書きは、見出しと内容が逆に読めるため「弾くべきパスワードの例」である旨を補った |
| `DNET_SCSystemDevelopment.md` | 「運用・保守」の「実施」が「テスト」と同じ「本番前の脆弱性検査 / 診断」になっているのは原文ママ（運用・保守では定期的な実施を指すものと思われる旨を注記） |
| `DNET_STBasics.md` | 「「経営戦略」に剃った戦略」→「沿った戦略」 |
| `DNET_SMExam.md` / `DNET_STExam.md` ほか | 本文の無い見出しは、その旨を明示するか適宜まとめた。特に `DNET_SMExam.md` は「午前」配下に「Ⅰ対策」の見出しが 2 つ並んでおり、GitHub Wiki でアンカが衝突するためまとめて注記に置き換えた |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。
  特に `DNET_SCExam.md` の「対策書籍」配下は、
  元 Wiki が他ページの節構成を見出しリンクで列挙していたため、
  見出し＋直下の箇条書き（節の一覧）という形に整理した。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_SCExam.md` / `DNET_STExam.md` の「Ⅰ対策（午前）」「Ⅱ対策（午後）」
  「対策（午後）」「対策書籍（対策）」「対策書籍（参考）」、
  `DNET_SCRegistration.md` の「登録（費用）」「維持（手順）」、
  `DNET_SCCountermeasures.md` の「予防（機能）」「予防（機密性・完全性）」
  「予防（可用性）」など計 12 箇所、
  `DNET_SCSystemDevelopment.md` の工程毎の「工程」「実施」各 6 箇所と
  「その他（Java）」「その他（ECMAScript）」）。

- `DNET_SCLaw.md` の規格・制度の表は、元 Wiki が結合セル（`~`）を含み、
  セル内に他ページへのリンクを埋め込んでいたため、
  セルの内容を展開して平坦な表にし、参照は表の直後にまとめた。

- `DNET_SCRegistration.md` で元 Wiki が打ち消し線（`%%…%%`）を付けていた箇所は
  `<del>` で表現した。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [ネットワークの基礎編](MS_NetworkBasics) / [DNSサーバ](MS_DNSServer) /
  [仮想化アーキテクチャ](MS_VirtualizationArchitecture) / [クラウド](MS_Cloud) /
  [クラウド利用時の注意事項](MS_CloudUsageConsiderations) /
  [コード・アクセス・セキュリティ](MS_CodeAccessSecurity) /
  [クロス ドメイン接続](MS_CrossDomainConnection) / [JSON](MS_JSON) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、
  既存・新規あわせて 17 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）
  計 38 箇所を Markdown リンクに張り替えた
  （`DNET_SC.md` / `DNET_SM.md` / `DNET_ST.md` /
  `DNET_SecurityVulnerabilities.md` / `DNET_SCDefenseIDS.md` / `DNET_SCIPLaw.md` /
  `DNET_STBSCKPIKGI.md` / `DNET_STCSFKPIKGI.md` ほか）。

- 本フェーズで新たに参照された 16 ページ
  （「SC：試験 - 午後 - パターン＆プラクティス」「高度情報処理技術者試験の午前対策」
  「SC：試験 - 午前Ⅱ / 午後 - 情報処理安全確保支援士の過去問」
  「SC：対策技術 - 暗号 / 電子文書の長期保存 / ログの分析・管理 / 可用性対策」
  「SC：法制度 - 情報セキュリティ（法律とガイドライン） / 電子文書（法令、タイムビジネス関連制度）」
  「SC：システム開発 - プログラミングによるBOF対策」
  「高度午前 - 技術要素 - セキュリティ」「SM：法制度」
  「ST：試験 - 午前Ⅱ / 午後 - ITストラテジストの過去問」「ST：試験 - 午後 - 解法フロー」）を
  TODO.md に予約した。

### フェーズ62（10ページ・添付なし）

配置先: `dotnetdevinfra/`

SC のマネジメントと対策技術（認証・アクセス制御）、ST の経営戦略立案プロセス・投資効果、
高度午前のサービス・マネジメント 2 ページ、および Grove System、
キャッシュレス決済サービス、認証サービス、
Asakusa Framework セカンド・ステップの 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| SC：マネジメント | [`DNET_SCManagement.md`](DNET_SCManagement) | `dotnetdevinfra/` | 2021-01-14 |
| SC：対策技術 - 認証・アクセス制御 | [`DNET_SCAuthAccessControl.md`](DNET_SCAuthAccessControl) | `dotnetdevinfra/` | 2020-10-14 |
| ST：経営戦略立案プロセス | [`DNET_STStrategyPlanningProcess.md`](DNET_STStrategyPlanningProcess) | `dotnetdevinfra/` | 2022-04-25 |
| ST：投資効果 | [`DNET_STInvestmentEffect.md`](DNET_STInvestmentEffect) | `dotnetdevinfra/` | 2022-04-25 |
| 高度午前 - サービス・マネジメント | [`DNET_AdvancedAMServiceManagement.md`](DNET_AdvancedAMServiceManagement) | `dotnetdevinfra/` | 2019-09-01 |
| 高度午前 - サービス・マネジメント - サービス・マネジメント | [`DNET_AdvancedAMServiceManagementSM.md`](DNET_AdvancedAMServiceManagementSM) | `dotnetdevinfra/` | 2019-12-03 |
| Grove System | [`DNET_GroveSystem.md`](DNET_GroveSystem) | `dotnetdevinfra/` | 2021-04-28 |
| キャッシュレス決済サービス | [`DNET_CashlessPaymentService.md`](DNET_CashlessPaymentService) | `dotnetdevinfra/` | 2021-09-29 |
| 認証サービス | [`DNET_AuthenticationService.md`](DNET_AuthenticationService) | `dotnetdevinfra/` | 2021-09-29 |
| Asakusa Frameworkセカンド・ステップ | [`DNET_AsakusaFrameworkSecondStep.md`](DNET_AsakusaFrameworkSecondStep) | `dotnetdevinfra/` | 2021-04-05 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_SCManagement.md` | 「セキュリティ対策瀬品の購入費用」→「セキュリティ対策製品」。「詳細リスク分析」はメリット／デメリットの内容が逆に置かれていたため、見出しを「コスト」「効果」に改めた。「各種明確化」で「情報資産」が 4 回繰り返されていたため 1 つに整理した。iDC の比較表の項番が「10」の行が 4 つ続いていたため 10 - 13 に振り直し、「消化設備」→「消火設備」に正した |
| `DNET_SCAuthAccessControl.md` | 「高い耐タンパ製」→「耐タンパ性」。EAP の認証方式の表の「EPA-TLS」「EPA-TTLS」「PEPA」「EPA-MD5」→「EAP-TLS」「EAP-TTLS」「PEAP」「EAP-MD5」。MLS のアクセス制御ルール例の最終行（一般 / 一般）は関係が「ユーザ＞情報」でありながら全項目が「〇」であったため「ユーザ＝情報」に正した。「SAMLの使用の外」→「仕様の外」。リスクベース認証の「2FA」はリンク先アンカがページ内に存在しなかったためリンクを外し「2FA（2要素認証）」とした |
| `DNET_AdvancedAMServiceManagementSM.md` | 「システム改善案の評価」のリスク側の評価項目が 2 行とも「作業コスト削減」なのは原文ママ（2 行目は別項目の書き掛けと思われる旨を注記） |
| `DNET_STStrategyPlanningProcess.md` / `DNET_STInvestmentEffect.md` / `DNET_CashlessPaymentService.md` ほか | 本文の無い見出しは、その旨を明示するか箇条書きにまとめた。あわせて、参照元での位置付けを補った |

#### 移行メモ

- `DNET_SCManagement.md` の元 Wiki の「概要」は、
  以降の各章と同じ見出しをリンクとして並べた目次であり、
  そのままでは GitHub Wiki でアンカが全て衝突するため、本文（箇条書き）に組み替えた。
  なお元 Wiki では「リスク分析評価手法」の 2 箇所が
  同一のアンカ（`#r5212fb6`）を持っていた。

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_SCManagement.md` の「ISMSの要求（情報資産管理）」「ISMSの要求（人的）」
  「CSIRT（組織体制）」「CSIRT（インシデント管理）」「BCM の要点」「BCP の要点」
  「リスク・アセスメント（規格）」など 20 箇所超、
  `DNET_SCAuthAccessControl.md` の「基礎（認証）」「基礎（認可）」
  「特徴（固定式パスワード）」「特徴（OTP）」「特徴（ICカード）」
  「実施（場所）」「実施（PDCA）」など）。

- 元 Wiki の結合セル（`>` / `~`）を含む表は、GitHub Wiki では再現できないため、
  セルの内容を展開し、番号列は「1-1」のような表記に直して平坦な表にした
  （`DNET_SCAuthAccessControl.md` の ICカードの攻撃手段・対策方法、
  EAP の認証方式、MLS のアクセス制御ルール例、
  `DNET_SCManagement.md` の「リスクの大きさの評価」の定性の表、
  `DNET_AdvancedAMServiceManagementSM.md` の稼働品質率・システム改善案の評価）。
  また `DNET_SCAuthAccessControl.md` の EAP のプロトコル・スタックの図表は、
  表では再現しきれないため層ごとの一覧に整理した。

- `&color(red){...};` による強調は太字にした（`DNET_SCManagement.md`）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [認証基盤](MS_AuthenticationInfrastructure) /
  [ワンタイム・パスワード](MS_OneTimePassword) /
  [生体認証](MS_BiometricAuthentication) /
  [ディレクトリ サービス](MS_DirectoryService) /
  [ネットワークの基礎編](MS_NetworkBasics) /
  [ケルベロス認証](MS_KerberosAuthentication) /
  [SQL Server の障害復旧](MS_SQLServerDisasterRecovery) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、
  既存・新規あわせて 18 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）
  計 32 箇所を Markdown リンクに張り替えた
  （`DNET_Qualification.md` / `DNET_LINE.md` /
  `DNET_WioNode.md` / `DNET_WioLTE.md` / `DNET_WioTerminal.md` /
  `DNET_AsakusaFrameworkFirstStep.md` /
  `DNET_SCExam.md` / `DNET_SCBasics.md` / `DNET_SCLaw.md` /
  `DNET_SCCountermeasures.md` / `DNET_SCSystemDevelopment.md` /
  `DNET_SCDefenseIDS.md` / `DNET_SecurityVulnerabilities.md` /
  `DNET_STExam.md` / `DNET_STBasics.md` /
  `DNET_STBSCKPIKGI.md` / `DNET_STCSFKPIKGI.md` ほか）。

- 本フェーズで新たに参照された 3 ページ
  （「高度午前 - サービス・マネジメント - システム監査」
  「SM：法制度 - ISO/IEC 20000 及び ITIL」「決済サービス」）を TODO.md に予約した。

### フェーズ63（10ページ・添付なし）

配置先: `dotnetdevinfra/`

通知プロバイダ配下のメール送信・SMS送信、認証基盤と次世代認証基盤、
マネジメント・システム、SaaS 設計のポイント配下の SaaS活用 / その他の技術 /
連携OSS確認項目、オンライン決済サービス、SI事業と見積の関連の 10 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| メール送信 | [`DNET_MailSending.md`](DNET_MailSending) | `dotnetdevinfra/` | 2020-09-16 |
| SMS送信 | [`DNET_SMSSending.md`](DNET_SMSSending) | `dotnetdevinfra/` | 2020-02-12 |
| 次世代認証基盤 | [`DNET_NextGenAuthInfrastructure.md`](DNET_NextGenAuthInfrastructure) | `dotnetdevinfra/` | 2021-02-10 |
| 認証基盤 | [`DNET_AuthenticationInfrastructure.md`](DNET_AuthenticationInfrastructure) | `dotnetdevinfra/` | 2022-07-26 |
| マネジメント・システム | [`DNET_ManagementSystem.md`](DNET_ManagementSystem) | `dotnetdevinfra/` | 2019-12-15 |
| SaaS活用 | [`DNET_SaaSUtilization.md`](DNET_SaaSUtilization) | `dotnetdevinfra/` | 2021-09-29 |
| その他の技術 | [`DNET_OtherTechnologies.md`](DNET_OtherTechnologies) | `dotnetdevinfra/` | 2020-08-22 |
| オンライン決済サービス | [`DNET_OnlinePaymentService.md`](DNET_OnlinePaymentService) | `dotnetdevinfra/` | 2021-09-29 |
| 連携OSS確認項目 | [`DNET_OSSIntegrationChecklist.md`](DNET_OSSIntegrationChecklist) | `dotnetdevinfra/` | 2017-11-27 |
| SI事業と見積の関連 | [`DNET_SIBusinessAndEstimation.md`](DNET_SIBusinessAndEstimation) | `dotnetdevinfra/` | 2020-03-15 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_AuthenticationInfrastructure.md` | 「マルチテナント化が難しので」→「難しいので」。「#idcon vol.27」直下の行は、見出し記号が無いまま PukiWiki のアンカ（`[#rec504f3]`）が付いていたため本文として扱った |
| `DNET_SIBusinessAndEstimation.md` | 「リスクは確立程度の問題」→「確率程度の問題」 |
| `DNET_SaaSUtilization.md` / `DNET_OtherTechnologies.md` / `DNET_ManagementSystem.md` ほか | 本文の無い見出しは、その旨を明示するか箇条書きにまとめた |

#### 移行メモ

- ページ名と同じ見出しがあり GitHub Wiki でアンカが衝突する箇所は、見出しを改めた。
  - `DNET_ManagementSystem.md` の「概要 > マネジメント・システム」
    →「マネジメント・システムとは」
  - `DNET_OnlinePaymentService.md` の「参考 > オンライン決済サービス」→「主なサービス」
  - `DNET_AuthenticationInfrastructure.md` の
    「参考 > マイクロソフト系技術情報 Wiki > 認証基盤」は、
    上位見出しの直下の本文にまとめた。

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。
  本文の無い見出しが並ぶだけの箇所（`DNET_SaaSUtilization.md` の参考、
  `DNET_OtherTechnologies.md` の詳細、`DNET_OnlinePaymentService.md` の主なサービス、
  `DNET_ManagementSystem.md` の CSR / その他）は箇条書きにまとめた。

- `DNET_SMSSending.md` にあった .NET 開発基盤部会 Wiki
  （dotnetdevelopmentinfrastructure.osscons.jp）への URL リンクは、
  当リポジトリの該当ページ（SC：法制度 - 情報セキュリティ、ITサービス（規格と制度））への
  参照に置き換えた。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [メール](MS_Mail) /
  [認証基盤](MS_AuthenticationInfrastructure) に張り替えた。

- 本フェーズの 10 ページが移行されたことにより、
  既存・新規あわせて 16 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）
  計 26 箇所を Markdown リンクに張り替えた
  （`DNET_SaaSDesignPoints.md` / `DNET_Service.md` / `DNET_ServiceEstimation.md` /
  `DNET_NotificationProvider.md` / `DNET_LINE.md` / `DNET_mBaaS.md` /
  `DNET_eKYC.md` / `DNET_QRCode.md` / `DNET_NoCodeLowCode.md` /
  `DNET_AuthenticationService.md` / `DNET_CashlessPaymentService.md` /
  `DNET_AdvancedAMServiceManagement.md` / `DNET_PMPQualityManagement.md` /
  `DNET_SC.md` / `DNET_SCManagement.md` ほか）。
  あわせて、箇条書きの直後に見出しが続いて空行が無くなっていた 4 ファイルを整えた。

- 本フェーズで新たに参照された 7 ページ
  （「自己主権型アイデンティティ（SSI）」「分散型アイデンティティ（DID）」
  「Keycloak」「Stripe」「WebPay」「PAY.JP」、および
  Open 棟梁 Wiki 側の「汎用認証サイト（Multi-purpose Authentication Site）」）を
  TODO.md に予約した。

### フェーズ64（17ページ・添付なし）

配置先: `dotnetdevinfra/`

以降のフェーズは、ページ数ではなく元コンテンツの分量で区切る。
本フェーズは 1 ページあたりが小さい 17 ページ（元コンテンツ計 約 55KB）。

SC の対策技術の残り 4 ページとシステム開発の BOF 対策、SM：法制度、
ST：試験の午前Ⅱ / 午後の各ページ、高度情報処理技術者試験の午前対策、
決済サービス、SSI / DID、ゼロトラスト、PAY.JP、WebPay。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| SC：対策技術 - 暗号 | [`DNET_SCCryptography.md`](DNET_SCCryptography) | `dotnetdevinfra/` | 2019-10-30 |
| SC：対策技術 - 電子文書の長期保存 | [`DNET_SCLongTermDocPreservation.md`](DNET_SCLongTermDocPreservation) | `dotnetdevinfra/` | 2020-10-09 |
| SC：対策技術 - ログの分析・管理 | [`DNET_SCLogAnalysisManagement.md`](DNET_SCLogAnalysisManagement) | `dotnetdevinfra/` | 2020-10-15 |
| SC：対策技術 - 可用性対策 | [`DNET_SCAvailabilityMeasures.md`](DNET_SCAvailabilityMeasures) | `dotnetdevinfra/` | 2020-10-09 |
| SC：システム開発 - プログラミングによるBOF対策 | [`DNET_SCBOFCountermeasures.md`](DNET_SCBOFCountermeasures) | `dotnetdevinfra/` | 2020-09-22 |
| SM：法制度 | [`DNET_SMLaw.md`](DNET_SMLaw) | `dotnetdevinfra/` | 2021-02-13 |
| ST：試験 - 午後 - 解法フロー | [`DNET_STExamAfternoonSolutionFlow.md`](DNET_STExamAfternoonSolutionFlow) | `dotnetdevinfra/` | 2021-01-13 |
| ST：試験 - 午前Ⅱ - ITストラテジストの過去問 | [`DNET_STExamAM2PastExams.md`](DNET_STExamAM2PastExams) | `dotnetdevinfra/` | 2021-01-06 |
| ST：試験 - 午後 - ITストラテジストの過去問 | [`DNET_STExamAfternoonPastExams.md`](DNET_STExamAfternoonPastExams) | `dotnetdevinfra/` | 2021-01-13 |
| ST：試験 - 午後 - 用語一覧 | [`DNET_STExamAfternoonGlossary.md`](DNET_STExamAfternoonGlossary) | `dotnetdevinfra/` | 2021-01-06 |
| 高度情報処理技術者試験の午前対策 | [`DNET_AdvancedExamAMPrep.md`](DNET_AdvancedExamAMPrep) | `dotnetdevinfra/` | 2019-10-19 |
| 決済サービス | [`DNET_PaymentService.md`](DNET_PaymentService) | `dotnetdevinfra/` | 2021-09-29 |
| 自己主権型アイデンティティ（SSI） | [`DNET_SelfSovereignIdentity.md`](DNET_SelfSovereignIdentity) | `dotnetdevinfra/` | 2021-02-10 |
| 分散型アイデンティティ（DID） | [`DNET_DecentralizedIdentity.md`](DNET_DecentralizedIdentity) | `dotnetdevinfra/` | 2021-02-10 |
| ゼロトラスト | [`DNET_ZeroTrust.md`](DNET_ZeroTrust) | `dotnetdevinfra/` | 2022-07-26 |
| PAY.JP | [`DNET_PayJP.md`](DNET_PayJP) | `dotnetdevinfra/` | 2021-09-29 |
| WebPay | [`DNET_WebPay.md`](DNET_WebPay) | `dotnetdevinfra/` | 2021-09-29 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_SCCryptography.md` | CRYPTREC 暗号リストの抜粋の表で、公開鍵暗号の「署名 / DSA」の行が 2 行重複していたため 1 行にまとめた。「鍵交共有」→「鍵共有」 |
| `DNET_SCLongTermDocPreservation.md` | 「XSLでプレゼンテーション可能。、活用から…」の余分な読点を除いた |
| `DNET_SCLogAnalysisManagement.md` | 「CSERT」→「CSIRT」。主なログの表の「IDP/IPS」は、リンク先が IDS のアンカだったため「IDS / IPS」に正した |
| `DNET_SCBOFCountermeasures.md` | 「言語使用として」→「言語仕様として」。関数一覧の scanf / sscanf / fscanf の「処理し格納可変個引数に格納」→「処理し可変個引数に格納」。概要の「以下の様に…関数が多い。」は直後に一覧が続かないため「後述のように」とした |
| `DNET_SelfSovereignIdentity.md` | 「名寄せ、追跡が可能なることがある」→「可能になることがある」 |
| `DNET_DecentralizedIdentity.md` | 「チャンレジ」→「チャレンジ」（3 箇所）。「検証するのために使用される」→「検証するために」（2 箇所） |
| `DNET_WebPay.md` | 「以下を読み進めるを解りそうだが」→「読み進めると解りそうだが」。「チャプチャ」→「キャプチャ」（2 箇所）。戻るの並びの「Web Pay」はページ名に合わせて「WebPay」とした |
| `DNET_PayJP.md` | 「認証方法」のリンク先は日本語のフラグメント（`#認証`）を含む URL のため、ページの URL に置き換えた |
| `DNET_STExamAM2PastExams.md` ほか | 「ツボ」など「...」のみの書き掛けは原文ママ。本文の無い見出しは、その旨を明示するか箇条書きにまとめた |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。
  本文の無い見出し（他ページへのリンク）が並ぶだけの箇所
  （`DNET_AdvancedExamAMPrep.md` の詳細、`DNET_PaymentService.md` の詳細、
  `DNET_SCAvailabilityMeasures.md` の冗長化、`DNET_ZeroTrust.md` の
  マイクロソフト系技術情報 Wiki）は箇条書きにまとめた。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_SCBOFCountermeasures.md` の「コンパイラに依る対策（まとめ）」、
  `DNET_STExamAfternoonSolutionFlow.md` の「解法フロー（午後Ⅰ）」「解法フロー（午後Ⅱ）」）。

- 元 Wiki の結合セル（`>` / `~`）を含む表は、GitHub Wiki では再現できないため、
  セルの内容を展開して平坦な表にした
  （`DNET_SCCryptography.md` の CRYPTREC 暗号リスト、
  `DNET_SCLogAnalysisManagement.md` の主なログ、
  `DNET_SCBOFCountermeasures.md` の関数一覧、
  `DNET_SMLaw.md` の ITSMS / BCMS の規格の表）。
  セル内に埋め込まれていた他ページへのリンクは表の直後にまとめた。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [暗号化アルゴリズム](MS_EncryptionAlgorithms) / [VPN](MS_VPN) /
  [IPsec](MS_IPsec) / [SSL/TLS](MS_SSLTLS) / [メール](MS_Mail) /
  [無線LAN](MS_WirelessLAN) / [PKI（公開鍵暗号基盤）](MS_PKI) /
  [サーバ信頼セキュリティ モデル](MS_ServerTrustSecurityModel) /
  [IoT関連の通信プロトコル](MS_IoTCommunicationProtocols) /
  [監視・パケット解析編](MS_NetworkMonitoringAndPacketAnalysis) /
  [バックアップのいろいろ](MS_BackupVariations) /
  [冗長化アーキテクチャ](MS_RedundancyArchitecture) /
  [VC++バージョンアップ](MS_VCPlusPlusUpgrade) /
  [スレッドのスタック](MS_ThreadStack) / [ヒープ](MS_Heap) /
  [FgCF (Financial-grade Cloud Fundamentals)](MS_FgCF) /
  [Azure Bastion](MS_AzureBastion) /
  [Windows Virtual Desktop（WVD）](MS_WindowsVirtualDesktop) /
  [Microsoft Azure Active Directory](MS_AzureActiveDirectory) /
  [cURLコマンド](MS_CurlCommand) に張り替えた。

- 本フェーズの 17 ページが移行されたことにより、
  既存・新規あわせて 18 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）
  計 36 箇所を Markdown リンクに張り替えた
  （`DNET_SCExam.md` / `DNET_SCCountermeasures.md` / `DNET_SCSystemDevelopment.md` /
  `DNET_SCLaw.md` / `DNET_SMExam.md` / `DNET_STExam.md` /
  `DNET_SaaSDesignPoints.md` / `DNET_SaaSUtilization.md` / `DNET_DXPoints.md` /
  `DNET_AuthenticationInfrastructure.md` / `DNET_NextGenAuthInfrastructure.md` /
  `DNET_OnlinePaymentService.md` / `DNET_CashlessPaymentService.md` /
  `DNET_AdvancedAMServiceManagement.md` / `MS_FgCF.md` ほか）。
  あわせて、箇条書きの直後に本文が続いて空行が無くなっていた 4 ファイルを整えた。

- 本フェーズで新たに参照された 5 ページ
  （「高度午前 - コンピューター・システム」「高度午前 - コンピューター・システム - システム」
  「高度午前 - 技術要素」「高度午前 - 開発技術」「高度午前 - 企業と法務」）を
  TODO.md に予約した。

### フェーズ65（6ページ・添付なし）

配置先: `dotnetdevinfra/`

1 ページあたりが大きい 6 ページ（元コンテンツ計 約 78KB）。
SC：法制度の規格・制度／GDPR／電子文書と、高度午前の技術要素 - セキュリティ 3 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| SC：法制度 - 情報セキュリティ、ITサービス（規格と制度） | [`DNET_SCLawInfoSecITService.md`](DNET_SCLawInfoSecITService) | `dotnetdevinfra/` | 2020-10-14 |
| SC：法制度 - GDPR | [`DNET_SCLawGDPR.md`](DNET_SCLawGDPR) | `dotnetdevinfra/` | 2019-12-16 |
| SC：法制度 - 電子文書（法令、タイムビジネス関連制度） | [`DNET_SCLawElectronicDocuments.md`](DNET_SCLawElectronicDocuments) | `dotnetdevinfra/` | 2019-12-28 |
| 高度午前 - 技術要素 - セキュリティ | [`DNET_AdvancedAMSecurity.md`](DNET_AdvancedAMSecurity) | `dotnetdevinfra/` | 2020-10-05 |
| 高度午前 - 技術要素 - セキュリティ - 暗号・認証 | [`DNET_AdvancedAMSecurityCryptoAuth.md`](DNET_AdvancedAMSecurityCryptoAuth) | `dotnetdevinfra/` | 2020-10-12 |
| 高度午前 - 技術要素 - セキュリティ - 各種攻撃手法 | [`DNET_AdvancedAMSecurityAttacks.md`](DNET_AdvancedAMSecurityAttacks) | `dotnetdevinfra/` | 2019-08-25 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_SCLawInfoSecITService.md` | 「（TOE : Target Of Evaluate）」→「Target Of Evaluation」。ST の内容の「SE概説」→「ST概説」。機能クラス FCO「通信の参加者の識別の保証する」→「識別を保証する」、FPR「他社によるID」→「他者による」。PCI DSS 12 要件の「マルウェアにしてすべてのシステムを保護し」→「マルウェアに対して」。NIST CSF ティア1「（Partical）」→「（Partial）」 |
| `DNET_SCLawGDPR.md` | 欧州経済領域の略号「EAA」→「EEA」（3 箇所、他の箇所では EEA 表記）。「以下のいずれかの要件を満たしに行く必要がある」→「満たす必要がある」。制裁「１」の「1000万ユーロ（1ユーロ125円とすると25億円）」は換算が合わないため「12.5億円」に正した。「透明性とプライバシを改善は」→「プライバシの改善は」。あわせて GDPR が 2018/5/25 に施行済みである旨を補足 |
| `DNET_SCLawElectronicDocuments.md` | 「2016年：上j機の金額基準」→「上記の金額基準」 |

#### 移行メモ

- `DNET_SCLawInfoSecITService.md` の CMMI-DEV のプロセス領域の表は、
  元 Wiki が成熟度レベルを 4 列（2 / 3 / 4 / 5）で表す形式だったが、
  値の置かれた列と値そのもの（2 - 5）が一致しない行が複数あったため、
  値のほうを採用して 1 列にまとめた。
  同ページの EAL の表も、結合セルを展開して平坦な表にした。

- `DNET_SCLawInfoSecITService.md` の行頭空白による図
  （CSF / ISMS / CIS Controls / PCI DSS の 4 象限）は、
  フェンス付きコードブロックにした。

- 元 Wiki の `[[SMS]]` は、リンク先が元 Wiki 側に存在しない（リンク切れ）ため
  プレーン・テキストとした。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_SCLawInfoSecITService.md` の「概要（ISO/IEC 15408）」「概要（FIPS 140）」
  「概要（PCI DSS）」「概要（CMMI）」「国内対応状況（ISO/IEC 15408）」
  「国内対応状況（FIPS 140）」、
  `DNET_AdvancedAMSecurity.md` の「各種攻撃手法（対策）」）。

- `DNET_AdvancedAMSecurityAttacks.md` は、元 Wiki がほぼ全て
  「SC：脅威」の各節への見出しリンクで構成されていたため、
  リンク先を概要にまとめて記載したうえで、各項目は箇条書きに整理した。
  `DNET_AdvancedAMSecurityCryptoAuth.md` の「その他の認証」配下も同様に
  箇条書きにまとめた（ページ内から参照される「多要素認証（2FA）」は見出しとして残した）。

- 元 Wiki の「自己証明型身分証明」は
  「自己主権型アイデンティティ（SSI）」への転送のみのページだったため、
  [自己主権型アイデンティティ（SSI）](DNET_SelfSovereignIdentity) を直接参照した。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [Azure Kubernetes Service (AKS)](MS_AKS) / [無線LAN](MS_WirelessLAN) /
  [SSL/TLS](MS_SSLTLS) / [SSH](MS_SSH) / [RDP](MS_RDP) / [VPN](MS_VPN) /
  [暗号化アルゴリズム](MS_EncryptionAlgorithms) / [証明書](MS_Certificate) /
  [TPM（Trusted Platform Module）](MS_TPM) /
  [認証基盤](MS_AuthenticationInfrastructure) に張り替えた。

- 本フェーズの 6 ページが移行されたことにより、
  既存・新規あわせて 11 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）
  計 19 箇所を Markdown リンクに張り替えた
  （`DNET_SCLaw.md` / `DNET_SCExam.md` / `DNET_SCBasics.md` /
  `DNET_SCDefenseIDS.md` / `DNET_SCSystemDevelopment.md` /
  `DNET_SCAuthAccessControl.md` / `DNET_SCLogAnalysisManagement.md` /
  `DNET_SMSSending.md` / `DNET_PMPQualityManagement.md` /
  `DNET_OpenArchitecture.md` ほか）。

- 本フェーズで新たに参照された 1 ページ（「マルチシグ」）を TODO.md に予約した。

### フェーズ66（4ページ・添付なし）

配置先: `dotnetdevinfra/`

1 ページあたりが大きい 4 ページ（元コンテンツ計 約 64KB）。
SC：法制度の個人情報・マイナンバー／情報セキュリティ（法律とガイドライン）／
内部統制と、SC：脅威 - DoS攻撃。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| SC：法制度 - 個人情報、マイナンバー（法律と制度） | [`DNET_SCLawPersonalInfoMyNumber.md`](DNET_SCLawPersonalInfoMyNumber) | `dotnetdevinfra/` | 2023-03-04 |
| SC：法制度 - 情報セキュリティ（法律とガイドライン） | [`DNET_SCLawInfoSecGuidelines.md`](DNET_SCLawInfoSecGuidelines) | `dotnetdevinfra/` | 2020-01-11 |
| SC：法制度 - 内部統制に関する法制度 | [`DNET_SCInternalControlLaw.md`](DNET_SCInternalControlLaw) | `dotnetdevinfra/` | 2021-12-14 |
| SC：脅威 - DoS攻撃 | [`DNET_SecurityThreatsDoS.md`](DNET_SecurityThreatsDoS) | `dotnetdevinfra/` | 2020-08-25 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_SCLawPersonalInfoMyNumber.md` | 「電子計算機を使用た個人情報を含む情報の集合体」→「使用した」。「内容を糧に変えられる。」→「勝手に変えられる。」。「国政庁長官」→「国税庁長官」。マイナンバーのガイドライン（事業者編）の表で「(A)事務範囲の明確化」と「(D)事務範囲の明確化」が同一名称なのは原文ママ |
| `DNET_SCLawInfoSecGuidelines.md` | 電子署名法の骨子の「申請に成立したものと推定する。」→「真正に成立したものと推定する。」。通信傍受法の対象犯罪の「集団密航、」の末尾の読点を除いた。特定電子メール法の「（法律第137号）」は通信傍受法と同じ番号になっているが原文ママ |
| `DNET_SCInternalControlLaw.md` | 米SOX法の経緯の「会計不祥事に向けて、-米国政府が制定」の余分なハイフンを除いた。「有力情報の完全性・正確性・正当性等」→「入力情報の」。「近年、増加、多様化　複雑化」の全角空白を「・」に改めた。なお IT事務処理統制と IT全般統制の評価内容は一般的な区分と入れ替わっている可能性があるため、原文ママとしたうえで注記した |
| `DNET_SecurityThreatsDoS.md` | 行末に残っていた全角空白を除いた |

#### 移行メモ

- 同名の見出しが多数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした。
  - `DNET_SCLawPersonalInfoMyNumber.md`：
    「概要（マイナンバー法）」「概要（プライバシー・マーク制度）」「JIS Q 15001（規格）」
  - `DNET_SCLawInfoSecGuidelines.md`：
    「概要（コンピュータ犯罪）」「概要（サイバーセキュリティ基本法）」
    「概要（経営ガイドライン）」「概要（電子署名法）」「概要（通信傍受法）」
    「概要（特定電子メール法）」「法改正（サイバーセキュリティ基本法）」
    「改正（通信傍受法）」「改正（特定電子メール法）」
  - `DNET_SCInternalControlLaw.md`：
    「概要（内部統制）」「概要（米SOX法）」「概要（日本版SOX法）」「概要（COBIT）」
    「経緯（米SOX法）」「経緯（日本版SOX法）」
  - `DNET_SecurityThreatsDoS.md`：
    「影響（DoS）／（DDoS）／（DRDoS）／（EDoS）」「攻撃手法（〜）」「対策（〜）」
    および各 Flood 攻撃の「（対策）」側（計 20 箇所超）

- 元 Wiki の結合セル（`>` / `~`）を含む表は、GitHub Wiki では再現できないため、
  セルの内容を展開して平坦な表にした
  （個人情報保護法関連五法の構成、マイナンバーのガイドライン（事業者編）、
  個人にまつわる情報の区別）。

- `DNET_SCInternalControlLaw.md` の東芝事件の手口にあった行頭空白の 1 行（原価の式）は、
  フェンス付きコードブロックにした。

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
  本文の無い見出しは、その旨を明示した。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [暗号化アルゴリズム](MS_EncryptionAlgorithms) / [証明書](MS_Certificate) /
  [DNSサーバ](MS_DNSServer) に張り替えた。

- 本フェーズの 4 ページが移行されたことにより、
  既存・新規あわせて 11 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）
  計 17 箇所を Markdown リンクに張り替えた
  （`DNET_SCLaw.md` / `DNET_SCExam.md` / `DNET_SCLawGDPR.md` /
  `DNET_SecurityVulnerabilities.md` / `DNET_SCAvailabilityMeasures.md` /
  `DNET_AdvancedAMSecurity.md` / `DNET_AdvancedAMSecurityAttacks.md` /
  `DNET_AIProjectManagement.md` / `DNET_MachineLearning.md` /
  `MS_AzureDDoSProtection.md` ほか）。

### フェーズ67（9ページ・添付なし）

配置先: `dotnetdevinfra/`

元コンテンツ計 約 58KB。高度午前の目次 3 ページ
（コンピューター・システム / 技術要素 / 開発技術）と、
その配下のシステム・ソフトウェア・ハードウェア、
技術要素の MMI・マルチメディア・ネットワーク。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 高度午前 - コンピューター・システム | [`DNET_AdvancedAMComputerSystem.md`](DNET_AdvancedAMComputerSystem) | `dotnetdevinfra/` | 2019-08-12 |
| 高度午前 - 技術要素 | [`DNET_AdvancedAMTechElements.md`](DNET_AdvancedAMTechElements) | `dotnetdevinfra/` | 2019-08-12 |
| 高度午前 - 開発技術 | [`DNET_AdvancedAMDevTech.md`](DNET_AdvancedAMDevTech) | `dotnetdevinfra/` | 2019-08-12 |
| 高度午前 - コンピューター・システム - システム | [`DNET_AdvancedAMSystem.md`](DNET_AdvancedAMSystem) | `dotnetdevinfra/` | 2020-08-25 |
| 高度午前 - コンピューター・システム - ソフトウェア | [`DNET_AdvancedAMSoftware.md`](DNET_AdvancedAMSoftware) | `dotnetdevinfra/` | 2019-08-12 |
| 高度午前 - コンピューター・システム - ハードウェア | [`DNET_AdvancedAMHardware.md`](DNET_AdvancedAMHardware) | `dotnetdevinfra/` | 2021-05-01 |
| 高度午前 - 技術要素 - MMI（マンマシンインターフェイス） | [`DNET_AdvancedAMMMI.md`](DNET_AdvancedAMMMI) | `dotnetdevinfra/` | 2019-08-12 |
| 高度午前 - 技術要素 - マルチメディア | [`DNET_AdvancedAMMultimedia.md`](DNET_AdvancedAMMultimedia) | `dotnetdevinfra/` | 2021-11-30 |
| 高度午前 - 技術要素 - ネットワーク | [`DNET_AdvancedAMNetwork.md`](DNET_AdvancedAMNetwork) | `dotnetdevinfra/` | 2020-10-13 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_AdvancedAMSystem.md` | アムダールの法則の式が「(1 - R) * R/A」と積になっていたが、改善対象外と改善対象の処理時間の和であるため「(1 - R) + R/A」に正した。「MTBFとMTTRの両方がX倍になった場合の故障率」は式が稼働率のものであるため「稼働率」に正した。「8 * 10~7 bit」などの `~` による指数表記は `^` に改めた |
| `DNET_AdvancedAMSoftware.md` | 「断片化しためもりのデフラグメンテーション」→「メモリ」。「プログラマの明示的に指定が必要」→「明示的な指定が必要」 |
| `DNET_AdvancedAMHardware.md` | 熱電変換素子の「ベーゼック効果」→「ゼーベック効果」。チャタリング除去の「RS型フリップフロップ（SRラッチ）」は元 Wiki のページ内アンカ（`#qea864c5`）がページ内に存在しなかったため、同ページの「RSフリップ・フロップ回路」へのリンクに直した |
| `DNET_AdvancedAMMMI.md` | 見出し「二モニックコード」の「二」が漢数字だったため片仮名の「ニモニックコード」に正した |
| `DNET_AdvancedAMMultimedia.md` | 「別名ギャギ : ジャギーノッチバック」の「ギャギ」→「ジャギー」。「ある点のの方向において」→「ある点の方向において」 |
| `DNET_AdvancedAMNetwork.md` | 「Qos(Quality Of Service)」→「QoS」。CDM の「OCode Division Multiplexing」→「Code Division Multiplexing」。「単位時間に謝るビット数」→「誤るビット数」。「通信速度を約束しないさらに安価なサービスをと呼ぶ。」は直後の「ベストエフォート型」を指すため、その旨を補った |

#### 移行メモ

- 目次 3 ページ（コンピューター・システム / 技術要素 / 開発技術）は、
  元 Wiki では本文の無い見出し（他ページへのリンク）が並ぶだけだったため、
  箇条書きにまとめた。
  同様に `DNET_AdvancedAMNetwork.md` の「プロトコル」「管理」配下、
  `DNET_AdvancedAMHardware.md` の「メモリ」配下も箇条書きにまとめた。

- 元 Wiki の行頭空白による図・式は、フェンス付きコードブロックにした
  （`DNET_AdvancedAMSystem.md` のアムダールの法則・稼働率の式、
  `DNET_AdvancedAMSoftware.md` のタスクのガント・チャートと領域割当、
  `DNET_AdvancedAMHardware.md` のクロック構成図、
  `DNET_AdvancedAMNetwork.md` の伝送時間の構成図と連立方程式）。

- 元 Wiki の結合セル（`>`）を含む表は、GitHub Wiki では再現できないため、
  セルの内容を展開して平坦な表にした
  （`DNET_AdvancedAMNetwork.md` の「伝送時間」の選択肢の表）。

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [通信技術](MS_CommunicationTechnologies) /
  [ASP.NETで考慮すべきタイムアウト値](MS_ASPNETTimeoutValues) / [RAID](MS_RAID) /
  [マルチタスク](MS_Multitasking) / [デザイン・パターン](MS_DesignPatterns) /
  [SQL Server でのデッドロック](MS_SQLServerDeadlock) /
  [物理メモリ管理](MS_PhysicalMemoryManagement) / [JavaScript](MS_JavaScript) /
  [無線LAN](MS_WirelessLAN) / [IPv4, v6](MS_IPv4v6) / [TCP, UDP](MS_TCPUDP) /
  [ネットワーク機器一覧](MS_NetworkDeviceList) / [DNSサーバ](MS_DNSServer) /
  [ネットワークの基礎編](MS_NetworkBasics) / [スイッチの冗長化](MS_SwitchRedundancy) /
  [ICMP](MS_ICMP) / [ルーティング プロトコル](MS_RoutingProtocols) /
  [IoT関連の通信プロトコル](MS_IoTCommunicationProtocols) /
  [OSI参照モデル](MS_OSIReferenceModel) /
  [Windowsネットワーク編](MS_WindowsNetworking) /
  [監視・パケット解析編](MS_NetworkMonitoringAndPacketAnalysis) に張り替えた。

- 本フェーズの 9 ページが移行されたことにより、
  既存 4 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）計 10 箇所を
  Markdown リンクに張り替えた
  （`DNET_AdvancedExamAMPrep.md` / `DNET_AdvancedAMSecurity.md` /
  `DNET_SCAvailabilityMeasures.md` / `DNET_Sensor.md`）。

- 本フェーズで新たに参照された 1 ページ
  （「高度午前 - 開発技術 - システム開発技術」）を TODO.md に予約した。

### フェーズ68（5ページ・添付なし）

配置先: `dotnetdevinfra/`

元コンテンツ計 約 77KB。高度午前のコンピュータ、基礎理論、
技術要素 - データベース、開発技術 - ソフトウェア開発管理技術、
プロジェクト・マネジメント。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 高度午前 - コンピューター・システム - コンピュータ | [`DNET_AdvancedAMComputer.md`](DNET_AdvancedAMComputer) | `dotnetdevinfra/` | 2021-04-28 |
| 高度午前 - 基礎理論 | [`DNET_AdvancedAMBasicTheory.md`](DNET_AdvancedAMBasicTheory) | `dotnetdevinfra/` | 2022-07-27 |
| 高度午前 - 技術要素 - データベース | [`DNET_AdvancedAMDatabase.md`](DNET_AdvancedAMDatabase) | `dotnetdevinfra/` | 2023-03-03 |
| 高度午前 - 開発技術 - ソフトウェア開発管理技術 | [`DNET_AdvancedAMSoftwareDevMgmt.md`](DNET_AdvancedAMSoftwareDevMgmt) | `dotnetdevinfra/` | 2019-12-02 |
| 高度午前 - プロジェクト・マネジメント | [`DNET_AdvancedAMProjectManagement.md`](DNET_AdvancedAMProjectManagement) | `dotnetdevinfra/` | 2019-08-12 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_AdvancedAMComputer.md` | 見出し「省力電力機能」→「省電力機能」。フリンの分類の参考リンクが「SISD」の 3 回繰り返しになっていたため、本文に合わせて SISD / SIMD / MISD / MIMD に正した。「都度、ディスクを増設が必要。」→「ディスクの増設が必要。」 |
| `DNET_AdvancedAMBasicTheory.md` | 「ル-プには、終了条件を記載する。」の「-」を長音記号に改めた。「探索手法」の「線形探索」「二分探索」に付いた説明文はそれぞれ「二分探索」「内挿探索」の性質と思われるが、原文ママとしたうえで注記した |
| `DNET_AdvancedAMDatabase.md` | 元 Wiki では「制約と操作」と「関係演算」の 2 つの見出しが同一のアンカ（`#b2b075d7`）を持っていたが、GitHub Wiki では別々のアンカが生成される |
| `DNET_AdvancedAMSoftwareDevMgmt.md` | 「変化駆手法」→「変化駆動型手法」。アジャイルの「Scram」→「Scrum」（3 箇所）。「日本で生産性して海外に輸出する」→「生産して」。「同党の技術」→「同等の技術」。ツール名の「Restyboard」「Scrumsiwe」は原文ママ |
| `DNET_AdvancedAMProjectManagement.md` | 見出し「要因割当」および表の「要因」→「要員割当」「要員」。IFPUG法の「EI : 外部出力」は EO と重複するため「EI : 外部入力」に正した（「EQ : 外部参照」は原文ママ）。「構成管理の対象」は元 Wiki に「コチラが参考になる。」とあるだけでリンク先の記載が無いため、その旨を明示した |

#### 移行メモ

- 元 Wiki の結合セル（`>` / `~`）を含む表は、GitHub Wiki では再現できないため、
  セルの内容を展開して平坦な表にした
  （`DNET_AdvancedAMBasicTheory.md` の 26進数の対応表とカルノー図、
  `DNET_AdvancedAMProjectManagement.md` の割当プラン A / B と開発要員投入計画）。
  26進数の対応表はコードブロック、カルノー図は値のみの 5 列の表に整理し、
  各軸の変数ラベルは表の直後に注記した。

- 元 Wiki の行頭空白による筆算・論理式・図・擬似コードは、
  フェンス付きコードブロックにした
  （`DNET_AdvancedAMComputer.md` の CPI・パイプライン・平均アクセス時間の式、
  `DNET_AdvancedAMBasicTheory.md` の基数変換・カルノー図の論理式・BNF・
  逆ポーランド記法・再帰関数・近似計算、
  `DNET_AdvancedAMDatabase.md` の関連エンティティ・関数従属の図、
  `DNET_AdvancedAMProjectManagement.md` のソフトウェアの評価指標）。

- `&color(red){DISTINCT};` による強調は太字にした（`DNET_AdvancedAMDatabase.md`）。

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
  本文の無い見出しは、その旨を明示した。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [数値の計算方法](MS_NumericCalculation) /
  [SQL Server 結合方式の問題を監視する](MS_SQLServerJoinMethodMonitoring) /
  [DBMSのロック・分離戦略と同時実行制御](MS_DBMSLockingAndIsolation) /
  [SQL Server の障害復旧](MS_SQLServerDisasterRecovery) /
  [構成管理ツール](MS_ConfigurationManagementTools) に張り替えた。

- 本フェーズの 5 ページが移行されたことにより、
  既存・新規あわせて 13 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）
  計 19 箇所を Markdown リンクに張り替えた
  （`DNET_AdvancedExamAMPrep.md` / `DNET_AdvancedAMComputerSystem.md` /
  `DNET_AdvancedAMTechElements.md` / `DNET_AdvancedAMDevTech.md` /
  `DNET_AdvancedAMHardware.md` / `DNET_Qualification.md` /
  `DNET_ArtificialIntelligence.md` / `DNET_MachineLearning.md` /
  `DNET_Pandas.md` / `DNET_Electronics.md` /
  `DNET_IoTDeviceCommunication.md` / `DNET_TestToolsHistory.md` ほか）。

### フェーズ69（4ページ・添付なし）

配置先: `dotnetdevinfra/`

元コンテンツ計 約 74KB。高度午前の開発技術 - システム開発技術、
システム戦略、経営戦略、企業と法務。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 高度午前 - 開発技術 - システム開発技術 | [`DNET_AdvancedAMSystemDevTech.md`](DNET_AdvancedAMSystemDevTech) | `dotnetdevinfra/` | 2022-04-15 |
| 高度午前 - システム戦略 | [`DNET_AdvancedAMSystemStrategy.md`](DNET_AdvancedAMSystemStrategy) | `dotnetdevinfra/` | 2020-03-07 |
| 高度午前 - 経営戦略 | [`DNET_AdvancedAMBusinessStrategy.md`](DNET_AdvancedAMBusinessStrategy) | `dotnetdevinfra/` | 2022-04-25 |
| 高度午前 - 企業と法務 | [`DNET_AdvancedAMCorporateLegal.md`](DNET_AdvancedAMCorporateLegal) | `dotnetdevinfra/` | 2020-05-01 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_AdvancedAMSystemDevTech.md` | INVEST の「Negotiatable」→「Negotiable」。「出荷前の修理費：50万/個」と「出荷前の修理費：200万/個」が同名になっていたが、前提と計算式の対応から後者を「出荷後の修理費」に正した |
| `DNET_AdvancedAMSystemStrategy.md` | 「Requset For Informattion」→「Request For Information」。「ｼｽﾃﾑ化構想」の半角カタカナを全角に改めた。「IIBA（International Institute of Business Analysis」の閉じ括弧を補った。BABOK の「七つの知識エリア」、PMBOK の「九つの知識エリア」は原文ママ |
| `DNET_AdvancedAMBusinessStrategy.md` | 「必用部品」→「必要部品」、「ソフトウェアウェア資産」→「ソフトウェア資産」。「アンゾフの成長戦略, 」の末尾の読点を除いた。「大学の研究活動」の特許に関する記述は原文ママとし、[SC：法制度 - 知的財産権を保護するための法律](DNET_SCIPLaw)への参照を補った |
| `DNET_AdvancedAMCorporateLegal.md` | 変形労働時間制の「紙業終業時間」→「始業終業時間」。「商取引に関する法律」の「特別商取引法」→「特定商取引法」（同ページの他の記載に合わせた）。損益分岐点の式の「変動比"率"」の引用符を除いた |

#### 移行メモ

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_AdvancedAMSystemStrategy.md` の
  「情報戦略（全体最適化計画）」「情報戦略（事業継続計画）」、
  「投資対効果の評価」「投資対効果の評価（参照）」）。

- 元 Wiki の結合セル（`>` / `~`）とセル内改行による縦書きを含む表は、
  GitHub Wiki では再現できないため、平坦な表にした
  （`DNET_AdvancedAMSystemDevTech.md` のシステム開発におけるテスト、
  `DNET_AdvancedAMBusinessStrategy.md` の開発スピードの向上、
  `DNET_AdvancedAMCorporateLegal.md` の製品の部品表・投資の意思決定・
  利益確保の販売量の算出）。

- 元 Wiki の行頭空白による図・式は、フェンス付きコードブロックにした
  （`DNET_AdvancedAMSystemDevTech.md` のデマルコのライフサイクル図と
  エラー埋め込み法・全数検査の計算、
  `DNET_AdvancedAMBusinessStrategy.md` の顧客生涯価値の計算式）。

- `&color(red){...};` による強調は太字にした。

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
  本文の無い見出し（他ページへのリンク）が並ぶだけの箇所
  （`DNET_AdvancedAMCorporateLegal.md` の「知的財産権」「セキュリティ関連法規」配下）は
  箇条書きにまとめた。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への URL リンクは、
  移行済みの [デザイン・パターン](MS_DesignPatterns) /
  [スレッドのスタック](MS_ThreadStack) に張り替えた。

- 本フェーズの 4 ページが移行されたことにより、
  既存・新規あわせて 19 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）
  計 31 箇所を Markdown リンクに張り替えた
  （`DNET_AdvancedExamAMPrep.md` / `DNET_AdvancedAMDevTech.md` /
  `DNET_PMPCommon.md` / `DNET_PMPQualityManagement.md` /
  `DNET_PMPOPMPortfolioManagement.md` / `DNET_PMPOPMProgramLifecycle.md` /
  `DNET_DataAnalysis.md` / `DNET_DataScientist.md` / `DNET_DXPoints.md` /
  `DNET_Marketing.md` / `DNET_ProductionEngineering.md` /
  `DNET_ProjectSelectionCommittee.md` / `DNET_PolicyAppealPoints.md` /
  `DNET_ServiceOperationMaintenance.md` / `DNET_STBasics.md` /
  `DNET_STBSCKPIKGI.md` / `DNET_SCLawInfoSecGuidelines.md` /
  `DNET_SCLawInfoSecITService.md` ほか）。

これで「高度午前」シリーズは、
残り「高度午前 - サービス・マネジメント - システム監査」と
「高度午前Ⅰ - 応用情報の過去問（３年分）」の 2 ページとなった。

### フェーズ70（7ページ・添付なし）

配置先: `dotnetdevinfra/`

元コンテンツ計 約 84KB。PMP：試験シリーズ（テクニックを除く全ページ）。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| PMP：試験 - ガイダンス | [`DNET_PMPExamGuidance.md`](DNET_PMPExamGuidance) | `dotnetdevinfra/` | 2019-03-03 |
| PMP：試験 - 共通、環境、役割 | [`DNET_PMPExamCommon.md`](DNET_PMPExamCommon) | `dotnetdevinfra/` | 2019-03-10 |
| PMP：試験 - 立上 | [`DNET_PMPExamInitiating.md`](DNET_PMPExamInitiating) | `dotnetdevinfra/` | 2022-12-01 |
| PMP：試験 - 計画 | [`DNET_PMPExamPlanning.md`](DNET_PMPExamPlanning) | `dotnetdevinfra/` | 2019-06-30 |
| PMP：試験 - 実行 | [`DNET_PMPExamExecuting.md`](DNET_PMPExamExecuting) | `dotnetdevinfra/` | 2022-07-22 |
| PMP：試験 - 監視・制御 | [`DNET_PMPExamMonitoring.md`](DNET_PMPExamMonitoring) | `dotnetdevinfra/` | 2020-08-25 |
| PMP：試験 - 終結 | [`DNET_PMPExamClosing.md`](DNET_PMPExamClosing) | `dotnetdevinfra/` | 2019-03-08 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_PMPExamGuidance.md` | プロジェクト経験の表のヘッダ「PJ名 \ プロセス群」は Markdown の表で紛らわしいため「PJ名 / プロセス群」とした |
| `DNET_PMPExamCommon.md` | 「カバナンス・レベル」→「ガバナンス・レベル」、「イテレーディブ」→「イテレーティブ」、「変化駆手法」→「変化駆動型手法」 |
| `DNET_PMPExamInitiating.md` | 「アプトプット」→「アウトプット」。「（突出していなくても影響度あるステークホルダーは居る？」の閉じ括弧を補った |
| `DNET_PMPExamPlanning.md` | 「フィードバッグ・応答」→「フィードバック・応答」、「Requset For Informattion」→「Request For Information」、「PMがコントール可能」→「コントロール」、「経済価格調査つき定額契約」→「経済価格調整つき定額契約」。「Q : Quality（品質」等の閉じ括弧を補った |
| `DNET_PMPExamExecuting.md` | 「納入者（サプライヤ、ベンダー、コンストラクター」の閉じ括弧を補った |
| `DNET_PMPExamMonitoring.md` | 「PBM」→「PMB（パフォーマンス測定ベースライン）」（同ページ内の他の記載および `DNET_PMPPlanning.md` に合わせた）。「計画書、文書の更新（PMB変更など」の閉じ括弧を補った |
| `DNET_PMPExamClosing.md` | 「教訓の特定・収取」→「教訓の特定・収集」。「調達文書入札文書」は列挙と判断し「調達文書、入札文書」とした |

#### 移行メモ

- `&color(red){...};` による強調は太字にした。

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  - 同一ページ内のアンカは、見出しから生成されるアンカに張り替え、
  - 他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- 元 Wiki 側にも存在しないページ内アンカを指していたリンクは、
  内容から妥当な参照先に置き換えた
  （`DNET_PMPExamPlanning.md` の「前提条件・制約条件」→ [PMP：試験 - 立上](DNET_PMPExamInitiating)、
  「CV, CPIの差異」→ [PMP：アーンド・バリュー（EV）](DNET_PMPEarnedValue)）。

- `DNET_PMPExamMonitoring.md` には「その他」という見出しが 2 箇所あり
  GitHub Wiki でアンカが衝突するため、基礎知識側を「その他（基礎知識）」とした。

- `DNET_PMPExamExecuting.md` の「統合系」節から自節へ張られていたリンクは
  自己参照になるためプレーン・テキストとした。

- 表（`DNET_PMPExamGuidance.md` のプロジェクト経験、
  `DNET_PMPExamMonitoring.md` の XXX委員会、
  `DNET_PMPExamPlanning.md` のクラッシング／ファスト・トラッキングと脅威／好機）は
  GitHub の表に変換した。

- 本フェーズの 7 ページが移行されたことにより、
  既存 6 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）計 18 箇所を
  Markdown リンクに張り替えた
  （`DNET_PMPExam.md` / `DNET_PMPTeamManagement.md` /
  `DNET_PMPGroupDecision.md` / `DNET_AdvancedAMProjectManagement.md` /
  `DNET_AdvancedAMSoftwareDevMgmt.md` / `DNET_ProductionEngineering.md`）。

これで「PMP：試験」シリーズは、残り「PMP：試験 - テクニック」の 1 ページとなった。

### フェーズ71（7ページ・添付1件）

配置先: `dotnetdevinfra/`

元コンテンツ計 約 74KB。PMP：試験 - テクニック、PMP：PDU の 2 ページ、
および技術・ブロックチェーン系の小ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| PMP：試験 - テクニック | [`DNET_PMPExamTechniques.md`](DNET_PMPExamTechniques) | `dotnetdevinfra/` | 2020-02-05 |
| PMP：PDU - コンピテンシー | [`DNET_PMPPDUCompetency.md`](DNET_PMPPDUCompetency) | `dotnetdevinfra/` | 2024-09-20 |
| PMP：PDU - PMプラクティス | [`DNET_PMPPDUPractice.md`](DNET_PMPPDUPractice) | `dotnetdevinfra/` | 2022-08-26 |
| マルチシグ | [`DNET_MultiSig.md`](DNET_MultiSig) | `dotnetdevinfra/` | 2018-02-15 |
| 足を引っ張る進歩主義者 | [`DNET_ObstructiveProgressive.md`](DNET_ObstructiveProgressive) | `dotnetdevinfra/` | 2023-12-04 |
| SVGとVue | [`DNET_SVGAndVue.md`](DNET_SVGAndVue) | `dotnetdevinfra/` | 2018-03-12 |
| LangFlowのURLComponentのテスト | [`DNET_LangFlowURLComponentTest.md`](DNET_LangFlowURLComponentTest) | `dotnetdevinfra/` | 2025-06-17 |

添付ファイル

| 元ページ名 | 元の添付ファイル | 配置ファイル |
| --- | --- | --- |
| 足を引っ張る進歩主義者 | project_comedy_l.gif | `DNET_ObstructiveProgressive_1.gif` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_PMPExamTechniques.md` | 「リクス・ブレークダウン・ストラクチャ」→「リスク〜」。「(c) クロスビー（フィリップ・B・クロスビー」等の閉じ括弧を補った。「何を問っているか？」→「問うているか？」 |
| `DNET_PMPPDUCompetency.md` | 「情報にリチーチする方法」→「リサーチ」。「（OSSC加入」「（反感耐性」等の閉じ括弧を補った。末尾に `~` が付いていた URL（`jomll8aro-537`）を正した |
| `DNET_PMPPDUPractice.md` | SMART の「Result-based」は原文ママ（一般には Relevant / Result-oriented とも表記される）とし、その旨を移行メモに記した |
| `DNET_MultiSig.md` | 参考リンクの「orangeitems’s diary」の全角アポストロフィを半角にした。本ページが 2018 年時点の情報である旨を移行メモに補った |
| `DNET_SVGAndVue.md` | 元ページは見出しのみで本文が無いスタブ・ページのため、その旨を明記して移行した |
| `DNET_LangFlowURLComponentTest.md` | 元ページは見出しも「戻る」も無く 2 行だけのため、取得対象コンテンツはそのまま残し、タイトル・戻る・概要を補った |

#### 移行メモ

- `&color(red){...};` による強調は太字にした。

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  - 同一ページ内のアンカは、見出しから生成されるアンカに張り替え、
  - 他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_PMPExamTechniques.md` の「概要（ITTO）」、
  `DNET_PMPPDUCompetency.md` の「参考（PMCDF）」「参考（PM-CFW）」、
  `DNET_MultiSig.md` の「メリット（マルチシグ）」「メリット（ホット・ウォレット）」
  「メリット（コールド・ウォレット）」など）。
  また、`DNET_PMPExamTechniques.md` で内容が無く見出しだけだった「プロジェクトの」は
  「プロジェクトの判断材料」とし、`DNET_PMPPDUCompetency.md` の「技術 > 生産技術系」は
  アンカに `>` を含めないため「技術、生産技術系」とした。

- `DNET_PMPPDUCompetency.md` の PMCDF / PM-CFW の図は、元 Wiki ではセル結合
  （`>` / `~`）を使った表で階層を表現していたが、GitHub Wiki ではセル結合を
  再現できないため、結合していた内容を展開したフラットな表にした。

- `DNET_PMPExamTechniques.md` の行頭空白による計算式は、
  フェンス付きコードブロックにした。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの 12 ページ（[.NETバージョンアップ](MS_DotNetVersionUpgrade) /
  [.NETのクロスプラットフォーム対応](MS_DotNetCrossPlatform) /
  [.NET Coreバージョンアップ](MS_DotNetCoreUpgrade) /
  [.NETの署名・暗号化アルゴリズム](MS_DotNetCryptoAlgorithms) /
  [OAuth / OpenID Connectによる課題解決](MS_OAuthOIDCProblemSolving) /
  [SameSite属性の件](MS_SameSiteAttribute) /
  [WSL上での.NET Core開発](MS_DotNetCoreOnWSL) /
  [コンテナのチェーン](MS_ContainerChain) /
  [AKSをセキュアに利用する構築デモ](MS_AKSSecureDemo) / [CI/CD](MS_CICD) /
  [DevOps](MS_DevOps) / [開発支援ツール](MS_DevelopmentSupportTools)）へのリンクに
  張り替えた。Open棟梁 Wiki（opentouryo.osscons.jp）は未移行のため URL のまま残した。

- 「マルチシグ」の「戻る」先である「ブロックチェーン」は未移行のため、
  予約ファイル名表記（`` `DNET_Blockchain.md` ``）のままとした。

- 本フェーズの 7 ページが移行されたことにより、
  既存 14 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）計 33 箇所を
  Markdown リンクに張り替えた
  （`DNET_PMPExam.md` / `DNET_PMPCommon.md` / `DNET_PMPPDU.md` / `DNET_PMPOPM.md` /
  `DNET_PMPPlanningRisk.md` / `DNET_PMPPlanningTime.md` /
  `DNET_AdvancedAMCorporateLegal.md` / `DNET_AdvancedAMProjectManagement.md` /
  `DNET_AdvancedAMSystemStrategy.md` / `DNET_AdvancedAMSecurityCryptoAuth.md` /
  `DNET_ArchitectureAstronaut.md` / `DNET_Technology.md` / `DNET_DXPoints.md` /
  `DNET_ServiceValue.md` ほか、本フェーズで作成した PMP：試験シリーズを含む）。

これで「PMP：試験」シリーズは完了し、「PMP：PDU」シリーズは
残り「PMセミナー」「アジャイル関連」の 2 ページとなった。

### フェーズ72（7ページ・添付なし）

配置先: `dotnetdevinfra/`

元コンテンツ計 約 80KB。PMP：PDU の残り 2 ページ、高度午前の最後のシステム監査、
および企画・生産技術・Android 系のページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| PMP：PDU - PMセミナー | [`DNET_PMPPDUSeminar.md`](DNET_PMPPDUSeminar) | `dotnetdevinfra/` | 2022-08-26 |
| PMP：PDU - アジャイル関連 | [`DNET_PMPPDUAgile.md`](DNET_PMPPDUAgile) | `dotnetdevinfra/` | 2024-09-20 |
| 高度午前 - サービス・マネジメント - システム監査 | [`DNET_AdvancedAMSystemAudit.md`](DNET_AdvancedAMSystemAudit) | `dotnetdevinfra/` | 2020-08-25 |
| ビジネスモデル・キャンバス | [`DNET_BusinessModelCanvas.md`](DNET_BusinessModelCanvas) | `dotnetdevinfra/` | 2021-02-27 |
| マルチサイド・プラットフォーム | [`DNET_MultiSidedPlatform.md`](DNET_MultiSidedPlatform) | `dotnetdevinfra/` | 2020-03-19 |
| 生産性事例収集項目例 | [`DNET_ProductivityDataItems.md`](DNET_ProductivityDataItems) | `dotnetdevinfra/` | 2020-03-12 |
| Androidのデバッグ - トラブルシュート | [`DNET_AndroidDebuggingTroubleshoot.md`](DNET_AndroidDebuggingTroubleshoot) | `dotnetdevinfra/` | 2018-03-28 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_PMPPDUSeminar.md` | 「リクス評価表」→「リスク評価表」、「COCOM」→「COCOMO」、「権利の貴族」→「権利の帰属」、「当前の品質」→「当然の品質」 |
| `DNET_PMPPDUAgile.md` | 「Redyな状態」→「Readyな状態」、「優先慎位付き」→「優先順位付き」、「チーム感依存関係」→「チーム間依存関係」、「リクスの対応」→「リスクの対応」、「価値駆動形開発」→「価値駆動型開発」。財務指標の「NPN」は「NPV（正味現在価値）」の誤記と判断し修正した |
| `DNET_AdvancedAMSystemAudit.md` | 「予備調」→「予備調査」、「取集」→「収集」、「従てヒアリング」→「従って」、「必用なら」→「必要なら」、「確率論を持ちい」→「用い」、「結果が帰るか」→「返るか」、「発生するすることなく」→「発生することなく」。監査リスクの式は「固有リスク」だが説明が「固定リスク」となっていたため式に合わせて統一した |
| `DNET_BusinessModelCanvas.md` | 「しなければならなにこと」→「しなければならないこと」、「バリューコレステレーション」→「バリューコンステレーション」。差別価格の「バージョニング（バージョニング）」は原文ママ |
| `DNET_MultiSidedPlatform.md` | 「Idp」表記を「IdP」に統一した |
| `DNET_ProductivityDataItems.md` | 「Webリッチクライアント」の参照先表記を、リンク先の見出し名に合わせて「C/S物理 n 層」とした |

#### 移行メモ

- `&color(red){...};` による強調は太字にした。

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  - 同一ページ内のアンカは、見出しから生成されるアンカに張り替え、
  - 他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- 元 Wiki 側にも存在しないページ内アンカを指していたリンク
  （`DNET_AdvancedAMSystemAudit.md` の「システム監査人」）はプレーン・テキストとした。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （`DNET_PMPPDUSeminar.md` の「概要（品質管理）」、
  `DNET_BusinessModelCanvas.md` の「概要（ジョブ理論）」、
  `DNET_MultiSidedPlatform.md` の「User・Client（連携方式）」
  「外部サービス（連携方式）」「認証サイト（ユースケース）」など、
  `DNET_AndroidDebuggingTroubleshoot.md` の「エラー・メッセージ（〜）」
  「解決（〜）」「参考（〜）」）。

- セル結合（`>` / `~`）を使った表は GitHub Wiki では再現できないため、
  結合していた内容を展開したフラットな表または箇条書きにした
  （`DNET_ProductivityDataItems.md` の工数・見積／実績比較・業種分類例、
  `DNET_PMPPDUAgile.md` の KPT）。
  `DNET_PMPPDUAgile.md` のスクラム・イベント参加者の表は、末尾の見出しセルが
  「プロダクト・バックログ・リファインメント（最終日」で切れていたため
  「（最終日の最後）」と補った。

- 元 Wiki の行頭空白によるエラー・メッセージやコマンドは、
  フェンス付きコードブロックにした（`DNET_AndroidDebuggingTroubleshoot.md`）。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの [.NET言語](MS_DotNetLanguages) / [C Sharp](MS_CSharp) /
  [VB.NET](MS_VBNET) / [Visual Basic for Applications (VBA)](MS_VBA) /
  [Cordova Tools Extension](MS_CordovaToolsExtension) / [OAuth](MS_OAuth) への
  リンクに張り替えた。

- 「ビジネスモデル・キャンバス」の「戻る」先である「スタートアップ」、
  「Stripe」、`DNET_PMPPDUSeminar.md` が参照する「ISO/IEC 20000 及び ITIL」は
  未移行のため、予約ファイル名表記（`` `DNET_○○.md` ``）のままとした。

- 本フェーズの 7 ページが移行されたことにより、
  既存 13 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）計 23 箇所を
  Markdown リンクに張り替えた
  （`DNET_PMPPDU.md` / `DNET_PMPOPM.md` / `DNET_PMPPDUPractice.md` /
  `DNET_PMPPDUCompetency.md` / `DNET_AdvancedAMServiceManagement.md` /
  `DNET_AdvancedAMSystemStrategy.md` / `DNET_SCManagement.md` /
  `DNET_SCInternalControlLaw.md` / `DNET_ServiceEstimation.md` /
  `DNET_ServicePlanning.md` / `DNET_ServiceOperationMaintenance.md` /
  `DNET_SaaSDesignPoints.md` / `DNET_SIBusinessAndEstimation.md` /
  `DNET_EngineerVsManager.md`）。

これで「PMP」シリーズ（試験・PDU）は完了し、
「高度午前」シリーズは残り「高度午前Ⅰ - 応用情報の過去問（３年分）」の 1 ページとなった。

### フェーズ73（1ページ・添付なし）

配置先: `dotnetdevinfra/`

元コンテンツ 約 78KB。SC（情報処理安全確保支援士）午後試験の
パターン＆プラクティスの単一・大ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| SC：試験 - 午後 - パターン＆プラクティス | [`DNET_SCExamAfternoonPatterns.md`](DNET_SCExamAfternoonPatterns) | `dotnetdevinfra/` | 2020-10-20 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_SCExamAfternoonPatterns.md` | 「何が別のギミック」→「何か別のギミック」、「攻撃社」→「攻撃者」、「再起クエリ」→「再帰クエリ」、「複合化」→「復号化」、「用語たが」→「用語だが」、「レースコレクション」→「レース・コンディション」、「実現的」→「現実的」、「バーション」→「バージョン」、「Hideden」→「Hidden」、「ISAP」→「ISAPI」、「前者都合」→「全社都合」、「観戦情報」→「感染情報」、「有効化予測可能」→「有効か予測可能」、「(CROS)」→「(CORS)」。「抑止・抑制効果抑止・抑制効果」の重複と「申請の事実を確認する」の重複表現を正した |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  - 同一ページ内のアンカは、見出しから生成されるアンカに張り替え、
  - 他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- 本ページは「専門基礎力系」と「専門応用力系」で同名の見出しが多数あり、
  GitHub Wiki ではアンカが衝突するため、応用側に「（応用）」を付し、
  その他の重複も括弧で文脈を補って一意にした
  （「電子メール（経路）」「電子メール（通信）」「電子メール（フィルタリング）」、
  「サンドボックス（権限）」「サンドボックス（Public Client）」、
  「可変のIPアドレス（分離）」「可変のIPアドレス（フィルタリング）」、
  「レース・コンディション（テスト）」「WAF、IPS、IDS（テスト）」、
  「その他（専門基礎力系）」「その他（情シス・マター系）」「その他（応用）」など、
  計 30 箇所以上）。

- 元 Wiki の行頭空白によるコマンド・コード・設定例（bash ShellShock のテスト結果、
  SPF の TXT レコード、CONNECT メソッド、ディレクトリ・トラバーサルなど）は、
  フェンス付きコードブロックにした。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの 20 ページ
  （[サーバ信頼セキュリティ モデル](MS_ServerTrustSecurityModel) /
  [暗号化アルゴリズム](MS_EncryptionAlgorithms) /
  [LDAPプロトコルでのディレクトリ・エントリ検索処理](MS_LDAPDirectorySearch) /
  [HTTP](MS_HTTP) / [セキュリティ強化のHTTPヘッダ](MS_SecurityHTTPHeaders) /
  [SSL/TLS](MS_SSLTLS) / [SSH](MS_SSH) / [無線LAN](MS_WirelessLAN) /
  [ASP.NET Identity](MS_ASPNETIdentity) / [LoA(Level of Assurance)](MS_LoA) /
  [証明書](MS_Certificate) / [SAML](MS_SAML) /
  [OpenID / OAuth / OpenID Connect](MS_OpenIDOAuth) /
  [認証基盤](MS_AuthenticationInfrastructure) /
  [コード・アクセス・セキュリティ](MS_CodeAccessSecurity) / [メール](MS_Mail) /
  [CORS (Cross-Origin Resource Sharing)](MS_CORS) / [DNSサーバ](MS_DNSServer) /
  [Azure上でのテスト](MS_TestingOnAzure) /
  [CSRF(XSRF)対策の実装方針](MS_CSRFCountermeasures)）へのリンクに張り替えた。

- 未移行の「SC：試験 - 午後 - 情報処理安全確保支援士の過去問」「SC：脅威」、
  および本フェーズで新たに参照された「SC：試験 - 午後 - 用語一覧」
  （`DNET_SCExamAfternoonGlossary.md` として TODO.md に予約）は、
  予約ファイル名表記（`` `DNET_○○.md` ``）のままとした。

- 本ページが移行されたことにより、`DNET_SCExam.md` の予約ファイル名表記
  1 箇所を Markdown リンクに張り替えた。

### フェーズ74（2ページ・添付なし）

配置先: `dotnetdevinfra/`

元コンテンツ計 約 70KB。SC の脅威（大ページ）とブロックチェーン。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| SC：脅威 | [`DNET_SecurityThreats.md`](DNET_SecurityThreats) | `dotnetdevinfra/` | 2021-01-14 |
| ブロックチェーン | [`DNET_Blockchain.md`](DNET_Blockchain) | `dotnetdevinfra/` | 2021-02-10 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_SecurityThreats.md` | 「所得を試みる」→「取得を試みる」、「データの複合」→「データの復号」、「事項制限」→「実行制限」、「セションID固定攻撃」→「セッションID固定攻撃」、「不完パケット」→「不完全パケット」、「認識ししてしまう」→「認識してしまう」、「攻撃一般的」→「攻撃一般」、「プロシキ」→「プロキシ」、「現状評価基準 (Temporary Metrics)」→「(Temporal Metrics)」。TCP FINスキャンの「RSTが返ったら標的サービスは稼働している。」は同節の他のステルス・スキャンの記述と整合しないため「稼働していない。」に正した。人的脅威の対策の表の「#」列が 1, 2, 2 となっていたため 1, 2, 3 に正した |
| `DNET_Blockchain.md` | 本ページは 2021 年時点の情報であり、参考リンクの一部は現在アクセスできない可能性がある旨を移行メモに補った |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  - 同一ページ内のアンカは、見出しから生成されるアンカに張り替え、
  - 他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- `DNET_SecurityThreats.md` は「種類」「対策」「影響」「攻撃手法」「対応」「分類」
  といった見出しが複数の節で繰り返されており GitHub Wiki ではアンカが衝突するため、
  括弧で親の文脈を補って一意にした
  （「種類（災害）」「対策（障害）」「影響（ポート・スキャン）」「攻撃手法（BOF）」など、
  計 20 箇所以上）。「ウィルス検出」「サイドチャネル攻撃」も同名の見出しが 2 箇所
  あったため、それぞれ「ウィルス検出（対策）」「サイドチャネル攻撃（暗号化・復号化）」とした。

- `DNET_Blockchain.md` も「参考」「分散型台帳技術」「コンセンサス・アルゴリズム」の
  見出しがそれぞれ複数あったため、括弧で文脈を補って一意にした。

- 元 Wiki の表のセル内改行の記法は、HTML の改行タグに置き換えた。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの [メール](MS_Mail) / [DNSサーバ](MS_DNSServer) /
  [XSS対策の実装方針](MS_XSSCountermeasures) / [HTTPヘッダ](MS_HTTPHeader) /
  [CSRF(XSRF)対策の実装方針](MS_CSRFCountermeasures) に張り替えた。

- 本フェーズの 2 ページが移行されたことにより、
  既存 24 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）計 52 箇所を
  Markdown リンクに張り替えた。マイクロソフト系技術情報 Wiki 側の 3 ファイル
  （`MS_AzureWAFSecurity.md` / `MS_CSRFCountermeasures.md` / `MS_FgCF.md`）も
  同様に張り替えた。

これで「SC」シリーズは、残り「SC：試験 - 午後 - 情報処理安全確保支援士の過去問」
「SC：試験 - 午前Ⅱ - 情報処理安全確保支援士の過去問」「SC：試験 - 午後 - 用語一覧」の
3 ページとなった。

### フェーズ75（2ページ・添付なし）

配置先: `dotnetdevinfra/`

元コンテンツ計 約 75KB。SC（情報処理安全確保支援士）試験の過去問 2 ページ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| SC：試験 - 午後 - 情報処理安全確保支援士の過去問 | [`DNET_SCExamAfternoonPastExams.md`](DNET_SCExamAfternoonPastExams) | `dotnetdevinfra/` | 2021-05-17 |
| SC：試験 - 午前Ⅱ - 情報処理安全確保支援士の過去問 | [`DNET_SCExamAM2PastExams.md`](DNET_SCExamAM2PastExams) | `dotnetdevinfra/` | 2020-12-27 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_SCExamAfternoonPastExams.md` | 「エンベロープFrom書き換えないと」→「エンベロープFromを書き換えないと」、「改ざんれないよう」→「改ざんされないよう」、「ディテイール」→「ディテール」、「DEPが聞いている」→「DEPが効いている」、「モヤモヤが感ある」→「モヤモヤ感がある」、「じゃくて」→「じゃなくて」、「クラアント認証」→「クライアント認証」、「テストフェース」→「テストフェーズ」、「WPA-PKS」→「WPA-PSK」、「フィードバッグ」→「フィードバック」、「攻撃社」→「攻撃者」、「日経xTEXH」→「日経xTECH」 |
| `DNET_SCExamAM2PastExams.md` | 「Cカードによる認証」→「ICカードによる認証」、「DNSの再起クエリ」→「再帰クエリ」、「漢字が降ってない」→「漢字が振ってない」、「識的に考えて」→「常識的に考えて」。「JVE識別子」は `SC：脅威` の記載に合わせて「JVN識別子」とした |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  - 同一ページ内のアンカは、見出しから生成されるアンカに張り替え、
  - 他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- `DNET_SCExamAfternoonPastExams.md` は「午後Ⅰ」「午後Ⅱ」の下に同じ年度・季節の
  見出しが並び GitHub Wiki ではアンカが衝突するため、年度は午後Ⅱ側に「（午後Ⅱ）」を付し、
  季節は「秋（午後Ⅰ・平成31年）」のように区分と年度を補って一意にした。
  内容が無く「...」だけだった見出しも、対象年度を補って一意にした。
  「問に適切に対応する系」から「理詰め系」へのリンクは、元 Wiki 側に存在しない
  ページ内アンカを指していたため、「理詰め系（理系）」に張り替えた。

- `DNET_SCExamAM2PastExams.md` は「対策」「その他」「DNS関連」「電子メール関連」
  「マルウェア関連」「基礎」といった見出しが複数の節で繰り返されており
  GitHub Wiki ではアンカが衝突するため、括弧で親の文脈を補って一意にした
  （「DNS関連（脆弱性）」「電子メール関連（対策技術）」「その他（他区分）」など）。

- 元 Wiki の行頭空白によるコード・計算例・SQL は、
  フェンス付きコードブロックにした。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの 22 ページ（[メール](MS_Mail) /
  [CORS (Cross-Origin Resource Sharing)](MS_CORS) /
  [Web Authentication API](MS_WebAuthenticationAPI) / [SSL/TLS](MS_SSLTLS) /
  [ワンタイム・パスワード](MS_OneTimePassword) /
  [TPM（Trusted Platform Module）](MS_TPM) / [TCP, UDP](MS_TCPUDP) /
  [ネットワークの基礎編](MS_NetworkBasics) / [DNSサーバ](MS_DNSServer) /
  [証明書失効リスト (CRL)](MS_CertificateRevocationList) /
  [暗号化アルゴリズム](MS_EncryptionAlgorithms) /
  [クレームベース認証](MS_ClaimsBasedAuthentication) / [証明書](MS_Certificate) /
  [バックアップの基礎知識](MS_BackupBasics) / [SAML](MS_SAML) /
  [HTTPヘッダ](MS_HTTPHeader) / [XSS対策の実装方針](MS_XSSCountermeasures) /
  [SSH](MS_SSH) / [XML署名・暗号](MS_XMLSignatureEncryption) / [IPsec](MS_IPsec) /
  [VPN](MS_VPN) / [無線LAN](MS_WirelessLAN)）へのリンクに張り替えた。

- 未移行の「SC：試験 - 午後 - 用語一覧」「高度午前Ⅰ - 応用情報の過去問（３年分）」は、
  予約ファイル名表記（`` `DNET_○○.md` ``）のままとした。

- 本フェーズの 2 ページが移行されたことにより、
  既存 3 ファイル（`DNET_SCExam.md` / `DNET_SCExamAfternoonPatterns.md` /
  本フェーズで作成した `DNET_SCExamAfternoonPastExams.md`）の
  予約ファイル名表記 計 15 箇所を Markdown リンクに張り替えた。

これで「SC」シリーズは、残り「SC：試験 - 午後 - 用語一覧」の 1 ページとなった。

### フェーズ76（2ページ・添付なし）

配置先: `dotnetdevinfra/`

元コンテンツ計 約 84KB。SM の法制度（ISO/IEC 20000 及び ITIL）と
SC 午後の用語一覧。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| SM：法制度 - ISO/IEC 20000 及び ITIL | [`DNET_SMLawISO20000ITIL.md`](DNET_SMLawISO20000ITIL) | `dotnetdevinfra/` | 2021-02-13 |
| SC：試験 - 午後 - 用語一覧 | [`DNET_SCExamAfternoonGlossary.md`](DNET_SCExamAfternoonGlossary) | `dotnetdevinfra/` | 2020-10-14 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_SMLawISO20000ITIL.md` | 「Measureable」→「Measurable」、「日本工業規格」→現行名称の「日本産業規格」、「検討中開発中で」→「検討中・開発中で」。「コンポーネント障害インパクト分析（SFA）」は同じ節のサービス障害分析（SFA）と略号が重複しており、一般的な略号である「CFIA」の誤記と判断し修正した。サービス継続計画の「可用性の目標c)復旧の要求事項」は規格の項番が混入していたため 2 項目に分けた。見出し「サービス・サポート（統合的制御プロセス」の閉じ括弧を補った |
| `DNET_SCExamAfternoonGlossary.md` | 「もう２つのメッセージ（第二原像）」→第二原像計算困難性の定義から「もう１つのメッセージ（第二原像）」。「NIPS・NIPS」→「NIDS・NIPS」、「PEPA」→「PEAP」、「Refer」→「Referer」、「POSでも」→「POSTでも」、「AjaX系」→「Ajax系」、「プロシキ」→「プロキシ」、「IPD/IDS」→「IPS/IDS」、「動的IPアドレスにも対応していない」→「動的IPアドレスには対応していない」、AES の鍵長「128/198/256」→「128/192/256」 |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  - 同一ページ内のアンカは、見出しから生成されるアンカに張り替え、
  - 他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- `DNET_SMLawISO20000ITIL.md` は「概要」「目次」の見出しが複数あり
  GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした
  （「概要（ISO/IEC 20000）」「概要（JIS Q 20000）」「目次（JIS Q 20000）」）。

- `DNET_SCExamAfternoonGlossary.md` は「某書チェック・シート」と「サプリ」で
  同名の見出し（経路系／分離系／集約系／権限系／暗号系／通信系／認証系／テスト系／
  Public Client系／マルウェア系／フィルタリング系／セキュア・コーディング系／
  情シス・マター系／その他）が並び GitHub Wiki ではアンカが衝突するため、
  それぞれ「（チェック・シート）」「（サプリ）」を付して一意にした（計 28 箇所）。

- `%%…%%` による打ち消しは `<del>` タグに置き換えた。

- JIS Q 20000 の引用部分は、元 Wiki のとおり全角カンマ（，）を用いた
  規格本文の表記のままとした。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの [暗号化アルゴリズム](MS_EncryptionAlgorithms) /
  [証明書失効リスト (CRL)](MS_CertificateRevocationList) / [IPsec](MS_IPsec) /
  [SSL/TLS](MS_SSLTLS) / [認証基盤](MS_AuthenticationInfrastructure) に張り替えた。

- 本フェーズの 2 ページが移行されたことにより、
  既存 6 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）計 9 箇所を
  Markdown リンクに張り替えた
  （`DNET_SMLaw.md` / `DNET_SCManagement.md` / `DNET_SCLawInfoSecITService.md` /
  `DNET_AdvancedAMServiceManagementSM.md` / `DNET_PMPPDUSeminar.md` /
  `DNET_SCExamAfternoonPatterns.md` / `DNET_SCExamAfternoonPastExams.md`）。
  あわせて、これらのページの移行メモにあった「未移行のため予約ファイル名表記のまま」
  という記述のうち、本フェーズで解消したものを削除・更新した。

これで「SC」シリーズおよび「SM」シリーズは完了した。

### フェーズ77（2ページ・添付なし）

配置先: `dotnetdevinfra/`

元コンテンツ計 約 83KB。高度午前Ⅰの過去問まとめと E資格の試験対策。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 高度午前Ⅰ - 応用情報の過去問（３年分） | [`DNET_AdvancedAM1AppliedInfoPastExams.md`](DNET_AdvancedAM1AppliedInfoPastExams) | `dotnetdevinfra/` | 2022-04-25 |
| E資格：試験対策 | [`DNET_EExamPrep.md`](DNET_EExamPrep) | `dotnetdevinfra/` | 2025-05-28 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_AdvancedAM1AppliedInfoPastExams.md` | 稼働率の式「MTTR / (MTBF MTTR)」は演算子が欠落し分子も誤っていたため「MTBF / (MTBF + MTTR)」に正した。ページフォールトの式「P = Z-ｙ/x-y」は括弧を補って「P = (Z-y)/(x-y)」とした（値は原文どおり 0.75）。「SRAM（フリップフロップ回路の不揮発性メモリ）」は SRAM が揮発性メモリであるため「揮発性メモリ」に正した。「クラスC：先頭ビットが1110」→「クラスD」。「ランザクション証跡」→「トランザクション証跡」、「非常複雑」→「非常に複雑」、「言的利用」→「限定的利用」、「サンプルリング」→「サンプリング」、「幅射」→「輻射」、「VLIW(Very Long Instruction word)」→「Word」。重複記載されていた「パイプライン処理」の 2 ブロックは 1 つにまとめた |
| `DNET_EExamPrep.md` | 「技術進歩が活発では頻繁に変更」→「活発で頻繁に変更」、「言語モデルはの確率的に」→「言語モデルは確率的に」、「暗記するのは難い」→「暗記するのは難しい」、「なんとなかる」→「なんとかなる」、「得に」→「特に」、「黒本チャレンジしても」→「黒本にチャレンジしても」 |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  - 同一ページ内のアンカは、見出しから生成されるアンカに張り替え、
  - 他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- 同名の見出しが複数あり GitHub Wiki でアンカが衝突するため、
  括弧で文脈を補って一意にした
  （`DNET_AdvancedAM1AppliedInfoPastExams.md` の
  「メモリ（コンピュータ構成要素）」「メモリ（ハードウェア）」
  「入出力デバイス（コンピュータ構成要素）」「入出力デバイス（ハードウェア）」
  「システム監査（詳細）」、
  `DNET_EExamPrep.md` の「E資格（Qiita）」「E資格（zenn）」「その他（試験対策）」
  「その他（DNN）」「その他（詳細）」「認定プログラム（参考）」
  「基礎（数学）」「応用（数学）」「高度なモデル（数学）」）。

- `DNET_AdvancedAM1AppliedInfoPastExams.md` の PM理論の表は、元 Wiki では
  2×2 のマトリックスを見出し行なしで表現していたため、
  縦軸（P機能）・横軸（M機能）の見出しを補ったフラットな表にした。

- 元 Wiki の行頭空白によるコード・図・シラバス抜粋は、
  フェンス付きコードブロックにした。

- `%%…%%` による打ち消しは `<del>` タグに置き換えた。

- マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
  URL リンクは、移行済みの [IPv4, v6](MS_IPv4v6) / [RAID](MS_RAID) /
  [証明書失効リスト (CRL)](MS_CertificateRevocationList) に張り替えた。

- 本フェーズの 2 ページが移行されたことにより、
  既存 13 ファイルの予約ファイル名表記（`` `DNET_○○.md` ``）計 14 箇所を
  Markdown リンクに張り替えた
  （`DNET_AdvancedExamAMPrep.md` / `DNET_DS.md` / `DNET_IoT.md` /
  `DNET_SCExam.md` / `DNET_STExam.md` / `DNET_Sensor.md` /
  `DNET_SCExamAM2PastExams.md` / `DNET_SCExamAfternoonPastExams.md` /
  `DNET_STExamAM2PastExams.md` / `DNET_DataMiningCRISPDM.md` /
  `DNET_DeepLearningBackpropagation.md` / `DNET_LLMUseCases.md` /
  `DNET_MachineLearningTheory.md` / `DNET_StatisticalAnalysis.md`）。
  あわせて、これらのページの移行メモにあった「未移行のため予約ファイル名表記のまま」
  という記述のうち、本フェーズで解消したものを削除した。

- 「G検定：試験対策」は未移行のため、
  予約ファイル名表記（`` `DNET_GExamPrep.md` ``）のままとした。

これで「高度午前」シリーズは完了した。

### フェーズ78（2ページ・添付なし）

配置先: `dotnetdevinfra/`

元コンテンツ計 約 76KB。マーケティング系の Google Digital Workshop と
企画系のスタートアップ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Google Digital Workshop | [`DNET_GoogleDigitalWorkshop.md`](DNET_GoogleDigitalWorkshop) | `dotnetdevinfra/` | 2020-10-13 |
| スタートアップ | [`DNET_Startup.md`](DNET_Startup) | `dotnetdevinfra/` | 2021-11-15 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_GoogleDigitalWorkshop.md` | 「見ている人の集中力がれて」→「集中力が切れて」、「登録を催すま」→「登録を促す」、「Pintarest」→「Pinterest」、「食ベログ」→「食べログ」、「eコーマス」→「eコマース」、「客様リスト」→「お客様リスト」、「アクセスができかった」→「アクセスができなかった」、「キャンペーンの中Adに」→「キャンペーンの中に」、「速度をテストは」→「速度のテストは」、「得られ。」→「得られる。」。動画の指標に「コメント」が 2 回記載されていたため 1 つにまとめた |
| `DNET_Startup.md` | 「湾曲して眺めている」→「歪曲して眺めている」、「成長いていく」→「成長していく」、「リツィート」→「リツイート」、「no-bording」→「on-boarding」、「コホート分析で図り」→「測り」、「次のフィードバッグする」→「次にフィードバックする」、「ユーザーと話しして」→「ユーザーと話をして」、「外部委費用」→「外部委託費用」、「デーブマクルーア」→「デーブ・マクルーア」、「-100万人がそこそこ好き。」→「100万人が…」、「少数に熱狂的に愛する」→「愛される」。モチベーションの表の項番が 1,2,3,4,6,7,8（5 が欠番）となっていたため 1〜7 に振り直した。「捨てるべき習慣」に見出し文が混入していた行を整理し、カスタマージャーニーの重複例を 1 つにまとめた |

#### 移行メモ

- 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の本文に置いた。

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  - 同一ページ内のアンカは、見出しから生成されるアンカに張り替え、
  - 他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- `DNET_GoogleDigitalWorkshop.md` は同名の見出しが多数あり
  GitHub Wiki ではアンカが衝突するため、括弧で文脈を補って一意にした
  （「無料（Webサービス）」「有料（Webサービス）」「無料（ツール）」「有料（ツール）」、
  「機能（携帯電話）」「機能（EC サイト）」、「時間（指標）」「時間（携帯電話）」、
  「その他（ソーシャル メディア）」「その他（eコマース）」、
  「検索エンジン（実店舗型）」「Webサイト（実店舗型）」
  「携帯電話（スマホ）（実店舗型）」「e コマース（海外）」など、計 15 箇所）。
  見出し「有料機能」は、本文から参照されている内容に合わせて「絞り込み機能」とした。

- 元 Wiki の赤字強調は太字にした。

- 本フェーズの 2 ページが移行されたことにより、
  既存 2 ファイル（`DNET_ServicePlanning.md` / `DNET_BusinessModelCanvas.md`）の
  予約ファイル名表記 計 3 箇所を Markdown リンクに張り替えた。
  あわせて `DNET_BusinessModelCanvas.md` の移行メモにあった
  「未移行のため予約ファイル名表記のまま」という記述を削除した。

- 「Google Digital Workshop」は TODO.md に未登録だったため、
  `DNET_GoogleDigitalWorkshop.md` として新規に移行した。

- いずれも 2020〜2021 年時点の情報であり、
  Google AdWords（現 Google 広告）などサービス名称が現在は変更されているものがある。

### フェーズ79（1ページ・添付なし）

配置先: `dotnetdevinfra/`

元コンテンツ 約 71KB の単一ページ。SaaS 設計のポイントから辿る UI/UX の大部。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| UI/UX | [`DNET_UIUX.md`](DNET_UIUX) | `dotnetdevinfra/` | 2026-01-08 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_UIUX.md` | 「重要が変化する」→「重要度が変化する」、「身体的の負担」→「身体的な負担」、「Ulzard」→「Uizard」、「フループルーフ」→「フールプルーフ」、「意思決定に称される」→「意思決定に供される」、「負担増加に成っている」→「負担増加になっている」。ダークパターンの名称を一般的な表記に修正（「ロッチ・モーテル」→「ローチ・モーテル」、「スネーキング」→「スニーキング」、「フェイク・サージェンシー」→「フェイク・アージェンシー」、「ディスガイズ・サブスクリプション / Disguised Ads」→「ディスガイズド・サブスクリプション / Disguised Subscription」） |

#### 移行メモ

- 元 Wiki で見出しそのものがページ内アンカへのリンクになっていた箇所
  （「UIデザインと基本ルール」「UIとの違い」「ユーザビリティとの違い」）は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の箇条書きに置いた。

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は、
  見出しから生成される GitHub Wiki のアンカに張り替えた（計 30 箇所）。

- 同名の見出しが複数あり GitHub Wiki ではアンカが衝突するため、
  括弧で文脈を補って一意にした
  （「定義と本質（UX）」「定義と本質（ユーザビリティ）」、
  「概要（ユーザビリティ・テスト）」「概要（テスト結果の分析）」、
  「実施（ユーザビリティ・テスト）」「実施（テスト結果の分析）」、
  「その他（詳細）」「その他（基本ルール）」「その他（進め方）」）。

- 他サイト（techinfoofmicrosofttech）へのリンク
  「OSのシェル」は `MS_Shell` に張り替えた。

- 「G検定：試験対策」は未移行のため、
  「AIの公平性・包括性（`DNET_GExamPrep.md` の該当節）」の形で残した。

- 「UI/UX」が移行されたことにより、
  `DNET_SaaSDesignPoints.md` の予約ファイル名表記 1 箇所を Markdown リンクに張り替えた。

### フェーズ80（1ページ・添付なし）

配置先: `dotnetdevinfra/`

元コンテンツ 約 76KB の単一ページ。Udemy の LLM エンジニアリング講座（全8週）の受講メモ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| LLM Engineering：Master AI、Large Language Models＆Agents | [`DNET_UdemyLLMEngineering.md`](DNET_UdemyLLMEngineering) | `dotnetdevinfra/` | 2026-06-29 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_UdemyLLMEngineering.md` | 「ML/DN/LM」→「ML/DL/LLM」、「そのとファインチューニング」→「そのファインチューニング」、「文字単語の中間」→「文字と単語の中間」、「以降コレラをまとめた」→「以降これらをまとめた」、「LLMをのタスクに対する」→「LLM のタスクに対する」、「チャンキング戦略の見直、」→「チャンキング戦略の見直し、」、「価格を推定を人間による予測」→「価格の推定を、人間による予測」。Week6 Day4 の「[Day3>#pe1f8ba1]]」は PukiWiki のリンク記法が壊れていたため同ページ内リンクとして復旧した。Week8 の「分類木」は、実際に用いているのが RandomForestRegressor（回帰）であり表題も「ランダムフォレスト回帰」であることから「回帰木」に修正した |

#### 移行メモ

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  - 同一ページ内のアンカは、見出しから生成されるアンカに張り替え、
  - 他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- Week1〜Week8 に「Day1」〜「Day5」の見出しが重複し
  GitHub Wiki ではアンカが衝突するため、
  「Day1（Week1）」のように括弧で週を補って一意にした（計 41 見出し）。

- 元 Wiki の行頭空白によるプレフォーマット・ブロック（`requirements.txt`）は、
  フェンス付きコードブロックにした。

- 未移行の兄弟ページ（`DNET_UdemyAgenticAI.md` / `DNET_LLMStartHere.md` /
  `DNET_MasterVibeCoding.md`）は予約ファイル名表記のままとした。

- 本ページが移行されたことにより、既存 4 ファイル
  （`DNET_LLMChatTools.md` / `DNET_LLMCodingAgent.md` / `DNET_LangChain.md` /
  `DNET_TextGenerationTransformer.md`）の予約ファイル名表記 計 4 箇所を
  Markdown リンクに張り替えた。

### フェーズ81（2ページ・添付なし）

配置先: `dotnetdevinfra/`

元コンテンツ計 約 79KB。Udemy のエージェント講座と、
LLM から学習を始めたい人向けのオリジナル・ロードマップ。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| The Complete Agentic AI Engineering Course (2025) | [`DNET_UdemyAgenticAI.md`](DNET_UdemyAgenticAI) | `dotnetdevinfra/` | 2026-06-29 |
| オリジナル・コンテンツ（イキナリLLMからスタートしたい） | [`DNET_LLMStartHere.md`](DNET_LLMStartHere) | `dotnetdevinfra/` | 2026-06-29 |

添付ファイルは無し。

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_UdemyAgenticAI.md` | 「明示的制御が必要とが確認された」→「明示的制御が必要であることが確認された」、「実験的な試として」→「実験的な試みとして」、「機能に付いて説明」→「機能について説明」、「Magenta One」→「Magentic-One」。Week1 Day1 の「[OpenAI API]]を使った」は PukiWiki のリンク記法が壊れていたため復旧した。Week3 Day4 の「5つのメモリタイプ」は実際に列挙されているのが 4 種類（長期・短期・実体・文脈）であるため「4つのメモリタイプ」に修正した。「スライド」の節は元 Wiki が「...」のみで内容が無いため、その旨を注記した |
| `DNET_LLMStartHere.md` | LlamaIndex 節の「LangChainの概要」→「LlamaIndexの概要」、「構築構造化データ抽出」→「構造化データ抽出」、「スクリプト系特融の互換性」→「スクリプト系特有の互換性」、「利用例、P実装例」→「利用例、実装例」、「Spacesの用なUIは無し」→「Spaces のような UI は無し」、「LoRA/QLORA fine-tuning」→「LoRA/QLoRA fine-tuning」 |

#### 移行メモ

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  - 同一ページ内のアンカは、見出しから生成されるアンカに張り替え、
  - 他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- `DNET_UdemyAgenticAI.md` は Week1〜Week6 に「Day1」〜「Day5」の見出しが重複し
  GitHub Wiki ではアンカが衝突するため、
  「Day1（Week1）」のように括弧で週を補って一意にした（計 30 見出し）。

- `DNET_LLMStartHere.md` は見出しそのものが他ページへのリンクになっていた箇所が
  多数あるため、見出しをプレーン・テキストとし、
  リンクは直下の箇条書きに置いた（計 11 箇所）。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
  フェンス付きコードブロックにした。
  取り消し線（`%%…%%`）は `<del>` に置き換えた。

- 元 Wiki が `[[LangGraph>LangChain]]` のように
  LangGraph の表記で LangChain ページを指していた箇所は、
  元の指定どおり [LangChain](DNET_LangChain) に張り替えた
  （`DNET_LangGraph.md` は別に存在するが、元 Wiki の指定を尊重した）。

- 「G検定：試験対策」「Master Vibe Coding with AI Coding Agents：Claude Code...」は
  未移行のため、予約ファイル名表記のままとした。

- 本フェーズの 2 ページが移行されたことにより、既存 13 ファイルの
  予約ファイル名表記 計 40 箇所を Markdown リンクに張り替えた
  （`DNET_AutoGen.md` / `DNET_CrewAI.md` / `DNET_Cursor.md` / `DNET_LangGraph.md` /
  `DNET_LLMChatTools.md` / `DNET_LLMCodingAgent.md` / `DNET_MCP.md` /
  `DNET_OpenAIAgentsSDK.md` / `DNET_Python.md` /
  `DNET_TextGenerationTransformer.md` / `DNET_UdemyLLMEngineering.md` ほか）。

### フェーズ82（3ページ・添付1件）

配置先: `dotnetdevinfra/`

元コンテンツ計 約 66KB。部会活動の記録、G検定の試験対策、ページ雛形。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| 部会メモ | [`DNET_MeetingMemo.md`](DNET_MeetingMemo) | `dotnetdevinfra/` | 2025-04-16 |
| G検定：試験対策 | [`DNET_GExamPrep.md`](DNET_GExamPrep) | `dotnetdevinfra/` | 2026-06-23 |
| テンプレ | [`DNET_Template.md`](DNET_Template) | `dotnetdevinfra/` | 2020-04-01 |

添付ファイル

| 元ページ名 | 元ファイル名 | 配置先ファイル |
| --- | --- | --- |
| 部会メモ | `PV_Graph.png` | `dotnetdevinfra/DNET_MeetingMemo_1.png` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_MeetingMemo.md` | 「そいう意味で」→「そういう意味で」、「MultiPurposeMobileBackend（IdP/STS）」→「（mBaaS）」（本文の説明が mBaaS のテンプレートであるため）、「Docker On Rasbian」→「Docker On Raspbian」 |
| `DNET_GExamPrep.md` | 「MINST」→「MNIST」、「制限付きボルツマンマシン（RBN）」→「（RBM）」、「大脳基底核の働きを模倣の働きを模倣」／「大脳皮質の働きを模倣の働きを模倣」の重複を解消、「ドロニー・ブルックス」→「ロドニー・ブルックス」、「エリック・ブリィニョルフソン」→「エリック・ブリニョルフソン」、「湯科技」→「商湯科技」、「アポロン」→「アポロ」、「ソフトバン」→「ソフトバンク」、見出し「学習データの」→「学習データの取り扱い」。CB Insights のユニコーン企業数（2018）が「計278／米132／中79／他1」で合計と一致しないため「他：67社」に修正した |
| `DNET_Template.md` | 元 Wiki のページ雛形であり内容は骨組みのみ。本文の無い下位見出し「概要yyy」は同列の見出しとして並べた |

#### 移行メモ

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  - 同一ページ内のアンカは、見出しから生成されるアンカに張り替え、
  - 他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- `DNET_MeetingMemo.md` は年ごとに同名の見出しが重複し
  GitHub Wiki ではアンカが衝突するため、
  括弧で年を補って一意にした（計 27 見出し）。
  `DNET_GExamPrep.md` も「自動運転」「その他」が重複するため
  括弧で文脈を補った。

- 元 Wiki で見出しそのものがリンクになっていた箇所は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の箇条書きに置いた。

- 元 Wiki の赤字強調（`&color(red){…};`）は太字に、
  取り消し線（`%%…%%`）は `<del>` に置き換えた。
  行頭空白によるプレフォーマット・ブロックはフェンス付きコードブロックにした。

- Open 棟梁 Wiki（opentouryo.osscons.jp）は未移行のため、
  「リリース情報」「営業コンテンツ」「部会メモ（2021〜2023年）」は
  予約ファイル名表記のままとし、TODO.md に 4 行を追加した
  （`OTR_SalesContents.md` / `OTR_MeetingMemo2021.md` /
  `OTR_MeetingMemo2022.md` / `OTR_MeetingMemo2023.md`）。
  「棟梁（トップページ）」は移行済みの `OTR_FrontPage.md` に張り替えた。

- 「部会メモ」「テンプレ」は TODO.md に未登録だったため、
  それぞれ `DNET_MeetingMemo.md` / `DNET_Template.md` として新規に移行した。

- 「G検定：試験対策」が移行されたことにより、既存 9 ファイル
  （`DNET_CNN.md` / `DNET_ChatGPT.md` / `DNET_DS.md` / `DNET_DeepLearning.md` /
  `DNET_EExamPrep.md` / `DNET_LLMStartHere.md` / `DNET_OpenAI.md` /
  `DNET_UIUX.md` ほか）の予約ファイル名表記 計 9 箇所を
  Markdown リンクに張り替え、`DNET_EExamPrep.md` / `DNET_LLMStartHere.md` の
  移行メモにあった「未移行のため予約ファイル名表記のまま」という記述を削除した。

- `DNET_MeetingMemo.md` は 2018〜2022 年、`DNET_GExamPrep.md` は
  2023 年 3 月受験時点の記録であり、内容は当時のものである。

### フェーズ83（2ページ・添付1件）

配置先: `dotnetdevinfra/`

元コンテンツ計 約 52KB。オンライン決済サービスの Stripe と、認証基盤の Keycloak。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Stripe | [`DNET_Stripe.md`](DNET_Stripe) | `dotnetdevinfra/` | 2021-09-30 |
| Keycloak | [`DNET_Keycloak.md`](DNET_Keycloak) | `dotnetdevinfra/` | 2025-05-23 |

添付ファイル

| 元ページ名 | 元ファイル名 | 配置先ファイル |
| --- | --- | --- |
| Keycloak | `login.png` | `dotnetdevinfra/DNET_Keycloak_1.png` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_Stripe.md` | 「紛争の原因となるの詐欺行為」→「紛争の原因となる詐欺行為」、「PDF添付ファイルを証拠として」→「PDF添付ファイルとして証拠として」、「顧客が撤退したとしても」→「顧客が撤回したとしても」、「表示エクスポート可能」→「表示・エクスポート可能」、「現在の価格を取得。。」→「現在の価格を取得。」、「Subscriptionactivity自動的に」→「Subscription activity は自動的に」、「希望の検証動作に対応するDIを渡す」→「…対応するIDを渡す」 |
| `DNET_Keycloak.md` | 「MVC_sample」→「MVC_Sample」（他の箇所の表記に合わせた）、「HttpUtility.HtmlEncodeでエンコをする」→「…エンコードをする」 |

#### 移行メモ

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  - 同一ページ内のアンカは、見出しから生成されるアンカに張り替え、
  - 他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- `DNET_Stripe.md` は同名の見出しが複数あり GitHub Wiki ではアンカが衝突するため、
  括弧で文脈を補って一意にした
  （「次のステップ（トークン化 / 請求 / 定期購読）」「参考（概要）」
  「概要（チャージバック）」「その他（参考）」）。

- 元 Wiki で見出しそのものがリンクになっていた箇所
  （`DNET_Stripe.md` の「チャージバックへの対応」「紛争のテスト用のカード番号」
  「API keys」「Webhook」）は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の箇条書きに置いた。

- 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
  言語を指定したフェンス付きコードブロックにした
  （`DNET_Keycloak.md` は json / yaml / xml / javascript / shell）。
  赤字強調（`&color(red){…};`）は太字にした。

- `DNET_Keycloak.md` の JWKS の `x5c` と SAML メタデータの `X509Certificate` は
  同一の証明書が繰り返し掲載され極端に長いため、
  本文中の 1 箇所（`SHA256RSA_Keycloak.cer` の例）を残し、
  他は「...（中略）...」に短縮した。

- 本フェーズの 2 ページが移行されたことにより、既存 5 ファイル
  （`DNET_AuthenticationInfrastructure.md` / `DNET_MultiSidedPlatform.md` /
  `DNET_OnlinePaymentService.md` / `DNET_PayJP.md` / `DNET_WebPay.md`）の
  予約ファイル名表記 計 6 箇所を Markdown リンクに張り替え、
  未移行ページが無くなった 3 ファイルの移行メモから
  「未移行のページはファイル名を予約し…」の記述を削除した。

- いずれも当時の記録であり、Stripe の API（Checkout / Orders / Relay など）や
  Keycloak の `jboss/keycloak` イメージ・`/auth` パスを含む URL 体系は
  現在では大きく変更されている点に注意。

### フェーズ84（1ページ・添付6件）

配置先: `dotnetdevinfra/`

元コンテンツ 約 329KB。ダンプ中で最大級の単一ページで、
Udemy の 3 週間コース（Week 1〜3 × Day 1〜5）の受講メモと実践手順。

| 元ページ名 | 移行先ファイル | 配置先 | 元の更新日 |
| --- | --- | --- | --- |
| Master Vibe Coding with AI Coding Agents：Claude Code... | [`DNET_MasterVibeCoding.md`](DNET_MasterVibeCoding) | `dotnetdevinfra/` | 2026-07-13 |

添付ファイル

| 元ファイル名 | 配置先ファイル |
| --- | --- |
| `1.png` | `dotnetdevinfra/DNET_MasterVibeCoding_1.png` |
| `2.png` | `dotnetdevinfra/DNET_MasterVibeCoding_2.png` |
| `3.png` | `dotnetdevinfra/DNET_MasterVibeCoding_3.png` |
| `4.png` | `dotnetdevinfra/DNET_MasterVibeCoding_4.png` |
| `log1.txt` | `dotnetdevinfra/DNET_MasterVibeCoding_log1.txt` |
| `log2.txt` | `dotnetdevinfra/DNET_MasterVibeCoding_log2.txt` |

#### 正誤・補足

| ページ | 内容 |
| --- | --- |
| `DNET_MasterVibeCoding.md` | 「第三週の内容に従いをClaude Codeで処理した結果」→「…従いClaude Codeで処理した結果」、スライド名の「Al Coder Week n」→「AI Coder Week n」。引用しているコードブロック内の綴り（`root fause` など）は引用元の記述をそのまま残した |

#### 移行メモ

- Week 1〜3 に「Day 1」〜「Day 5」の見出しが重複し
  GitHub Wiki ではアンカが衝突するため、
  「Day 1（Week 1）」のように括弧で週を補って一意にした（計 15 見出し）。
  また「VS Code + GitHub Copilot」が
  「様々なツールのYOLOを試す」と「10段階計画」の双方にあるため、
  それぞれ「（YOLO）」「（10段階計画）」を補った。

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
  - 同一ページ内のアンカは、見出しから生成されるアンカに張り替え、
  - 他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- 元 Wiki で見出しそのものが他サイトへのリンクになっていた
  「VS+GHC：Northwind WinForms / WebForms」は、
  GitHub Wiki では見出しからアンカが生成されるため、
  見出しをプレーン・テキストとし、リンクは直下の箇条書きに置いた。

- 元 Wiki の行頭空白によるプレフォーマット・ブロック（プロンプト例、
  AGENTS.md / CLAUDE.md / SKILL.md の内容、エージェントの出力ログなど）は、
  フェンス付きコードブロックにした。ブロック内にコードフェンスを含むものは、
  4 個以上のバックティックで囲んでいる。

- 本ページが移行されたことにより、既存 13 ファイルの
  予約ファイル名表記 計 16 箇所を Markdown リンクに張り替えた
  （`DNET_Cursor.md` / `DNET_GenAIProgramming.md` / `DNET_GoogleAntigravity.md` /
  `DNET_LLMCodingAgent.md` / `DNET_LLMStartHere.md` / `DNET_MCP.md` /
  `DNET_OpenAICodex.md` / `DNET_TextGenerationTransformer.md` /
  `DNET_UdemyAgenticAI.md` / `DNET_UdemyLLMEngineering.md` ほか）。
  あわせて、予約表記が無くなった 6 ファイルの移行メモから
  「未移行のため予約ファイル名表記のまま」という記述を削除した。

- 本ページは 2026 年 2 月頃までの受講・検証記録であり、
  ツール名・モデル名・料金プランは執筆時点のものである。

### dotnetdevinfra/ のフォルダ振り分け（2026-09-10）

`dotnetdevinfra/` 直下にあった移行済みファイル
（ページ 717 件と添付 297 件。`DNET_FrontPage.md` / `_Header.md` / `_Readme.txt` を除く）を、
フォルダ階層に振り分けた。

- 2026-09-10：人手で作成済みのフォルダ構成に、エージェントが初回の振り分けを行った。
  各ページの「戻る」リンク（親ページ）を辿り、`DNET_FrontPage.md` と
  `DNET_Service.md` / `DNET_SaaSDesignPoints.md` の構成に対応付けた主要ページに
  最初に行き着いたフォルダとした。
  Git 管理外（未追跡）のファイルのため `git mv` ではなく通常の移動で行った。
- 2026-09-11：人手でフォルダの追加・統廃合と再配置を行い、下表の構成になった。
- 添付ファイルは、ファイル名の接頭辞（`ページ名_`）が一致するページと同じフォルダに置いている。

#### 現在の構成

| フォルダ | md | 添付 | 主な内容 |
| --- | --- | --- | --- |
| `devenv/` | 1 | 0 | 開発環境 |
| `devenv/caas/` | 18 | 13 | CaaS（Open PaaS）、Kubernetes、OpenShift、Cloud Foundry、Helm |
| `devenv/cloud/` | 19 | 3 | クラウド、AWS / GCP、VM 起動後のセットアップ、WSL2 / Azure Bastion の Ubuntu 環境 |
| `devenv/container/` | 14 | 0 | Docker、Dockerfile、Docker Compose（ASP.NET Core / RDBMS / NoSQL 等） |
| `devenv/javascript/` | 16 | 0 | JavaScript、ECMAScript、Node.js、Deno |
| `devenv/python/` | 7 | 6 | Python、NumPy、Pandas、Matplotlib |
| `devenv/tool/` | 4 | 0 | セキュリティ脆弱性対策ツール、OWASP ZAP、テスト・ツール類の歴史、ノーコード・ローコード |
| `devenv/tool/general/` | 6 | 0 | 汎用開発支援ツール |
| `devenv/tool/git/` | 9 | 0 | Git、Git の GUI ツール（SourceTree / TortoiseGit / GitHub Desktop 等） |
| `devenv/tool/iac/` | 8 | 0 | クラウド・インフラ自動化ツール（Terraform / Ansible / Chef 等） |
| `devenv/tool/ide/` | 9 | 2 | 統合開発環境（IDE）、Jupyter、Google Colaboratory |
| `devenv/tool/pkgmgr/` | 8 | 0 | パッケージ管理システム（npm / Yarn / bower） |
| `devenv/tool/xplat/` | 14 | 2 | クロスプラットフォーム開発ツール（Flutter / Dart / Unity） |
| `else/` | 12 | 1 | その他（成果物、用語集、リモワ、動画、子供向け、部会メモ、テンプレ） |
| `else/da/` | 24 | 10 | 各種データ分析の例（宇露戦争シリーズを含む） |
| `else/translation/` | 5 | 3 | 翻訳関連 |
| `oss/` | 5 | 0 | OSS（ライセンス、開発方法論、ビジネスモデル、導入事例） |
| `oss/ghs/` | 16 | 0 | GitHub、GitLab、GitBucket、プルリクエスト |
| `oss/java/` | 5 | 3 | Java |
| `oss/linux/` | 35 | 89 | Linux、Linux の基礎・手順、.NET on Linux、Linux 上で動く Windows |
| `service/` | 5 | 0 | サービス、構築、運用・保守、価値、マネジメント・システム |
| `service/dx/` | 4 | 0 | DX のポイント、DX 設計のポイント、ユースケース検証、ビッグデータ |
| `service/dx/aibi/` | 24 | 3 | BI / AI、人工知能（AI）、データ・マイニング、データ分析、Kaggle |
| `service/dx/aibi/cognitive/` | 11 | 21 | 画像処理とコンピュータビジョン、音声処理、言語処理、OpenCV |
| `service/dx/aibi/dl/` | 18 | 44 | 深層学習、生成系 AI、ニューラルネットワーク各種 |
| `service/dx/aibi/dl/llm/` | 58 | 38 | テキスト生成系（Transformer系）、LLM の PE / RAG / FT / エージェント、推論エージェント |
| `service/dx/aibi/ml/` | 7 | 1 | 機械学習、強化学習 |
| `service/dx/hadoop/` | 23 | 0 | 分散処理、Hadoop、Spark、Asakusa Framework |
| `service/dx/iot/` | 24 | 0 | IoT、Raspberry Pi、Wio、Node-RED |
| `service/dx/nosql/` | 15 | 0 | NoSQL、MongoDB、Cassandra、Elasticsearch、Redis |
| `service/dx/pipeline/` | 14 | 34 | データパイプライン、EAI / ETL、Apache NiFi、Kafka |
| `service/estimation/` | 3 | 0 | 見積 |
| `service/planning/` | 10 | 1 | 企画 |
| `service/qualification/` | 1 | 0 | 資格 |
| `service/qualification/aam/` | 26 | 0 | 高度午前 |
| `service/qualification/ds/` | 12 | 7 | DS（データアナリスト）、DS の数学、統計、E資格、G検定 |
| `service/qualification/pmp/` | 48 | 0 | PMP、PfMP、PgMP |
| `service/qualification/sc/` | 30 | 0 | SC（情報処理安全確保支援士） |
| `service/qualification/sm/` | 4 | 0 | SM（IT サービスマネージャ） |
| `service/qualification/st/` | 11 | 0 | ST（IT ストラテジスト） |
| `service/saas/` | 4 | 0 | SaaS設計のポイント、その他の技術、連携OSS確認項目、AWS SaaS Boost |
| `service/saas/auth/` | 10 | 1 | 認証基盤、ゼロトラスト、Keycloak、自己主権型アイデンティティ、マルチサイド・プラットフォーム |
| `service/saas/coretech/` | 4 | 1 | 要素技術、ブロックチェーン、QRコード |
| `service/saas/extservices/` | 17 | 0 | 外部サービス（オンライン決済、通知、チャット、mBaaS、サーバレス） |
| `service/saas/infra/` | 13 | 2 | インフラ（Apache / nginx、SSL、OSS-DB、DNS、HTTPキャッシュ、CDN、API ゲートウェイ） |
| `service/saas/ui/` | 1 | 0 | UI/UX |
| `service/saas/ui/hybrid/` | 8 | 0 | ハイブリッドアプリ（Cordova / Electron / PWA / WebView） |
| `service/saas/ui/smartphone/` | 29 | 1 | スマホ、スマホネイティブ（Android / iOS） |
| `service/saas/ui/spa/` | 23 | 2 | (MV*) UIフレームワーク、React、Vue.js、ビルドツール、WebAssembly |
| `service/saas/ui/web/` | 16 | 3 | HTML / CSS / JavaScript、ブラウザ、Bootstrap、jQuery、数値実体参照 |
| `service/technology/` | 6 | 1 | 技術、技術的負債 等 |
| `service/technology/indiv/` | 3 | 0 | 個別の技術トピック（CPU アーキテクチャ、ストレージ、アプリ間連携） |
| `service/technology/principles/` | 10 | 0 | 設計原則（SOLID / DRY / KISS / YAGNI、クリーン・アーキテクチャ 等） |
| `service/technology/seigi/` | 8 | 7 | 生産技術 |
| 合計 | 735 | 299 | |

※ 表の件数は、フェーズ85・86（2026-09-11）で追加した 18 ページ・添付 2 件を含む。

`DNET_FrontPage.md` / `_Header.md` / `_Readme.txt`（Git 管理済み）は `dotnetdevinfra/` 直下のまま。

#### 初回の振り分けからの主な変更

- 「資格」を `service/saas/` 配下ではなく `service/qualification/` とし、
  試験ごとのサブフォルダ（`aam/` / `ds/` / `pmp/` / `sc/` / `sm/` / `st/`）に分けた。
- 初回の `service/implementation/` / `o_m/` / `value/` / `practice/` と
  `service/saas/license/` / `multitenancy/` は廃止した。
  構築・運用・保守・価値は各 1 ページのため `service/` 直下とした。
- Docker と CaaS（Kubernetes 等）は `oss/linux/` から `devenv/container/` / `devenv/caas/` に移した。
  JavaScript と Python の言語・ライブラリも `devenv/` 配下に分けた。
- `devenv/tool/` を用途別（`general/` / `git/` / `iac/` / `ide/` / `pkgmgr/` / `xplat/`）に、
  `service/dx/` を領域別（`hadoop/` / `iot/` / `nosql/` / `pipeline/`）に、
  `service/saas/ui/` を種類別（`hybrid/` / `smartphone/` / `spa/` / `web/`）に、
  `service/technology/` を内容別（`indiv/` / `principles/` / `seigi/`）に分けた。
- GitHub 関連を `oss/ghs/` に、翻訳関連を `else/translation/` に分けた。
- 初回に `service/saas/coretech/` に置いていた活用系（mBaaS、SaaS活用、サーバレス 等）は
  `extservices/` に、API ゲートウェイは `infra/` に、認証サービスは `auth/` に移した。

#### 配置の判断メモ

- 画像・音声・言語処理は、同格の分野として `service/dx/aibi/cognitive/` にまとめた。
  まとめページの `DNET_ElementalTechnologies`（要素技術）は、
  SaaS設計のポイントの「要素技術」節の起点として `service/saas/coretech/` に置いている。
- パッケージ管理ツール（npm / Yarn / bower）は `devenv/tool/pkgmgr/` に集約した。
- `DNET_MultiSidedPlatform` は、内容の大半が認証サイト（IdP + STS）の話であるため `service/saas/auth/` とした。
- DS（データアナリスト）とその子ページ（DS の数学、E資格、G検定）、統計系のページは、
  資格の一つとして `service/qualification/ds/` とした。
- 「戻る」の書式から親を自動抽出できなかった 6 ページは、個別に判断した
  （`DNET_ApachePig` → `service/dx/hadoop/`、`DNET_HelmCharts` → `devenv/caas/`、
  `DNET_PMPOPM` → `service/qualification/pmp/`、`DNET_TestTheoryDS` → `service/qualification/ds/`、
  `DNET_AIAlgorithmsAndModels` → `service/dx/aibi/`、
  `DNET_ContentSecurityPolicy`（移動済みの案内ページ）→ `service/saas/auth/`）。

#### 確認結果（2026-09-11）

- ページ 717 件と添付 297 件がすべていずれかのフォルダに在り、同名ファイルの重複は無い。
- 添付ファイルはすべて持ち主のページと同じフォルダに在り、
  本文からの画像・添付の参照（296 件）はすべて解決する。
- リンク・プレースホルダ・アンカの検査結果は、振り分け前と変わらない。

### フェーズ85（10ページ・添付2件）

配置先: `dotnetdevinfra/else/da/`（シリーズの親 `DNET_DataAnalysisUkraine.md` と同じフォルダ）、
`dotnetdevinfra/service/saas/ui/web/`（数値実体参照）

「データ分析例 - 宇露戦争」シリーズのうち中小規模のページと、単独で残っていた小ページ。

| 元ページ名 | 移行先ファイル | 元の更新日 | 移行後 |
| --- | --- | --- | --- |
| データ分析例 - 宇露戦争 - CIA activities in Japan | [`DNET_DataAnalysisUkraineCIAInJapan.md`](DNET_DataAnalysisUkraineCIAInJapan) | 2025-08-20 | 93 KB |
| データ分析例 - 宇露戦争 - Extending Russia \| RAND | [`DNET_DataAnalysisUkraineExtendingRussia.md`](DNET_DataAnalysisUkraineExtendingRussia) | 2025-08-20 | 48 KB |
| データ分析例 - 宇露戦争 - Gen. Wesley Clark, Democracy Now! interview, 2007 | [`DNET_DataAnalysisUkraineWesleyClark.md`](DNET_DataAnalysisUkraineWesleyClark) | 2025-08-20 | 49 KB |
| データ分析例 - 宇露戦争 - The Twitter Files | [`DNET_DataAnalysisUkraineTwitterFiles.md`](DNET_DataAnalysisUkraineTwitterFiles) | 2025-08-20 | 440 KB |
| データ分析例 - 宇露戦争 - We didn't start the fire | [`DNET_DataAnalysisUkraineWeDidntStartTheFire.md`](DNET_DataAnalysisUkraineWeDidntStartTheFire) | 2025-08-24 | 46 KB |
| データ分析例 - 宇露戦争 - アメリカは日本の国民性を精神的に去勢したのか？ - Zhihu | [`DNET_DataAnalysisUkraineZhihu.md`](DNET_DataAnalysisUkraineZhihu) | 2025-08-20 | 65 KB |
| データ分析例 - 宇露戦争 - イベント2 | [`DNET_DataAnalysisUkraineEvents2.md`](DNET_DataAnalysisUkraineEvents2) | 2025-08-20 | 34 KB |
| データ分析例 - 宇露戦争 - エピローグ2 | [`DNET_DataAnalysisUkraineEpilogue2.md`](DNET_DataAnalysisUkraineEpilogue2) | 2026-07-28 | 139 KB |
| データ分析例 - 宇露戦争 - バイオ・ラボとコロ＆ワク騒動 | [`DNET_DataAnalysisUkraineBioLab.md`](DNET_DataAnalysisUkraineBioLab) | 2025-08-20 | 185 KB |
| 数値実体参照 | [`DNET_NumericCharacterReference.md`](DNET_NumericCharacterReference) | 2025-05-23 | 1 KB |

添付ファイル

| 元ページ名 | 元ファイル名 | 配置先ファイル |
| --- | --- | --- |
| データ分析例 - 宇露戦争 - Extending Russia \| RAND | `20220528_222244.jpg` | `else/da/DNET_DataAnalysisUkraineExtendingRussia_1.jpg` |
| データ分析例 - 宇露戦争 - The Twitter Files | `タイトルなし.png` | `else/da/DNET_DataAnalysisUkraineTwitterFiles_1.png` |

### フェーズ86（8ページ・添付なし）

配置先: `dotnetdevinfra/else/da/`

「データ分析例 - 宇露戦争」シリーズのうち大規模なページ（元ページ 1 つあたり 0.45〜1.4 MB）。

| 元ページ名 | 移行先ファイル | 元の更新日 | 移行後 |
| --- | --- | --- | --- |
| データ分析例 - 宇露戦争 - イベント | [`DNET_DataAnalysisUkraineEvents1.md`](DNET_DataAnalysisUkraineEvents1) | 2025-08-20 | 969 KB |
| データ分析例 - 宇露戦争 - イベント1.5 | [`DNET_DataAnalysisUkraineEvents15.md`](DNET_DataAnalysisUkraineEvents15) | 2025-08-20 | 1,220 KB |
| データ分析例 - 宇露戦争 - イベント2.3 | [`DNET_DataAnalysisUkraineEvents23.md`](DNET_DataAnalysisUkraineEvents23) | 2026-02-10 | 718 KB |
| データ分析例 - 宇露戦争 - イベント2.6 | [`DNET_DataAnalysisUkraineEvents26.md`](DNET_DataAnalysisUkraineEvents26) | 2025-08-20 | 1,071 KB |
| データ分析例 - 宇露戦争 - イベント2.9 | [`DNET_DataAnalysisUkraineEvents29.md`](DNET_DataAnalysisUkraineEvents29) | 2025-08-20 | 454 KB |
| データ分析例 - 宇露戦争 - イベント3 | [`DNET_DataAnalysisUkraineEvents3.md`](DNET_DataAnalysisUkraineEvents3) | 2025-08-20 | 1,066 KB |
| データ分析例 - 宇露戦争 - エピローグ | [`DNET_DataAnalysisUkraineEpilogue.md`](DNET_DataAnalysisUkraineEpilogue) | 2026-06-15 | 1,410 KB |
| データ分析例 - 宇露戦争 - エンディング | [`DNET_DataAnalysisUkraineEnding.md`](DNET_DataAnalysisUkraineEnding) | 2025-08-20 | 1,026 KB |

#### 移行メモ（フェーズ85・86 共通）

- シリーズ全 17 ページ（元ページ計 約 9.2 MB）は分量が極めて多いため、
  このシリーズ専用の変換スクリプトで一括変換し、機械的な検査と抜き取り確認を行った。
  内容は作者が当時収集したニュース・SNS 投稿・論考の記録（スクラップ）と考察であり、
  **個々の記述の事実確認や最新化は行っていない**（各ページの移行メモにも明記）。

- PukiWiki のページ内アンカ（`#xxxxxxxx`）は、見出しから生成される GitHub Wiki のアンカに張り替えた。
  同じ見出しが多数ある（例：イベント3 の「北朝鮮」34 か所）ため、括弧での一意化はせず、
  GitHub Wiki の採番（`-1`、`-2` …）に合わせてアンカを求めた。
  他ページの節を指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

- 元ページ内に存在しない節（シリーズの別ページや親ページへ移された節）を指していたリンク
  （イベント 12 件、エンディング 4 件）は、その節が現在ある他ページへの参照に置き換えた。

- 旧 Wiki の URL のうち、検索ハイライト付きのページ URL（`&word=`）は通常のページ参照に、
  検索画面の URL（We didn't start the fire の 1 件）は移行先が無いためリンクを外した。

- 見出し「最後は弾劾＆債務不履行」（イベント2）は、元 Wiki のリンク記法の開始記号が重複していたため 1 つにした。

- 見出しそのものがリンクになっていた箇所は、見出しをプレーン・テキストとし、リンクは直下の箇条書きに置いた。
  行頭空白のプレフォーマット・ブロック（The Twitter Files の原文ツイート等）はフェンス付きコードブロックにした。
  地の文の行頭の「1. 」は番号付きリストに化けないようエスケープした。

- シリーズの移行により、既存 3 ファイル（`DNET_DataAnalysisUkraine.md` / `DNET_DataAnalysisMoney.md` /
  `DNET_DataAnalysisConspiracy.md`）の予約ファイル名表記 計 36 箇所を Markdown リンクに張り替え、
  TODO.md から 17 行を削除した。

- 「数値実体参照」は他ページからのリンクが無く、元 Wiki に「戻る」も無かったため、
  HTML の文字参照に関するページとして [HTML / CSS / JavaScript](DNET_HTMLCSSJavaScript) を親に補い、
  `service/saas/ui/web/` に置いた。

- **大容量ページについての注意**：移行後の 8 ページが 450 KB〜1.4 MB ある。
  GitHub は大きな Markdown ファイルの表示・レンダリングを省略する場合があるため、
  push 後に表示を確認し、表示されない場合は年・テーマ単位でのページ分割を検討する。

## dotnetdevelopmentinfrastructure の移行完了

フェーズ86 をもって、**dotnetdevelopmentinfrastructure の実コンテンツ 736 ページ
（`DNET_FrontPage.md` を含む）をすべて移行した**（ダンプ全 756 ページ）。

残る 20 ページは、以下のとおり PukiWiki のシステム ページ、または転送・空のページであり、
GitHub Wiki のページとしては移行対象外とする。

### PukiWiki の設定ページ（12 件）

`:RenameLog`、`:config`、`:config/PageReading`、`:config/PageReading/dict`、
`:config/plugin`、`:config/plugin/attach/mime-type`、
`:config/plugin/referer/config`、`:config/plugin/tracker`、
`:config/plugin/tracker/default`、`:config/plugin/tracker/default/form`、
`:config/plugin/tracker/default/list`、`:config/plugin/tracker/default/page`

### その他のシステム ページ（4 件）

| ページ | 内容 | 本リポジトリでの対応 |
| --- | --- | --- |
| `RecentChanges` | 更新履歴（プラグインが自動生成） | Git の履歴が代替 |
| `RecentDeleted` | 削除履歴（同上） | 同上 |
| `MenuBar` | 最近の更新一覧のみ | `_Sidebar.md` が代替 |
| `InterWikiName` | 0 バイト | — |

### 転送・空のページ（4 件）

| ページ | 内容 | 本リポジトリでの対応 |
| --- | --- | --- |
| `GitHub Actions` | マイクロソフト系技術情報 Wiki の同名ページへの URL のみ | 移行済みの [GitHub Actions](MS_GitHubActions) を参照（他ページからのリンクも無し） |
| `自己証明型身分証明` | 「自己主権型アイデンティティ（SSI）」への転送のみ | [自己主権型アイデンティティ（SSI）](DNET_SelfSovereignIdentity) を直接参照（既存の記録どおり） |
| `自己証明型身分証明（SSI）` | 1 文字のみの空ページ | — |
| `データ分析例 - 宇露戦争 - バイオ・ラボ` | 1 文字のみの空ページ（内容は「バイオ・ラボとコロ＆ワク騒動」に集約） | — |

### 移行完了後の導線の補完（2026-09-11）

元 Wiki でも親ページから子への導線が無く、FrontPage からリンクを辿って到達できなかった
葉ページ 5 件について、親ページに子へのリンクを 1 行補った（各親ページの移行メモにも記載）。

| 子ページ | リンクを補った親ページ | 補った場所 |
| --- | --- | --- |
| [`DNET_AndroidDebuggingTroubleshoot.md`](DNET_AndroidDebuggingTroubleshoot) | [`DNET_AndroidDebugging.md`](DNET_AndroidDebugging) | 「詳細」に「トラブルシュート」節を追加 |
| [`DNET_GoogleDigitalWorkshop.md`](DNET_GoogleDigitalWorkshop) | [`DNET_Marketing.md`](DNET_Marketing) | 「参考」の「内部リンク」 |
| [`DNET_LangFlowURLComponentTest.md`](DNET_LangFlowURLComponentTest) | [`DNET_LangFlow.md`](DNET_LangFlow) | コンポーネント一覧の「URL」 |
| [`DNET_NumericCharacterReference.md`](DNET_NumericCharacterReference) | [`DNET_HTMLCSSJavaScript.md`](DNET_HTMLCSSJavaScript) | 「その他」 |
| [`DNET_SVGAndVue.md`](DNET_SVGAndVue) | [`DNET_JavaScript.md`](DNET_JavaScript) | 「Vue.js」 |

- これにより、`DNET_FrontPage.md` から辿れないページは、転送のみの `DNET_ContentSecurityPolicy.md`
  （マイクロソフト系技術情報 Wiki の `MS_VSApacheCordova.md` から参照）だけになった。
- あわせて `Home.md` の移行状況（マイクロソフト系技術情報 Wiki・開発基盤部会 Wiki とも「移行完了」）を更新した。

## 元サイト URL のリンク張り替え（2026-09-12）

移行済みの 2 サイト（`techinfoofmicrosofttech.osscons.jp` /
`dotnetdevelopmentinfrastructure.osscons.jp`）を指す URL が本文に残っていたため、
移行先のファイル名によるリンクに張り替えた（AGENTS.md「リンク先のページが 3 サイトに
該当する場合、URL を移行先のファイル名に置換する」）。

- 対象は 81 ファイル・176 箇所。内訳は Markdown リンク 153、箇条書き等の素の URL 17、文中 6。
- 形ごとの扱い（下表の例は、検査ツールがリンクとして拾わないよう、丸括弧を全角で表記している）

| 元の形 | 張り替え後 |
| --- | --- |
| `[ラベル]（URL）` | `[ラベル]（移行先ファイル名）` |
| `[ラベル]（URL#アンカ）` | `ラベル（[ページ名]（移行先ファイル名）の該当節を参照）` |
| 素の URL（箇条書き・文中） | `[ページ名]（移行先ファイル名）`（アンカ付きは「の該当節」を付す） |
| サイトのルート URL | マイクロソフト系技術情報 Wiki は `MS_FrontPage`、開発基盤部会 Wiki は `DNET_FrontPage` へのリンク |

- 次の 9 箇所は、URL のまま残した。

| ファイル | 理由 |
| --- | --- |
| `DNET_ApacheNiFiSecondStep.md`（2 箇所） | ブラウザに打ち込む URL と、GetHTTP プロセッサの設定値（操作対象・入力データ） |
| `DNET_LangFlowFirstStep.md`（3 箇所） | URL コンポーネントに与える入力 URL と、その実行ログ |
| `MS_OIDCUserInfoClaims.md` | OIDC 仕様の JSON サンプル（コードブロック内） |
| `MS_XSSCountermeasures.md` | 「元ページが絶対 URL で書かれていた」という移行メモの説明文 |
| `MS_AzureMachineLearningTutorial.md` | 添付ファイル（`diabetes.csv`）のダウンロード URL。移行先が無い |
| `MS_BackupVariations.md` | 旧 Wiki の検索画面（`cmd=search`）。移行先が無い |

- `AGENTS.md`（プロジェクト ポリシー）と `Home.md`（移行元サイトの明示）は、
  URL そのものが記載の目的であるため対象外とした。
