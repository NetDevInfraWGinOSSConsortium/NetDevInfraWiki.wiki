# ダンプ取得に使用するツールの一覧

- [TOP](MS_FrontPage) > [トラブルシュート](MS_Troubleshooting) > [障害発生時の分析](MS_FailureAnalysis) > [障害対応に使用するツールの一覧](MS_TroubleshootingToolsList)
  - ダンプ取得に使用するツールの一覧

## 概要

[ユーザモード・プロセス・ダンプ](MS_UserModeProcessDump)の取得ツール一覧。

## 詳細

### クラッシュ・ダンプ専用

[クラッシュ・ダンプ](MS_CrashDump)

### ハング・ダンプ専用

[ハング・ダンプ](MS_HangDump)

### 併用可能なツール

#### UMPD

User Mode Process [Damper](MS_UMPD)

#### ProcDump

- sysinternalsのツールの一つ。
- [ProcDump](MS_ProcDump)（UMPD の後継ツール（？））

#### ADPlus

Auto [Dump+](MS_ADPlus)

#### Debug Diagnostic Tool

[Debug Diagnostic Tool](MS_DebugDiagnosticTool)（ADPlus の後継、DebugDiag とも呼ばれる）

#### その他

WinDbg、CDB、NTSDでも取得可能

> **補足（最新化）**: 現行環境では、以下が実用的な選択肢。
> - **タスク マネージャー**の［詳細］タブ ＞ 右クリック ＞「ダンプ ファイルの作成」（ハング・ダンプ相当）
> - **ProcDump**（Sysinternals）— 条件指定（CPU、例外、ハング等）での自動取得
> - **DebugDiag** — IIS / ASP.NET のクラッシュ・ハング解析
> - **WER（Windows エラー報告）** の LocalDumps レジストリ設定によるクラッシュ時の自動取得
> - .NET プロセスなら **`dotnet-dump collect`**（クロスプラットフォーム）

### 推奨ツールの選択マトリックス

> **移行メモ**: 以下の表は Windows XP 〜 Server 2008 R2 世代を対象としたもの。
> 対象 OS はいずれもサポート終了済みのため、現行環境では上記の補足を参照のこと。

#### OS毎

- クラッシュ・ダンプ

| No | ツール | xp | vista | 7 | 2KS | S2k3 | S2k3R2 | S2k8 | S2k8R2 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | ADPlus | ○ | ○ | ○ | ○ | ○ | ○ | ○ | ○ |
| 2 | UMPD | ○ | × | × | ○ | ○ | ○ | × | × |
| 3 | WER | × | ○(sp1以降) | ○ | × | × | × | ○ | ○ |

（[WER(Windows Error Report)](MS_WER)）

- ハング・ダンプ

| No | ツール | xp | vista | 7 | 2KS | S2k3 | S2k3R2 | S2k8 | S2k8R2 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | ADPlus | ○ | ○ | ○ | ○ | ○ | ○ | ○ | ○ |
| 2 | タスクマネージャ | × | ○ | ○ | × | × | × | ○ | ○ |
| 3 | Process Explorer | ○ | ○ | ○ | × | ○ | ○ | ○ | ○ |

#### プロセス毎

- マネージ・プロセス
  - UMPD : User Mode Process Damper
  - ADPlus : Auto Dump+
- IISやマネージ・プロセス
  - ADPlus : Auto Dump+
- SQL Serverプロセス
  - SQL Dumperというツールを使用する。
  - サポート・エンジニアの指示に従い、SQL Dumperを入手・実行する。
  - [Sqldumper.exe を使用して Windows アプリケーションのダンプ ファイルを生成する方法（KB827690）](https://learn.microsoft.com/ja-jp/troubleshoot/sql/tools/use-sqldumper-generate-dump-file)

## 参照・分析用

### Dumpchk.exe

メモリ ダンプ ファイルの簡易検証

### Debug Diagnostic Tool

メモリ ダンプ ファイルの分析も可能（[Debug Diagnostic Tool](MS_DebugDiagnosticTool)）。

## 参考

- [ダンプの概要（種類と取得）](MS_DumpOverview)
- [カーネル・ダンプ](MS_KernelDump)

---

Tags: インフラストラクチャ, Windows, 障害対応, 性能, デバッグ, ツール類
