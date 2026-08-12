# JWT Secured Authorization Response Mode for OAuth 2.0 (JARM)

- 戻る（[JWTとOAuth2.0](MS_JWTAndOAuth2)、[FAPI Part 2](MS_FAPIPart2)）
  - JARM
  - [JWT Secured Authorization Request (JAR)](MS_JAR)
  - [OAuth 2.0 Form Post Response Mode](MS_OAuth20FormPostResponseMode)

## 概要

- ドイツの金融業界の要望に対応するため、驚くほどのスピードで策定され、\
  駆け込みで FAPI Implementer's Draft 第二版と一緒に処理された。

- [FAPI Part 2](MS_FAPIPart2)では、**分離トークン（`s_hash`）の代替手段**だと\
  書かれている。

- 認可レスポンスのパラメタ群が一つの [JWT](MS_JWT)にまとめられ、\
  `response={JWT}` という形式で返ってくる。
  - JWT 形式で Authorization Response を返すための仕様
  - [Response Mode を指定するための `response_mode` パラメタ](MS_OAuth20FormPostResponseMode)も拡張する
  - Client / Authorization Server それぞれの metadata も拡張する

※ よくよく見ると、[JWT Secured Authorization Request (JAR)](MS_JAR)（リクエスト）の\
**レスポンス版**である。

> **補足（何を解決するのか）**: [FAPI](MS_FAPI)が指摘した\
> 「**認可レスポンスはブラウザ経由なので無防備**」という問題への回答である。
>
> | 方式 | 保護の仕方 |
> | --- | --- |
> | **`s_hash`**（[FAPI Part 2](MS_FAPIPart2)） | `id_token` の中にハッシュを入れ、Client が突合 |
> | **JARM** | **レスポンス全体を 1 つの JWS にまとめて署名** |
>
> `s_hash` 方式は `id_token` が必須（＝ OIDC 前提）だが、\
> **JARM は素の [OAuth](MS_OAuth) 2.0 でも使える**という利点がある。\
> また、署名だけでなく **JWE による暗号化**も選べる。

## 詳細

- Authorization Response に [JWT](MS_JWT)を使う方法が定義されている。
- [Response Type](MS_MultipleResponseType), \
  [Response Mode](MS_OAuth20FormPostResponseMode) により、\
  挙動と JWT の中身が違ってくる。
- JWT の `alg` などは仕様範囲外なので、よく考えて設計する必要がある。

### Discovery / Registration

- **Discovery**（OpenID Connect - Discovery：`MS_OIDCDiscovery.md`）\
  `response_modes_supported` パラメタで `response_mode` と\
  AuthZ metadata をアドバタイズ
- **Registration**（OpenID Connect - Dynamic Client Registration：`MS_OIDCDynamicClientRegistration.md`）\
  Client metadata を登録

### Metadata

#### Client metadata

Client が、JWT の署名・暗号にどのアルゴリズムを使用して欲しいかを指定。

- `authorization_signed_response_alg`
- `authorization_encrypted_response_alg`
- `authorization_encrypted_response_enc`

#### AuthZ metadata

Authorization Server がサポートする JWT の署名・暗号アルゴリズムを列挙。

- `authorization_signing_alg_values_supported`
- `authorization_encryption_alg_values_supported`
- `authorization_encryption_enc_values_supported`

### response_mode

| 値 | 返し方 |
| --- | --- |
| **`query.jwt`** | `Location: https://client.com/callback?response={JWT}` |
| **`fragment.jwt`** | `Location: https://client.example.com/cb#response={JWT}` |
| **`form_post.jwt`** | 200 OK + 自動 POST する HTML（`<input name="response" value="{JWT}">`） |
| **`jwt`** | ショートカット。`response_type=code` なら `query.jwt`、`token` なら `fragment.jwt` |

> **補足（`query.jwt` が使える理由）**: [Multiple Response Type](MS_MultipleResponseType)では\
> 「トークンを Query String に載せてはならない」とされていたが、\
> **JARM では `token` でも `query.jwt` が使える**。
>
> 理由は、**JWT が署名（さらに任意で暗号化）されている**ためである。\
> JWE で暗号化すれば、URL に載っても中身は読めない。\
> 「無防備な生パラメタ」が「保護されたひとかたまり」に変わることで、\
> 載せる場所の制約が緩む、という構図になっている。

### response_type ごとのペイロード

上記の `{JWT}` には、以下のペイロードを署名して JWS 化したものを入れる。

**`code` の場合**

```json
{
  "iss": "https://accounts.example.com",
  "aud": "s6BhdRkqt3",
  "exp": 1311281970,
  "code": "PyyFaux2o7Q0YfXBU32jhw.5FXSQpvr8akv9CeRDSd0QA",
  "state": "S8NJ7uqk5fY4EjNvP_G_FtyJu6pUsvH9jsYni9dMAJw"
}
```

