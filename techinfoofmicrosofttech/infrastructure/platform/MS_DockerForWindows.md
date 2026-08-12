# Docker for Windows

- 戻る（[コンテナ技術](MS_ContainerTechnology)）
  - Docker for Windows
  - [Docker Desktop for Windows](MS_DockerDesktopForWindows)
  - [Hyper-V](MS_HyperV) / [WSL → WSL2](MS_WSLToWSL2)

## 概要

Windows 上から、Linux コンテナである Docker（`DNET_Docker.md`）を\
使うための製品

- Docker Toolbox（2015/8/12 リリース）から、ひたすら進化を続けている。
- 読んで字の如く Windows から Docker を利用するプロダクト
- 色々あって（、進化の中で十徳ナイフ化し）、入門者には理解が難しい。
  - 昔は、Windows Server コンテナ（`MS_WindowsServerContainer.md`）に関しては\
    フロント機能しか持っていなかった。
  - 昨今では、Windows Server コンテナの機能も統合されるに至った。

## 詳細

### 変遷

#### Docker Toolbox

- Windows 7 からは Docker for Windows を利用できないので、Docker Toolbox を利用する。
- Docker Toolbox は、**VirtualBox の中で Linux コンテナを動作させる**\
  というアーキテクチャ

#### Docker for Windows

Docker Toolbox の後継で、Windows 上から\
Windows コンテナ や Linux コンテナ（Docker）を使うための**フロントエンド製品**

- Windows のコンテナ
  - Windows Server コンテナのフロントエンド
  - Hyper-V コンテナ（`MS_HyperVContainer.md`）のフロントエンド
- Linux コンテナ
  - Hyper-V コンテナ上の Docker のフロントエンド

#### Desktop with integrated Kubernetes

18.02.0-ce 以降

- 正式には、Docker for Windows Desktop with integrated Kubernetes らしい。
- 読んで字の如く Docker for Windows 上の Linux コンテナで K8s を実行できるようになる。

#### [Docker Desktop for Windows](MS_DockerDesktopForWindows)

- 2.0.0.2 から Docker Desktop for Windows にリネームされた。
- 以下が可能になる。
  - Windows Server コンテナ自体を実行可能
  - [WSL2](MS_WSLToWSL2)上で Docker を実行可能

#### Docker Desktop WSL2 Backend

更に、WSL2 上で Docker を動作することができるよう進化。

> **補足（この変遷を 1 表で）**: 「十徳ナイフ化して分かりにくい」という\
> 指摘のとおりなので、**Linux コンテナをどこで動かしているか**という\
> 軸で整理する。
>
> | 世代 | Linux カーネルの実体 | 性能・使い勝手 |
> | --- | --- | --- |
> | **Docker Toolbox** | **VirtualBox の VM** | 遅い。ファイル共有が苦しい |
> | **Docker for Windows** | **[Hyper-V](MS_HyperV) の MobyLinuxVM** | 改善。ただし Hyper-V 必須（Home 不可） |
> | **[WSL2](MS_WSLToWSL2) Backend** | **WSL2 の軽量 VM** | **最も速い**。Home でも可 |
>
> 「どこかに Linux カーネルが必要」という原則\
> （[コンテナ技術](MS_ContainerTechnology)を参照）は一貫しており、\
> **その置き場所が VirtualBox → Hyper-V → WSL2 と移ってきた**\
> と理解すればよい。

### 周辺ツール

- Visual Studio Tools for Docker（`MS_VSToolsForDocker.md`）
- Visual Studio Kubernetes Tools（`MS_VSKubernetesTools.md`）
- Visual Studio Code Docker extension（[Visual Studio Code](MS_VisualStudioCode)）

### インストールと利用

#### インストール

ザックリ、以下の手順でインストールできる。

1. 事前に [Hyper-V](MS_HyperV)を有効化しておく
2. https://www.docker.com/products/docker-desktop からダウンロード
3. インストーラを使用して、インストールすれば OK。

> **補足（現在は Hyper-V の事前有効化は不要）**: 現在の\
> [Docker Desktop](MS_DockerDesktopForWindows)は\
> **WSL2 バックエンドが既定**であり、
>
> - Hyper-V の有効化は不要（「仮想マシン プラットフォーム」だけでよい）
> - **Windows Home Edition でも動作する**
>
> ようになっている。上記手順は Hyper-V バックエンド時代のものである。

#### コンテナ操作

```powershell
# コンテナを探す
docker ps

# コンテナに接続
docker exec -it <containerName> /bin/bash

# コンテナ上のファイルをローカルに保存する
docker cp <containerName>:/usr/local/apache2/logs/httpd.pid C:\Users\user\Documents

# ローカルファイルをコンテナ上にコピーする
docker cp C:\Users\user\Documents\mod_httpd.pid <containerName>:/usr/local/apache2/logs/
```

> **補足（`docker exec` と `docker attach` の違い）**: 混同されやすいので\
> 整理しておく。
>
> | コマンド | 内容 |
> | --- | --- |
> | **`docker exec -it <c> bash`** | **新しいプロセス**を起動して入る。抜けてもコンテナは動き続ける |
> | `docker attach <c>` | **PID 1 のプロセスに接続**する。`Ctrl+C` で**コンテナが停止する** |
>
> 調査目的なら**必ず `exec`** を使う。\
> `attach` で抜けようとして本番コンテナを止めてしまう事故が定番である\
> （`attach` から安全に抜けるには `Ctrl+P` `Ctrl+Q`）。

## 参考

- Docker for Windowsで快適な環境を得るまでの そこそこ長い闘い - Qiita\
  https://qiita.com/YukiMiyatake/items/73c7d6c4f2c9739ebe60

- WSL 2 対応 Docker Desktop for Windowsを使うための手順 - Qiita\
  https://qiita.com/zembutsu/items/22a5cae1d13df0d04e7b

- Docker for Windowsがコレジャナかった | To Be Decided\
  https://www.kaitoy.xyz/2016/07/31/docker-for-windows/

### Publickey

- 「Docker Toolbox」リリース。MacOS／Windows対応の新インストーラ\
  https://www.publickey1.jp/blog/15/docker_toolbox.html

- Kubernetesを統合した「Docker for Windows Desktop with integrated Kubernetes」リリース\
  https://www.publickey1.jp/blog/18/docker_for_windows_desktop_with_integrated_kubernetes.html

### ＠IT

- 無償の「Docker for Windows」で手軽にLinuxコンテナを利用する\
  http://www.atmarkit.co.jp/ait/articles/1609/01/news053.html

### 開発基盤部会 Wiki

- Docker（`DNET_Docker.md`）
- Dockerコマンド（`DNET_DockerCommand.md`）
- Dockerファイル（`DNET_Dockerfile.md`）
- Dockerコンポーズ（`DNET_DockerCompose.md`）
- Dockerレジストリ（`DNET_DockerRegistry.md`）

---

Tags: 移行, Windows, Hyper-V, 仮想化, コンテナ
