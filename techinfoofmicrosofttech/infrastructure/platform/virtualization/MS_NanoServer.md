# Nano Server

- 戻る（[コンテナ技術](MS_ContainerTechnology)）
  - Nano Server
  - [Windows Serverコンテナ](MS_WindowsServerContainer)
  - [Hyper-V コンテナ](MS_HyperVContainer)

## 概要

[Server Core](MS_ServerCore)と同様に、[Windows コンテナ](MS_ContainerTechnology)の\
コンテナ用 OS として使用される。

> **補足（当初の位置づけと、その後の方針転換）**: Nano Server は\
> Windows Server 2016 で登場した際、
>
> - **物理 / 仮想マシンにインストールできるインストール オプション**
> - **コンテナのベース イメージ**
>
> の両方を兼ねていた。GUI もローカル ログオンも持たず、\
> [Server Core](MS_ServerCore) よりさらに小さい（数百 MB 規模）ことが特徴だった。
>
> しかし **Windows Server バージョン 1709 以降、\
> Nano Server はコンテナのベース イメージ専用**となり、\
> インストール オプションとしては提供されなくなった。\
> 物理 / 仮想マシンへ入れる最小構成は [Server Core](MS_ServerCore) が担当する、\
> という住み分けである。\
> この方針転換によって Nano Server はさらに小型化され、\
> 現在の `nanoserver` イメージは 100 MB 前後にまで縮んでいる。

> **補足（ベース イメージの選び分け）**: Windows コンテナのベース イメージは、\
> 概ね次のように選ぶ。
>
> | イメージ | 大きさ | 想定用途 |
> | --- | --- | --- |
> | `nanoserver` | 最小 | .NET（Core）や Go など、依存の少ないアプリ |
> | `windows/servercore` | 大 | .NET Framework、既存の Windows アプリ |
> | `windows` | 最大 | 上記で不足する API を要するもの |
>
> 本ページが「コンテナ用 OS」と述べているとおり、\
> Nano Server は**依存の少ない新しいアプリ向け**で、\
> 既存資産をそのままコンテナ化する用途には\
> [Server Core](MS_ServerCore) 側のイメージが必要になる。

## 参考

- Nano Server - Docker Hub\
  https://hub.docker.com/_/microsoft-windows-nanoserver

### ＠IT

#### vNextに備えよ！ 次期Windows Serverのココに注目

- （14）Windows Server 2016の新プレビュー版に「Nano Server」が搭載、その導入と管理方法\
  http://www.atmarkit.co.jp/ait/articles/1505/08/news014.html

- （16）注目のNano Server、その謎に迫る―コンテナー技術との関係はいかに？\
  http://www.atmarkit.co.jp/ait/articles/1505/29/news029.html

- （25）注目のDockerサポートは？ Nano Serverは？\
  ―Windows Server 2016 Technical Preview 3登場！ 新機能ピックアップ (1/3)\
  http://www.atmarkit.co.jp/ait/articles/1509/03/news023.html

- 実運用への道に近づいた、新しい「Nano Server」
  - （39）［前編］\
    http://www.atmarkit.co.jp/ait/articles/1601/06/news019.html
  - （40）［後編］\
    http://www.atmarkit.co.jp/ait/articles/1601/14/news020.html

### 本 Wiki 内

- [コンテナ技術](MS_ContainerTechnology)
- [Windows Serverコンテナ](MS_WindowsServerContainer)
- [Hyper-V コンテナ](MS_HyperVContainer)

---

Tags: Windows, Hyper-V, 仮想化
