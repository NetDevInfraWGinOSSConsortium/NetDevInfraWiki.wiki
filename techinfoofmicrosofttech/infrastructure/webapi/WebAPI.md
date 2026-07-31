# WebAPI

- [TOP](MS_FrontPage) > [インフラストラクチャ](Infrastructure) > [通信技術](CommunicationTechnologies) > [HTTP](HTTP)
  - WebAPI
  - [HttpClientの類の使い方](HttpClientUsage)

## 概要

WebAPIに関する情報リンクを纏めています。

## 詳細

### インターフェイス

#### SOAP

（`SOAP.md`）

- XML（`XML.md`）であり、古い。
- 新規採用は、ほぼ、無い。

#### REST

（`REST.md`）

- HTTPメソッドのリクエストと、
- JSON（`JSON.md`）、XML（`XML.md`）のレスポンス

#### Swagger (OpenAPI)

（`SwaggerOpenAPI.md`）

- REST の JSON 系を発展させた。
- パラメータ付きの URL テンプレート＋HTTP へのカスタム マッピング

#### gRPC

（`gRPC.md`）

- バイナリ電文（Protocol Buffers: `ProtocolBuffers.md`）
- IDLがあるらしい。
- 互換ライブラリが揃っている。

#### GraphQL

（`GraphQL.md`）

- データクエリとデータ操作をするリクエスト。
- 上記の結果を返す、JSON のレスポンス
- 実装は、Schemaクラスを定義し、Queryクラスに実装する。

#### OData

（`OData.md`）

- XML、[XML-RPC](RPC)版の GraphQL 的な位置付け。
- Dynamics（`Dynamics.md`）系で採用されている（Graph API: `GraphAPI.md`）。

#### 何を選択するか？

- 好きなのを使えば良いと思いますが、以下（参考）を見て、自分は、
  - 「リクエストは、POST（form or json）
  - レスポンスは、JSON で良くない？」

  派だと思いました（≒ [JSON-RPC](RPC)）。
  - REST 設計に悩むようであれば、拘らず、[JSON-RPC](RPC)で造ってしまえば良い。\
    （「WWWブラウザから、URL直打ちのGETでJSONレスポンスを確認したい。」などの要件が無ければ）
  - 何故か？と言うと、以下の辺りが根拠になっていると思います。
    - 相互運用可能なBeanが生成される仕組みがアレばイイかな？と思います。
    - コレは、RFCなどで標準化はされていませんが、JSONパーサーの仕様が、\
      言語間で似通っているため、安定して出来る芸当になっているのだと思います。
- 参考
  - [API 設計: gRPC、OpenAPI、REST の概要と、それらを使用するタイミング - Google Cloud Blog](https://cloud.google.com/blog/ja/products/api-management/understanding-grpc-openapi-and-rest-and-when-to-use-them)
  - [API 設計ガイダンス - Microsoft Learn](https://learn.microsoft.com/ja-jp/azure/architecture/best-practices/api-design)

### ペイロード

- XML（`XML.md`）
  - リクエストにもXMLを使うと、SOAP
  - REST での XML の採用は減ってきている。
- JSON（`JSON.md`）
  - リクエストにもJSONを使うと、[JSON-RPC](RPC)
- MessagePack（`MessagePack.md`）
- Protocol Buffers（`ProtocolBuffers.md`）
- CBOR（`CBOR.md`）

### その他

- クロス ドメイン接続（`CrossDomainConnection.md`）
- WebAPIの認証（`WebAPIAuthentication.md`）
- API Gateway（`APIGateway.md`）

### ツール

- cURLコマンド（`CurlCommand.md`）
- Postman（`Postman.md`）

## .NET開発

- [HttpClientの類の使い方](HttpClientUsage)
- ASP.NET（`ASPNET.md`）
  - ASP.NET Web Service（`ASPNETWebService.md`）
  - WCF (Windows Communication Foundation)（`WCF.md`）
  - ASP.NET Web API（`ASPNETWebAPI.md`）

> **補足（最新化）**: .NET 側の現在の標準は、
> - REST / OpenAPI 系は **ASP.NET Core の Minimal API または MVC (Web API)**。
>   Swashbuckle は .NET 9 以降テンプレートから外れ、`Microsoft.AspNetCore.OpenApi` が標準。
> - RPC 系は **gRPC**（`Grpc.AspNetCore`）。
> - GraphQL はサードパーティの HotChocolate が事実上の標準。
> - ASP.NET Web Service（.asmx）と WCF はレガシー扱い。

---

Tags: プログラミング, 通信技術, .NET開発, .NET Core, ASP.NET, ASP.NET Web API, ASP.NET SPA
