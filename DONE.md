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

## techinfoofmicrosofttech

ダンプ: `_dump/techinfoofmicrosofttech_20260729`（全 1296 ページ）

### フェーズ1（10ページ）

| 元ページ名 | 移行先 | 元の更新日 |
| --- | --- | --- |
| FrontPage | [`techinfoofmicrosofttech/MS_FrontPage.md`](MS_FrontPage) | 2024-05-28 |
| 設計のポイント | [`techinfoofmicrosofttech/DesignPoints.md`](DesignPoints) | 2020-03-20 |
| トラブルシュート | [`techinfoofmicrosofttech/Troubleshooting.md`](Troubleshooting) | 2020-04-13 |
| インフラストラクチャ | [`techinfoofmicrosofttech/Infrastructure.md`](Infrastructure) | 2019-05-09 |
| プログラミング | [`techinfoofmicrosofttech/Programming.md`](Programming) | 2020-03-14 |
| テスト | [`techinfoofmicrosofttech/Testing.md`](Testing) | 2021-02-17 |
| ドキュメンテーション | [`techinfoofmicrosofttech/Documentation.md`](Documentation) | 2022-02-17 |
| 移行・マイグレーション | [`techinfoofmicrosofttech/Migration.md`](Migration) | 2026-07-05 |
| 事務とかOfficeとかのトピック | [`techinfoofmicrosofttech/OfficeAndClericalTopics.md`](OfficeAndClericalTopics) | 2021-06-11 |
| カテゴリ一覧 | [`techinfoofmicrosofttech/MS_CategoryList.md`](MS_CategoryList) | 2020-11-27 |

### フェーズ2（10ページ）

| 元ページ名 | 移行先 | 元の更新日 | 図 |
| --- | --- | --- | --- |
| アーキテクチャ設計 | [`techinfoofmicrosofttech/ArchitectureDesign.md`](ArchitectureDesign) | 2021-02-09 | － |
| 高信頼性設計のポイント | [`techinfoofmicrosofttech/HighReliabilityDesignPoints.md`](HighReliabilityDesignPoints) | 2020-03-20 | `HighReliabilityDesignPoints_1..6.png` |
| 性能問題のポイント | [`techinfoofmicrosofttech/PerformanceProblemPoints.md`](PerformanceProblemPoints) | 2026-03-29 | － |
| あるある | [`techinfoofmicrosofttech/CommonPitfalls.md`](CommonPitfalls) | 2024-07-26 | － |
| 障害発生時の分析 | [`techinfoofmicrosofttech/FailureAnalysis.md`](FailureAnalysis) | 2020-04-13 | － |
| 初回が遅い！ | [`techinfoofmicrosofttech/SlowFirstRequest.md`](SlowFirstRequest) | 2025-06-26 | － ※添付 `pingWebApp.vbs` は本文にコード ブロックで取込 |
| Windowsネットワークの基礎知識、設定・トラブルシュート | [`techinfoofmicrosofttech/WindowsNetworkTroubleshooting.md`](WindowsNetworkTroubleshooting) | 2019-10-27 | － |
| ネットワークの基礎編 | [`techinfoofmicrosofttech/NetworkBasics.md`](NetworkBasics) | 2021-06-23 | `NetworkBasics_1..16.png` |
| Windowsネットワーク編 | [`techinfoofmicrosofttech/WindowsNetworking.md`](WindowsNetworking) | 2017-05-04 | `WindowsNetworking_1..3.png` |
| 監視・パケット解析編 | [`techinfoofmicrosofttech/NetworkMonitoringAndPacketAnalysis.md`](NetworkMonitoringAndPacketAnalysis) | 2020-10-12 | `NetworkMonitoringAndPacketAnalysis_1..9.png` |

※ フェーズ1・2 の一部は、その後の人手の階層化により
`techinfoofmicrosofttech/designpoints/` `techinfoofmicrosofttech/troubleshooting/` へ移動済み。
GitHub Wiki はファイル名で解決するため、リンクの張り替えは不要。

### フェーズ3（10ページ・図なし）

