# OAuth 2.0 Threat Model and Security Considerations

- 戻る（[OAuth 2.0 セキュリティ関連トピック](MS_OAuthSecurityTopics)）
  - OAuth 2.0 Threat Model and Security Considerations
  - [OAuth 2.0 Security Best Current Practice](MS_OAuthSecurityBCP)
  - [OAuth 2.0 Threat Model (Implicit Flow)](MS_OAuthThreatModelImplicitFlow)

## 概要

OAuth 2.0 の脅威モデルとセキュリティ考慮事項 (RFC 6819)

- OAuth 2.0 の実装にあたり、脅威モデルとセキュリティ考慮事項を列挙
- セクション４以降からの内容で、[OAuth](MS_OAuth) 2.0 の前提は飛ばしている。

> **補足（RFC 6819 と Security BCP の関係）**: RFC 6819（2013 年）は\
> **OAuth 2.0 公開当時の脅威を網羅的に洗い出した文書**である。\
> その後に見つかった攻撃（ミックスアップ、コード注入など）と\
> 現在の推奨事項は、後継の\
> 「[OAuth 2.0 Security Best Current Practice](MS_OAuthSecurityBCP)」\
> （RFC 9700）にまとめられている。\
> 本ページは「何が脅威か」の分類、Security BCP は「今どうすべきか」を\
> 押さえる、という読み分けになる。

## 脅威モデル

OAuth 2.0 の包括的なグループ化された脅威モデル。

### Role毎の脅威モデル

[OAuth 2.0 Threat Model (Role)](MS_OAuthThreatModelRole)

### Flow毎の脅威モデル

[OAuth 2.0 Threat Model (Flow)](MS_OAuthThreatModelFlow)

### Access毎の脅威モデル

[OAuth 2.0 Threat Model (Access)](MS_OAuthThreatModelAccess)

> **移行メモ（アンカーの重複）**: 元ページでは「Flow 毎」と「Access 毎」の\
> 見出しに**同じアンカー ID** が振られていた（PukiWiki 側の記述ミス）。\
> 移行先では見出しの文字列がそのままアンカーになるため影響はないが、\
> 区別が付くよう見出しに対象を補った。

## セキュリティ考慮事項

脅威を緩和するために推奨される対策。

### General のセキュリティ考慮事項

[OAuth 2.0 Security Considerations (General)](MS_OAuthSecurityConsiderationsGeneral)

### Role毎のセキュリティ考慮事項

[OAuth 2.0 Security Considerations (Role)](MS_OAuthSecurityConsiderationsRole)

## ざっくり

### 対策

#### 漏洩対策

- SSL/TLS（サーバ証明）を利用する。\
  （[OAuth 2.0 Security Considerations (General)](MS_OAuthSecurityConsiderationsGeneral)を参照）
- 正規の Client へ発行されたトークンの漏洩に注意。
  - code（state）：code 置換攻撃が可能。
  - access_token：access_token を利用可能。

#### エンドポイント防御

- `state` を付与・検証する。
- `redirect_uri` 検証を行う。
- クライアント認証を行う。

#### トークン堅牢化

- トークン
  - refresh_token
  - access_token
  - code
  - , etc.

- 低いエントロピーの値を使用しない。

- バインドする。
  - Client（aud: client_id）
  - Resource Owner（sub: sub）
  - Resource Server（aud: client_id or Endpoint）

- access_token を [JWT](MS_JWT) 化する。

> **補足（「バインドする」の狙い）**: トークンに `aud` / `sub` を入れて\
> **「誰が・誰に向けて・誰の権限で」発行されたか**を刻んでおくと、\
> 盗まれたトークンや取り違えたトークンを受け取った側が拒否できる。\
> 上の 3 つのバインドは、\
> [OAuth 2.0 Threat Model (Implicit Flow)](MS_OAuthThreatModelImplicitFlow) の\
> 「access_token 置換による OAuth ログイン」への直接の対策になっている。\
> なお `aud` に Resource Server を指定する仕組みは、後に\
> [Resource Indicators for OAuth 2.0](MS_ResourceIndicators) として\
> 標準化された。

