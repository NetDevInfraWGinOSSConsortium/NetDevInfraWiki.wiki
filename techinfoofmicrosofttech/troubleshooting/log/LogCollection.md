# ログ収集いろいろ

- [戻る](MS_FrontPage) > [トラブルシュート](Troubleshooting) > [障害対応に使用するツールの一覧](TroubleshootingToolsList)
  - ログ収集いろいろ
    - [パフォーマンス カウンタ](PerformanceCounters)
    - [イベント・ログ](EventLog)
    - [IISのログ](IISLog)

※ 元 Wiki の「戻る」は [Windows OSの基礎的トピック](WindowsOSBasicTopics) と
[障害対応に使用するツールの一覧](TroubleshootingToolsList) の 2 つ。

## 概要

ログ収集に関する様々なトピック。

## 所在

| 種別 | 参照先 |
| --- | --- |
| アプリケーション・ログ | .NETのログ（`DotNetLogging.md`） |
| イベント・ログ | [イベント・ログ](EventLog) |
| IISのログ | [IISのログ](IISLog) |
| SQL Server のログ | SQL Server のログ（`SQLServerLog.md`） |
| タスク・スケジュール・ログ | 下記 |
| ネットワーク上の電文 | [電文を確認する方法（パケット・キャプチャ）](PacketCapture) |
| パフォーマンス データ | [パフォーマンス カウンタ](PerformanceCounters) |

※ ネットワーク上の電文取得もログ採取の一環です。

## ツール類

### 採取系

下記、[テキスト化](#テキスト化)も参照。

#### Active Directory

- [Active Directory](ActiveDirectory)
  - グループポリシー設定リスト（`GroupPolicySettingsList.md`）

#### MPS_Report

Microsoft Product Support Report（MPS_Report）

環境変更時や障害発生時の各種ログの収集ツール（各製品毎のエディションが用意されている）。\
コンピュータの重要な情報（システム情報、診断情報、および構成情報）を収集する\
スクリプトや他のユーティリティを含む圧縮されたソフトウェア パッケージ。

> **補足（最新化）**: MPS_Report および MPS Report Viewer は
> **提供終了**している。後継として、Microsoft サポートの依頼で使う
> **TSS（TroubleShootingScript）ツールセット** や、
> 用途別の `SDP`（Support Diagnostics Platform）が使われる。

### 分析系

#### LogParser

LogParser の機能は、ログの加工・分析を支援する。\
テキスト ログ、[イベント・ログ](EventLog)、[IISのログ](IISLog)、CSV 等を\
**SQL ライクなクエリで横断的に検索**できる。

```
LogParser "SELECT cs-uri-stem, COUNT(*) FROM ex*.log
           WHERE sc-status=500 GROUP BY cs-uri-stem" -i:IISW3C
```

※ 現在は PowerShell（`Import-Csv` / `Group-Object` / `Get-WinEvent -FilterHashtable`）で\
代替できることも多い。

#### wlog

Webサーバのログを一度 Access にインポートし、\
そこから Excel のピボット・テーブル（`ExcelPivotTable.md`）を生成する。\
Access にインポートするので、そこから SQL による分析も可能。

## テキスト化

ログをテキスト化して収集する方法

### イベント・ログ

#### LogParser

2000/2003 イベント・ログを LogParser コマンドでテキスト・ファイル出力できる。

#### wevtutil

2008/2012 イベント・ログを `wevtutil` コマンドでテキスト・ファイル出力できる。

```
wevtutil qe System
  "/q:*[System[TimeCreated[@SystemTime>='yyyy-mm-ddT00:00:00.000Z'
  and @SystemTime<='yyyy-mm-ddT00:00:00.000Z']]]"
  /f:text > 出力パス\<サーバ名>_<ログ種別ID>_<年月日>_<時間帯フラグ>.log
```

- `qe System` の部分は、`qe Application`、`qe Security` にも対応
- 日付の部分は、引数の値に変更する。
- 3種類のファイルを抽出するが、途中で処理が失敗した場合、処理を中断する。

※ そのまま保全したい場合は `wevtutil epl System System.evtx`（エクスポート）が確実。\
PowerShell なら `Get-WinEvent -FilterHashtable @{LogName='System'; StartTime=...} | Export-Csv`。

### タスク・スケジュール・ログ

タスク・スケジュール・ログを `schtasks` コマンドでテキスト・ファイル出力できる。

```
schtasks /QUERY /FO CSV /V > TasksLog.log
schtasks /QUERY /FO CSV /V /S <サーバ名> > TasksLog.log
```

### SQL Serverトレース・ログ

SQLプロファイラ（SQLトレース）（`SQLProfiler.md`）

## クラウド系

- Azureの監視と管理（`AzureMonitoring.md`）

※ クラウド／コンテナ前提では、各ノードのファイルを個別に集めるのではなく、\
**エージェントで集約**する構成が標準\
（Azure Monitor / Log Analytics、Application Insights、\
あるいは Fluent Bit + Elastic / Loki など）。\
IIS ログやイベント ログも、これらのエージェントで取り込める。

## 参考

- [wevtutil - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows-server/administration/windows-commands/wevtutil)
- [＠IT：Windows TIPS -- タスク・ログ・ファイルの見方](https://atmarkit.itmedia.co.jp/fwin2k/win2ktips/466tasklog/tasklog.html)

---

Tags: Windows, 障害対応, 性能, デバッグ, テスト, ツール類
