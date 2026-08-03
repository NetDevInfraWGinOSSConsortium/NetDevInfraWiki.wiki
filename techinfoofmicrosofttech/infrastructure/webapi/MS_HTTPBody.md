# HTTPボディ

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [HTTP](MS_HTTP)
  - [HTTPヘッダ](MS_HTTPHeader)
  - HTTPボディ

## 概要

- HTTPボディはリクエストとレスポンスに分かれる。
- HTTPヘッダ次第でボディが有ったり無かったりする。
- ボディのフォーマットは、Content-Typeに指定される。

## 詳細

### リクエスト

POSTの場合、ボディ有り（GETの場合、ボディ無し）。

| 形式 | Content-Type |
| --- | --- |
| form | `application/x-www-form-urlencoded` |
| form（ファイル添付を含む） | `multipart/form-data` |
| xml | `application/xml`（旧: `text/xml`） |
| json | `application/json` |

### レスポンス

リダイレクトなどを除いて、基本的に、ボディ有り。

| 形式 | Content-Type |
| --- | --- |
| html | `text/html` |
| xml | `application/xml`（旧: `text/xml`） |
| json | `application/json` |

> **移行メモ（正誤）**: 原文は json の Content-Type を
> 「`text/json` か `application/json`」としていたが、
> **`text/json` は登録されたメディアタイプではない**。
> JSON の正式なメディアタイプは **`application/json`**（RFC 8259）のみ。
> また XML は RFC 7303 で `application/xml` が推奨とされ、
> `text/xml` は互換のために残る扱いになっている。

> **補足**: 「GET の場合、ボディ無し」は実運用上の通例。
> 仕様（RFC 9110）上 GET にボディを付けること自体は禁止されていないが、
> 意味づけがなく、プロキシや実装によって落とされるため、付けるべきではない。

---

Tags: IT国際標準, 通信技術
