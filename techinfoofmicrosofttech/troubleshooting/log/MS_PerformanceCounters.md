# パフォーマンス カウンタ

- [TOP](MS_FrontPage) > [トラブルシュート](MS_Troubleshooting) > [ログ収集いろいろ](MS_LogCollection)
  - パフォーマンス カウンタ
  - [イベント・ログ](MS_EventLog)
  - [IISのログ](MS_IISLog)

## 概要

- パフォーマンス カウンタは、システムの状態や動作を計測する手段。
- パフォーマンス カウンタは、
  - オペレーティング システムに含まれていることも、
  - 個別のアプリケーションの一部であることもある。\
    アプリケーションのインストール時にパフォーマンス カウンタもインストールされる。

## Windows

[Windows](MS_Windows) のパフォーマンス カウンタ

### CPUリソース

一先ず、以下の辺りを使用。

- `% Processor Time`
- `Processor Queue Length`

> **移行メモ（誤記）**: 原文の `Processer` は **`Processor`** の綴り誤り。

※ `Processor Queue Length` は**システム全体で1つ**のカウンタ\
（`System` オブジェクト配下）。目安は「論理プロセッサ数 × 2」を継続的に超えたら CPU 不足。

### メモリ・リーク

（[メモリ・リーク](MS_MemoryLeak)）

#### メモリ空き容量

[未使用ページリスト、ゼロページリスト、スタンバイ リスト](MS_PhysicalMemoryManagement)の合計

| カウンタ | 意味 |
| --- | --- |
| `Memory\Available Bytes` / `KBytes` / `MBytes` | 空きメモリのサイズ |
| `Memory\Pool Paged Bytes` | ページ プールのサイズ |
| `Memory\Pool Nonpaged Bytes` | 非ページ プールのサイズ |
| `Memory\Committed Bytes` | コミットされた仮想メモリのサイズ |

> **移行メモ（誤記）**: 原文の `Memory\Commited Bytes` は **`Committed Bytes`**（t が2つ）。

#### メモリ使用量＠プロセス毎

| カウンタ | 意味 |
| --- | --- |
| `Process(*)\Private Bytes` | コミットされた仮想メモリのサイズ（他のプロセスと共有できない） |
| `Process(*)\Virtual Bytes` | コミットと予約の双方を含む仮想メモリのサイズ |
| `Process(*)\Working Set` | 使用物理メモリのサイズ（他のプロセスと共有している部分も含む） |
| `Process(*)\Pool Paged Bytes` | ページ プールのサイズ |
| `Process(*)\Pool Nonpaged Bytes` | 非ページ プールのサイズ |

※ **リーク判定に使うのは `Private Bytes`**。\
`Working Set` は OS の都合で増減するため判定には向かない\
（[物理メモリ管理](MS_PhysicalMemoryManagement)を参照）。

#### マネージド・メモリ＠プロセス毎

| カウンタ | 意味 |
| --- | --- |
| `.NET CLR Memory\# Bytes in all Heaps` | GCヒープに割り当てられた仮想メモリのサイズ（Gen0/1/2 + LOH の合計） |
| `.NET CLR Memory\Gen 0/1/2 heap size` | 各世代に割り当てられる仮想メモリ サイズ |
| `.NET CLR Memory\Large Object Heap size` | LOH に割り当てられる仮想メモリ サイズ |
| `.NET CLR Memory\# Total committed Bytes` | GC によって現在**コミット**されている仮想メモリのサイズ |
| `.NET CLR Memory\# Total reserved Bytes` | GC によって現在**予約**されている仮想メモリのサイズ |

> **移行メモ（正誤）**: 原文は最後の2行の説明が入れ替わっていた
> （`committed` に「予約されている」、`reserved` に「コミットされている」）。
> カウンタ名のとおりに修正した。

※ 切り分けの定石は、**`Private Bytes` は増えるが `# Bytes in all Heaps` は増えない**\
→ アンマネージド側のリーク（`Marshal`、COM、ネイティブ DLL）を疑う。

#### ハンドル／リソース リーク

