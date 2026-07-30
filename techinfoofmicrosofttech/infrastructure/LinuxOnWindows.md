# Windows上で動くLinux

- [戻る](MS_FrontPage) > [インフラストラクチャ](Infrastructure) > [Linux](MS_Linux)
  - Windows上で動くLinux

※ 元 Wiki の「戻る」は `Linux`、[仮想化アーキテクチャ](VirtualizationArchitecture)、
[Windows OSの基礎的トピック](WindowsOSBasicTopics) の 3 つ。

## 概要

色々あってヤヤコシイ。

## 詳細

### Linuxサブシステム

（`LinuxSubsystem.md`）

### コンテナ技術

（`ContainerTechnology.md`）

### 裏技？（Linuxサブシステム + コンテナ技術）

- [[2019年1月版]WSL + Ubuntu で Docker が動くっ！動くぞコイツッ！ - Qiita](https://qiita.com/koinori/items/78a946fc74452af9afba)
- → Docker Desktop WSL2 Backend（Docker Desktop for Windows: `DockerDesktopForWindows.md`）

> **補足（最新化）**: 現在の整理は以下のとおり。
> - **WSL 2** は軽量ユーティリティ VM 上で実 Linux カーネルを動かす方式
>   （WSL 1 のシステムコール変換方式とは別物）。
> - **WSLg** により Linux の GUI アプリも動作する。
> - Docker Desktop の既定バックエンドは **WSL 2**。
>   本ページ末尾の「裏技」は、現在は標準的な構成になっている。
> - WSL は Windows の一機能から独立し、**Microsoft Store 経由で配布・更新**される。
>   2025年5月に **オープンソース化**（MIT ライセンス）された。

## 参考

### [Linux上で動くWindows - 開発基盤部会 Wiki](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Linux%E4%B8%8A%E3%81%A7%E5%8B%95%E3%81%8FWindows)

### その知識、ホントに正しい？ Windowsにまつわる都市伝説 - ＠IT

Windows上で稼働するLinux、動かしているのはどのテクノロジー？

- [（94）：（その1）](http://www.atmarkit.co.jp/ait/articles/1710/10/news008.html)
- [（95）：（その2）図解で理解できる（はず）Microsoftの仮想化技術](http://www.atmarkit.co.jp/ait/articles/1710/24/news010.html)
  - Windows Subsystem for Linux（`WSL.md`）
  - Linux仮想マシン on Hyper-V（`HyperV.md`）
  - Linuxコンテナ on Windows (Hyper-Vコンテナ)
  - Linuxコンテナ on Windows (Docker for Windows(クライアント))

---

Tags: Windows, Linux, Linuxサブシステム, Hyper-V, 仮想化
