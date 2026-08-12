# FAPI Part 1 (Read Only API Security Profile)

- 戻る（[Financial API (FAPI)](MS_FAPI)）
  - FAPI Part 1 (Read Only API Security Profile)
  - [FAPI Part 2 (Read and Write API Security Profile)](MS_FAPIPart2)

## 概要

- [Financial API (FAPI)](MS_FAPI)の「Read Only API 用セキュリティ・プロファイル」
- 金融データへの**読み取り専用アクセス**に適した [OAuth](MS_OAuth)プロファイル
  - [OpenID Connect](MS_OpenIDConnect)（OIDC）を使用して顧客（ユーザ）を識別
  - トークンを使用して、エンドポイントから保護データを読取
  - エンドポイントは、[JSON](MS_JSON)データを提供する [REST](MS_REST) API

※ ドラフト 4 を参考にして作成。その後、ドラフト 6 を再度完読して加筆・修正。

> **補足（Part 1 と Part 2 の違い）**: 同じ FAPI でも要求水準が大きく違う。
>
> | | **Part 1（Read Only）** | [Part 2（Read & Write）](MS_FAPIPart2) |
> | --- | --- | --- |
> | 想定 | **参照系**（残高照会など） | **更新系**（送金など） |
> | ユーザー認証 | **LoA 2** | **LoA 3**（多要素） |
> | トークン | **Bearer（持参人切符）** | **記名式**（mTLS / DPoP） |
> | `response_type` | `code` | **`code id_token`**（Hybrid） |
> | 認可リクエストの署名 | 不要 | **必須**（JAR） |
> | 認可レスポンスの保護 | 不要 | **必須**（`s_hash` / JARM） |
>
> **「お金が動くかどうか」で要求が跳ね上がる**という設計になっている。\
> 参照系に Part 2 を課すのは過剰であり、\
> 更新系に Part 1 では不足、という切り分けである。

## 要約

### フロー

このプロファイルを簡単に説明すると、クライアントごと、以下のようになる。

#### Confidentialクライアント

- [Authorization Code](MS_OAuth)を使用して、
- ＋ Token エンドポイントにクライアント認証が必要（以下の何れかが必要）。
  - **JWT Client Assertion**（`client_secret_jwt` または `private_key_jwt`）
  - OAuth 2.0 Mutual TLS（`MS_OAuthMTLS.md`）

#### Publicクライアント

[OAuth PKCE](MS_OAuthPKCE) を使用する。

- 「ハッシュ関数」には、**`S256`** を使用する。
- 「アプリケーション間通信」には\
  **「Claimed Https Scheme URI Redirection」**を使用する\
  （[OAuth 2.0 for Native Apps](MS_OAuthForNativeApps)を参照）。

### 要件

#### 通信

- [SSL/TLS](MS_SSLTLS)（**TLS 1.2 以降**）
- `redirect_uri`（**完全一致**）

#### 認証

- **ユーザ**: [LoA 2](MS_LoA)
  - パスワードは 1024 以上の組み合わせがあること。
  - ID は公的な証明書を確認して作成する。
- **クライアント**: 追加のクライアント認証の実装が必要（何れか）
  - JWT Client Assertion（`client_secret_jwt` または `private_key_jwt`）
  - OAuth 2.0 Mutual TLS（`MS_OAuthMTLS.md`）

#### トークン種類

**Bearer Token（持参人切符）**（[トークン](MS_Token)を参照）

> **補足（Part 1 が Bearer で良い理由）**: 記名式トークンは実装負荷が高い。\
> Part 1 は**読み取り専用**なので、
>
> - トークンが漏れても**書き換えられない**
> - 被害は情報漏洩に限定される
>
> という前提で、Bearer を許容している。\
> 逆に Part 2（更新系）では「盗まれたトークンで送金される」ため、\
> 記名式が必須になる。**リスクに応じた要求水準**という設計思想が明確である。

## 役割

### Authorization Server

#### 認証・認可

- [LoA 2](MS_LoA)
- **認可画面が必要**（ここで `scope` の一覧を表示する）。

#### クライアント認証

| クライアント種別 | 要否 |
| --- | --- |
| Confidential | [Authorization Code](MS_OAuth)で**必要** |
| Public | [OAuth PKCE](MS_OAuthPKCE) (S256) では**不要** |

- 使用する鍵
  - OIDC の要件に準拠
  - **共通鍵**を使用する場合、`client_secret` の UTF-8 オクテットは\
    **128 ビット以上**が必要。
  - **公開鍵**を使用する場合、RSA は **2048 ビット以上**、\
    Elliptic Curve は **160 ビット以上**。

#### redirect_uri

- 事前登録が必要
- 認可リクエストに必須
- **完全一致**が必要
- **`https`** の URI スキーマであること。

#### codeとtoken

- **`code`**: 未使用であること（≒ 一度だけ有効にする）。
- **`token`**
  - `scope` のリストを含む
  - 有効時間は一度の利用に十分な、若しくは、非常に短い期間に限定
  - **最小 128 ビットの推測不可能な値**\
    （構造化アクセストークンを妨げるものではない）

#### 追加の機能

- Refresh token（[OAuth](MS_OAuth)）
- [OAuth 2.0 Token Revocation](MS_TokenRevocation)

### Client

- Confidential クライアントをサポートする。
- また、Public クライアントをサポートすべき。

#### Confidentialクライアント

