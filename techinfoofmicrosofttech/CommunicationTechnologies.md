# 通信技術

- [戻る](MS_FrontPage) > [インフラストラクチャ](Infrastructure)
  - 通信技術

※ 元 Wiki の「戻る」は [.NET開発](DotNetDevelopment)。
FrontPage 上は[インフラストラクチャ](Infrastructure)配下のため、パンくずはそちらに合わせた。

## 概要

通信技術をまとめた。

## ネットワークインフラ

- メール（`Mail.md`）
- VPN（`VPN.md`）
- ネットワーク機器一覧（`NetworkDeviceList.md`）
- [Windowsネットワークの基礎知識、設定・トラブルシュート](WindowsNetworkTroubleshooting)

## 各種、通信プロトコル

### HTTP

（`HTTP.md`）

### FTP

（`FTP.md`）

### RPC

（`RPC.md`）

- DCOM（RPC: `RPC.md`）
- .NET Remoting（RPC: `RPC.md`）

> **補足**: DCOM / .NET Remoting はいずれもレガシー。
> .NET Remoting は .NET Framework 限定で、現行の .NET には移植されていない
> （後継は gRPC や HTTP ベースの Web API）。

### IoT関連の通信プロトコル

（`IoTCommunicationProtocols.md`）

## その他

### Binding (ネットワーク)

（`NetworkBinding.md`）

### HttpClientの類の使い方

（`HttpClientUsage.md`）

- Exponential Backoff（指数バックオフ）（`ExponentialBackoff.md`）
- Polly(Retry, Circuit Breaker, Timeout, Bulkhead, Fallback)（`Polly.md`）

---

Tags: プログラミング, 通信技術, .NET開発