**`token` の場合**

```json
{
  "iss": "https://accounts.example.com",
  "aud": "s6BhdRkqt3",
  "exp": 1311281970,
  "access_token": "2YotnFZFEjr1zCsicMWpAA",
  "state": "S8NJ7uqk5fY4EjNvP_G_FtyJu6pUsvH9jsYni9dMAJw",
  "token_type": "bearer",
  "expires_in": "3600",
  "scope": "example"
}
```

**エラーの場合**

```json
{
  "error": "access_denied",
  "state": "S8NJ7uqk5fY4EjNvP_G_FtyJu6pUsvH9jsYni9dMAJw"
}
```

> **補足（`iss` が入っているのが効く）**: ペイロードに **`iss`（発行者）** が\
> 含まれる点は見落とされやすいが重要である。\
> これにより Client は\
> **「どの Authorization Server から返ってきたレスポンスか」を検証できる**。
>
> [FAPI](MS_FAPI)で述べた **IdP Mix-Up 攻撃**\
> （複数 AS を扱う Client が、どの AS から返ったか判別できない問題）への\
> 直接的な対策になっている。\
> 後に RFC 9207（認可レスポンスに `iss` を含める）として\
> 一般化された考え方でもある。

### 実装に関する考察。

#### ベースライン

- 一般的に `code` 系と `token` 系でエンドポイントが分かれている。
- `query` と `post` の共通化は\
  （MVC を使用している場合、バインダ機能により）容易のハズ。
- `fragment` については、**サーバで処理できない**ので\
  Redirect エンドポイントではスルーすれば良い（実装不要）。

#### code (authorization code)

| 系 | 値 | 対応 |
| --- | --- | --- |
| query | `query`（既定） | そのまま |
| query | **`query.jwt`** | 検証・デコード処理を追加 |
| fragment | `fragment` | SPA で PKCE を使用する際に必要 |
| fragment | `fragment.jwt` | 同上（jwt でセキュリティ強化） |
| form_post | `form_post` | Forms から取得（メジャーなユースケース） |
| form_post | `form_post.jwt` | Forms から検証・デコード |

#### token (Implicit, Hybrid)

| 系 | 値 | 対応 |
| --- | --- | --- |
| fragment | `fragment`（既定） | そのまま |
| fragment | `fragment.jwt` | 検証・デコード処理を追加 |
| form_post | `form_post` | Forms から取得し、Hidden に入れる |
| form_post | `form_post.jwt` | Forms から検証・デコードし、Hidden に入れる |
| **query 系** | － | **実装不要**（fragment → query は NG。JWE 化していれば OK らしいが…） |

> **移行メモ（正誤）**: 表の元記述にあった「fragmen」は\
> **fragment** の脱字である。

> **補足（現在の位置づけ）**: JARM は\
> **FAPI 1.0 Advanced（Part 2）の選択肢の一つ**として標準化されたが、\
> **FAPI 2.0 では採用されていない**。
>
> | | FAPI 1.0 | **FAPI 2.0** |
> | --- | --- | --- |
> | 認可レスポンスの保護 | `s_hash` **または JARM** | **不要**（PAR + PKCE で担保） |
>
> FAPI 2.0 は「認可リクエストをブラウザに通さない（PAR）」\
> 「`code` を PKCE で縛る」ことで、\
> **そもそもレスポンスを改ざんしても意味が無い**状態を作った。\
> 追加の署名で守るより、攻撃面自体を消す方向に進んだ形である。
>
> 既存の FAPI 1.0 準拠システムでは現役の仕様なので、\
> 実装の理解としては引き続き必要になる。

## 参考

- Financial-grade API: JWT Secured Authorization Response Mode for OAuth 2.0 (JARM)\
  https://openid.net/specs/openid-financial-api-jarm.html

- FAPI : JWT Secured Authorization Response Mode for OAuth 2.0 (JARM) とは - r-weblife\
  https://ritou.hatenablog.com/entry/2018/09/21/143349

- OAuth 2.0 の認可レスポンスとリダイレクトに関する説明 - Qiita\
  https://qiita.com/TakahikoKawasaki/items/8567c80528da43c7e844

- RFC 9207 - OAuth 2.0 Authorization Server Issuer Identification\
  https://datatracker.ietf.org/doc/html/rfc9207

### 関連仕様

- [OAuth 2.0 Form Post Response Mode](MS_OAuth20FormPostResponseMode)
- [OAuth 2.0 Multiple Response Type Encoding Practices](MS_MultipleResponseType)
- [JWT Secured Authorization Request (JAR)](MS_JAR)
- [FAPI Part 2](MS_FAPIPart2)

---

Tags: 移行, IT国際標準, 認証基盤, クレームベース認証, OAuth
