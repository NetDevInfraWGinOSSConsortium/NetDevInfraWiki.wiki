# OAuth 2.0 Multiple Response Type Encoding Practices

- 戻る（[OAuth 2.0 拡張](MS_OAuth20Extensions)、[OpenID Connect](MS_OpenIDConnect)）
  - OAuth 2.0 Multiple Response Type Encoding Practices
  - [OAuth 2.0 Form Post Response Mode](MS_OAuth20FormPostResponseMode)
  - [JARM](MS_JARM)

## 概要

認可 Request 中の `response_type` パラメタに新しいパラメタが追加された。

- 「`code`, `id_token`, `token` の任意の組み合わせ」か、もしくは `none`、となった。\
  （[OpenID Connect](MS_OpenIDConnect) の登場により、\
  この仕様が [OAuth](MS_OAuth) 2.0 に追加された）。
- [code token（Hybrid Flow）](MS_OpenIDConnect)などでは、\
  token 置換攻撃を防ぎ、安全性を高める。

> **補足（`response_type` と `response_mode` は別物）**: 混同しやすいので\
> 最初に整理しておく。
>
> | パラメタ | 決めるもの | 定義する仕様 |
> | --- | --- | --- |
> | **`response_type`** | **何を返すか**（`code` / `token` / `id_token`） | **本仕様** |
> | **`response_mode`** | **どうやって返すか**（`query` / `fragment` / `form_post`） | [Form Post Response Mode](MS_OAuth20FormPostResponseMode) |
>
> 両者は独立に指定できるが、後述のとおり\
> **組み合わせに制約がある**（`token` を `query` で返してはならない等）。

## 仕様

### 追加された値

#### none

ユーザーが市場からアプリケーションを購入したい場合など。

- Client が保護リソースへのアクセス許可を登録するように\
  Authorization Server に要求する。
- その時点で Client に返されるアクセス資格情報を必要としない。
- Client が最終的にアクセス資格情報を取得する手段は、未定義。

#### id_token

Multiple-Valued の中で使用される。

### Multiple-Valued

- 概要
  - Implicit のレスポンスに追加のパラメタが付与されているイメージ。
  - 従って、authorization code ではなく、\
    **Implicit と Hybrid Flow の中で使用される**。
- 詳細
  - `response_mode`
    - 既定の `response_mode=fragment`
    - **`response_mode=query` は使用不可**
  - レスポンス・パラメタ
    - `token_type` / `access_token`（`response_type` に `token` が含まれる場合）
    - `id_token`（`response_type` に `id_token` が含まれる場合）
    - `code`（`response_type` に `code` が含まれる場合）

### 組み合わせ一覧

| `response_type` | フロー | 返るもの |
| --- | --- | --- |
| `code` | Authorization Code | `code` |
| `token` | Implicit | `access_token` |
| `id_token` | Implicit（OIDC） | `id_token` |
| **`id_token token`** | Implicit（OIDC） | `id_token` + `access_token` |
| **`code token`** | **Hybrid** | `code` + `access_token` |
| **`code id_token`** | **Hybrid** | `code` + `id_token` |
| **`code id_token token`** | **Hybrid** | 全部 |
| `none` | － | 何も返らない |

#### id_token token

Implicit のレスポンスに `id_token` が付いてるイメージ。

```text
GET /authorize?
   response_type=id_token%20token
   &client_id=s6BhdRkqt3
   &redirect_uri=https%3A%2F%2Fclient.example.org%2Fcb
   &state=af0ifjsldkj HTTP/1.1
 Host: server.example.com
```

```text
HTTP/1.1 302 Found
Location: https://client.example.org/cb#
  access_token=SlAV32hkKG
  &token_type=bearer
  &id_token=eyJ0 ... NiJ9.eyJ1c ... I6IjIifX0.DeWt4Qu ... ZXso
  &expires_in=3600
  &state=af0ifjsldkj
```

#### code token

Implicit のレスポンス・パラメタに `code` が付いてるイメージ。

```text
HTTP/1.1 302 Found
Location: https://client.example.org/cb#
  access_token=2YotnFZFEjr1zCsicMWpAA
  &token_type=Bearer
  &code=SplxlOBeZQQYbYS6WxSbIA
  &state=af0ifjsldkj
  &expires_in=3600
```

#### code id_token

- `code token` の `access_token` が、`id_token` に変わったもの。
- この場合、`token_type` パラメタのレスポンスは不要。

#### code id_token token

`code token` の `access_token` に加え、`id_token` が追加される。

> **補足（`code id_token` が FAPI で使われる理由）**: この組み合わせは\
> [FAPI Part 2](MS_FAPIPart2)で採用されている。
>
> - 認可レスポンスに **署名済みの `id_token`** が同梱される。
> - その中の `c_hash` / `s_hash` で **`code` と `state` の改ざんを検知**できる。
>
> ブラウザ経由の認可レスポンスは無防備である\
> （[FAPI](MS_FAPI)を参照）という問題への、\
> 追加仕様なしの回答になっている。

## セキュリティ考慮事項

### Query Stringにエンコード

Query String は HTTP Referer ヘッダから第三者に漏洩する。

- **`code` を Query String にエンコードすることは安全**
- **その他のトークンは Query String にエンコードしてはならない。**
- デフォルトの応答モードがフラグメントエンコーディングであるレスポンスは、\
  Query String にエンコードされるべきではない（`response_mode=query`）。

> **補足（なぜ `code` だけは安全なのか）**: `code` は
>
> - **1 回しか使えない**（使い捨て）
> - **短命**（推奨 10 分以内）
> - **Client 認証 or PKCE が無いとトークンに交換できない**
>
> ため、漏れても直ちに悪用できない。\
> 対して `access_token` / `id_token` は**それ自体が資格情報**であり、\
> 漏れた時点で使われてしまう。この非対称性が上記ルールの根拠である。

> **移行メモ（最新化：Implicit / Hybrid は非推奨になった）**: 本仕様が\
> 追加した組み合わせのうち、**`token` を含むものは現在すべて非推奨**である。
>
> | `response_type` | [OAuth 2.1](MS_OAuth21) / RFC 9700 |
> | --- | --- |
> | **`code`** | **これのみ推奨**（+ PKCE 必須） |
> | `token` / `id_token token` | **廃止**（Implicit Flow） |
> | `code token` / `code id_token token` | **非推奨** |
> | `code id_token` | [FAPI 1.0](MS_FAPIPart2) では現役。FAPI 2.0 では `code` のみ |
>
> 理由は、**トークンをブラウザの URL に載せること自体が危険**だからである。\
> 現在は「`code` + PKCE で受け取り、バックチャネルで交換する」に統一され、\
> `response_type` の選択という論点自体が消えつつある。

## 参考

- Final: OAuth 2.0 Multiple Response Type Encoding Practices\
  https://openid.net/specs/oauth-v2-multiple-response-types-1_0.html

- OpenID Connect 全フロー解説 - Qiita\
  https://qiita.com/TakahikoKawasaki/items/4ee9b55db9f7ef352b47

- OAuth 2.0 の Response Type 全パターン - OAuth.jp\
  http://oauth.jp/blog/2015/01/06/oauth2-multiple-response-type/

### 関連仕様

- [OAuth 2.0 Form Post Response Mode](MS_OAuth20FormPostResponseMode)
- [JWT Secured Authorization Response Mode for OAuth 2.0 (JARM)](MS_JARM)

---

Tags: 移行, IT国際標準, 認証基盤, クレームベース認証, OAuth