| カウンタ | 意味 |
| --- | --- |
| `Process(_Total)\Handle Count` | プロセス全体のオープンされているハンドル数 |
| `Process(_Total)\Thread Count` | プロセス全体のスレッド数 |
| `Process(*)\Handle Count` / `Thread Count` | 対象プロセスごとの値 |
| `Objects\Events` / `Mutexes` / `Processes` / `Sections` / `Semaphores` / `Threads` | 各種オブジェクト数 |

ハンドルリークはカーネルモードメモリの圧迫につながる。

#### マネージド・リソース・リーク＠プロセス毎

- `.NET CLR LocksAndThreads\# of current logical Threads`

#### Heap（パフォーマンス オブジェクト）

| カウンタ | 意味 |
| --- | --- |
| `Heap\Committed Bytes` | ヒープマネージャによるコミットサイズ |
| `Heap\Allocs - Frees` | ヒープの割り当て・解放数の差 |

※ 既定では無効。有効化には設定が必要（オーバーヘッドがあるため調査後は戻す）。

#### ページングの分析

- ページングの分析は `Memory\Pages Read/sec` を参照する。
- 実行モジュール読込みやデータファイルの I/O でも、\
  ページファイルを使用している場合は、この値が増加する。
- この問題は、データがファイル・システム・キャッシュに乗ると改善される。
- なお、[ページ フォールトは、ハード ページ フォールトとソフト ページ フォールト](MS_PhysicalMemoryManagement)を区別する。

> **移行メモ（誤記）**: 原文の `Memory\Page Read/sec` は
> **`Memory\Pages Read/sec`**（Pages と複数形）。
> なお `Page Faults/sec` はソフト フォールトを含むため、
> ハード フォールトを見たい場合は `Pages Read/sec` を使う。

### I/O

#### ディスク

一先ず、以下の辺りを使用。

- `% Disk Time`
- `Current Disk Queue Length`

※ `% Disk Time` は複数ディスク／キューイングのある環境で 100% を超える値を示すことがあり、\
判断材料としては **`Avg. Disk sec/Read`・`Avg. Disk sec/Write`（応答時間）** のほうが確実。

#### ネットワーク

- `Network Interface(*)\Bytes Total/sec`
- `Network Interface(*)\Output Queue Length`

## IIS

[IIS](MS_IISLog) のパフォーマンス カウンタ\
（IISのパフォーマンス カウンタ: [IISのパフォーマンス カウンタ](MS_IISPerformanceCounters)）

## SQL Server

SQL Server のパフォーマンス カウンタ\
（SQL Server 問題の分析方法: [SQL Server 問題の分析方法](MS_SQLServerProblemAnalysis)）

## 採取の方法

| 方法 | 用途 |
| --- | --- |
| パフォーマンス モニタ（`perfmon.msc`） | GUI でのリアルタイム表示、データ コレクター セットの作成 |
| `typeperf` | コマンドラインで採取（CSV 出力） |
| `logman` | 採取のスケジュール制御 |
| `relog` | 採取済みログの再編集（間引き・形式変換） |
| PowerShell `Get-Counter` | スクリプトからの採取 |

※ 障害調査では**発生前から継続採取しておく**ことが決定的に重要。\
発生後に採取を始めても比較対象（正常時のベースライン）がない。

## 参考

- [Windows パフォーマンス モニター - Microsoft Learn](https://learn.microsoft.com/ja-jp/previous-versions/windows/it-pro/windows-server-2008-R2-and-2008/cc749249(v=ws.11))
- [パフォーマンス・モニタの使い方（基本編）- ＠IT](https://atmarkit.itmedia.co.jp/fwin2k/win2ktips/1229perfmon/perfmon.html)
- [typeperfコマンドでシステムのパフォーマンス・カウンタのデータを収集する - ＠IT](https://atmarkit.itmedia.co.jp/fwin2k/win2ktips/1235typeperf/typeperf.html)
- [パフォーマンス・カウンタのデータ収集をlogmanコマンドで制御する - ＠IT](https://atmarkit.itmedia.co.jp/fwin2k/win2ktips/1246logman/logman.html)

---

Tags: インフラストラクチャ, Windows, 障害対応, 性能, デバッグ, ツール類
