# Server Core

- 戻る（[コンテナ技術](MS_ContainerTechnology)）
  - Server Core
  - [Nano Server](MS_NanoServer)
  - [Windows Serverコンテナ](MS_WindowsServerContainer)
  - [Hyper-V コンテナ](MS_HyperVContainer)

## 概要

[Nano Server](MS_NanoServer) と同様に、[Windows コンテナ](MS_ContainerTechnology)の\
コンテナ用 OS として使用される。

> **補足（Server Core は 2 つの顔を持つ）**: 本ページはコンテナ用 OS としての\
> 側面のみを扱っているが、Server Core にはもう 1 つの顔がある。
>
> 1. **Windows Server のインストール オプション**\
>    デスクトップ エクスペリエンス（GUI）を持たない構成。\
>    Windows Server 2008 で導入され、**2012 以降は既定のインストール オプション**。\
>    GUI が無いぶん、
>    - ディスク／メモリの消費が小さい
>    - **更新プログラムの適用対象が減る＝再起動の回数が減る**
>    - 攻撃対象領域（アタック サーフェス）が小さい
>
>    という利点があり、管理は [PowerShell](MS_PowerShell) や\
>    リモートの管理ツール（[MMC](MS_MMC)、Windows Admin Center）から行う\
>    （→ [PowerShellをリモートコンピューターで実行](MS_PowerShellRemoting)）。
>
> 2. **コンテナのベース イメージ**（本ページが扱う側面）
>
> [Nano Server](MS_NanoServer) が\
> バージョン 1709 以降**コンテナ専用**になったのに対し、\
> **Server Core は両方の役割を持ち続けている**点が違いになる。

> **補足（ベース イメージとしての位置づけ）**: [Nano Server](MS_NanoServer) との\
> 使い分けは次のとおり。
>
> | イメージ | 大きさ | 想定用途 |
> | --- | --- | --- |
> | `nanoserver` | 最小 | [.NET Core](MS_DotNetCore) や Go など、依存の少ないアプリ |
> | **`windows/servercore`** | 大（数 GB） | **[.NET Framework](MS_DotNetFramework) アプリ**、既存の Windows アプリ |
> | `windows` | 最大 | 上記で不足する API を要するもの |
>
> つまり、**既存資産をそのままコンテナ化する**場合は\
> Server Core イメージが必要になる。\
> [.NET Framework](MS_DotNetFramework) アプリのコンテナ化\
> （`mcr.microsoft.com/dotnet/framework/aspnet`）は、\
> Server Core をベースにしている。
>
> ただし、イメージが数 GB あるため、
>
> - **配布とプル に時間がかかる**
> - **ホストとコンテナの Windows バージョンを揃える必要がある**\
>   （Windows コンテナはカーネルを共有するため。\
>   → [Hyper-V コンテナ](MS_HyperVContainer) を使うとこの制約は緩和される）
>
> という制約があり、Linux コンテナのような手軽さにはならない。\
> 新規に作るなら [.NET Core](MS_DotNetCore) + Linux コンテナ、\
> 既存資産を動かすなら Server Core、という判断になる\
> （→ [.NET Coreへの移行](MS_MigrationToDotNetCore)）。

## 参考

- Windows Server Core - Docker Hub\
  https://hub.docker.com/_/microsoft-windows-servercore

### 本 Wiki 内

- [コンテナ技術](MS_ContainerTechnology)
- [Nano Server](MS_NanoServer)
- [Windows Serverコンテナ](MS_WindowsServerContainer)
- [Hyper-V コンテナ](MS_HyperVContainer)
- [サーバ更改（バージョン・アップ移行）](MS_ServerReplacement)

---

Tags: Windows, Hyper-V, 仮想化
