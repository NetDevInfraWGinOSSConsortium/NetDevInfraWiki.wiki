# Binding (ネットワーク)

- [戻る](MS_FrontPage) > [インフラストラクチャ](Infrastructure) > [通信技術](CommunicationTechnologies)
  - Binding (ネットワーク)

※ 元 Wiki の「戻る」は WCF（`WCF.md`）と [通信技術](CommunicationTechnologies) の 2 つ。

## 概要

Binding (ネットワーク)は、

> 「[RPC](RPC)のようなAPI呼出を、どのような\
> Binding（プロトコルや通信方式、拡張仕様を含む）\
> を使用して、オブジェクトに紐つけるか？」

のようなコンテキストで使用される。

## Bindingの種類

Bindingが取扱う範囲は、プロトコルと異なり、\
TCP/IP〜メッセージキュー＋其の使い方までと、幅が広い。

例えば、[OSI参照モデル](OSIReferenceModel)の下位プロトコルに\
上位の仕様が組み込まれているケースが多い。

- 例えばTCP/IPでは、\
  プロトコルレベルで単方向/双方向などの通信方式を規定しないが、\
  Bindingでは単方向/Request&Response/（非同期）双方向の定義がされる。
- 例えばHTTPでは、\
  Bindingで SOAP（`SOAP.md`）、WS-\* の仕様が追加される。

### TCP, UDP

（[TCP, UDP](TCPUDP)）

- TCP\
  送信元のコンピュータ上のプログラムから別のコンピュータ上の別のプログラムへと\
  信頼できる順序通りのオクテット列の転送を行う。
- UDP\
  明確なハンドシェイクを省いたコネクションレスであり、\
  送達確認などを行わない言わば無手順方式のデータ転送で、\
  信頼性・順序性・データ完全性を保証しないことで\
  トランスポート層でのそのような処理のオーバーヘッドを削減する。

### HTTP, HTTPS

HTMLなどのコンテンツの送受信に用いられるリクエスト＆レスポンス型のプロトコル。

- [HTTP](HTTP)\
  WWWブラウザ等で使用されているHTML参照用のプロトコルだったが、\
  以下の理由で、現在では、Webアプリケーション、Web APIなどにも利用されている。
  - Webサーバ、APサーバ（CGI）と連動させて容易にサービスを構築・提供可能。
  - 容易に利用可能なリクエスト＆レスポンス型プロトコル（通信処理部の隠ぺい）。
  - プロキシサーバー経由でイントラネット → インターネットへのアウトバウンドがサポート。
  - 下記HTTPSを使用して容易に暗号化が可能（[IPsec](IPsec)は構築が難しい）。
- HTTPS（SSL/TLS: `SSLTLS.md`）\
  SSL/TLS 暗号化がサポートされたHTTP

### MSMQ

DBとの2フェーズコミットが必要な

- メッセージング基盤
- 非同期実行基盤

を構築する場合に利用する。ただし、

- TPモニタ（MS-DTC: `MSDTC.md`）の構築を必要としたり、
- 構築方法、専用APIを理解する必要があったり、

構築〜利用までの難易度が高い。従って、DBをキューとして使用する案件も多い。

このためマイクロソフトは、SQL ServerにService Brokerというミドルウェアを実装しているが、

> アプリケーション開発者は、Service Broker を使用すれば、\
> 通信やメッセージングの複雑な内部のプログラミングを行わなくても、\
> データ ワークロードを複数のデータベースに分散できます。

メッセージング基盤、非同期実行基盤は、\
カスタマイズ要素が多いためか、複雑なものは普及するに至っていない。

> **補足（最新化）**: MSMQ は現在も Windows の機能として残るが新規開発では推奨されない。
> クラウド前提であれば Azure Service Bus / Azure Queue Storage、
> オンプレミスなら RabbitMQ / Kafka を選ぶのが一般的。
> SQL Server Service Broker も Azure SQL Database では
> 限定的なサポートに留まる（Managed Instance のみ）。

### 名前付きパイプ

同一マシン内（またはSMB経由）のプロセス間通信に使われる。

## WCFのBinding

（WCF: `WCF.md`）

- [.NET Framework 3.0新技術の使い分け指針 － ＠IT](https://atmarkit.itmedia.co.jp/fdotnet/special/dotnetfx3002/dotnetfx3002_02.html)
- [システム標準の相互運用性バインディングがサポートしている Web サービス プロトコル](https://learn.microsoft.com/ja-jp/dotnet/framework/wcf/feature-details/web-services-protocols-supported-by-system-provided-interoperability-bindings)

### HTTP系

WS-Iの活動停止と共に、この辺も幕を下ろした感がある。

- 時代はRESTへ。\
  [SOAPの終わりを象徴する、Webサービス標準化団体のWS-Iが活動終了 － Publickey](https://www.publickey1.jp/blog/10/restsoapwebws-i.html)

#### BasicHttpBinding

WS-I Basic Profile 1.1 に準拠。

#### WsDualHttpBinding

（非同期）双方向通信をサポート。

#### WsHttpBinding

分散トランザクションとセキュリティで保護された信頼できるセッションをサポート。

- HTTP 1.1
- MTOM
- WS-Addressing 2005/08
- WSS SOAP Message Security 1.0
- WSS SOAP Message Security UsernameToken Profile 1.1
- WSS SOAP Message Security X.509 Certificate Token Profile 1.1
- WSS SOAP Message Security Kerberos Token Profile 1.1
- WS-ReliableMessaging
- WS-Coordination

#### wsFederationHttpBinding

- トークンを発行するための WS-Trust
- トークン形式として、WSS SAML (Security Assertions Markup Language) Token Profile 1.0 および 1.1

### TCP/IP系

#### NetTcpBinding

- （非同期）双方向通信をサポート。
- 複数コンピューターの通信に適した、セキュリティで保護された信頼できるバインド。

#### NetPeerTcpBinding

ピア ツー ピア ネットワーク アプリケーション用のセキュリティで保護されたバインド。

※ NetPeerTcpBinding は .NET Framework 4.5 で非推奨（Windows の Peer-to-Peer Networking 依存）。

### その他

#### NetNamedPipeBinding

- （非同期）双方向通信をサポート。
- プロセス間通信に適した、セキュリティで保護された信頼できるバインド。
- WCFで利用できるバインディングの中で最も速度が速いらしい。

#### Microsoft メッセージ キュー (MSMQ)

- NetMsmqBinding
  - コンピューター間通信に適している、キューに置かれたバインド
  - NetMsmqBindingクライアント ⇔ MSMQ ⇔ NetMsmqBindingサービスホスト
- MsmqIntegrationBinding
  - MSMQメッセージを WCF メッセージにマッピングする。
  - レガシーのMSMQクライアントから使用する場合、こちらを使用する。
  - MSMQクライアント ⇔ MSMQ ⇔ MsmqIntegrationBindingサービスホスト

> **補足（最新化）**: WCF は .NET Core 以降サーバー側が移植されておらず、
> OSS の **CoreWCF** が受け皿になっている。
> CoreWCF がサポートするのは BasicHttpBinding / WSHttpBinding / NetTcpBinding /
> NetNamedPipeBinding などで、MSMQ 系や WS-Federation 系は範囲外または限定的。

---

Tags: 通信技術, .NET開発, ASP.NET
