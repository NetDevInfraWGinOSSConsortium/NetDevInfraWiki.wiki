# 通信技術

- 戻る（[インフラストラクチャ](MS_Infrastructure)、[.NET開発](MS_DotNetDevelopment)）
  - 通信技術

## 概要

通信技術をまとめた。

## ネットワークインフラ

- [メール](MS_Mail)
- [VPN](MS_VPN)
- [ネットワーク機器一覧](MS_NetworkDeviceList)
- [Windowsネットワークの基礎知識、設定・トラブルシュート](MS_WindowsNetworkTroubleshooting)

## 各種、通信プロトコル

### 下位層のプロトコル

[ネットワークの基礎編](MS_NetworkBasics)も参照。

- [TCP, UDP](MS_TCPUDP)
- [IPv4, v6](MS_IPv4v6)
- [ICMP](MS_ICMP)
- [PPP](MS_PPP)

### HTTP

[HTTP](MS_HTTP)

### FTP

[FTP](MS_FTP)

### RPC

[RPC](MS_RPC)

- [DCOM](MS_RPC)
- [.NET Remoting](MS_RPC)

> **補足**: DCOM / .NET Remoting はいずれもレガシー。
> .NET Remoting は .NET Framework 限定で、現行の .NET には移植されていない
> （後継は gRPC や HTTP ベースの Web API）。

### IoT関連の通信プロトコル

[IoT関連の通信プロトコル](MS_IoTCommunicationProtocols)

## その他

### Binding (ネットワーク)

[Binding (ネットワーク)](MS_NetworkBinding)

### HttpClientの類の使い方

[HttpClientの類の使い方](MS_HttpClientUsage)

- [Exponential Backoff（指数バックオフ）](MS_ExponentialBackoff)
- [Polly(Retry, Circuit Breaker, Timeout, Bulkhead, Fallback)](MS_Polly)

---

Tags: プログラミング, 通信技術, .NET開発
