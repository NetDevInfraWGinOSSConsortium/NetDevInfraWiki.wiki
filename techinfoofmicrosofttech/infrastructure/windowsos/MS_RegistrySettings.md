# レジストリの設定方法

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows)
  - レジストリの設定方法
  - [環境変数の設定方法](MS_EnvironmentVariables)
  - [プロキシの設定方法](MS_ProxySettings)

## 概要

「[Windows OSの設計思想](MS_WindowsOSDesignPhilosophy)」に書いたように、

- レジストリの設定仕様のマニュアル化、
- レジストリ直接編集のサポートが、

されていないケースがある。

## 設定

### 設定手段

#### GUI

- レジストリ エディタ

#### シェル

（[シェル](MS_Shell)）

- WSH（`MS_VBS.md`）
- [PowerShell](MS_PowerShell)

```powershell
# PowerShell では レジストリを PSDrive として扱える
Get-ItemProperty  'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion'
New-ItemProperty  'HKCU:\Software\Example' -Name 'Flag' -Value 1 -PropertyType DWord
```

#### プログラム言語

- VC++（Win32）
  - [レジストリ関数](https://learn.microsoft.com/ja-jp/windows/win32/sysinfo/registry-functions)
- .NET
  - VB: `My.Computer.Registry`
  - `Microsoft.Win32.Registry`

#### その他

- Microsoft Windows Installer（`MS_WindowsInstaller.md`）
- [グループ・ポリシー](MS_GroupPolicy)（グループ ポリシー基本設定でレジストリ項目を配布できる）

### ハイブ・キー

レジストリの `HKEY_***` は、ハイブ・キーの略であるもよう。\
ハイブとは、レジストリのセクションを指すもの。

> **移行メモ**: `HKEY` の由来は **Handle to a KEY**（キーへのハンドル）で、
> 「ハイブ・キーの略」ではない。
> ハイブ（hive）は、レジストリを構成するファイル単位のツリー
> （`SYSTEM`、`SOFTWARE`、`SAM`、`NTUSER.DAT` など）を指す別概念。
> 原文の「ハイブとは、レジストリのセクションを指すもの」という説明のほうは妥当。

#### 一覧

| # | フォルダー/定義済みキー (略号) | 説明 |
| --- | --- | --- |
| 1 | HKEY_USERS ("HKU") | コンピューターのユーザー プロファイル |
| 2 | HKEY_CURRENT_USER ("HKCU") | 現在ログオンしているユーザーの構成情報。<br>HKEY_USERS ("HKU") の下のログオンしているユーザーのサブキーにリンク。 |
| 3 | HKEY_LOCAL_MACHINE ("HKLM") | コンピューター固有の構成情報（すべてのユーザーに適用される） |
| 4 | HKEY_CLASSES_ROOT ("HKCR") | [コチラ](#hkcr-の詳細)を参照。 |
| 5 | HKEY_CURRENT_CONFIG ("HKCC") | システムの起動時にローカル コンピューターにより<br>使用されるハードウェア プロファイル<br>`HKLM\SYSTEM\CurrentControlSet\Hardware Profiles\Current` へのリンク |

#### HKU と HKCU

- HKEY_CURRENT_USER は、HKEY_USERS のサブキー
- Windowsは起動時に、ログインするユーザーの各種設定情報（`NTUSER.DAT`）を\
  `HKEY_USERS\<ユーザーの SID>` にロードし、HKEY_CURRENT_USER はそこへのリンクとなる。
  - ユーザーのログイン中は、HKEY_CURRENT_USER キー内の情報のみが参照・変更され、\
    HKEY_USERS キーに保管されている他のユーザーの情報は一切その影響を受けない。
  - また、Windowsの終了時（ログオフ時）には、変更された設定情報が\
    ユーザー プロファイル内の `NTUSER.DAT` に書き戻される。

> **移行メモ（正誤）**: 原文は「HKEY_USERS から …… HKEY_CURRENT_USER キーに**コピー**」
> としていたが、HKCU は HKU 配下の当該ユーザー SID キーへの**リンク（別名）**であり、
> 実体のコピーではない。HKCU への変更は即座に `HKU\<SID>` にも反映される。
> ディスク上の `NTUSER.DAT` との同期はログオン／ログオフ時に行われる。

#### HKCR の詳細

- エクスプローラーを使用してファイルを開くときに正しいプログラムを起動するための情報を格納。
- 下記の 2 つのソースからの情報をマージしたレジストリのビューを提供
  - `HKEY_LOCAL_MACHINE\Software\Classes` キー\
    ローカル コンピューター上のすべてのユーザーに適用可能な既定の設定が格納される。
  - `HKEY_CURRENT_USER\Software\Classes` キー\
    既定の設定を無効にして、対話ユーザーだけに適用する設定が格納される。
- HKEY_CLASSES_ROOT の下のキーにキーを書き込むと、
  - 基本的には `HKEY_LOCAL_MACHINE\Software\Classes` の下に情報が格納される。
  - しかし、`HKEY_CURRENT_USER\Software\Classes` の下に既にそのキーが存在している場合、
    - `HKEY_LOCAL_MACHINE\Software\Classes` の下ではなく、
    - `HKEY_CURRENT_USER\Software\Classes` に情報が格納される。

### 注意点

レジストリ設定を誤ると、システムが正しく動作しなくなるため、変更には注意が必要。

- 通常、専用の設定インターフェイスやツールが用意されており、\
  レジストリを直接編集する必要が無い場合は、直接編集の操作を控えること。
- レジストリ値を変更する場合は、最初に[レジストリをバックアップ](#バックアップ)すること。
- 参考
  - Windows 自動パラメタとチューニング（`MS_WindowsAutoTuning.md`）

## その他

### バックアップ

- レジストリ エディタを使用して、レジストリの一部をエクスポートすることにより、バックアップ
- システムの復元ポイントの作成、または `reg export` / `reg save` の利用

> **移行メモ**: 原文の「System.dat と User.dat をコピーしてレジストリ全体をバックアップ」は
> **Windows 9x 系**の話。NT 系（2000 以降の現行 Windows）にこれらのファイルは無く、
> ハイブは `%SystemRoot%\System32\config\`（SYSTEM / SOFTWARE / SAM / SECURITY）と
> 各ユーザー プロファイルの `NTUSER.DAT` に分かれている。
> しかもこれらは実行中の OS がロックしているため単純コピーはできない。

### 64bit

- 64bit Windows では、32bit アプリ向けに
  `HKLM\Software\WOW6432Node` へのレジストリ リダイレクトが行われる（[WOW64](MS_WOW64)）。
- [64 ビット バージョンの Windows でシステム レジストリを表示する方法](https://learn.microsoft.com/ja-jp/troubleshoot/windows-server/performance/view-system-registry-64-bit-windows)

## 参考

- [レジストリ - Wikipedia](https://ja.wikipedia.org/wiki/レジストリ)
- [上級ユーザー向けの Windows レジストリ情報](https://learn.microsoft.com/ja-jp/troubleshoot/windows-server/performance/windows-registry-advanced-users)
- [Registry クラス (Microsoft.Win32)](https://learn.microsoft.com/ja-jp/dotnet/api/microsoft.win32.registry)
- [＠IT > Windows OS入門 第5回　システム設定を集中管理するレジストリ](https://atmarkit.itmedia.co.jp/ait/articles/1501/22/news143.html)
- [＠IT > 第6回　レジストリのリダイレクトと仮想化およびレジストリ操作ツール](https://atmarkit.itmedia.co.jp/ait/articles/1502/19/news120.html)
- [＠IT > コマンドプロンプトでレジストリを操作する](https://atmarkit.itmedia.co.jp/ait/articles/0402/21/news005.html)
- [＠IT > PowerShellでレジストリ情報を操作する](https://atmarkit.itmedia.co.jp/fwin2k/win2ktips/1030psreg/psreg.html)

---

Tags: Windows
