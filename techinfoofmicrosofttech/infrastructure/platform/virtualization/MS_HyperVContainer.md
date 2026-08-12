# Hyper-V コンテナ

- 戻る（[Hyper-V](MS_HyperV)、[コンテナ技術](MS_ContainerTechnology)）
  - Hyper-V コンテナ
  - [Windows Serverコンテナ](MS_WindowsServerContainer)

## 概要

- [Hyper-V](MS_HyperV)の Hypervisor で Windows や Linux を動かす。
- その中で、Windows ネイティブ（Nano Server（`MS_NanoServer.md`））&\
  Linux ネイティブな**軽量な仮想マシンをコンテナとして動かす**。
- ホストとゲストの OS イメージの分離によって安全性が高まり、\
  **マルチテナント環境ではメリットが得られる**。
- Hyper-V コンテナは実行時に Docker Engine によってのみ実行される。
  - VM ではないため、Hyper-V Manager などの従来の Hyper-V ツールで\
    管理されない。
  - Linux の場合は、Docker on MobyLinux on Hyper-V on Windows 実機となる。

## 詳細

- コンテナ毎に実行される仮想マシン環境。
  - 仮想マシンの中でコンテナ用 OS が、
  - さらにその上でコンテナ・プロセスが実行される。
- コンテナはコンテナ用 OS 環境を疑似的に提供する。
  - **ホスト OS とカーネルを共有しない。**
  - コンテナ用 OS とカーネルを共有する。
    - Server Core（`MS_ServerCore.md`）
    - Nano Server（`MS_NanoServer.md`）

> **補足（分離レベルの比較）**: [Windows Serverコンテナ](MS_WindowsServerContainer)との\
> 違いは「**カーネルを共有するか**」の一点である。
>
> | | [Windows Server コンテナ](MS_WindowsServerContainer) | **Hyper-V コンテナ** |
> | --- | --- | --- |
> | 分離 | **プロセス**（OS レベル） | **ハイパーバイザ**（HW レベル） |
> | カーネル | **ホストと共有** | **専用**（軽量 VM の中） |
> | 起動時間 | **速い**（秒未満） | 遅い（数秒） |
> | メモリ | 小さい | 大きい（VM 分） |
> | ホストとの OS バージョン一致 | **必要** | **不要**（古いイメージも動く） |
> | 安全性 | 中（カーネルの脆弱性が波及しうる） | **高** |
>
> 「速さを取るか、分離を取るか」というトレードオフであり、\
> **マルチテナント（他人のコードを動かす）では Hyper-V コンテナ**が選ばれる。

> **補足（現在は「分離モード」として指定する）**: 執筆当時は\
> 「2 種類のコンテナ」という説明だったが、現在は\
> **同じイメージを「分離モード」で切り替えて動かす**という整理になっている。
>
> ```powershell
> docker run --isolation=process  mcr.microsoft.com/windows/servercore:ltsc2022
> docker run --isolation=hyperv   mcr.microsoft.com/windows/servercore:ltsc2022
> ```
>
> | OS | 既定の分離モード |
> | --- | --- |
> | **Windows Server** | **`process`**（速い） |
> | **Windows 10 / 11**（クライアント） | **`hyperv`** |
>
> クライアント OS で既定が `hyperv` なのは、\
> **開発者のホスト OS を守るため**である。\
> 「Windows 10 でコンテナが遅い」と感じるのはこれが理由になる。

> **補足（Linux コンテナとの関係）**: 「Linux の場合は\
> Docker on MobyLinux on Hyper-V」という記述は\
> **Docker Desktop の旧構成**である。\
> 現在は [WSL2](MS_WSLToWSL2)バックエンドが既定になり、\
> MobyLinuxVM は使われなくなった\
> （[Docker Desktop for Windows](MS_DockerDesktopForWindows)を参照）。

## 参考

- [コンテナ技術](MS_ContainerTechnology) / [Windows Serverコンテナ](MS_WindowsServerContainer)

### ＠IT

- 明らかになった「Hyper-Vコンテナー」の正体（その仕組みと管理方法）\
  http://www.atmarkit.co.jp/ait/articles/1512/11/news022.html

### Microsoft Learn

- 分離モード\
  https://learn.microsoft.com/virtualization/windowscontainers/manage-containers/hyperv-container

---

Tags: 移行, Windows, Hyper-V, 仮想化, コンテナ
