# OAuth 2.0 Token Binding

- 戻る
  - [Token Binding](MS_TokenBinding)
  - [FAPI Part 2 (Read and Write API Security Profile)](MS_FAPIPart2)
  - [OAuth 2.0 拡張](MS_OAuth20Extensions)

## 概要

以下の Token に「[Token Binding](MS_TokenBinding)」を適用できる。

- access_token
- refresh_token
- code（Authorization Code）
- JWT Authorization Grant
- JWT Client Authentication

## 詳細

- 基礎となるコアの [Token Binding](MS_TokenBinding) 仕様が\
  よりよくサポートされるまで、実用的な実装は実行不可能だった。

- この代替として\
  「[Mutual TLS (MTLS)](MS_OAuthMTLS)」がある。としていたが、\
  コア仕様とともに廃止となった。

> **補足（何が起きたか）**: Token Binding は\
> **TLS のコネクションに鍵を結び付け、その鍵でトークンを縛る**という構想で、\
> 傍受したトークンを別のコネクションで使い回せなくする狙いがあった。\
> しかし **ブラウザ側の実装が撤回**され（Chrome は 2018 年に実装を削除、\
> Edge も Chromium 化で追随）、TLS レイヤに依存する前提が崩れた。\
> IETF の OAuth Token Binding ドラフト（本ページの仕様）も\
> Working Group から取り下げられ、RFC には至っていない。

> **補足（後継は mTLS と DPoP）**: 「トークンを持ち主に縛る」\
> （Proof of Possession）という目的自体は生きており、現在は\
> 次の 2 つが標準として使われている。
>
> - **[OAuth 2.0 Mutual TLS](MS_OAuthMTLS)（RFC 8705）**\
>   クライアント証明書のハッシュをアクセストークンに埋め込む。\
>   TLS 層を使うため、[FAPI](MS_FAPI) のような\
>   閉じた高セキュリティ環境向け。
> - **[OAuth2.0 DPoP](MS_OAuthDPoP)（RFC 9449）**\
>   アプリケーション層で署名付きの証明ヘッダを付ける。\
>   TLS 終端の構成に依存しないため、\
>   [SPA](MS_SinglePageApplication) やモバイルでも使える。
>
> 位置づけの整理は\
> 「[OAuth2.0 Proof of Possession](MS_OAuthPoP)」を参照。

## 参考

- Token Binding について - 株式会社レピダム\
  https://lepidum.co.jp/blog/2016-12-20/tokbind/

- draft-ietf-oauth-token-binding-xx - OAuth 2.0 Token Binding\
  https://tools.ietf.org/html/draft-ietf-oauth-token-binding

- 本 Wiki 内
  - [Token Binding](MS_TokenBinding)
  - [OAuth2.0 Proof of Possession](MS_OAuthPoP)
  - [OAuth 2.0 Mutual TLS](MS_OAuthMTLS) / [OAuth2.0 DPoP](MS_OAuthDPoP)
  - [FAPI Part 2 (Read and Write API Security Profile)](MS_FAPIPart2)

---

Tags: IT国際標準, 認証基盤, クレームベース認証, OAuth
