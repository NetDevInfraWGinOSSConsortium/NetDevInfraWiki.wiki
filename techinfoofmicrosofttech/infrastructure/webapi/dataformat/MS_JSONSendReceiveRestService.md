# JSONを送受信するRESTサービスを作成する方法

- 戻る（[WebAPI](MS_WebAPI)）
  - JSONを送受信するRESTサービスを作成する方法
  - [JSONを送信するRESTサービスを作成する方法](MS_JSONRestService)
  - [JSONを受信するJSON-RPCサービスを作成する方法](MS_JSONRPCService)

## 概要

「[JSON](MS_JSON)を受信したら [REST](MS_REST)じゃなくて\
[JSON-RPC](MS_RPC)だろ。」的なセルフ・ツッコミが入ったため。

- [JSONを送信するRESTサービスを作成する方法](MS_JSONRestService)
- [JSONを受信するJSON-RPCサービスを作成する方法](MS_JSONRPCService)

にタイトルを変更しました。

> **移行メモ（改称の記録ページ）**: 元ページの本文は上記のみ（683 バイト）で、\
> **ページ名変更の記録として残された案内ページ**である。\
> 旧タイトルで辿ってきた読者の入口として意味があるため、\
> 移行先を明示したうえでページとして残した。

> **補足（何が「ツッコミ」だったのか）**: REST と JSON-RPC は、\
> **どちらも JSON を HTTP でやり取りする**ため混同されやすいが、\
> 設計の考え方が異なる。
>
> | | REST | JSON-RPC |
> | --- | --- | --- |
> | 中心概念 | **リソース**（名詞） | **手続き**（動詞） |
> | URL | リソースごとに異なる（`/users/1`） | **単一のエンドポイント**（`/rpc`） |
> | HTTP メソッド | GET / POST / PUT / DELETE を使い分ける | **POST のみ** |
> | 何を送るか | リソースの表現 | **メソッド名と引数** |
>
> 「JSON を **受信**して処理を実行する」という形は\
> **手続きの呼び出し**そのものなので、\
> REST ではなく JSON-RPC と呼ぶべき、というのが\
> 元ページの「セルフ・ツッコミ」の中身である。\
> なお現在は、この用途には **gRPC** や **GraphQL** も選択肢になる\
> （[WebAPI](MS_WebAPI)を参照）。

## 参考

- 本 Wiki 内
  - [WebAPI](MS_WebAPI) / [REST](MS_REST) / [JSON](MS_JSON)
  - [JSONを送信するRESTサービスを作成する方法](MS_JSONRestService)
  - [JSONを受信するJSON-RPCサービスを作成する方法](MS_JSONRPCService)

---

Tags: .NET開発, 通信技術, ASP.NET Web API