| 元ページ名 | 移行先 | 元の更新日 |
| --- | --- | --- |
| Windows | [`techinfoofmicrosofttech/Windows.md`](Windows) | 2022-02-24 |
| Linux | [`techinfoofmicrosofttech/MS_Linux.md`](MS_Linux) ※1 | 2025-09-18 |
| 通信技術 | [`techinfoofmicrosofttech/CommunicationTechnologies.md`](CommunicationTechnologies) | 2020-03-13 |
| プロダクト | [`techinfoofmicrosofttech/Products.md`](Products) | 2024-12-17 |
| クラウド | [`techinfoofmicrosofttech/MS_Cloud.md`](MS_Cloud) ※1 | 2020-10-20 |
| バックアップのいろいろ | [`techinfoofmicrosofttech/BackupVariations.md`](BackupVariations) | 2024-12-21 |
| ウィルススキャン | [`techinfoofmicrosofttech/VirusScanning.md`](VirusScanning) | 2020-10-20 |
| Visual Basic | [`techinfoofmicrosofttech/VisualBasic.md`](VisualBasic) | 2025-04-18 |
| .NET開発 | [`techinfoofmicrosofttech/DotNetDevelopment.md`](DotNetDevelopment) | 2026-05-25 |
| .NET言語 | [`techinfoofmicrosofttech/DotNetLanguages.md`](DotNetLanguages) | 2020-06-20 |

※1 `Linux` `クラウド` は dotnetdevelopmentinfrastructure に同名ページが存在するため、`MS_` プレフィックスを付与。

### フェーズ4（10ページ）

