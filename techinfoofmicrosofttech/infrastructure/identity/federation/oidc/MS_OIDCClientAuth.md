# OpenID Connect - クライアント認証

- 戻る（[OpenID Connect](MS_OpenIDConnect)）
  - OpenID Connect - クライアント認証
  - [OpenID Connect - 暗号関連](MS_OIDCCrypto)
  - [OpenID Connect - ユーザー属性クレーム関連](MS_OIDCUserInfoClaims)
  - [OpenID Connect - Discovery](MS_OIDCDiscovery)
  - [OpenID Connect - Dynamic Client Registration](MS_OIDCDynamicClientRegistration)

## 概要

Final を参照して記述。

- [OAuth](MS_OAuth) 2.0 では\
  「クライアントは 1 回のリクエストにおいて二つ以上の認証方式を利用してはならない (MUST NOT).」\
  と言われている。

- [Registration](MS_OIDCDynamicClientRegistration) の際、\
  Token エンドポイントにアクセスする際のクライアント認証方法を登録可能。

## 詳細

### 認証方法

以下の名称は、[Discovery](MS_OIDCDiscovery) で使用される値で、なにかのパラメタ値では無い。

> **補足（一覧）**: 以下の 5 つは、\
> **クライアント自身が誰であるかをどう示すか**の選択肢である。\
> 下に行くほど、秘密の値をネットワークに流さない方向に強くなる。
>
> | 方式 | 何を送るか | 秘密の値が回線に乗るか |
> | --- | --- | --- |
> | `none` | 何も送らない | — |
> | `client_secret_basic` | client_id ＋ client_secret（Authorization ヘッダ） | 乗る |
> | `client_secret_post` | client_id ＋ client_secret（ボディ） | 乗る |
> | `client_secret_jwt` | client_secret を鍵にした MAC 署名付き JWT | 乗らない |
> | `private_key_jwt` | 秘密鍵で署名した JWT | 乗らない |
>
> [FAPI](MS_FAPI) のような高セキュリティ プロファイルでは、\
> `private_key_jwt`（または mTLS）が要求される。

#### none

以下のケースで Token エンドポイントでの認証を行わない場合。

- Implicit Flow
- Public クライアント
- およびその他の何らかの認証手段を用いる場合

#### client_secret_basic（既定値）

- [OAuth](MS_OAuth) 2.0 の慣例（ただし、仕様に明記はない）
- Client Credential（`client_id` と `client_secret`）を HTTP Basic 認証スキーマで送信する。

#### client_secret_post

- [OAuth](MS_OAuth) 2.0 のオプション\
  （[OIDC Core, 9. Client Authentication](https://openid.net/specs/openid-connect-core-1_0.html)）
- Client Credential（`client_id` と `client_secret`）をリクエスト・ボディに含めて送信する。

#### client_secret_jwt

- [後述](#jwtの共通項)に従い、HS256 などの\
  （[メッセージ認証符号（MAC）](MS_EncryptionAlgorithms)）アルゴリズムを使用する。
- [HMAC は, client_secret の UTF-8 オクテットを共通鍵として利用](MS_OIDCCrypto)

#### private_key_jwt

- [後述](#jwtの共通項)に従い、RS256 などの\
  （[デジタル署名](MS_EncryptionAlgorithms)）アルゴリズムを使用する。
- [RSA および ECDSA の、署名用の公開鍵を利用](MS_OIDCCrypto)

### JWTの共通項

#### JWT Bearer Token Flow的

[JWT bearer token authorization グラント種別](MS_JWTBearerGrant)の

- 「Self-Issued Assertion」の
- 「クライアント認証あり（サーバ信頼セキュリティ モデル）」

のユースケースに相当する。

#### クレーム

こちらも、上記の「[JWT Bearer Token Flow](#jwt-bearer-token-flow的)」のユースケース的。

| # | 要件 | クレーム | 値 |
| --- | --- | --- | --- |
| 1 | REQUIRED | iss | client_id |
| 2 | 〃 | sub | 〃 |
| 3 | 〃 | aud | Token Endpoint URL |
| 4 | 〃 | jti | [JWTクレームセット](MS_JWT)参照 |
| 5 | 〃 | exp | 〃 |
| 6 | OPTIONAL | iat | 〃 |

> **補足（`iss` も `sub` も client_id）**: 表の 1・2 のとおり、\
> この JWT は**クライアントが自分自身について発行する**ものなので、\
> 発行者（`iss`）と主体（`sub`）がどちらも `client_id` になる。\
> `aud` を **Token エンドポイントの URL** にするのは、\
> 別のエンドポイント宛の JWT を使い回されないようにするためで、\
> `jti` ＋ `exp` は同じ JWT の再利用（リプレイ）を防ぐために使う。

> **移行メモ（表の体裁）**: 元ページの表はセル結合（`|~|`）で\
> 縦方向の繰り返しを表していたが、GitHub の Markdown は\
> セル結合に対応していないため `〃` に置き換えた。

#### 送信方法

こちらも、上記の「[JWT Bearer Token Flow](#jwt-bearer-token-flow的)」のユースケース的。

- `client_assertion` パラメタ\
  前述の、署名暗号化された [JWT](MS_JWT)（[JWS](MS_JWS), [JWE](MS_JWE)）を使用する。

- `client_assertion_type` パラメタ:\
  `urn:ietf:params:oauth:client-assertion-type:jwt-bearer`

## 参考

- Final: OpenID Connect Core 1.0 incorporating errata set 1 > 9.  Client Authentication\
  https://openid-foundation-japan.github.io/openid-connect-core-1_0.ja.html#ClientAuthentication

- OAuth 2.0 クライアント認証 - Qiita\
  https://qiita.com/TakahikoKawasaki/items/63ed4a9d8d6e5109e401

### 本 Wiki 内

- [OpenID Connect](MS_OpenIDConnect)
- [OpenID Connect - 暗号関連](MS_OIDCCrypto)
- [OpenID Connect - Discovery](MS_OIDCDiscovery)
- [OpenID Connect - Dynamic Client Registration](MS_OIDCDynamicClientRegistration)
- [暗号化アルゴリズム](MS_EncryptionAlgorithms)

---

Tags: IT国際標準, 認証基盤, クレームベース認証, OAuth