- クライアント認証が必要。
- 暗号要件
  - RSA 暗号: 最小 **2048 ビット**の RSA 鍵
  - Elliptic Curve 暗号: 最小 **160 ビット**の楕円曲線キー
  - 対称鍵暗号: クライアントの秘密鍵が **128 ビット以上**

#### Publicクライアント

- クライアント認証は不要。
- この代替として、**S256 の [OAuth PKCE](MS_OAuthPKCE)** をサポート
  - **Authorization Server 毎に `redirect_uri` を変える**\
    （対応が一致しない場合は、この認証・認可プロセスを中止する）
  - 必要に応じて PKCE 中で ID トークンを取得する（併用可能）。
  - ただし「アプリケーション間通信」に要件がある。
    - **Private-Use URI Scheme Redirection はダメ**
    - **Loopback Interface Redirection もダメ**
    - **Claimed Https Scheme URI Redirection のみ利用可**
- [OAuth 2.0 for Native Apps](MS_OAuthForNativeApps)のベストプラクティスを遵守する。

> **補足（Claimed Https Scheme のみ許される理由）**: [OAuth 2.0 for Native Apps](MS_OAuthForNativeApps)で\
> 述べたとおり、3 方式には安全性の差がある。
>
> | 方式 | 弱点 | FAPI 1 |
> | --- | --- | --- |
> | Private-Use URI Scheme（`myapp://`） | **他アプリが同じスキームを登録できる**（上書き攻撃） | **不可** |
> | Loopback（`127.0.0.1`） | 同一端末の他プロセスが横取りしうる | **不可** |
> | **Claimed Https Scheme** | **OS がドメイン所有を検証**する | **可** |
>
> 金融水準では「アプリのなりすまし」を許容できないため、\
> **OS がドメイン所有権を検証する方式**だけが認められている。

### Resource Server

#### HTTP

- **リクエスト**
  - `Date` ヘッダ（サーバ日付を送信）
  - HTTP GET メソッドの使用をサポート
  - Client ≠ Resource Server の場合、必要に応じて [CORS](MS_CORS)をサポート
- **レスポンス**
  - UTF-8 でエンコード
  - `Content-Type: application/json; charset=UTF-8`
  - **`x-fapi-interaction-id` ヘッダ**
    - `iss` か、金融機関のルーティング番号
    - Request にある場合、Response にも設定。
    - Request にない場合、GUID を生成して設定。
    - **この id 値は、ログに出力する。**

> **補足（`x-fapi-interaction-id` は分散トレースの先取り）**: この\
> ヘッダは、**1 つの取引を Client / AS / RS の 3 者のログで\
> 突き合わせる**ための識別子である。
>
> 「どの取引で問題が起きたか」を組織を跨いで追跡できるため、\
> **障害調査と監査**で決定的に効く。\
> 現在の **W3C Trace Context（`traceparent` ヘッダ）** や\
> OpenTelemetry の相関 ID と同じ発想であり、\
> 金融 API がこれを早くから必須にしていた点は注目に値する。

#### Accessトークン

- **認証ヘッダを使用し、QueryString は使用しない。**
- 期限切れ、失効、スコープ等の検証を行う。
- [OAuth 2.0 Token Introspection](MS_TokenIntrospection)を併用可能。

## セキュリティに関する考慮事項

- Request オブジェクト（[JAR](MS_JAR)）を使用すべき場合、\
  [Part 2](MS_FAPIPart2)を使用する。
  - メッセージソース認証 / メッセージ整合性保護
  - メッセージの封じ込め（WWW ブラウザ・WWW ログからの漏洩）
- ISO / IEC 29100 のプライバシー原則に従う。

## 考察

### プロファイル

#### プロファイルの識別

Dynamic Client Registration（`MS_OIDCDynamicClientRegistration.md`）の\
メタデータを使用するのでは？と。

- 公式には以下の様に識別するらしい。
  - AuthZ: Client の Metadata 登録で伝える
  - Client: Client 自身は自身の Profile を解っている

#### 他のプロファイルの抑止

他のプロファイルで同じトークンが発行されるので、\
OAuth2 / OIDC 標準の Flow は拒否しないといけない？

- [OpenID Connect](MS_OpenIDConnect)のように、\
  「`scope="* openid *"`」などの識別方法が提供されていないため。
- プロファイルで定義された以外のトークン発行を抑止する。

> **補足（この論点は FAPI 2.0 で整理された）**: 「同じ Authorization Server が\
> FAPI 準拠のフローと標準の緩いフローを両方受け付けると、\
> **緩い方を通せば保護を迂回できる**」というのは的確な指摘である。
>
> FAPI 2.0 では、
>
> - **クライアントごとに適用プロファイルを固定**する
> - **クライアント メタデータで宣言**する（`require_pushed_authorization_requests` 等）
>
> という形で、サーバー側が強制する設計になっている。\
> 「Client が自主的に守る」のではなく\
> 「**サーバーが緩いフローを拒否する**」ことが要点である。

## 参考

- Financial Services – Financial API - Part 1: Read-Only API Security Profile\
  https://openid.net/specs/openid-financial-api-part-1.html

- Financial API 実装の技術課題 - Qiita\
  https://qiita.com/TakahikoKawasaki/items/48a9d22205f77db59726

### 関連仕様

- [FAPI Part 2 (Read and Write API Security Profile)](MS_FAPIPart2)
- JWT bearer token authorization グラント種別（`MS_JWTBearerGrant.md`）
- OAuth 2.0 Mutual TLS（`MS_OAuthMTLS.md`）

---

Tags: 移行, IT国際標準, 認証基盤, クレームベース認証, OAuth
