# SQL Server 大量データ処理時の性能問題

- 戻る（[SQL Server](MS_SQLServer)）（[SQL Server 問題の分析方法](MS_SQLServerProblemAnalysis)）
  - SQL Server 大量データ処理時の性能問題
  - [SQL Server の障害復旧](MS_SQLServerDisasterRecovery)
  - [DBMSのロック・分離戦略と同時実行制御](MS_DBMSLockingAndIsolation) / [SQL Server でのロック・タイムアウト](MS_SQLServerLockTimeout) / [SQL Server のロックのエスカレーション](MS_SQLServerLockEscalation) / [SQL Server でのデッドロック](MS_SQLServerDeadlock)
  - [SQL Server アドホック クエリ問題の監視](MS_SQLServerAdHocQueryMonitoring) / [SQL Server 結合方式の問題を監視する](MS_SQLServerJoinMethodMonitoring)

## 概要

大量データの追加・更新に伴って発生する性能問題と、その対処について。

## 詳細

### 先ず、統計情報の更新

大量データ処理時の性能問題は、以下で解決する可能性があります。

- SQL Server のアップグレードと移行（`MS_SQLServerUpgradeMigration.md`）のデータ変換方式でも説明していますが、\
  データの大量追加・大量更新の後に統計情報の更新を行うことで解決する可能性があります。\
  （これを行わない場合、検索 SQL で不適格なプランが使用され性能が出ない事があります）

  - UPDATE STATISTICS (Transact-SQL)\
    https://learn.microsoft.com/ja-jp/sql/t-sql/statements/update-statistics-transact-sql
  - sp_updatestats (Transact-SQL)\
    https://learn.microsoft.com/ja-jp/sql/relational-databases/system-stored-procedures/sp-updatestats-transact-sql

> **補足（なぜ真っ先に統計情報なのか）**: 自動更新のしきい値に達していても、\
> 統計の更新は**次にそのテーブルを参照するクエリのコンパイル時**に走る。\
> つまり、大量投入直後の最初のバッチは\
> **投入前の統計で作られたプラン**を使ってしまう可能性がある。\
> 「昨日まで数分で終わっていた夜間バッチが、\
> 大量データ投入日だけ何時間もかかる」の典型的な原因である。
>
> 投入処理の末尾に明示的な更新を入れておくのが確実。
>
> ```sql
> UPDATE STATISTICS dbo.LargeTable WITH FULLSCAN;
> ```
>
> 詳細は[SQL Server のオプティマイザ](MS_SQLServerOptimizer)を参照。

### トランザクション ログ モード

#### 完全復旧モデル

全てのトランザクションが、「トランザクション ログ」に記録されるため遅い。

#### 一括ログ 復旧モデル

- 特定の大規模な操作を除いた、全てのトランザクションが記録される。
- 「特定の大規模な操作」とは「bcp ユーティリティ、BULK INSERT・SELECT INTO、Index 系」\
  などになる。

#### 単純復旧モデル

- トランザクションが記録されない\
  （正確には、チェックポイント後に不要なログは削除される）。
- 「ログバックアップ不可 → ポイントインタイム復旧不可 → データ損失リスク大」\
  と言うデメリットがある。

> **補足（一括ログ復旧モデルの正しい使い方）**: 「最小ログ記録」が効くのは\
> 復旧モデルだけでなく、**操作側の条件**も満たす必要がある。
>
> - `BULK INSERT` / `bcp` / `INSERT ... SELECT` に\
>   `TABLOCK` を指定していること
> - 対象テーブルがレプリケーションの対象でないこと
> - クラスタ化インデックスがある場合は、\
>   空のテーブルであるか、SQL Server 2008 以降のトレース フラグ 610 相当の条件を満たすこと
>
> また、一括ログ復旧モデルには重大な副作用がある。
>
> | 論点 | 内容 |
> |---|---|
> | **ポイントインタイム復旧不可** | 最小ログ記録された操作を含むログ バックアップには、その区間の任意時点への復旧ができない |
> | ログ バックアップのサイズ | ログ自体は小さくなるが、**ログ バックアップには変更されたエクステントが含まれる**ため小さくならない |
>
> このため実務では、
>
> 1. 一括処理の直前に**ログ バックアップ**を取得
> 2. 復旧モデルを一括ログに切り替え
> 3. 一括処理を実行
> 4. 完全復旧モデルに戻す
> 5. **すぐにログ バックアップ**を取得（ログの鎖をつなぎ直す）
>
> という手順を踏む。詳細は\
> [SQL Server の障害復旧](MS_SQLServerDisasterRecovery)、\
> [SQL Server のバックアップ](MS_SQLServerBackup)を参照。

### データベースの拡張

データベースの自動拡張によって一時的な性能劣化が発生する可能性があります。

#### トランザクション ログ ファイル

