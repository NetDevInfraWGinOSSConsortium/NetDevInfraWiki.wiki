# ユーザモード・プロセス・ダンプ

- [TOP](MS_FrontPage) > [トラブルシュート](MS_Troubleshooting) > [ダンプの概要（種類と取得）](MS_DumpOverview)
  - ユーザモード・プロセス・ダンプ
    - [クラッシュ・ダンプ](MS_CrashDump)
    - [ハング・ダンプ](MS_HangDump)
  - [カーネル・ダンプ](MS_KernelDump)

## 概要

デバッガにとって有用になる

- プロセス
- プログラムのイメージ
- ハンドル・テーブル
- および他の情報自体の全仮想アドレス空間

を含む。

※ ユーザモード（プロセス単位）のダンプであり、\
OS カーネル全体を対象とする[カーネル・ダンプ](MS_KernelDump)とは対象範囲が異なる。

## 種類

- [ユーザーモード ダンプ ファイル - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows-hardware/drivers/debugger/user-mode-dump-files)
  - ユーザーモード ダンプ ファイルの種類
  - ユーザーモード ダンプ ファイルの作成
  - ユーザーモード ダンプ ファイルの分析

取得タイミングによる分類は[ダンプの概要（種類と取得）](MS_DumpOverview)を参照。

- [クラッシュ・ダンプ](MS_CrashDump) — 例外で落ちた瞬間
- [ハング・ダンプ](MS_HangDump) — 応答しなくなっている最中
- セルフ・ダンプ — アプリ自身が API で出力

## 取得

### 注意点

- ダンプ取得時にはプロセス停止やダンプファイルの書き込みオーバヘッドが生じるので注意する。
- デバッガ設定や例外・終了監視設定（またGUIツールを使用可能）によるクラッシュダンプを設定する場合、\
  ダンパツールが不正なバイナリ・スクリプトに置きかえられないようにセキュリティ設定に注意する。

※ 後者は、「クラッシュ時に自動起動するデバッガ」のレジストリ（`AeDebug`）が\
書き換え可能だと**任意コードの自動実行口になる**という指摘。\
[クラッシュ・ダンプ](MS_CrashDump)の設定手順を参照。

> **補足**: 現在の Windows では、レジストリの
> `HKLM\SOFTWARE\Microsoft\Windows\Windows Error Reporting\LocalDumps` を設定するだけで、
> **ツールを常駐させずにクラッシュ ダンプを自動保存**できる
> （`DumpFolder` / `DumpType` / `DumpCount` を指定）。
> 任意タイミングの取得は `ProcDump`（Sysinternals）が手軽。

---

Tags: インフラストラクチャ, Windows, 障害対応, デバッグ