配置先: `techinfoofmicrosofttech/testing/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| 単体・結合テスト方式 | [`UnitAndIntegrationTestMethods.md`](UnitAndIntegrationTestMethods) | 2020-02-12 | － |
| 使用APIの一覧、関数コールグラフ、単体テストのエビデンス | [`ApiListCallGraphAndTestEvidence.md`](ApiListCallGraphAndTestEvidence) | 2020-02-12 | － |
| 負荷テストのポイント | [`MS_LoadTestingPoints.md`](MS_LoadTestingPoints) ※2 | 2021-03-16 | `MS_LoadTestingPoints_1.png` |
| 脆弱性対策のポイント | [`MS_VulnerabilityCountermeasurePoints.md`](MS_VulnerabilityCountermeasurePoints) ※2 | 2021-02-11 | － |
| Azure上でのテスト | [`TestingOnAzure.md`](TestingOnAzure) | 2021-05-11 | － |
| 異種環境への移行時のテスト・ポリシー | [`CrossPlatformMigrationTestPolicy.md`](CrossPlatformMigrationTestPolicy) | 2026-01-15 | － |
| クラスライブラリのバージョンアップ時のライブラリ利用者側のテスト | [`LibraryUpgradeConsumerTesting.md`](LibraryUpgradeConsumerTesting) | 2017-04-24 | － |
| テスト自動化 | [`TestAutomation.md`](TestAutomation) | 2021-02-17 | － |
| CI/CD | [`CICD.md`](CICD) | 2020-11-28 | － |
| DevOps | [`DevOps.md`](DevOps) | 2021-11-25 | － |

※2 `負荷テストのポイント` `脆弱性対策のポイント` は opentouryo に同名ページが存在するため、`MS_` プレフィックスを付与。

### フェーズ5（10ページ・図なし）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| テスティング・フレームワーク | [`testing/TestingFrameworks.md`](TestingFrameworks) | 2022-08-04 |
| CI | [`testing/CI.md`](CI) | 2020-07-14 |
| CD | [`testing/CD.md`](CD) | 2020-06-30 |
| CI/CD パイプライン | [`testing/CICDPipeline.md`](CICDPipeline) | 2020-06-26 |
| コンテナのチェーン | [`testing/ContainerChain.md`](ContainerChain) | 2026-05-21 |
| UIオートメーション | [`testing/UIAutomation.md`](UIAutomation) | 2025-12-22 |
| Apache Jmeter | [`testing/ApacheJMeter.md`](ApacheJMeter) | 2021-03-16 |
| 電文を確認する方法（パケット・キャプチャ） | [`troubleshooting/PacketCapture.md`](PacketCapture) | 2018-01-10 |
| 障害対応に使用するツールの一覧 | [`troubleshooting/TroubleshootingToolsList.md`](TroubleshootingToolsList) | 2023-12-13 |
| ダンプ取得に使用するツールの一覧 | [`troubleshooting/DumpCollectionToolsList.md`](DumpCollectionToolsList) | 2019-11-05 |

### フェーズ6（10ページ）

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| 設計書作成と作業形骸化 | [`documentation/DesignDocumentsAndFormalism.md`](DesignDocumentsAndFormalism) | 2022-02-18 | － |
| リエンジ用途でリバース・ツールを利用 | [`documentation/ReverseEngineeringToolsForReengineering.md`](ReverseEngineeringToolsForReengineering) | 2024-12-24 | － |
| ドキュメンテーション・ツール | [`documentation/DocumentationTools.md`](DocumentationTools) | 2024-12-24 | `DocumentationTools_1.png` ※3 |
| Doxygen | [`documentation/Doxygen.md`](Doxygen) | 2017-10-05 | `Doxygen_1.png` ※3 |
| 移行・コンバージョン方式 | [`migration/MigrationAndConversionMethods.md`](MigrationAndConversionMethods) | 2026-01-15 | － |
| 各種、技術毎の移行性 | [`migration/MigratabilityByTechnology.md`](MigratabilityByTechnology) | 2026-01-15 | － |
| 移行見積もりの概要 | [`migration/MigrationEstimationOverview.md`](MigrationEstimationOverview) | 2026-01-16 | － |
| つながらない！ | [`troubleshooting/ConnectionFailure.md`](ConnectionFailure) | 2025-06-09 | － |
| 検索サイトで効率的に情報を得る方法 | [`troubleshooting/EfficientWebSearch.md`](EfficientWebSearch) | 2020-04-14 | － |
| 問合せ時、入力頂きたい情報 | [`troubleshooting/SupportInquiryChecklist.md`](SupportInquiryChecklist) | 2020-12-16 | － |

※3 `Doxygen` と `ドキュメンテーション・ツール` には、図のほかに `doxygen.zip`（135,866 B、Doxyfile 雛形一式）が
添付されていた。両ページの添付は sha256 一致の同一ファイルのため、`documentation/Doxygen_doxygen.zip` として
1 つだけ配置し、[`DocumentationTools.md`](DocumentationTools) からも同じファイルを参照している。

### フェーズ7（10ページ・図なし）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| 事務作業系 | [`ClericalWork.md`](ClericalWork) | 2026-04-24 |
| Microsoft Office | [`MicrosoftOffice.md`](MicrosoftOffice) | 2025-04-18 |
| Excel、Excel VBA | [`ExcelAndExcelVBA.md`](ExcelAndExcelVBA) | 2025-04-18 |
| Access、Access VBA | [`AccessAndAccessVBA.md`](AccessAndAccessVBA) | 2025-04-18 |
| Copilot | [`Copilot.md`](Copilot) | 2025-07-10 |
| ツール類（インデックス） | [`ToolsIndex.md`](ToolsIndex) | 2025-08-04 |
| End User Computing (EUC) | [`EndUserComputing.md`](EndUserComputing) | 2020-05-04 |
| ビジネス・アプリケーション | [`BusinessApplications.md`](BusinessApplications) | 2017-04-24 |
| セルフ・サポートのすゝめ | [`troubleshooting/SelfSupportRecommendation.md`](SelfSupportRecommendation) | 2019-11-19 |
| 最小セット開発のすゝめ | [`troubleshooting/MinimalSetDevelopment.md`](MinimalSetDevelopment) | 2020-12-16 |

### フェーズ8（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| Windows OSの設計思想 | [`WindowsOSDesignPhilosophy.md`](WindowsOSDesignPhilosophy) | 2022-02-24 | － |
| Windows OSの基礎的トピック | [`WindowsOSBasicTopics.md`](WindowsOSBasicTopics) | 2024-12-16 | － |
| Windows OSの機能と役割 | [`WindowsOSFeaturesAndRoles.md`](WindowsOSFeaturesAndRoles) | 2021-06-28 | － |
| Windowsの系統とバージョン | [`WindowsLineageAndVersions.md`](WindowsLineageAndVersions) | 2022-02-24 | － |
| 組み込み系のWindowsを調査 | [`EmbeddedWindows.md`](EmbeddedWindows) | 2021-06-28 | － |
| 組み込み系のLinuxを調査 | [`EmbeddedLinux.md`](EmbeddedLinux) | 2020-08-31 | － |
| Windows上で動くLinux | [`LinuxOnWindows.md`](LinuxOnWindows) | 2022-02-02 | － |
| 仮想化アーキテクチャ | [`VirtualizationArchitecture.md`](VirtualizationArchitecture) | 2021-10-07 | － |
| バックアップの基礎知識 | [`BackupBasics.md`](BackupBasics) | 2020-01-26 | `BackupBasics_1..8.png` |
| Volume Shadow Copy Service (VSS) | [`VolumeShadowCopyService.md`](VolumeShadowCopyService) | 2018-02-03 | － |

### フェーズ9（10ページ）

配置先: `techinfoofmicrosofttech/troubleshooting/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| OSI参照モデル | [`OSIReferenceModel.md`](OSIReferenceModel) | 2021-06-23 | `OSIReferenceModel_1.png` |
| ネットワーク機器一覧 | [`NetworkDeviceList.md`](NetworkDeviceList) | 2021-06-23 | － |
| ネットワーク略語一覧 | [`NetworkAbbreviationList.md`](NetworkAbbreviationList) | 2021-06-23 | － |
| NICの設定について | [`NICSettings.md`](NICSettings) | 2021-03-15 | `NICSettings_1..2.png` |
| ネットワークの冗長化 | [`NetworkRedundancy.md`](NetworkRedundancy) | 2021-06-23 | － |
| NICチーミング | [`NICTeaming.md`](NICTeaming) | 2021-06-23 | － |
| スイッチの冗長化 | [`SwitchRedundancy.md`](SwitchRedundancy) | 2021-06-23 | `SwitchRedundancy_1..4.png` |
| ルーティング プロトコル | [`RoutingProtocols.md`](RoutingProtocols) | 2021-06-23 | `RoutingProtocols_1.png` |
| IPsec | [`IPsec.md`](IPsec) | 2021-06-23 | － |
| SSTP | [`SSTP.md`](SSTP) | 2021-06-23 | － |

