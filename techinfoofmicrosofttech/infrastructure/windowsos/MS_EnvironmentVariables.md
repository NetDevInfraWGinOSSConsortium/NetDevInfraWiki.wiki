# 環境変数の設定方法

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows) > [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)
  - 環境変数の設定方法
  - [プロキシの設定方法](MS_ProxySettings)

## 概要

以下の方法がある

- レジストリを使用する方法（[レジストリの設定方法](MS_RegistrySettings)）
- Win32APIを使用する方法
- WMIを使用する方法
- Microsoft Windows Installer（`MS_WindowsInstaller.md`）を使用する方法

## 詳細

### SET、SETX

SET、SETXがあるので、コチラも注意する

#### SET

SETコマンドで設定した変数の値は、

- そのコマンドプロンプト内（およびそこから起動したプロセス）でのみ有効
- 別のプロセスやユーザからは参照できないし、変更することもできない。

#### SETX

SETXコマンドで設定した変数の値は、

- 既定ではユーザー環境変数（レジストリ）に設定される。
- 環境変数設定なので、読み込みにはプロセスの再起動が必要になる。
- システム環境変数を設定するには、管理者実行で `/m` オプションを使用する。
- 削除には、レジストリ直接編集が必要になる（のが（Linuxユーザからすると）？らしい）。

※ SETX には **値が 1024 文字で切り捨てられる**という制限があり、
PATH のような長い変数の設定に使うと破壊されうる（下記「参考」の Qiita 記事の趣旨）。
PowerShell の `[Environment]::SetEnvironmentVariable()` を使うのが安全。

#### 例

- [プロキシの設定方法](MS_ProxySettings)
- .NET for Apache Sparkチュートリアル（`MS_DotNetForApacheSparkTutorial.md`）
- [AWS CLI - 開発基盤部会 Wiki](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?AWS%20CLI)

### REG_SZ、REG_EXPAND_SZ

REG_SZ、REG_EXPAND_SZ の扱いを誤ると壊すので注意。

| データ型（レジストリ） | .NET Framework | 説明 |
| --- | --- | --- |
| REG_SZ（文字列値） | System.String | null で終わる Unicode 文字列値 |
| REG_EXPAND_SZ（展開可能な文字列値） | System.String | 環境変数（例えば `%USERNAME%` や `%SystemRoot%` など）を含む null で終わる Unicode 文字列 |

> **移行メモ**: 原文はこの箇所が「データ型 / レジストリ / .NET Framework / 説明」という
> 4 項目の箇条書きを 2 つ並べた形（表を意図したと見られる崩れた記法）だったため、表に整えた。

### システム / ユーザ環境変数

同じ変数があった場合、

- システム環境変数 — 全ユーザから参照可能。
- ユーザ環境変数（優先） — 当該ユーザから参照可能。

※ `PATH` だけは例外で、上書きではなく
**システム環境変数の値の後ろにユーザ環境変数の値が連結**される。

## 参考

- [＠IT：.NET TIPS レジストリの値のデータ型を判別するには？](http://www.atmarkit.co.jp/fdotnet/dotnettips/120regtype/regtype.html)
- [Windows環境変数の設定に「SETX」コマンドを使ってはいけない理由 - Qiita](https://qiita.com/jeyei/items/05ce2739501832463b3b)
- [宇宙仮面のC# Programming　4.環境変数を扱う４つの方法](http://uchukamen.com/Programming/Environment/#SEC4)
  - System.Environmentを使用する方法
  - レジストリを使用する方法
  - Platform SDK を使用する方法
  - WMI を使用する方法
    - [wmicコマンドでシステムの構成を設定／変更する － ＠IT](http://www.atmarkit.co.jp/fwin2k/win2ktips/1017wmicset/wmicset.html)
- [環境変数あれこれ - re-Think things](https://togarasi.wordpress.com/2011/12/30/%E7%92%B0%E5%A2%83%E5%A4%89%E6%95%B0%E3%81%82%E3%82%8C%E3%81%93%E3%82%8C/)
  - `GetEnvironmentVariable()` と `SetEnvironmentVariable()` ですが、
    - これらは、プロセス内で有効な環境ブロックにアクセスするための API であり、
    - レジストリにエントリーされている環境変数の値を参照/設定するものではありません。
  - レジストリで環境変数を変更した場合ですが、ユーザーは一旦 Windows からログオフしてから、再度、ログオンすることで確実に更新/変更されますが、\
    一部のアプリケーションは、特定のウィンドウメッセージ（WM_SETTINGCHANGE）を受信すると、再度、環境ブロックを読みだします。
  - EXPANDの件
    - 環境変数内には、`%` で囲まれている文字列があったりしますが、これは `ExpandEnvironmentStrings()` を使うことで展開できます。
    - `GetEnvironmentVariable()` を使って環境変数を参照する際には、`%` で囲まれている部分は展開されたものが返ってきます。

---

Tags: Windows
