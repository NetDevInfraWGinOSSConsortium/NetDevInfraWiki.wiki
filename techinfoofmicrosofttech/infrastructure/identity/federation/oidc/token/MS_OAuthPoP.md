# OAuth2.0 Proof of Possession

- 戻る（[OAuth 2.0 拡張](MS_OAuth20Extensions)、[Financial API (FAPI)](MS_FAPI)）
  - OAuth2.0 Proof of Possession
  - [OAuth2.0 mTLS](MS_OAuthMTLS)（最初の派生）
  - [Token Binding](MS_TokenBinding)（廃止の傾向）
  - [OAuth2.0 DPoP](MS_OAuthDPoP)

## 概要

[FAPI](MS_FAPI)に要求された、[記名式切符](MS_Token)にあたる\
[OAuth Token](MS_OAuth20Tokens)の作り方を記述する最初の文書。

> **補足（持参人切符と記名式切符）**: 通常の Bearer Token は\
> **「持っている人なら誰でも使える切符」** である。\
> これに対し PoP（Proof of Possession）は、\
> **鍵の所有を証明できる者だけが使える「記名式切符」** にする、という考え方である。\
> 盗まれても鍵がなければ使えないため、\
> トークン漏洩そのものが致命傷にならなくなる。\
> 詳しくは「[トークン](MS_Token)」を参照。

### 目的

意図しない Client からのリソースに対するリクエストを拒否する。

### 仕組

クライアント認証により、

- 誰が（どの Authorization Server が）
- 誰に（どの Client に対して）

発行した Access Token なのかを確認できる。

## 詳細

- Proof of Possession（所有権証明）のため
  - クライアント認証を行い
  - Access Token を [JWT](MS_JWT) アサーションで発行する。

- 以下（[OAuth2.0 mTLS](MS_OAuthMTLS)（RFC 8705）の直接の前身）に対応するように書かれた。\
  https://tools.ietf.org/html/draft-campbell-oauth-tls-client-auth-00

### OAuth2.0 mTLS

（最初の派生）

[OAuth2.0 mTLS](MS_OAuthMTLS)の前身（RFC 8705）に対応するように書かれたので、\
コチラが最初の派生と言える。TLS 依存でインフラ構築が必要。

### Token Binding

（廃止の傾向）

[OAuth2.0 mTLS](MS_OAuthMTLS)と同じ TLS 依存だが、\
コチラはブラウザが対応しインフラ構築不要の予定だったがブラウザ対応が頓挫し廃止

### OAuth2.0 DPoP

TLS に依存せず、アプリケーション・レイヤで処理可能にした仕様。\
フロントエンドから使用可能なプラットフォーム上の\
[公開鍵・暗号化アルゴリズム](MS_EncryptionAlgorithms)を使用する。

> **補足（3 つの派生の整理）**: 本ページが挙げる 3 つは、\
> **「鍵をどの層で持つか」** で分かれている。
>
> | 仕様 | 鍵の層 | 現況 |
> | --- | --- | --- |
> | [mTLS](MS_OAuthMTLS) | TLS（クライアント証明書） | **RFC 8705**。FAPI で採用され現役 |
> | [Token Binding](MS_TokenBinding) | TLS（ブラウザが自動生成） | ブラウザ実装が頓挫し**事実上廃止** |
> | [DPoP](MS_OAuthDPoP) | アプリケーション（JS の鍵） | **RFC 9449**。SPA 向けの主流 |
>
> mTLS は証明書の配布・更新というインフラ運用が要る代わりに堅い。\
> DPoP はブラウザ内で鍵を作れるため導入が容易だが、\
> XSS で鍵ごと悪用される余地が残る。

> **補足（PoP アーキテクチャ自体は RFC にならなかった）**: 参考にある\
> `draft-ietf-oauth-pop-architecture` は**アーキテクチャ文書として\
> RFC 化されないまま終了**し、実装可能な仕様として結実したのが\
> 上表の mTLS と DPoP である。\
> 本ページが「最初の文書」と位置づけているのは、この経緯による。

## 参考

### IETF

- draft-ietf-oauth-pop-architecture-nn\
  OAuth 2.0 Proof-of-Possession (PoP) Security Architecture\
  https://tools.ietf.org/html/draft-ietf-oauth-pop-architecture
  - The OAuth 2.0 Authorization Framework: JWT Pop Token Usage\
    https://xml2rfc.tools.ietf.org/cgi-bin/xml2rfc.cgi?Submit=Submit&format=ascii&mode=html&type=ascii&url=https://bitbucket.org/Nat/oauth-rjwtprof/raw/tip/draft-sakimura-oauth-jpop.xml

### その他

- OAuth2.0  Proof of Possession についてまとめてみた - hiyosi's blog\
  https://hiyosi.tumblr.com/post/121441878998/oauth20-proof-of-possession-%E3%81%AB%E3%81%A4%E3%81%84%E3%81%A6%E3%81%BE%E3%81%A8%E3%82%81%E3%81%A6%E3%81%BF%E3%81%9F

### 本 Wiki 内

- [OAuth 2.0 拡張](MS_OAuth20Extensions)
- [OAuth2.0 mTLS](MS_OAuthMTLS)
- [OAuth2.0 DPoP](MS_OAuthDPoP)
- [Token Binding](MS_TokenBinding)
- [Financial API (FAPI)](MS_FAPI)

---

Tags: IT国際標準, 認証基盤, クレームベース認証, OAuth
