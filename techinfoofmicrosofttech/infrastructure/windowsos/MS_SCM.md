# SCM

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)
  - SCM

## 概要

サービスコントロールマネージャ\
SCM：Service Control Manager

- 起動時にWindowsサービス（`MS_WindowsService.md`）を開始、
- シャットダウン時にWindowsサービスを停止、

などを行う。

※ 実体は `services.exe`。個々のサービスは `svchost.exe`（共有ホスト）または\
専用の実行ファイルとしてホストされる。

## 操作

- GUI
  - [管理ツール] → [サービス]
  - ［ファイル名を指定して実行］ → `services.msc`
- CUI
  - `sc.exe query` / `sc start` / `sc stop`（`sc config` で起動種別の変更）
  - PowerShell：`Get-Service` / `Start-Service` / `Stop-Service` / `Set-Service`
- API
  - `System.ServiceProcess.ServiceController` クラスを使用する。

> **補足（最新化）**: `System.ServiceProcess.ServiceController` は
> .NET Core 以降では NuGet パッケージ（`System.ServiceProcess.ServiceController`）として提供され、
> **Windows 専用**。
> .NET でサービスを実装する場合は、`Microsoft.Extensions.Hosting.WindowsServices` の
> `UseWindowsService()` を使うのが現在の標準
> （同じホストを Linux では systemd サービスとして動かせる）。

## 参考

- [ServiceController クラス (System.ServiceProcess)](https://learn.microsoft.com/ja-jp/dotnet/api/system.serviceprocess.servicecontroller)
- [.NET ワーカー サービスを Windows サービスとして作成する](https://learn.microsoft.com/ja-jp/dotnet/core/extensions/windows-service)

---

Tags: Windows, プログラミング
