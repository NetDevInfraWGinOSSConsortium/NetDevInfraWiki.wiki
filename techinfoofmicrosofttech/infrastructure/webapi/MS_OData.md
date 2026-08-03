# OData

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [通信技術](MS_CommunicationTechnologies) > [HTTP](MS_HTTP) > [WebAPI](MS_WebAPI)
  - [SOAP](MS_SOAP)
  - [REST](MS_REST)
  - [Swagger (OpenAPI)](MS_SwaggerOpenAPI)
  - [gRPC](MS_gRPC)
  - [GraphQL](MS_GraphQL)
  - OData

## 概要

- [XML](MS_XML)、[XML-RPC](MS_RPC) 版の [GraphQL](MS_GraphQL)
- Dynamics（`MS_Dynamics.md`）系で採用されている（[Graph API](MS_GraphAPI)）。

## 詳細

- 更新操作をサポートする OData プロトコルは、\
  データソースとの接続と操作を簡素にする仕組みを提供しようとしている。

- こう書くと、
  - [GraphQL](MS_GraphQL) に似ていることが解る。
  - 海外記事には「[GraphQL vs(or) OData](https://www.google.com/search?q=GraphQL+OData)」がある。
  - OData は MS しか使ってないっぽく、[GraphQL](MS_GraphQL) の方が人気。

> **移行メモ（補足）**: 「XML 版の GraphQL」という説明は位置付けとしては解りやすいが、
> 正確には次のとおりである。
>
> - OData は **ATOM（XML）と JSON の両方**をサポートする。
>   **v4 以降は JSON が既定**であり、XML 専用ではない。
> - **OASIS の標準規格**（OData v4.0 は ISO/IEC 20802 にもなっている）であって、
>   MS 独自仕様ではない。ただし実装の主体が MS に偏っているのは事実である。
> - クエリの自由度をクライアントに渡す点は [GraphQL](MS_GraphQL) と同じ発想だが、
>   OData は **URL のクエリ文字列**で表現する
>   （[GraphQL](MS_GraphQL) は POST ボディの専用言語）。

### クエリ オプション

OData の特徴は、URL に付けるクエリ オプションで
射影・絞り込み・並べ替え・ページングを表現できる点である。

| オプション | 用途 | 例 |
| --- | --- | --- |
| `$select` | 返すプロパティを絞る | `?$select=Name,Price` |
| `$filter` | 条件で絞り込む | `?$filter=Price gt 100` |
| `$orderby` | 並べ替え | `?$orderby=Price desc` |
| `$top` / `$skip` | ページング | `?$top=20&$skip=40` |
| `$expand` | 関連エンティティを展開 | `?$expand=Category` |
| `$count` | 件数を返す | `?$count=true` |

- メタデータは `$metadata` エンドポイントから **CSDL**（XML）として取得でき、\
  [Swagger (OpenAPI)](MS_SwaggerOpenAPI) における定義書に相当する役割を果たす。

> **補足**: [GraphQL](MS_GraphQL) と同じく、
> **クライアントに任意のクエリを許すことの危険性**は OData にもある。
> `$expand` の多段や `$filter` の複雑な条件は、
> そのまま重い SQL に変換されうる。
> ASP.NET Core OData では
> `[EnableQuery(MaxExpansionDepth = ..., MaxTop = ...)]` で
> 上限を設定できるので、公開 API では必ず制限すること。
>
> なお、URL に条件が乗るということは
> **[キャッシュ・コントロールのHTTPヘッダ](MS_HTTPCacheControlHeaders) による
> HTTP キャッシュが効く**ということでもあり、
> この点は [GraphQL](MS_GraphQL) に対する OData の利点である。

### 現在の位置付け

> **補足（最新化）**: 汎用の Web API 技術としては
> [REST](MS_REST) / [Swagger (OpenAPI)](MS_SwaggerOpenAPI) や
> [GraphQL](MS_GraphQL) に押されているが、
> Microsoft 製品の中では現役である。
>
> - **Microsoft Graph**（[Graph API](MS_GraphAPI)）は OData ベース
> - **Dynamics 365** の Web API は OData v4
> - **SharePoint** / Business Central の API
> - ASP.NET Core では `Microsoft.AspNetCore.OData` で実装できる
>
> 「MS 系の製品と連携する」用途では避けて通れない。

## 参考

- [WebAPI](MS_WebAPI)
- [GraphQL](MS_GraphQL)
- [Graph API](MS_GraphAPI)
- [OData 公式サイト](https://www.odata.org/)
- [ASP.NET Core OData - Microsoft Learn](https://learn.microsoft.com/ja-jp/odata/webapi-8/overview)
- [【第5回jduc】【勉強会】dynamics 365 web apiとの接し方 - SlideShare](https://www.slideshare.net/sugimomoto/5jducdynamics-365-web-api)

---

Tags: IT国際標準, プログラミング, 通信技術, .NET開発, ASP.NET
