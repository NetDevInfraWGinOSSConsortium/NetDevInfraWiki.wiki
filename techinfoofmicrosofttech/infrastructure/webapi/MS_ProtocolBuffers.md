# Protocol Buffers

- 戻る（[gRPC](MS_gRPC)、[WebAPI](MS_WebAPI)、その他、開発の色々（`MS_MiscDevelopmentTopics.md`））
  - [XML](MS_XML)
  - [JSON](MS_JSON)
  - [MessagePack](MS_MessagePack)
  - Protocol Buffers
  - [CBOR](MS_CBOR)

## 概要

- バイナリエンコード手法
- IDL を用いる方式を採用している。
- [gRPC](MS_gRPC) の前提となる技術となっている。

- 互換ライブラリが揃っているため、\
  多くの言語でクロスプラットフォームで利用できる。

## 詳細

### 主目的

- ネットワーク上の通信を高速化すること
- C++ 構造体を用いたデータ格納からの有力な置き換え手段

### IDL

- `.proto` ファイルに書き、ツールでコードを生成する。
- 様々な言語がサポートされており、IDL の価値を高めている。

```protobuf
syntax = "proto3";

message Person {
  int32  id   = 1;
  string name = 2;
  repeated string emails = 3;
}
```

> **補足**: `= 1` / `= 2` は**フィールド番号**であり、
> 電文にはフィールド名ではなくこの番号が乗る。
> [MessagePack](MS_MessagePack) や [JSON](MS_JSON) より小さくなるのはこのためである。
>
> フィールド番号は**契約そのもの**なので、次を守ること。
>
> - 一度使った番号を**別の意味で再利用しない**
> - フィールドを削除したら `reserved 3;` で番号を予約しておく
> - 1〜15 は 1 バイトで符号化されるので、頻出フィールドに割り当てる

### スキーマの進化

> **補足**: Protocol Buffers の実用上の要点は
> 「**送受信の双方を同時に更新しなくてよい**」ことである。
>
> - 未知のフィールドは（proto3 の現行実装では）**保持されて再送される**
> - proto3 では全フィールドが実質 optional であり、
>   受け側に無いフィールドは無視される
>
> これにより、サービスを段階的にデプロイできる。
> **互換性を壊す変更**は次のとおり。
>
> - フィールド番号の変更・再利用
> - 型の非互換な変更（`int32` → `string` など）
> - `required` の追加（proto2）

### .NETでの利用

> **補足（最新化）**: .NET では **Google.Protobuf** ＋
> `Grpc.Tools`（`.proto` からのコード生成）が標準である。
> `.csproj` に次のように書くとビルド時に生成される。
>
> ```xml
> <ItemGroup>
>   <Protobuf Include="Protos\person.proto" GrpcServices="Server" />
> </ItemGroup>
> ```
>
> `.proto` を書かずに C# のクラスから使いたい場合は
> **protobuf-net**（Marc Gravell 氏）という選択肢もある。

## 参考

- [gRPC](MS_gRPC)
- [WebAPI](MS_WebAPI)
- [MessagePack](MS_MessagePack)
- [Protocol Buffers - Google for Developers](https://protobuf.dev/)
- [Protocol Buffers - Wikipedia](https://ja.wikipedia.org/wiki/Protocol_Buffers)
- [今さらProtocol Buffersと、手に馴染む道具の話 - Qiita](https://qiita.com/yugui/items/160737021d25d761b353)

---

Tags: IT国際標準, プログラミング, 通信技術, .NET開発, .NET Core, ASP.NET, ASP.NET Web API
