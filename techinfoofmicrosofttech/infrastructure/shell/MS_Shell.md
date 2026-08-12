# シェル

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows) > [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)
  - シェル
  - [CMD](MS_CMD)
  - [PowerShell](MS_PowerShell)
  - [Windows Terminal](MS_WindowsTerminal)
  - [Azureのシェル](MS_AzureShell)
  - [スクリプティング](MS_Scripting)

## 概要

シェルとは対話型でOSをControl可能なUIのことである。

## 詳細

### インタラクティブ・シェルのUI

インタラクティブ・シェルのUIには、CUI型のものとGUI型のものがある。

#### CUI

- OSと人間のUIがCUI ＝ CUIシェル
- Windowsでは、
  - [CMD](MS_CMD)
  - [PowerShell](MS_PowerShell)
  - [Windows Terminal](MS_WindowsTerminal)

#### GUI

- OSと人間のUIがGUI ＝ GUIシェル
- Windowsでは、
  - Windows shell（`MS_WindowsShell.md`）
  - Windows Explorer（`MS_WindowsExplorer.md`）

### シェル・スクリプト

- シェルのプログラミング言語をシェル・スクリプト
- シェル・スクリプトによるプログラミングをシェル・スクリプティング

と呼ぶ。

#### シェル言語のタイプ

シェルで使用される言語には以下の様なタイプがある。

- テキストベースのシェル言語
- オブジェクトベースのシェル言語

