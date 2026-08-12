# Windowsサービス

- 戻る（[Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)）
  - Windowsサービス
  - [SCM](MS_SCM)
  - [サービス・タスク系のいろいろ](MS_ServiceAndTaskTopics)

## 概要

- [SCM](MS_SCM)に管理されながら動くプロセス（常駐プロセス等と呼ばれる）
- GUI はなく、処理はバックグラウンド スレッドで実行される。
- [サービスの処理は指定したアカウントで実行される。](MS_ServiceAndTaskTopics)
- [SCM](MS_SCM)経由で（Start, Stop, Pause, Continue, ExecuteCommand 等の）操作をする。

> **補足（要点の補い）**: 元ページは短いので、実務で必要になる点を補っておく。
>
> | 観点 | 内容 |
> | --- | --- |
> | **起動の種類** | 自動 / 自動（遅延開始）/ 手動 / 無効。「遅延開始」は起動直後の I/O 競合を避けるためのもの |
> | **実行アカウント** | 既定は LocalSystem。詳細は[サービス・タスク系のアカウント問題](MS_ServiceAndTaskAccountIssues) |
> | **回復操作** | 失敗時に「サービスを再起動」等を設定できる（サービスのプロパティ →［回復］） |
> | **依存関係** | 他サービスの起動を待つ設定。順序制御はここで行う |
> | **タイムアウト** | 起動処理が既定 30 秒を超えると `SCM` がエラーにする。**重い初期化はスレッドに逃がす** |
>
> 最後の項目は定番のハマりどころで、\
> `OnStart` の中で長時間処理を書くと「サービスが応答しませんでした」となる。

### .NET での実装

- .NET Framework 時代は `ServiceBase` を継承して実装した。
- [.NET Core](MS_DotNetCore) 以降は **Worker Service** テンプレートを使い、\
  `Microsoft.Extensions.Hosting.WindowsServices` で\
  Windows サービスとして動かすのが標準である。

  ```csharp
  Host.CreateDefaultBuilder(args)
      .UseWindowsService()   // Windows サービスとして動作
      .ConfigureServices(s => s.AddHostedService<Worker>())
      .Build().Run();
  ```

- 同じコードが `systemd`（`UseSystemd()`）でも動くため、\
  [.NETのクロスプラットフォーム対応](MS_DotNetCrossPlatform)の恩恵が大きい領域である。

## 関連

- [SCM](MS_SCM)
- [サービス・タスク系のいろいろ](MS_ServiceAndTaskTopics)
- [サービス・タスク系のアカウント問題](MS_ServiceAndTaskAccountIssues)

## 参考

- Windows サービス アプリケーションの概要 | Microsoft Learn\
  https://learn.microsoft.com/dotnet/framework/windows-services/introduction-to-windows-service-applications

- .NET ワーカー サービスを Windows サービスとして作成する | Microsoft Learn\
  https://learn.microsoft.com/dotnet/core/extensions/windows-service

---

Tags: 移行, Windows, .NET開発
