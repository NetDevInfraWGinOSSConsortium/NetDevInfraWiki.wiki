# ADPlus

- [TOP](MS_FrontPage) > [トラブルシュート](MS_Troubleshooting) > [ダンプ取得に使用するツールの一覧](MS_DumpCollectionToolsList)
  - [UMPD](MS_UMPD)
  - [ProcDump](MS_ProcDump)
  - ADPlus
  - [Debug Diagnostic Tool](MS_DebugDiagnosticTool)

## 概要

ADPlus : Auto Dump+

- 全OS対応
- IISなどやマネージ・プロセスの[ハング・ダンプ](MS_HangDump)、[クラッシュ・ダンプ](MS_CrashDump)用に設計されている。
  - [ハング・ダンプ](MS_HangDump)
    - hang モードはプロセスを壊さないため、途中状況をダンプ可能。
    - [メモリリーク](MS_MemoryLeak)の調査でも利用できる（hang → hang → crash）。
  - [クラッシュ・ダンプ](MS_CrashDump)\
    `ExecutionEngineException.cfg` のファイルで監視の定義が可能
    - Exception の型を指定可能。
    - ファーストチャンス例外とセカンドチャンス例外を別々に識別が可能。
  - IISなど\
    `iis` オプションで IIS、Dllhost.exe、Mtx.exe などのプロセスを一括指定が可能（IIS 6.0 以前）。
- デバッガ（cdb.exe）をアタッチするのでオンライン・デバッグも可能であるが、\
  [UMPD](MS_UMPD)と異なり動作が変わり性能にも影響を与える（故に、検証環境用とされる）。

## コマンドの例

- [ハング・ダンプ](MS_HangDump)

```
Cscript ADPlus.vbs -hang -p <プロセスID> -c ExecutionEngineException.cfg
```

- [クラッシュ・ダンプ](MS_CrashDump)

```
Cscript ADPlus.vbs -crash -p <プロセスID> -c ExecutionEngineException.cfg
```

※ 「hang → hang → crash」は、メモリ リーク調査の常套手段。\
時間をおいて 2 回ハング ダンプを取り、増えているものを突き合わせる\
（[メモリ・リーク](MS_MemoryLeak) / [.NETのメモリ・リーク](MS_DotNetMemoryLeak)を参照）。

## 後継

IIS 8 以降は、[Debug Diagnostic Tool](MS_DebugDiagnosticTool)を使用するもよう。

> **補足（最新化）**: ADPlus は VBScript 版（`ADPlus.vbs`）から
> ネイティブ版（`adplus.exe`、Debugging Tools for Windows 同梱）に置き換わり、
> 現在は新規の調査で使われることはほとんどない。
> 単発の取得は [ProcDump](MS_ProcDump)、
> 解析まで自動化したい場合は [Debug Diagnostic Tool](MS_DebugDiagnosticTool) を使う。

## 参考

- [ADPlus を使用したトラブルシューティング](https://learn.microsoft.com/ja-jp/troubleshoot/developer/webapps/aspnet/development/troubleshoot-hangs-crashes)
- [IIS 上で動作する Web アプリケーションのダンプ ファイル取得方法](https://learn.microsoft.com/ja-jp/troubleshoot/developer/webapps/iis/health-diagnostic-performance/troubleshoot-iis-performance-issues)

---

Tags: インフラストラクチャ, Windows, 障害対応, 性能, デバッグ, ツール類
