# Kafka .NET クライアント

- 戻る
  - [.NET開発](MS_DotNetDevelopment)
  - [Azure Event Hubsチュートリアル](MS_AzureEventHubsTutorial)

## 概要

Confluent 社製

- Apache Kafka の最初の開発者によって設立された Confluent 社
- デジタルビジネスに不可欠なイベントストリーミングプラットフォームを提供

## 詳細

事前に、\
[Kafka エンドポイント付きの Azure Event Hubs を構築](MS_AzureEventHubsTutorial)\
しておく。

### インストール

NuGet でインストールする。

> **補足（パッケージ名）**: NuGet パッケージ名は **`Confluent.Kafka`** で、\
> ネイティブの `librdkafka` を同梱している\
> （`librdkafka.redist` が依存関係として入る）。\
> Linux / Windows / macOS の各ランタイムが含まれるため、\
> 通常は追加のネイティブ ライブラリ導入は不要である。

### 実装

以下、証明書の部分はコメントアウトした。\
（`SslCaLocation` で、`cacert.pem` を指定している）

#### azure-event-hubs-for-kafka

- プロデューサー\
  https://github.com/Azure/azure-event-hubs-for-kafka/blob/master/quickstart/dotnet/EventHubsForKafkaSample/Worker.cs#L17
- コンシューマー\
  https://github.com/Azure/azure-event-hubs-for-kafka/blob/master/quickstart/dotnet/EventHubsForKafkaSample/Worker.cs#L48

#### より洗練された実装

https://github.com/OpenTouryoProject/DataPipeline/tree/develop/Gateway/Kafka/Client/CS

- プロデューサー\
  https://github.com/OpenTouryoProject/DataPipeline/tree/develop/Gateway/Kafka/Client/CS/Producer
- コンシューマー\
  https://github.com/OpenTouryoProject/DataPipeline/tree/develop/Gateway/Kafka/Client/CS/Consumer

### 認証

- Kafka の `SecurityProtocol` で使用可能なもの。
- [Azure Event Hubs の Kafka エンドポイント](MS_AzureEventHubsTutorial)の場合は、\
  以下が使用可能。

#### SAS

既定では [SAS トークン](MS_AzureEventHubsTutorial)を使用する。

> **補足（SASL_SSL / PLAIN の組み合わせ）**: Event Hubs の\
> Kafka エンドポイントでは、`SecurityProtocol=SaslSsl`、\
> `SaslMechanism=Plain` とし、\
> **ユーザー名に `$ConnectionString`（固定文字列）、\
> パスワードに接続文字列そのもの**を渡すという独特の形になる。\
> 「PLAIN」だが TLS の中を通るので平文で流れるわけではない。

#### OAuth

1.5 からサポートがあるらしいが、サンプルが無い。

- Support for OAuthBearer SASL authentication mechanism\
  · Issue #871 · confluentinc/confluent-kafka-dotnet · GitHub\
  https://github.com/confluentinc/confluent-kafka-dotnet/issues/871

> **補足（現在は OAuth も使える）**: `Confluent.Kafka` は現在\
> **`SaslMechanism.OAuthBearer`** をサポートしており、\
> `OAuthBearerTokenRefreshHandler` でトークンを供給する形で実装する。\
> Event Hubs 側も Microsoft Entra ID による OAuth 認証に対応しているため、\
> 接続文字列（共有キー）を配らずに済む\
> **マネージド ID での接続**が現在の推奨である。

#### 証明書

- インターフェイス上は `SslCaLocation` が存在。
- クライアント証明書は使用できなさそう。

> **補足（用途が違う）**: `SslCaLocation` は\
> **サーバー証明書を検証するための CA 証明書**を指定するもので、\
> クライアント認証用ではない。\
> クライアント証明書を出すには `SslCertificateLocation` /\
> `SslKeyLocation` を使う（mTLS）。\
> ただし Event Hubs の Kafka エンドポイントは mTLS に対応しないため、\
> 「使用できなさそう」という元ページの観察は結果として正しい。

### [実際に送受信する](MS_AzureEventHubsTutorial)

## 参考

- Confluent | ネットワールド\
  https://www.networld.co.jp/product/confluent/

- confluentinc/confluent-kafka-dotnet: Confluent's Apache Kafka .NET client\
  https://github.com/confluentinc/confluent-kafka-dotnet

- Confluent Documentation
  - Clients\
    https://docs.confluent.io/ja-jp/home/clients/overview.html
    - Kafka .NET クライアント\
      https://docs.confluent.io/ja-jp/clients-confluent-kafka-dotnet/current/overview.html

### 本 Wiki 内

- [Azure Event Hubs](MS_AzureEventHubs) / [Azure Event Hubsチュートリアル](MS_AzureEventHubsTutorial)
- [.NET for Apache Sparkのデータ接続](MS_DotNetForApacheSparkDataAccess)

---

Tags: クラウド, Azure, .NET開発, .NET Core, .NET Standard