### フェーズ10（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| カーネルモード・ユーザモード | [`KernelModeUserMode.md`](KernelModeUserMode) | 2018-09-07 | － |
| メモリ管理 | [`MemoryManagement.md`](MemoryManagement) | 2019-10-04 | － |
| ファイルシステム | [`FileSystem.md`](FileSystem) | 2019-08-30 | － |
| ウィンドウ・システム | [`WindowSystem.md`](WindowSystem) | 2020-03-07 | － |
| マルチタスク | [`Multitasking.md`](Multitasking) | 2021-06-23 | － |
| プリエンプティブ・マルチタスク | [`PreemptiveMultitasking.md`](PreemptiveMultitasking) | 2021-06-28 | － |
| ノンプリエンプティブ・マルチタスク | [`NonPreemptiveMultitasking.md`](NonPreemptiveMultitasking) | 2021-06-28 | － |
| （ログオン）セッション | [`LogonSession.md`](LogonSession) | 2020-04-13 | － |
| ウィンドウステーション | [`WindowStation.md`](WindowStation) | 2017-08-10 | － |
| デスクトップ | [`Desktop.md`](Desktop) | 2017-08-10 | － |

### フェーズ11（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| ACL・ACE | [`ACLandACE.md`](ACLandACE) | 2018-09-07 | － |
| アカウント | [`Account.md`](Account) | 2021-03-08 | － |
| ローカル・ポリシー | [`LocalPolicy.md`](LocalPolicy) | 2021-07-07 | － |
| シェル | [`Shell.md`](Shell) | 2026-05-13 | － |
| Sysprep | [`Sysprep.md`](Sysprep) | 2024-12-16 | － |
| SID | [`SID.md`](SID) | 2024-12-16 | － |
| 環境変数の設定方法 | [`MS_EnvironmentVariables.md`](MS_EnvironmentVariables) ※ | 2021-06-22 | － |
| プロキシの設定方法 | [`MS_ProxySettings.md`](MS_ProxySettings) ※ | 2025-07-31 | － |
| Windowsのライセンス | [`WindowsLicense.md`](WindowsLicense) | 2020-02-14 | － |
| 実行コンテキスト | [`ExecutionContext.md`](ExecutionContext) | 2018-02-03 | － |

※ dotnetdevelopmentinfrastructure 側に同名ページがあるため `MS_` プレフィックスを付与。

### フェーズ12（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| TCP, UDP | [`TCPUDP.md`](TCPUDP) | 2021-06-23 | `TCPUDP_1..4.png` |
| IPv4, v6 | [`IPv4v6.md`](IPv4v6) | 2021-06-24 | `IPv4v6_1.png` |
| ICMP | [`ICMP.md`](ICMP) | 2021-06-23 | － |
| PPP | [`PPP.md`](PPP) | 2021-06-23 | － |
| HTTP | [`HTTP.md`](HTTP) | 2021-06-23 | － |
| FTP | [`FTP.md`](FTP) | 2021-06-23 | － |
| メール | [`MS_Mail.md`](MS_Mail) ※ | 2021-08-31 | － |
| NetBIOS | [`NetBIOS.md`](NetBIOS) | 2020-10-12 | `NetBIOS_1..3.png` |
| VPN | [`VPN.md`](VPN) | 2021-06-23 | － |
| RPC | [`RPC.md`](RPC) | 2020-04-19 | － |

