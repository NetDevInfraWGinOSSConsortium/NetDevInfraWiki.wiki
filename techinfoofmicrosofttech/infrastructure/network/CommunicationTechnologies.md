# 通信技術

- 戻る（[インフラストラクチャ](Infrastructure)、[.NET開発](DotNetDevelopment)）
  - 通信技術

## 概要

通信技術をまとめた。

## ネットワークインフラ

- [メール](MS_Mail)
- [VPN](VPN)
- [ネットワーク機器一覧](NetworkDeviceList)
- [Windowsネットワークの基礎知識、設定・トラブルシュート](WindowsNetworkTroubleshooting)

## 各種、通信プロトコル

### 下位層のプロトコル

[ネットワークの基礎編](NetworkBasics)も参照。

- [TCP, UDP](TCPUDP)
- [IPv4, v6](IPv4v6)
- [ICMP](ICMP)
- [PPP](PPP)

### HTTP

[HTTP](HTTP)

### FTP

[FTP](FTP)

### RPC

[RPC](RPC)

- [DCOM](RPC)
- [.NET Remoting](RPC)

> **補足**: DCOM / .NET Remoting はいずれもレガシー。
> .NET Remoting は .NET Framework 限定で、現行の .NET には移植されていない
> （後継は gRPC や HTTP ベースの Web API）。

### IoT関連の通信プロトコル

[IoT関連の通信プロトコル](IoTCommunicationProtocols)

## その他

### Binding (ネットワーク)

[Binding (ネットワーク)](NetworkBinding)

### HttpClientの類の使い方

[HttpClientの類の使い方](HttpClientUsage)

- [Exponential Backoff（指数バックオフ）](ExponentialBackoff)
- [Polly(Retry, Circuit Breaker, Timeout, Bulkhead, Fallback)](Polly)

---

Tags: プログラミング, 通信技術, .NET開発
