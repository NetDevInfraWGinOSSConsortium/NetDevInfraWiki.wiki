# SQL Server

- 戻る（[プロダクト](MS_Products)、データアクセスのいろいろ（`MS_DataAccessTopics.md`））
  - SQL Server
  - [Azure](MS_Azure)（Azure SQL Database（`MS_AzureSQLDatabase.md`））

## 概要

SQL Server は Microsoft の RDBMS 製品である。\
本ページは索引で、実体は各リンク先にある。

> **補足（現在地の確認）**: 本ページは索引なので、\
> 前提となる全体像だけ補っておく。
>
> | 提供形態 | 位置づけ |
> | --- | --- |
> | **SQL Server**（オンプレ / VM） | 従来型。フル機能。バージョン管理は自分で行う |
> | **Azure SQL Managed Instance** | ほぼ SQL Server 互換のマネージド。移行しやすい |
> | **Azure SQL Database** | PaaS。運用は最小だが機能に制約（SQL Agent 無し等） |
>
> また **SQL Server 2017 以降は Linux でも動作**する。\
> Docker（`DNET_Docker.md`） イメージも公式提供されており、\
> 開発環境として使う分にはコンテナが手軽である。

## 内部リンク

### 機能

#### 基本

- ボリューム レイアウト
  - RAID（`MS_RAID.md`）
  - SQL Server のファイルの配置（`MS_SQLServerFileLayout.md`）
  - SQL Server のファイル・グループ（`MS_SQLServerFileGroup.md`）
  - SQL Server パーティション分割（`MS_SQLServerPartitioning.md`）

- SQL Server の基本的な設定（`MS_SQLServerBasicSettings.md`）
  - [SQL Server の認証](MS_SQLServerAuthentication)
  - SQL Server の照合順序（`MS_SQLServerCollation.md`）
  - SQL Server の障害復旧（`MS_SQLServerDisasterRecovery.md`）
  - SQL Server での設定取得方法（`MS_SQLServerSettingsRetrieval.md`）

- SQL Server のインデックス（`MS_SQLServerIndex.md`）

#### クエリ

- SQL Server のオプティマイザ（`MS_SQLServerOptimizer.md`）
- SQL Server のトリガ（`MS_SQLServerTrigger.md`）
- SQL Server のコネクションとセッション（`MS_SQLServerConnectionSession.md`）

#### 分散・冗長化

- 冗長化
  - SQL Server のクラスタリング（`MS_SQLServerClustering.md`）
- 分散・冗長化
  - SQL Server のレプリケーション（`MS_SQLServerReplication.md`）
- 分散
  - SQL Server リンクサーバ機能（`MS_SQLServerLinkedServer.md`）
  - Elastic Scale, Elastic Database Pool（`MS_ElasticScaleAndPool.md`）

- 余談\
  AlwaysOn は、以下を組み合わせた HA ソリューション。
  - SQL Server のクラスタリング
  - SQL Server のレプリケーション

> **移行メモ（AlwaysOn の内訳）**: 「クラスタリングとレプリケーションの組み合わせ」\
> という説明は的を射ているが、正確には次の 2 つが\
> **AlwaysOn** という傘の下にある。
>
> | 機能 | 中身 |
> | --- | --- |
> | **AlwaysOn 可用性グループ (AG)** | データベース単位。ログ送信でセカンダリに複製。読み取り可能 |
> | **AlwaysOn フェールオーバー クラスター インスタンス (FCI)** | インスタンス単位。共有ストレージ + WSFC |
>
> 現在の主流は**可用性グループ**で、\
> 共有ストレージが不要（各ノードがローカル ディスクを持つ）である点が\
> 従来のクラスタリングとの大きな違いである。

#### 運用

- SQL Server の管理（`MS_SQLServerManagement.md`）
  - SQL Server のログ（`MS_SQLServerLog.md`）
    - SQLプロファイラ（SQLトレース）（`MS_SQLProfiler.md`）
- SQL Server データ圧縮（`MS_SQLServerCompression.md`）
- [SQL Server のバックアップ](MS_SQLServerBackup)

> **補足（SQL プロファイラは非推奨）**: **SQL Server Profiler / SQL トレースは\
> 非推奨**であり、後継は **拡張イベント (Extended Events, XEvent)** である。\
> オーバーヘッドが小さく、常時稼働させられる点が大きく異なる。\
> SSMS の［管理］→［拡張イベント］から扱える。\
> 併せて **クエリ ストア**（実行プランと統計の履歴保存）も\
> 性能問題の分析では第一の道具になっている。

#### SSXX

- SSMS（`MS_SSMS.md`）: SQL Server Management Studio（管理ツール）
- SSIS（`MS_SSIS.md`）: Integration Services（ETL）
- SSRS（`MS_SSRS.md`）: Reporting Services（帳票）
- SSAS（`MS_SSAS.md`）: Analysis Services（OLAP / 多次元分析）

### インシデント

- [SQL Server 問題の分析方法](MS_SQLServerProblemAnalysis)

#### 障害

- SQL Server の障害復旧（`MS_SQLServerDisasterRecovery.md`）

#### 性能

- DBMSのロック・分離戦略と同時実行制御（`MS_DBMSLockingAndIsolation.md`）
  - SQL Server でのロック・タイムアウト（`MS_SQLServerLockTimeout.md`）
  - SQL Server のロックのエスカレーション（`MS_SQLServerLockEscalation.md`）
  - SQL Server でのデッドロック（`MS_SQLServerDeadlock.md`）
- SQL Server 大量データ処理時の性能問題（`MS_SQLServerBulkDataPerformance.md`）
- SQL Server アドホック クエリ問題の監視（`MS_SQLServerAdHocQueryMonitoring.md`）
- SQL Server 結合方式の問題を監視する（`MS_SQLServerJoinMethodMonitoring.md`）

## バージョン・エディション

- SQL Server のバージョン（`MS_SQLServerVersions.md`）
- SQL Server のエディション（`MS_SQLServerEditions.md`）

### アップグレードと移行

- SQL Server のアップグレードと移行（`MS_SQLServerUpgradeMigration.md`）

## 外部リンク

### microsoft.com

- SQL Server のドキュメント\
  https://learn.microsoft.com/sql/

- SQL Server の以前のバージョン\
  https://learn.microsoft.com/previous-versions/sql/

- 拡張イベント | Microsoft Learn\
  https://learn.microsoft.com/sql/relational-databases/extended-events/extended-events

### その他

- SQL Server 自習書シリーズ（`MS_SelfStudyGuides.md`）

---

Tags: 移行, データアクセス, SQL Server