※ opentouryo 側に同名ページ「メール」があるため `MS_` プレフィックスを付与。

### フェーズ13（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`（無線LAN・ipconfig・route print は `troubleshooting/`）

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| ディレクトリ サービス | [`DirectoryService.md`](DirectoryService) | 2018-10-09 | － |
| ドメイン サービス (AD DS) | [`ADDS.md`](ADDS) | 2021-01-29 | － |
| DNSサーバ | [`DNSServer.md`](DNSServer) | 2021-03-03 | `DNSServer_1..15.png` |
| LDAPプロトコルでのディレクトリ・エントリ検索処理 | [`LDAPDirectorySearch.md`](LDAPDirectorySearch) | 2018-10-09 | `LDAPDirectorySearch_1..11.png` |
| ケルベロス認証 | [`KerberosAuthentication.md`](KerberosAuthentication) | 2020-05-15 | － |
| pingコマンド | [`PingCommand.md`](PingCommand) | 2020-10-12 | － |
| pathpingコマンド | [`PathpingCommand.md`](PathpingCommand) | 2020-10-12 | － |
| 無線LAN | [`WirelessLAN.md`](WirelessLAN) | 2021-06-23 | － |
| ipconfigコマンド | [`IpconfigCommand.md`](IpconfigCommand) | 2018-02-03 | － |
| route printコマンド | [`RoutePrintCommand.md`](RoutePrintCommand) | 2018-02-03 | － |

### フェーズ14（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| tracertコマンド | [`TracertCommand.md`](TracertCommand) | 2020-10-12 | － |
| HTTPヘッダ | [`HTTPHeader.md`](HTTPHeader) | 2021-04-01 | － |
| HTTPボディ | [`HTTPBody.md`](HTTPBody) | 2020-06-30 | － |
| WebSocket | [`WebSocket.md`](WebSocket) | 2020-08-11 | － |
| IoT関連の通信プロトコル | [`IoTCommunicationProtocols.md`](IoTCommunicationProtocols) | 2021-08-22 | － |
| Binding (ネットワーク) | [`NetworkBinding.md`](NetworkBinding) | 2020-10-12 | － |
| WebAPI | [`WebAPI.md`](WebAPI) | 2021-12-16 | － |
| HttpClientの類の使い方 | [`HttpClientUsage.md`](HttpClientUsage) | 2021-05-29 | － |
| Exponential Backoff（指数バックオフ） | [`ExponentialBackoff.md`](ExponentialBackoff) | 2020-03-13 | － |
| Polly(Retry, Circuit Breaker, Timeout, Bulkhead, Fallback) | [`Polly.md`](Polly) | 2020-03-21 | － |

### フェーズ15（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| Active Directory | [`ActiveDirectory.md`](ActiveDirectory) | 2021-06-28 | － |
| グループ・ポリシー | [`GroupPolicy.md`](GroupPolicy) | 2021-07-07 | － |
| レジストリの設定方法 | [`RegistrySettings.md`](RegistrySettings) | 2018-02-08 | － |
| SAM | [`SAM.md`](SAM) | 2018-02-03 | － |
| ローカル アカウント | [`LocalAccount.md`](LocalAccount) | 2021-03-08 | － |
| ドメイン アカウント | [`DomainAccount.md`](DomainAccount) | 2021-03-08 | － |
| グループ | [`Group.md`](Group) | 2017-03-27 | － |
| リソース アクセス ストラテジ | [`ResourceAccessStrategy.md`](ResourceAccessStrategy) | 2020-05-15 | － |
| 委任 | [`Delegation.md`](Delegation) | 2020-05-15 | － |
| SPN | [`SPN.md`](SPN) | 2021-03-08 | － |

※ フェーズ13〜15 は 3 サイト間でのページ名衝突なし（`MS_` プレフィックス不要）。

