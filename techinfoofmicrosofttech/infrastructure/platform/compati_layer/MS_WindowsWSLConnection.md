# WindowsとWSL間の接続

- 戻る（[Windows Subsystem for Linux](MS_WSL)）
  - WindowsとWSL間の接続
  - [WSLでのWindowsとLinuxの相互運用](MS_WSLInterop)
  - [WSL上での.NET Core開発](MS_DotNetCoreOnWSL)

## 概要

色々と読んでみると、VM と VM ホストのような関係では無いので、\
[Hyper-V コンテナ](MS_HyperVContainer)の\
[VPNKit のような仕組み](MS_VSToolsForDocker)で\
Routing されるのではない模様。

## 詳細

結論としては、

> [ローカル ループバック アドレス（Local Loopback Address）](MS_NetworkBasics)

で通信可能であるもよう。

> **補足（WSL1 と WSL2 で事情が違う）**: 本ページの記述は\
> **WSL1 を前提としたもの**である。WSL1 は Windows と\
> ネットワーク スタックを共有するため、`localhost` がそのまま通じる。\
> WSL2 は Hyper-V 上の軽量 VM なので事情が変わる。
>
> | 方向 | WSL1 | WSL2 |
> | --- | --- | --- |
> | Windows → WSL | `localhost` | `localhost`（**ポート転送**による。実装上は自動フォワード） |
> | WSL → Windows | `localhost` | 既定では不可。`/etc/resolv.conf` の nameserver、または `$(hostname).local` を使う |
>
> WSL2 で「Windows 側のサービスに WSL から繋がらない」という\
> 問い合わせが多いのはこのためで、原因は\
> **Windows Defender ファイアウォールが\
> vEthernet (WSL) からの受信をブロックしている**ことが大半である。
>
> なお Windows 11 の新しいビルドには **ミラー化モード**\
> （`networkingMode=mirrored` を `.wslconfig` に指定）があり、\
> これを有効にすると WSL2 でも双方向で `localhost` が使えるようになる。

### データベース

TCP/IP で接続可能。

### [リモート・デバッグ](MS_DotNetCoreOnWSL)

SSH で接続可能。

## 参考

### [WSLでのWindowsとLinuxの相互運用](MS_WSLInterop)

ファイル・システム、環境変数、プログラム実行辺りの話。

### [TCP, UDP](MS_TCPUDP)

- Windows と WSL(Windows Subsystem for Linux) 間で Socket 通信をする -\
  naonaorange's blog\
  https://naonaorange.hatenablog.com/entry/2018/11/06/070039
- WSL の MySQL に A5:SQL Mk-2 から接続する - Qiita\
  https://qiita.com/miyamiya/items/ed19f3586d4c62bfd9cc

> **移行メモ（誤字）**: 元ページの「Soket 通信」は\
> 参照先の記事タイトルどおり「**Socket** 通信」の誤りと解して修正した。

### 本 Wiki 内

- [Windows Subsystem for Linux](MS_WSL)
- [WSLでのWindowsとLinuxの相互運用](MS_WSLInterop)
- [WSL上での.NET Core開発](MS_DotNetCoreOnWSL)
- [ネットワークの基礎編](MS_NetworkBasics) / [TCP, UDP](MS_TCPUDP)

---

Tags: Windows, Linux, Linuxサブシステム, 仮想化
