# Docker for Windowsのネットワーク設定

- [TOP](MS_FrontPage) > [コンテナ技術](MS_ContainerTechnology) > [Docker for Windows](MS_DockerForWindows)
  - Docker for Windowsのネットワーク設定

## 概要

ネットワーク設定が解らなかったので。

> **移行メモ（前提の世代について）**: 本ページは **Hyper-V バックエンド**\
> （`MobyLinuxVM` という Hyper-V 仮想マシンを使う方式）を前提としている。\
> 現在の Docker Desktop は既定で **WSL 2 バックエンド**になっており、\
> 下記の `DockerNAT` / `MobyLinuxVM` は登場しない。\
> 記述は当時の構成の記録として残し、\
> 現行構成については[末尾の補足](#補足現在の-wsl-2-バックエンドでの構成)にまとめた。

## 詳細

### 構成

[Windows ホスト](#windows-ホスト)と[各コンテナ](#各コンテナ)の間には、\
[DockerNAT](#dockernat) > [MobyLinuxVM](#mobylinuxvm) がある。

#### Windows ホスト

- Windows 上の Docker クライアントから\
  [MobyLinuxVM](#mobylinuxvm) へリモート接続（名前付きパイプを介して）している。

- [DockerNAT](#dockernat) はデフォルトで、10.0.75.1/24 を Windows ホストに割り当てる。

#### DockerNAT

- [Windows ホスト](#windows-ホスト)と [MobyLinuxVM](#mobylinuxvm) は、DockerNAT 経由で繋がっている。
- Docker Desktop 2.2.0 で、[DockerNAT が廃止](#dockernat廃止)されたとのこと。

#### MobyLinuxVM

- [Hyper-V](MS_HyperV) の仮想マシン
- Linux のネイティブな Docker ホスト環境と Docker デーモン
- [DockerNAT](#dockernat) はデフォルトで、10.0.75.2/24 を MobyLinuxVM に割り当てる。

#### Docker0

[MobyLinuxVM](#mobylinuxvm) と[各コンテナ](#各コンテナ)は、\
既定値では、Docker0 というネットワークで繋がっている。

#### 各コンテナ

[MobyLinuxVM](#mobylinuxvm) 上の Docker デーモンは、\
172.17.0.0/16 の範囲で IP アドレスをコンテナに割り当てる。

### 接続例

#### Windows ホスト → 各コンテナ

- 「localhost:ポート番号」で接続可能。

- ポート番号は、[docker-compose.yml](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Docker%E3%82%B3%E3%83%B3%E3%83%9D%E3%83%BC%E3%82%BA) ファイルの\
  `ports` セクションに「ホスト・ポート:コンテナ・ポート」の書式で指定する。

#### 各コンテナ → Windows ホストのローカルサービス

[各コンテナ](#各コンテナ)から、10.0.75.1 で、[Windows ホスト](#windows-ホスト)のローカルサービスにブリッジ可能。

#### Windows ホストの外部IP → Windows ホスト → 各コンテナ

[Windows ホスト](#windows-ホスト)の IP アドレスで[各コンテナ](#各コンテナ)にアクセスする。

- Windows ファイアウォールの受信規則で、ポートを開放し、

- Docker Desktop 2.1.0.5 以前

  - 以下のルーティング設定を行い、\
    [Windows ホスト](#windows-ホスト)の IP アドレスを 10.0.75.1 にマップする。

```
>ipconfig
  IPv4 アドレス . . . . . . . . . . . .: yyy.yyy.yyy.yyy
  サブネット マスク . . . . . . . . . .: xxx.xxx.xxx.xxx
...

>route -p add 10.0.75.1 mask xxx.xxx.xxx.xxx yyy.yyy.yyy.yyy
OK!

>route print
...
```

  - ルーティング設定を削除する場合は以下。

```
>route delete 10.0.75.1 mask xxx.xxx.xxx.xxx
OK!
```

- Docker Desktop 2.2.0 以降\
  既定で、[Windows ホスト](#windows-ホスト)の外部 IP で接続できる模様。

#### 各コンテナ → Windows ホストの外部IP → 各コンテナ

- 10.0.75.1 で[各コンテナ](#各コンテナ) → [各コンテナ](#各コンテナ)にブリッジ不可能。

- [Windows ホストの外部IP → Windows ホスト → 各コンテナ](#windows-ホストの外部ip--windows-ホスト--各コンテナ)を構成し外部 IP でブリッジ可能。\
  （コンテナ A → Windows ホスト → Windows ホストの外部 IP → Windows ホスト → コンテナ B）

> **補足（現在はユーザー定義ネットワークを使う）**: コンテナ間の通信を\
> ホストの IP で折り返す必要は、通常はない。\
> **ユーザー定義のブリッジ ネットワーク**を作ってコンテナを同じネットワークに繋げば、\
> **コンテナ名で名前解決して直接通信できる**。
>
> ```
> docker network create mynet
> docker run --network mynet --name api  ...
> docker run --network mynet --name web  ...   # web から http://api:80 で到達
> ```
>
> `docker-compose` では、同じ compose ファイル内のサービスが\
> 自動的に同一ネットワークに載り、**サービス名で名前解決できる**。\
> 本ページが試みているホスト経由のブリッジは、\
> **compose を使わずに個別の `docker run` で立てた場合の回避策**として読むとよい。

#### Windows ホスト → MobyLinuxVM のIP → コンテナ

[Windows ホスト](#windows-ホスト)から、[MobyLinuxVM](#mobylinuxvm) の IP アドレスでアクセスする。

- 以下のルーティング設定を行い、\
  [MobyLinuxVM](#mobylinuxvm) の IP アドレスを 172.17.0.0 にマップする。

```
$ route add 172.17.0.0 MASK 255.255.0.0 10.0.75.2
```

- ルーティング設定を削除する場合は以下。

```
$ route del 172.17.0.0
```

### DockerNAT廃止

- DockerNAT 廃止に伴い、10.0.75.1 が、不要になる（と言うか使えなくなる）らしい。

  - Missing DockerNAT after upgrading to Docker Desktop 2.2.0 on Windows · Issue #5538 · docker/for-win\
    https://github.com/docker/for-win/issues/5538

- 調べてみたトコロ、[Windows ホスト](#windows-ホスト)の外部 IP を使用すれば接続できる模様。
  - ただし、異なる PC にデプロイした場合や、DHCP で IP が可変の場合は問題となる。
  - このため、`host.docker.internal` と言う DNS 名や、hosts ファイルで解決することもできる模様。
  - `host.docker.internal` は、[コチラ](MS_IISExpress)の様に名前解決される。

- 参考
  - Qiita
    - Dockerのコンテナの中からホストOS上のプロセスと通信する方法\
      https://qiita.com/ijufumi/items/badde64d530e6bade382
    - Dockerコンテナ内からホストへ `localhost` でアクセスしてみる\
      https://qiita.com/kai_kou/items/5182965ea75c85cf1e3f

> **補足（`host.docker.internal` が現在の正解）**: 著者が最後にたどり着いた\
> `host.docker.internal` が、現在の推奨される方法である。
>
> - **コンテナ → ホスト**：`host.docker.internal` で到達できる\
>   （Docker Desktop が特別な DNS 名として解決する）。\
>   IP を決め打ちしないため、DHCP でホストの IP が変わっても壊れない。
> - ただしこれは **Docker Desktop（Windows / Mac）限定**の機能で、\
>   **Linux 上の Docker Engine には既定で存在しない**\
>   （`--add-host=host.docker.internal:host-gateway` を付けると使える）。
>
> 本番が Linux の場合に開発環境でだけ通る、という差異を生みやすいので、\
> **接続先はハードコードせず設定で外に出す**のが安全である。

## 補足：現在の WSL 2 バックエンドでの構成

> **補足（元ページ記述後の変更）**: 現在の Docker Desktop は\
> 既定で **WSL 2 バックエンド**を使う。構成は次のように変わっている。
>
> | | 旧（Hyper-V バックエンド） | 現行（WSL 2 バックエンド） |
> | --- | --- | --- |
> | Docker デーモンの居場所 | `MobyLinuxVM`（[Hyper-V](MS_HyperV) VM） | WSL 2 のディストリビューション（`docker-desktop`） |
> | ホストとの接続 | `DockerNAT`（10.0.75.0/24） | WSL 2 の仮想スイッチ |
> | コンテナへの接続 | ポート公開 + ルーティング設定 | **`localhost:ポート` がそのまま通る** |
> | ホストへの接続 | 10.0.75.1 | `host.docker.internal` |
>
> 実務上の違いとして、
>
> - **性能**：WSL 2 側のファイル システム（`\\wsl$\…`）に置いたソースは速いが、\
>   Windows 側（`C:\…`）をバインド マウントすると I/O が遅い。
> - **IP は固定できない**：WSL 2 の IP は再起動で変わるため、\
>   IP 決め打ちの構成はさらに成立しにくくなった。
>
> なお、[Hyper-V](MS_HyperV) バックエンドも設定で選択できるが、\
> Windows Home では WSL 2 バックエンドのみとなる。

## 参考

- Azure + Docker Compose + Hyper-Vで開発環境 - Azure登録 ～ Webサーバー立ち上げ\
  | Web技術Tips | ホームページ制作のDOE【横浜】\
  https://www.doe.co.jp/hp-tips/server/azure-docker-hyper-v01/

- Dockerコンテナに外部からアクセスする方法 – ムッシューのＩＴ備忘録\
  https://mussyu1204.myhome.cx/wordpress/it/?p=115

- Docker for Windowsでsambaを使う - Qiita\
  https://qiita.com/KNaito/items/0d67fc2293e15c3960fc

- 図解で理解できる（はず）Microsoftの仮想化技術\
  ――Windows上で稼働するLinux、動かしているのはどのテクノロジー？（その2）(2/2)：\
  その知識、ホントに正しい？ Windowsにまつわる都市伝説（95） - ＠IT\
  https://www.atmarkit.co.jp/ait/articles/1710/24/news010_2.html

- Windows コンテナーネットワーク | Microsoft Docs\
  https://docs.microsoft.com/ja-jp/virtualization/windowscontainers/container-networking/architecture

### 開発基盤部会 Wiki

- [Dockerのネットワーク設定](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Docker%E3%81%AE%E3%83%8D%E3%83%83%E3%83%88%E3%83%AF%E3%83%BC%E3%82%AF%E8%A8%AD%E5%AE%9A)

### 本 Wiki 内

- [Docker for Windows](MS_DockerForWindows)
- [Docker Desktop for Windows](MS_DockerDesktopForWindows)
- [コンテナ技術](MS_ContainerTechnology)
- [Hyper-V](MS_HyperV)
- [Windows Subsystem for Linux](MS_WSL)

---

Tags: Windows, Hyper-V, 仮想化