※ リダイレクションとパイプがテキストか？オブジェクトか？（→ [詳細](#cuiシェルを持つスクリプト言語)）

#### シェル・スクリプティングとは？

シェル言語やスクリプト言語を使用した、シェル向けのスクリプティング。

- CMD や PowerShell は、インタラクティブ・シェルとシェル・スクリプティングの機能も持つ。
- 一方で、[WSH](MS_WSH)（の標準言語である [VBS](MS_VBS)）などは、スクリプティングの機能しか持たない。

### インタラクティブ・シェルとシェル・スクリプトの違い

- インタラクティブ・シェル — 対話的に実行可能
- シェル・スクリプト — スクリプト化して対話的にバッチ実行。

## Windowsシェル

### インタラクティブ・シェルのUI

#### GUIシェル

現代の Microsoft Windows はシェルとして Windows shell を使用している。

#### CUIシェル

CUIシェルには、以下のものがある。

- [シェル - Wikipedia > テキストベースのシェル](https://ja.wikipedia.org/wiki/%E3%82%B7%E3%82%A7%E3%83%AB)
  - 4DOS — DOS、OS/2、Windows NT 用のシェル。
  - cmd.exe — OS/2、Windows CE、Windows NTのシェル。
  - PowerShell — cmd.exeの後継のオブジェクト指向型シェル

> **移行メモ（誤記）**: 原文の「4DOS**MS**」は、
> Wikipedia の当該項目に照らして「**4DOS**」の誤記と解して整えた。

### シェル・スクリプト

#### CUIシェルを持つスクリプト言語

- テキストベースのシェル言語、オブジェクトベースのシェル言語がある。
  - [テキストベース：BAT](MS_BAT)
  - [オブジェクトベース：PowerShell](MS_PowerShell)
- 変数に文字列 `"*.exe"` を代入して、\
  変数に入れた文字列（というか文字列しか入らない）を「使う」と、\
  あたかもコマンドを手打ちしたようにそのまま動いてしまう。
- CUIシェルの仕様は、プログラミング言語的には、違和感があるが、\
  これがCUIシェルの特性であると割り切ると理解しやすい。

#### CUIシェルを持たないスクリプト言語

- CUIシェルを持たないスクリプト言語では、
  - VBS：`WScript.Shell` オブジェクト
  - .NET：`Process` オブジェクト
  - Perl：`system` 関数か、`exec` 関数
  - Python：`subprocess` モジュール

  > を使わないとEXE起動できない。
- また、起動したEXEとは、標準入出力で明示的に通信する必要がある。

### Notebook系はインタラクティブ

Notebook系（`MS_AzureDatabricksNotebook.md`）では、CUIシェルを持たないスクリプト言語（代表的なものはPython）でも、インタラクティブに実行可能。

## UNIX / Linuxのシェル

### インタラクティブ・シェルのUI

#### GUIシェル

[Linuxのデスクトップ環境](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Linux%E3%81%AE%E3%83%87%E3%82%B9%E3%82%AF%E3%83%88%E3%83%83%E3%83%97%E7%92%B0%E5%A2%83)

#### CUIシェル

Windowsの様に特別、名称は付与されていない\
（ソフトウェアが複数存在したりしない）。

- シェルの外枠
  - コンソール
    - 昔のハードの延長上で使われる言葉
    - 物理的なハードウェア直でホストを触るケース
  - ターミナル
    - TSS でネットワーク経由でホストを触るケース
    - リモート・シェルの [SSH](#linux)（プロトコル）が代表的な手段

### シェル・スクリプト

#### CUIシェルを持つスクリプト言語

- B系
  - Bash（Bourne-Again Shell）（`MS_Bash.md`）
  - sh（Bourne Shell）
  - ksh（Korn Shell）
- C系
  - csh
  - tcsh

#### CUIシェルを持たないスクリプト言語

Perl、Python などの単なるスクリプト言語をシェル用に使うケース

## その他、様々なシェル

### ターミナル・アプリ

ターミナルとはシェルの外枠を意味する。

#### Windowsのターミナル

- Windowsには、UNIX / Linux と異なり、多くのCUI系のターミナルのソフトウェアがある。
  - [CMD](MS_CMD)
  - [PowerShell](MS_PowerShell)
  - WSL（Windows Subsystem for Linux: [Windows Subsystem for Linux](MS_WSL)）
  - [Windows Terminal](MS_WindowsTerminal)
- 参考
  - [Windowsで使えるターミナルとシェルのまとめ - Qiita](https://qiita.com/Ted-HM/items/9a60f6fcf74bbd79a904)

※ Windows 11 では **Windows Terminal が既定のターミナル**になり、
`cmd.exe` / `powershell.exe` はその中のプロファイルとして動く。
ターミナル（外枠）とシェル（中身）の分離が Windows でも明確になった。

#### エミュレータ・シェルの類

- エミュレータ機能部分がシェルの外枠となるケース。
- 「Linuxサブシステム」（特にWSLなど）が参考になる。（[Linuxサブシステム](MS_LinuxSubsystem)）

#### リモート・シェルの類

リモート機能部分がシェルの外枠。

### リモート・シェル

#### Windows

[RDP](MS_RDP)、WinRM

※ 現在は **OpenSSH サーバー**が Windows の機能として同梱され、
PowerShell Remoting も SSH をトランスポートに使える。

#### Linux

- [SSH](MS_SSH)のソフトウェアである OpenSSH、Tera Term、KiTTY(PuTTY)
- かつては、Telnetやrsh（remote shell）、rloginといった\
  プロトコル（ソフトウェア）も使用されていたらしい。

※ 其々のプロトコルやソフトウェアのスタックがどうなっているか？は未調査

### Azureのシェル

（[Azureのシェル](MS_AzureShell)）

- [Azure PowerShell](MS_AzurePowerShell)
- [Azure Cloud Shell](MS_AzureCloudShell)
- [Azure CLI](MS_AzureCLI)

## 参考

- Windowsスクリプティング環境比較：PowerShell vs WSH － ＠IT
  - [1．PowerShellのインストールと動作確認](http://www.atmarkit.co.jp/fwin2k/operation/pshvswsh/pshvswsh_01.html)
  - [2．アプリケーションとしての比較](http://www.atmarkit.co.jp/fwin2k/operation/pshvswsh/pshvswsh_02.html)
  - [3．スクリプト機能の比較（1）](http://www.atmarkit.co.jp/fwin2k/operation/pshvswsh/pshvswsh_03.html)
  - [4．スクリプト機能の比較（2）](http://www.atmarkit.co.jp/fwin2k/operation/pshvswsh/pshvswsh_04.html)

### UI (CUI)

- [CMD](MS_CMD)
- [PowerShell](MS_PowerShell)
- [Windows Terminal](MS_WindowsTerminal)
- [Azureのシェル](MS_AzureShell)

### UI (GUI)

- Windows shell（`MS_WindowsShell.md`）
- Windows Explorer（`MS_WindowsExplorer.md`）
- 自作CUI（CLI）の話（`MS_BuildingYourOwnCLI.md`）

### 体で覚えるLinuxの基本

- [再入門　体で覚えるLinuxの基本 - ITpro](http://itpro.nikkeibp.co.jp/article/COLUMN/20060301/231446/)
  - シェルの基本操作法（前編）：シェルの役割と種類 / 使い方 / オンライン・マニュアル / リダイレクションとパイプ
  - シェルの基本操作法（後編）：エイリアスとヒストリ / 名前の補完とプロセスの実行 / シェル変数と環境変数 / 設定ファイル / プロンプト文字列
  - シェル・スクリプト：シェル・スクリプトとは / プログラミング / 基本文法 / 引数 / 引数の高度な利用法
  - システム管理に役立つコマンド：uname, hostname, uptime / ps, date, whoami, last

---

Tags: シェル, インフラストラクチャ, Windows
