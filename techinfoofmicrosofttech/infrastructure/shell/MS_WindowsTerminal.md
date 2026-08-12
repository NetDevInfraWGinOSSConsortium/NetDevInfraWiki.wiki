# Windows Terminal

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [シェル](MS_Shell)
  - [CMD](MS_CMD)
  - [PowerShell](MS_PowerShell)
  - Windows Terminal
  - [Azureのシェル](MS_AzureShell)
  - [スクリプティング](MS_Scripting)

## 概要

- Windows 10の新機能として発表されたソフトウェア
- Windows 10上でのすべてのCUIシェルを統合可能
  - [CMD](MS_CMD)
  - [PowerShell](MS_PowerShell)（PowerShell Core: `MS_PowerShellCore.md`）
  - Windows Subsystem for Linux (WSL)（[Windows Subsystem for Linux](MS_WSL)）
  - [SSH](MS_SSH)（上記のシェルから利用可能）
  - [Azure Cloud Shell](MS_AzureCloudShell)

![Windows Terminal](MS_WindowsTerminal_1.png)

> **補足（最新化）**: Windows Terminal は
> **Windows 11 で標準の既定ターミナル**になった（Windows 10 も 22H2 以降で選択可）。
> したがって「Windows 10の新機能」という位置付けは現在では古い。
> 主な特徴は、
> - タブとペイン分割
> - GPU アクセラレーションによる描画、絵文字・合字対応
> - `settings.json`（JSON スキーマ）でのプロファイル定義
> - 等幅プログラミング フォント **Cascadia Code** の同梱
>
> なお、シェルそのものではなく **ターミナル エミュレータ（ホスト）** であり、
> 中で動くのは CMD / PowerShell / WSL などの各シェルである点に注意。

## 参考

- [microsoft/terminal - GitHub](https://github.com/microsoft/terminal)
- [Windows Terminal - Wikipedia](https://ja.wikipedia.org/wiki/Windows_Terminal)
- [Windows ターミナルのドキュメント - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows/terminal/)
- [PowerShellとLinuxシェルをタブ切り替え可能になる「Windows Terminal」を試用する - ＠IT](https://atmarkit.itmedia.co.jp/ait/articles/1907/02/news012.html)
- [開発が進む「Windows Terminal」、タブ内の複数ペイン分割や日本語IMEの利用も可能に - ＠IT](https://atmarkit.itmedia.co.jp/ait/articles/2001/09/news012.html)

---

Tags: シェル, インフラストラクチャ, Windows, クラウド, Azure