### フェーズ16（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図・添付 |
| --- | --- | --- | --- |
| SCM | [`SCM.md`](SCM) | 2018-02-03 | － |
| CMD | [`CMD.md`](CMD) | 2025-07-08 | － |
| BAT | [`BAT.md`](BAT) | 2025-07-08 | － |
| PowerShell | [`PowerShell.md`](PowerShell) | 2025-07-08 | － |
| Windows Terminal | [`WindowsTerminal.md`](WindowsTerminal) | 2026-05-13 | `WindowsTerminal_1.png` |
| WMI | [`WMI.md`](WMI) | 2017-12-08 | － |
| ビルトイン システム アカウント | [`BuiltInSystemAccounts.md`](BuiltInSystemAccounts) | 2021-03-08 | － |
| WOW64 | [`WOW64.md`](WOW64) | 2025-09-08 | － |
| UAC | [`UAC.md`](UAC) | 2019-01-23 | － |
| 資格情報マネージャー | [`CredentialManager.md`](CredentialManager) | 2020-11-06 | － |

### フェーズ17（10ページ）

配置先: `techinfoofmicrosofttech/troubleshooting/`（デスクトップ・ヒープのみ `infrastructure/`）

| 元ページ名 | 移行先ファイル | 元の更新日 | 図・添付 |
| --- | --- | --- | --- |
| ダンプの概要（種類と取得） | [`DumpOverview.md`](DumpOverview) | 2019-10-04 | － |
| ユーザモード・プロセス・ダンプ | [`UserModeProcessDump.md`](UserModeProcessDump) | 2018-01-16 | － |
| クラッシュ・ダンプ | [`CrashDump.md`](CrashDump) | 2019-11-08 | `CrashDump_net45_exception.zip` |
| ハング・ダンプ | [`HangDump.md`](HangDump) | 2019-11-05 | － |
| カーネル・ダンプ | [`KernelDump.md`](KernelDump) | 2023-01-27 | － |
| STOPエラー | [`StopError.md`](StopError) | 2020-04-14 | － |
| OSフリーズ | [`OSFreeze.md`](OSFreeze) | 2024-04-30 | － |
| メモリ・リーク | [`MemoryLeak.md`](MemoryLeak) | 2022-08-25 | － |
| .NETのメモリ・リーク | [`DotNetMemoryLeak.md`](DotNetMemoryLeak) | 2019-10-07 | `DotNetMemoryLeak_Book1.xlsx` |
| デスクトップ・ヒープ | [`DesktopHeap.md`](DesktopHeap) | 2017-08-10 | － |

### フェーズ18（10ページ）