- 使用可能なログ領域を超える領域を必要とするトランザクションを実行し、\
  そのデータベースのトランザクション ログの自動拡張オプションを有効にしている場合、

  - トランザクションの完了までにかかる時間には、構成されたサイズずつ\
    トランザクション ログを拡張するのにかかる時間が含まれます。

  - 増加量が多い場合、または長時間かかる他の要因が存在する場合、\
    タイムアウト エラーが原因で、トランザクションを開くクエリが失敗することがあります。

#### データ ファイル

- データベースのデータの一部の自動拡張が原因で同様の問題が発生する可能性があります。

#### tempdb

- 必要に応じて、tempdb ファイルの自動拡張を許可します。\
  これによって、ディスクがいっぱいになるまで、ファイルを拡張できるようになります。

  注：自動拡張操作の間に発生する可能性があるアプリケーションのタイムアウトを\
  許容できない運用環境の場合、予測されるワークロードを許容するための領域を\
  事前に割り当てます。

- tempdb データベース ファイルの拡張単位が小さすぎることのないように、\
  ファイル拡張の増分値を妥当なサイズに設定します。

- tempdb に書き込まれたデータ量と比較してファイルの拡張単位が小さすぎると、\
  tempdb を頻繁に拡張する必要が生じる場合があります。

- このことは、パフォーマンスに影響します。

> **補足（ログ ファイルの拡張は特に重い）**: データ ファイルの拡張は\
> **瞬時ファイル初期化**（サービス アカウントに\
> 「ボリュームの保守タスクを実行」権限を付与）によって高速化できるが、\
> **トランザクション ログ ファイルには適用されない**。\
> ログの拡張は必ずゼロ埋めを伴うため、\
> 拡張中は書き込みが待たされる。
>
> また、ログの自動拡張を繰り返すと\
> **VLF（仮想ログ ファイル）が大量に生成され**、\
> 復旧時間やログ バックアップの性能が悪化する。\
> ログは小刻みに拡張させず、\
> **必要サイズを見積もって事前に確保する**のが定石である。

### 結論

- 自動拡張は有効にして（拡張されないと読み取り専用になる）、
- 拡張単位は割合ではなく（頻繁に拡張されない）適切な値を設定する。
- 可能であれば、使用状況を監視して、これらを事前に拡張する様に運用する。

> **補足（最新化：大量データ処理そのものの設計）**: 上記は\
> 「大量処理を行った結果として起きる問題」への対処だが、\
> 大量処理の設計自体で押さえるべき点も挙げておく。
>
> | 論点 | 指針 |
> |---|---|
> | **バッチ分割** | 1 トランザクションで数百万行を扱わない。数千〜数万行ごとにコミットし、ログの肥大とロック エスカレーションを防ぐ（[SQL Server のロックのエスカレーション](MS_SQLServerLockEscalation)） |
> | 一括挿入 | 行ごとの `INSERT` ではなく `SqlBulkCopy` / `BULK INSERT` / テーブル値パラメータを使う |
> | インデックス | 大量投入前に非クラスタ化インデックスを無効化し、投入後に再構築するほうが速いことが多い |
> | 削除 | 全件削除なら `DELETE` より `TRUNCATE TABLE`。条件付きなら**パーティションの切り替え**（[SQL Server パーティション分割](MS_SQLServerPartitioning)） |
> | 一括更新・削除 | EF Core 7 以降の `ExecuteUpdate` / `ExecuteDelete`、または生 SQL（[Entity Framework](MS_EntityFramework)） |
>
> 特に**パーティションの切り替え（`ALTER TABLE ... SWITCH`）**は、\
> メタデータ操作だけで完了するため、\
> 大量データの投入・削除を**ほぼ瞬時に**行える。

### 参考

- データベースの拡張\
  https://learn.microsoft.com/ja-jp/sql/relational-databases/databases/database-files-and-filegroups
- tempdb のパフォーマンスの最適化\
  https://learn.microsoft.com/ja-jp/sql/relational-databases/databases/tempdb-database
- [INF] SQL Server における自動拡張および自動圧縮の構成に関する注意事項\
  https://learn.microsoft.com/ja-jp/troubleshoot/sql/database-engine/database-file-operations/considerations-autogrow-autoshrink
- SQL に関する Q&A データベースの圧縮、拡張、および再設計など\
  https://learn.microsoft.com/ja-jp/archive/msdn-magazine/

## 参考

- [SQL Server 問題の分析方法](MS_SQLServerProblemAnalysis)

- [SQL Server のオプティマイザ](MS_SQLServerOptimizer)
  - 実行計画の確認、統計情報のメンテナンスの手順
  - 統計情報の自動更新・手動更新の使い分け

- [SQL Server パーティション分割](MS_SQLServerPartitioning)

---

Tags: 移行, データアクセス, SQL Server, 障害対応, 性能
