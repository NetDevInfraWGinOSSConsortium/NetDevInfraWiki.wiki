# Debug Diagnostic Tool

- [TOP](MS_FrontPage) > [トラブルシュート](MS_Troubleshooting) > [ダンプ取得に使用するツールの一覧](MS_DumpCollectionToolsList)
  - [UMPD](MS_UMPD)
  - [ProcDump](MS_ProcDump)
  - [ADPlus](MS_ADPlus)
  - Debug Diagnostic Tool

## 概要

- [ADPlus](MS_ADPlus)の後継、デバッグ診断ツール（DebugDiag）とも呼ばれる。
- [ユーザモード・プロセス・ダンプ](MS_UserModeProcessDump)\
  （[クラッシュ・ダンプ](MS_CrashDump)、[ハング・ダンプ](MS_HangDump)）の取得と解析を自動化する。
  - 応答を停止（ハング）
  - クラッシュ
  - [メモリ リーク](MS_MemoryLeak)
  - メモリの断片化
  - パフォーマンスの低下
- 旧 IIS Diagnostic Tool も統合されている。

※ 「取得だけでなく**解析まで自動化**し、結果をレポートで出す」のが本ツールの主な価値。\
WinDbg のコマンドを覚えなくても一次切り分けができる。

## 詳細

### 準備

[グローバルフラグを設定](MS_CrashDump)する。

### 取得

任意のツールを使用して\
[ユーザモード・プロセス・ダンプ](MS_UserModeProcessDump)\
（[クラッシュ・ダンプ](MS_CrashDump)、[ハング・ダンプ](MS_HangDump)）を取得する（本ツールでも取得可能）。

### 分析

Advanced Analysis タブの Add Data Files ボタンを押下してダンプを登録することが出来る。

- 下のリストボックスからダンプを選択し、
- 上のリストボックスから分析用スクリプトをダブルクリックすると、
  - クラッシュ/ハングダンプの分析
  - メモリリークの分析（マネージ）
  - メモリリークの分析（アンマネージ）
  - 性能の分析
  - SharePoint の分析

  の分析が始まり、最後に分析結果が mht ファイルとして生成され表示される。

※ mht ファイル（MHTML 形式によって作成された、Web ページのアーカイブファイル）\
※ Internet Explorer 廃止後は、mht を開くには Edge の IE モードか\
対応ビューアが必要になる点に注意。

> **補足（最新化）**: 現行は **DebugDiag 2.x**。
> 2.0 以降は「DebugDiag Collection」（採取）と
> 「DebugDiag Analysis」（解析）の 2 つに分かれており、
> 解析だけを別マシンで実施できる。
> .NET Core / .NET 5 以降のプロセスに対しては解析ルールが限定的なため、
> `dotnet-dump` / `dotnet-gcdump`（[.NETのメモリ・リーク](MS_DotNetMemoryLeak)）と併用する。

## 参考

- [Debug Diagnostic Tool - Microsoft Download Center](https://www.microsoft.com/en-us/download/details.aspx?id=103453)
- [Debug Diagnostic Tool を利用したクラッシュ時のデバッグ方法](https://www.keicode.com/iis/iis503.php)

---

Tags: インフラストラクチャ, Windows, 障害対応, 性能, デバッグ, ツール類
