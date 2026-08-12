# SQL Server 問題の分析方法

- 戻る（[SQL Server](MS_SQLServer)）
  - SQL Server 問題の分析方法
  - [SQL Server のバックアップ](MS_SQLServerBackup)
  - [SQL Server の認証](MS_SQLServerAuthentication)

## 概要

[SQL Server](MS_SQLServer)において、

- SQL Server 大量データ処理時の性能問題（`MS_SQLServerBulkDataPerformance.md`）
- SQL Server でのロック・タイムアウト（`MS_SQLServerLockTimeout.md`）

等の問題発生時の一般的な問題分析方法について説明します。

## ツール

### 実行プランのグラフィカル表示（`MS_SQLExecutionPlan.md`）

### SQLプロファイラ（SQLトレース）（`MS_SQLProfiler.md`）

### T-SQLステートメント / システムテーブル

様々な T-SQL ステートメント / システムテーブルが用意されている。

### データベース エンジン チューニング アドバイザ

旧称「インデックス チューニング ウィザード」。\
ワークロードを与えると、インデックスや統計情報の追加を提案する。

### 利用状況モニタ、動的管理ビュー（DMV）、クエリストア

| ツール | 導入 |
| --- | --- |
| 利用状況モニタ | SQL Server 2000 の頃から存在 |
| **動的管理ビュー（DMV）** | SQL Server 2005 から導入 |
| **クエリ ストア** | SQL Server 2016 から導入 |

> **補足（現在の第一選択はクエリ ストア）**: 3 つのうち、\
> **クエリ ストアが最も有用**である。
>
> | | SQL プロファイラ | DMV | **クエリ ストア** |
> | --- | --- | --- | --- |
> | 期間 | 取得中のみ | **再起動で消える** | **永続化される** |
> | 負荷 | **重い** | 軽い | 軽い |
> | 実行プランの履歴 | 都度取得 | 現在のみ | **世代管理される** |
> | 状態 | **非推奨** | 現役 | **推奨** |
>
> クエリ ストアの最大の利点は、\
> **「昨日まで速かったクエリが今日から遅い」を後から追える**ことである。\
> 実行プランが変わった（プラン リグレッション）ことを検出し、\
> **以前のプランに強制的に戻す**（Plan Forcing）こともできる。
>
> ```sql
> ALTER DATABASE [MyDb] SET QUERY_STORE = ON;
> ```
>
> SQL Server 2022 以降は新規 DB で**既定で有効**である。

> **移行メモ（SQL プロファイラは非推奨）**: [SQL Server](MS_SQLServer)でも\
> 述べたとおり、**SQL Server Profiler / SQL トレースは非推奨**であり、\
> 後継は **拡張イベント (Extended Events, XEvent)** である。\
> 本番環境でプロファイラを回すと、それ自体が性能問題を引き起こす。

### 各種レポート

SSMS の標準レポート、Performance Dashboard Reports など。

### 各種ログ

SQL トレース、エラー ログ、クエリ ストア、パフォーマンス ログ\
（SQL Server のログ：`MS_SQLServerLog.md`）。

## 事象別の分析方法

### 長時間実行クエリ、ストアド情報

`sys.dm_exec_query_stats`、`sys.dm_exec_sql_text` 動的管理ビュー。

```sql
SELECT TOP 20
       qs.total_elapsed_time / qs.execution_count AS avg_elapsed,
       qs.execution_count,
       SUBSTRING(st.text, (qs.statement_start_offset/2)+1,
           ((CASE qs.statement_end_offset WHEN -1
             THEN DATALENGTH(st.text) ELSE qs.statement_end_offset END
             - qs.statement_start_offset)/2)+1) AS stmt
FROM   sys.dm_exec_query_stats AS qs
CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) AS st
ORDER BY avg_elapsed DESC;
```

### ブロッキング情報

`sys.dm_exec_requests` 動的管理ビュー、`sp_blocker_pss80` ストアド。

```sql
SELECT r.session_id, r.status, r.wait_type, r.wait_time,
       r.blocking_session_id, t.text
FROM   sys.dm_exec_requests AS r
CROSS APPLY sys.dm_exec_sql_text(r.sql_handle) AS t
WHERE  r.blocking_session_id <> 0;
```

> **補足（切り分けは「待ち」から入る）**: 性能問題の分析では、\
> **何を待っているか（待機統計）** から入るのが最も速い。
>
> ```sql
> SELECT TOP 10 wait_type, wait_time_ms, waiting_tasks_count
> FROM   sys.dm_os_wait_stats
> WHERE  wait_type NOT LIKE '%SLEEP%' AND wait_type NOT LIKE 'XE%'
> ORDER BY wait_time_ms DESC;
> ```
>
> | 主な待機タイプ | 意味 | 疑い |
> | --- | --- | --- |
> | **`LCK_M_*`** | **ロック待ち** | ブロッキング。トランザクションが長い |
> | **`PAGEIOLATCH_*`** | **ディスク I/O 待ち** | インデックス不足、メモリ不足 |
> | `CXPACKET` / `CXCONSUMER` | 並列処理 | MAXDOP / コスト閾値の調整 |
> | `SOS_SCHEDULER_YIELD` | CPU 待ち | CPU 不足、非効率なクエリ |
> | `WRITELOG` | ログ書き込み待ち | ログ ディスクが遅い |
> | `RESOURCE_SEMAPHORE` | メモリ許可待ち | メモリ不足 |
>
> 「遅い」という報告に対して、**CPU / I/O / ロック / メモリの\
> どれで待っているか**が分かれば、対処はほぼ決まる。\
> [IISのパフォーマンス カウンタ](MS_IISPerformanceCounters)と同じく、\
> **層を分けて特定する**のが要点である。

### 分析の進め方

> **補足（順序）**: 実務では次の順で見ていくと迷いにくい。
>
> 1. **待機統計**（`sys.dm_os_wait_stats`）で**何を待っているか**を掴む。
> 2. **ブロッキング**（`sys.dm_exec_requests`）で**誰が待たせているか**を特定。
> 3. **重いクエリ**（クエリ ストア / `dm_exec_query_stats`）を上位から見る。
> 4. **実行プラン**を見て、スキャン / 見積もり行数の乖離を確認。
> 5. **インデックス**の追加・修正、またはクエリの書き換え。
>
> 「まずインデックスを追加する」から入ると、\
> **不要なインデックスが増えて更新性能が落ちる**という別の問題を生む。\
> 1〜4 で原因を確定させてから手を打ちたい。

## 参考

- [SQL Server](MS_SQLServer)（インシデント / 性能）
- SQL Server の障害復旧（`MS_SQLServerDisasterRecovery.md`）
- DBMSのロック・分離戦略と同時実行制御（`MS_DBMSLockingAndIsolation.md`）
- SQL Server でのデッドロック（`MS_SQLServerDeadlock.md`）

### Microsoft Learn

- クエリ ストアによるパフォーマンスの監視\
  https://learn.microsoft.com/sql/relational-databases/performance/monitoring-performance-by-using-the-query-store

- 動的管理ビューと関数\
  https://learn.microsoft.com/sql/relational-databases/system-dynamic-management-views/system-dynamic-management-views

- 拡張イベント\
  https://learn.microsoft.com/sql/relational-databases/extended-events/extended-events

### ＠IT

- 連載：Dr. K's SQL Serverチューニング研修\
  http://www.atmarkit.co.jp/fdb/rensai/drk2_02/drk2_02_1.html

---

Tags: 移行, データアクセス, SQL Server, 障害対応, 性能, デバッグ
