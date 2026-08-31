# シェル（スクリプト）の移行

- 戻る（[シェル](MS_Shell)（[スクリプティング](MS_Scripting)）、[各種、技術毎の移行性](MS_MigratabilityByTechnology)）
  - シェル（スクリプト）の移行

## 概要

安定して利用できる [CMD](MS_CMD) も [WSH](MS_WSH) も、移行時期に差し掛かった感はある。

> **補足（2026 年時点の状況）**: [WSH](MS_WSH) は、既定で無効化する構成が増え、\
> 新規に採用する理由はほぼ無くなっている。\
> [CMD](MS_CMD) / [BAT](MS_BAT) は削除されてはいないものの、\
> 新規開発の対象からは外れており、本ページの言う「移行時期」は\
> **すでに移行期の終盤**にあると考えてよい。

## 詳細

### 移行先

以下が考えられる。

#### PowerShell

- [WSH](MS_WSH) を置き換える（同系列）。

- しかし、[CMD](MS_CMD) や [BAT](MS_BAT) は置き換えない（別物、併用可）。
  - [CMD](MS_CMD) と同じ様に、CLI を実行可能。

  - [シェル](MS_Shell)の場合、\
    [オブジェクトベースのシェル](MS_PowerShellObjectBasedShell)なので、
    - オブジェクトとしてパイプする。
    - 標準出力をテキストとしてパイプできない。

  - [スクリプティング](MS_Scripting)の場合、
    - [BAT](MS_BAT) の制御構文とは異なる。
    - 実行セキュリティポリシー機能がある。

> **移行メモ（正誤）**: 元ページの「同じ用に」は「同じ様に」の誤記と判断し、修正した。

> **補足（Windows PowerShell と PowerShell 7 は別物）**: 移行先を「PowerShell」と決める際は、
>
> - **Windows PowerShell 5.1**（`powershell.exe`）— Windows 同梱、機能追加は終了
> - **PowerShell 7 系**（`pwsh.exe`）— .NET 上のクロスプラットフォーム版、別途インストール
>
> のどちらを指すのかを明確にする必要がある。\
> 5.1 で書いたスクリプトが 7 でそのまま動くとは限らず、\
> `Get-WmiObject` の削除、既定エンコーディングの UTF-8 化などの非互換がある\
> （→ [サーバ更改（バージョン・アップ移行）](MS_ServerReplacement)）。

#### Bash

[WSL](MS_WSL) の登場などにより、サンプル数の多い [Bash](MS_Bash) が有利となるケースも増えてきている。

### 移行方法

#### PowerShell

（元ページ未記載）

> **補足（移行の進め方）**: [CMD](MS_CMD) / [WSH](MS_WSH) から PowerShell への移行は、\
> **一括変換ツールが存在しない**ため、[移行・コンバージョン方式](MS_MigrationAndConversionMethods)で言う\
> [ポーティング移行](MS_MigrationAndConversionMethods)に相当する。実務上は、
>
> 1. 外部コマンド呼び出し（`net`、`sc`、`reg` など）を先に\
>    対応する PowerShell コマンドレットへ置き換える
> 2. `for /f` などのテキスト解析を、オブジェクトのプロパティ参照へ置き換える
> 3. エラー処理を `%ERRORLEVEL%` から `try` / `catch` と `$?` へ寄せる
>
> の順に進めると、差分が追いやすい。\
> なお、PowerShell からは `cmd /c` で既存の [BAT](MS_BAT) をそのまま呼べるので、\
> **全面書き換えではなく、外側から段階的に置き換える**方針も採れる。

#### Bash

（元ページ未記載）

> **補足**: [WSL](MS_WSL) 上の Bash から Windows 側の実行ファイルを直接呼べる\
> （相互運用）ため、Windows 固有の管理操作が残る場合でも移行先として成立する。\
> ただし、**WSL は既定でインストールされていない**点と、\
> パス表記（`/mnt/c/...`）・改行コード（LF）・パーミッションの扱いが\
> Windows 側と異なる点は、移行時の定番の躓きどころになる。

## 参考

### PowerShell

- コマンド プロンプトは PowerShell に置き換えられます\
  https://support.microsoft.com/ja-jp/help/4027690/windows-powershell-is-replacing-command-prompt

- MS開発者がツイート「コマンドプロンプトじゃなくPowerShellを使ってね」 | マイナビニュース\
  https://news.mynavi.jp/article/20200528-1044875/

- コマンドプロンプトからPowerShellに乗り換えるための小さな本 - Qiita\
  https://qiita.com/tadnakam/items/f51e03021b95eb39f34b

### Bash

- 本 Wiki 内
  - [Windows Subsystem for Linux](MS_WSL)
  - [シェル](MS_Shell)
  - [スクリプティング](MS_Scripting)

---

Tags: Windows, 移行