配置先: メモリ管理系は `techinfoofmicrosofttech/infrastructure/`、ログ・監視系は `troubleshooting/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図・添付 |
| --- | --- | --- | --- |
| 物理メモリ管理 | [`PhysicalMemoryManagement.md`](PhysicalMemoryManagement) | 2025-08-04 | － |
| 仮想メモリ管理 | [`VirtualMemoryManagement.md`](VirtualMemoryManagement) | 2017-03-27 | － |
| ヒープ | [`Heap.md`](Heap) | 2020-09-22 | － |
| スレッドのスタック | [`ThreadStack.md`](ThreadStack) | 2019-07-19 | － |
| 仮想アドレス空間の確保のAPI | [`VirtualAddressSpaceAPI.md`](VirtualAddressSpaceAPI) | 2017-03-27 | － |
| パフォーマンス カウンタ | [`PerformanceCounters.md`](PerformanceCounters) | 2023-01-30 | － |
| イベント・ログ | [`EventLog.md`](EventLog) | 2025-07-03 | － |
| IISのログ | [`IISLog.md`](IISLog) | 2020-01-27 | － |
| ログ収集いろいろ | [`LogCollection.md`](LogCollection) | 2021-03-03 | － |
| サーバーの監視 | [`ServerMonitoring.md`](ServerMonitoring) | 2019-11-19 | `ServerMonitoring_1..2.png` |

※ フェーズ16〜18 も 3 サイト間でのページ名衝突なし（`MS_` プレフィックス不要）。\
※ 図以外の添付ファイル（`CrashDump_net45_exception.zip`、`DotNetMemoryLeak_Book1.xlsx`）は\
上記「添付ファイルの命名規則」に従い `<移行先ファイル名>_<元の添付ファイル名>` で配置した。

### フェーズ19（10ページ・図なし）

配置先: `techinfoofmicrosofttech/troubleshooting/dump/`（メモリ・リーク3件は `troubleshooting/memory/`）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| UMPD | [`UMPD.md`](UMPD) | 2019-11-06 |
| ProcDump | [`ProcDump.md`](ProcDump) | 2019-11-07 |
| ADPlus | [`ADPlus.md`](ADPlus) | 2018-06-01 |
| Debug Diagnostic Tool | [`DebugDiagnosticTool.md`](DebugDiagnosticTool) | 2018-05-22 |
| WinDbg | [`WinDbg.md`](WinDbg) | 2020-04-14 |
| UMDH | [`UMDH.md`](UMDH) | 2018-01-16 |
| WER(Windows Error Report) | [`WER.md`](WER) | 2020-03-17 |
| VC++のメモリ・リーク | [`VCPlusPlusMemoryLeak.md`](VCPlusPlusMemoryLeak) | 2020-04-25 |
| COMのメモリ・リーク | [`COMMemoryLeak.md`](COMMemoryLeak) | 2018-04-18 |
| WWWブラウザのメモリ・リーク | [`BrowserMemoryLeak.md`](BrowserMemoryLeak) | 2018-09-10 |

### フェーズ20（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/identity/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| ミラーアカウント | [`MirrorAccount.md`](MirrorAccount) | 2021-03-08 | － |
| 仮想アカウント | [`VirtualAccount.md`](VirtualAccount) | 2021-03-08 | － |
| gMSA | [`gMSA.md`](gMSA) | 2021-03-08 | － |
| ローカル グループ | [`LocalGroup.md`](LocalGroup) | 2021-03-08 | － |
| ドメインのグループ | [`DomainGroup.md`](DomainGroup) | 2021-03-08 | － |
| UPN | [`UPN.md`](UPN) | 2018-02-14 | － |
| ベース クライアント セキュリティ モデル | [`BaseClientSecurityModel.md`](BaseClientSecurityModel) | 2020-05-15 | － |
| サーバ信頼セキュリティ モデル | [`ServerTrustSecurityModel.md`](ServerTrustSecurityModel) | 2020-05-15 | － |
| Active Directory（概要） | [`ActiveDirectoryOverview.md`](ActiveDirectoryOverview) | 2019-10-26 | `ActiveDirectoryOverview_1..5.png` |
| グループポリシー設定リスト | [`GroupPolicySettingsList.md`](GroupPolicySettingsList) | 2019-08-06 | － |

### フェーズ21（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/identity/`（トンネリング系4件は `infrastructure/network/`）

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| 証明書 | [`Certificate.md`](Certificate) | 2021-08-25 | `Certificate_1..2.png` |
| 暗号化アルゴリズム | [`EncryptionAlgorithms.md`](EncryptionAlgorithms) | 2025-02-07 | `EncryptionAlgorithms_1..5.png` |
| SSL/TLS | [`SSLTLS.md`](SSLTLS) | 2021-06-23 | － |
| PKCS | [`PKCS.md`](PKCS) | 2020-02-25 | － |
| 証明書失効リスト (CRL) | [`CertificateRevocationList.md`](CertificateRevocationList) | 2020-10-14 | － |
| 認証基盤 | [`MS_AuthenticationInfrastructure.md`](MS_AuthenticationInfrastructure) ※ | 2021-07-08 | － |
| トンネリング | [`Tunneling.md`](Tunneling) | 2021-06-23 | － |
| PPTP | [`PPTP.md`](PPTP) | 2021-06-23 | － |
| L2TP | [`L2TP.md`](L2TP) | 2021-06-23 | － |
| VPN Gateway | [`VPNGateway.md`](VPNGateway) | 2021-12-22 | － |

※ dotnetdevelopmentinfrastructure 側に同名ページ「認証基盤」があるため `MS_` プレフィックスを付与。\
※ フェーズ19・20 は 3 サイト間でのページ名衝突なし。

### フェーズ22（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/identity/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図 |
| --- | --- | --- | --- |
| Active Directory（機能一覧） | [`ActiveDirectoryFeatures.md`](ActiveDirectoryFeatures) | 2021-01-29 | － |
| Active Directory（機能レベル） | [`ActiveDirectoryFunctionalLevel.md`](ActiveDirectoryFunctionalLevel) | 2017-09-20 | － |
| Active Directory（正常性の確認） | [`ActiveDirectoryHealthCheck.md`](ActiveDirectoryHealthCheck) | 2017-02-27 | － |
| Active Directory（グローバル カタログ） | [`ActiveDirectoryGlobalCatalog.md`](ActiveDirectoryGlobalCatalog) | 2018-02-15 | － |
| DCの冗長化 | [`DCRedundancy.md`](DCRedundancy) | 2020-10-20 | － |
| Active Directory（レプリケーション） | [`ActiveDirectoryReplication.md`](ActiveDirectoryReplication) | 2017-04-29 | `ActiveDirectoryReplication_1..8.png` |
| Active Directory（用語） | [`ActiveDirectoryTerms.md`](ActiveDirectoryTerms) | 2021-01-29 | － |
| Active Directory（操作マスタ・FSMO） | [`ActiveDirectoryFSMO.md`](ActiveDirectoryFSMO) | 2017-04-29 | － |
| Active Directory（計画） | [`ActiveDirectoryPlanning.md`](ActiveDirectoryPlanning) | 2021-03-04 | － |
| Active Directory（参考情報） | [`ActiveDirectoryReferences.md`](ActiveDirectoryReferences) | 2017-04-28 | － |