#### トークン検証

- （[JWT](MS_JWT) 化した場合、）Client、Resource Server でも、

  - 署名検証する。

  - クレームセット検証する。
    - iss（issuer）\
      `iss` は署名検証があるので偽装困難
    - aud（client_id）\
      Resource Server でも `aud` によるクライアント検証を行う。
    - sub（ユーザ ID）\
      ユーザへの明示に加え、\
      Client、Resource Server で認証済みリクエストで `sub` 検証するなど。

- [Authorization Server を用いた access_token 検証](MS_TokenIntrospection)
  - 署名検証する。

  - クレームセット検証する。
    - iss（issuer）
    - aud（client_id）
    - sub（ユーザ ID）
    - jti（[無効化](MS_TokenRevocation)状況）

  - クレームセットを JSON で返却\
    Client、Resource Server で検証を容易にする。

#### ユーザの教育

- 偽造サーバの識別
- 組み込みブラウザに注意

（組み込みブラウザについては\
「[OAuth 2.0 for Native Apps](MS_OAuthForNativeApps)」「[AppAuth](MS_AppAuth)」を参照）

### 注意

#### オープン・リダイレクタ

- 完全な `redirect_uri` の事前登録と検証
- スターターとアクセストークン・リクエストでの `redirect_uri` の要求

#### 自動再認証、認可画面非表示

- 悪意のあるクライアントと組み合わさる。
- その際の `scope` など注意が必要。

#### クライアント登録機能

- 悪意のあるクライアントが容易に登録可能。
- 悪意のあるクライアント対策の実装が必要。

（[OpenID Connect - Dynamic Client Registration](MS_OIDCDynamicClientRegistration)の\
初期アクセス トークンの節を参照）

#### パブリック・クライアント

ネイティブアプリや JS アプリのように secret を秘匿に保てないタイプ。

- サーバより脅威が多い。
  - 盗難
  - リエンジ
  - ストレージ
  - ウィルス
  - 脆弱性

- JS アプリ（SPA）の場合は、\
  [Implicit Flow](MS_OAuthThreatModelImplicitFlow)を使用する。

- ネイティブの場合は、\
  [OAuth PKCE](MS_OAuthPKCE)を利用する。

> **移行メモ（現在は逆）**: 「JS アプリ（SPA）の場合は Implicit Flow を使用する」は\
> **RFC 6819 当時（2013 年）の前提**である。\
> その後 Implicit Flow は\
> [OAuth 2.0 Security Best Current Practice](MS_OAuthSecurityBCP) と\
> [OAuth 2.1](MS_OAuth21) で**廃止**され、\
> 現在は SPA でも**ネイティブと同じく Authorization Code ＋\
> [PKCE](MS_OAuthPKCE)** を使うのが正しい。\
> 元ページの記述は当時の記録として残す。\
> 詳しくは「[OAuth 2.0 for Browser-Based Apps](MS_OAuthForBrowserBasedApps)」を参照。

## 参考

- RFC 6819 - OAuth 2.0 Threat Model and Security Considerations\
  https://tools.ietf.org/html/rfc6819

- OAuth 2.0 Threat Model and Security Considerations\
  http://openid-foundation-japan.github.io/rfc6819.ja.html

- 本 Wiki 内
  - [OAuth 2.0 セキュリティ関連トピック](MS_OAuthSecurityTopics)
  - [OAuth 2.0 Security Best Current Practice](MS_OAuthSecurityBCP)
  - [OAuth 2.0 Threat Model (Implicit Flow)](MS_OAuthThreatModelImplicitFlow)
  - [OAuth PKCE](MS_OAuthPKCE)

---

Tags: IT国際標準, 認証基盤, クレームベース認証, OAuth