### フェーズ23（10ページ）

配置先: `techinfoofmicrosofttech/infrastructure/identity/`

| 元ページ名 | 移行先ファイル | 元の更新日 | 図・添付 |
| --- | --- | --- | --- |
| ライトウェイト ディレクトリ サービス (AD LDS) | [`ADLDS.md`](ADLDS) | 2017-04-05 | － |
| Rights Management Services (AD RMS) | [`ADRMS.md`](ADRMS) | 2017-03-03 | － |
| 証明書信頼リスト (CTL) | [`CTL.md`](CTL) | 2019-10-30 | － |
| 証明書サービス (AD CS) | [`ADCS.md`](ADCS) | 2021-06-03 | － |
| フェデレーション サービス (AD FS) | [`ADFS.md`](ADFS) | 2019-06-20 | － |
| クレームベース認証 | [`ClaimsBasedAuthentication.md`](ClaimsBasedAuthentication) | 2020-02-25 | `ClaimsBasedAuthentication_1.png`<br>`ClaimsBasedAuthentication_OAuth_And_OIDC.xlsx` |
| Microsoft Azure Active Directory | [`AzureActiveDirectory.md`](AzureActiveDirectory) | 2021-12-02 | － |
| PKI（公開鍵暗号基盤） | [`PKI.md`](PKI) | 2019-10-30 | － |
| 証明書で発生する問題 | [`CertificateProblems.md`](CertificateProblems) | 2017-03-27 | － |
| OpenSSL | [`OpenSSL.md`](OpenSSL) | 2021-08-22 | － |

※ 元ページ「Rights Management Services (AD RMS)」は本文が「工事中」であったため、\
　 移行メモを添えたスタブとして作成した。

### フェーズ24（10ページ・図なし）

配置先: `techinfoofmicrosofttech/infrastructure/webapi/`（`NetstatCommand` は `troubleshooting/network/`、\
`OperationsRequiringAdminPrivileges`・`ASPNETTimeoutValues` は `troubleshooting/selfsupport/`）

| 元ページ名 | 移行先ファイル | 元の更新日 |
| --- | --- | --- |
| Cookie | [`Cookie.md`](Cookie) | 2021-10-03 |
| キャッシュ・コントロールのHTTPヘッダ | [`HTTPCacheControlHeaders.md`](HTTPCacheControlHeaders) | 2021-04-01 |
| セキュリティ強化のHTTPヘッダ | [`SecurityHTTPHeaders.md`](SecurityHTTPHeaders) | 2021-04-01 |
| CORS (Cross-Origin Resource Sharing) | [`CORS.md`](CORS) | 2021-10-03 |
| SameSite属性の件 | [`SameSiteAttribute.md`](SameSiteAttribute) | 2020-11-27 |
| クロス ドメイン接続 | [`CrossDomainConnection.md`](CrossDomainConnection) | 2020-09-24 |
| WebAPIの認証 | [`WebAPIAuthentication.md`](WebAPIAuthentication) | 2018-11-10 |
| netstatコマンド | [`NetstatCommand.md`](NetstatCommand) | 2020-04-25 |
| 管理特権が必要になる処理 | [`OperationsRequiringAdminPrivileges.md`](OperationsRequiringAdminPrivileges) | 2018-06-14 |
| ASP.NETで考慮すべきタイムアウト値 | [`ASPNETTimeoutValues.md`](ASPNETTimeoutValues) | 2020-07-02 |

※ フェーズ22〜24 も 3 サイト間でのページ名衝突なし（`MS_` プレフィックス不要）。\
※ 元 Wiki の「nslookupコマンド」「DNSLintコマンド」は 3 サイトのダンプいずれにも実体が無い\
　 リンク切れであったため、[`DNSServer.md`](DNSServer) 内の節に統合した（TODO.md に記録）。

## opentouryo

（未着手）

## dotnetdevelopmentinfrastructure

（未着手）
