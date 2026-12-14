# ASP.NET IdentityのOIDCによるSTS実装

- 戻る（[ASP.NET IdentityのOAuth2によるSTS実装](MS_ASPNETIdentitySTSOAuth2)）
  - ASP.NET IdentityのOIDCによるSTS実装
  - [ASP.NET IdentityのOAuth2拡張によるSTS実装](MS_ASPNETIdentitySTSOAuth2Ext)
  - [ASP.NET IdentityによるSTS実装](MS_ASPNETIdentitySTS)

## 概要

[ASP.NET Identity](MS_ASPNETIdentity)の、[OpenID Connect](MS_OpenIDOAuth)による\
セキュアトークンサービス（STS）の Endpoint 追加実装。

## 詳細

- Open棟梁の汎用認証サイト（`https://opentouryo.osscons.jp/index.php?%E6%B1%8E%E7%94%A8%E8%AA%8D%E8%A8%BC%E3%82%B5%E3%82%A4%E3%83%88%EF%BC%88Multi-purpose%20Authentication%20Site%EF%BC%89`）\
  では、[ASP.NET Identity（Identity 2.0）](MS_ASPNETIdentity)（net45）を使用している。

- `OAuthAuthorizationServerMiddleware` は\
  [OAuth](MS_OpenIDOAuth) 2.0 基本 4 フローのみのサポートだった。

- HTTP モジュールによる書換や拡張エンドポイントなどを使用して、\
  [OpenID Connect](MS_OpenIDOAuth) を一部サポートした。

- 将来的には、

  - [ASP.NET Identity（Identity 2.0）](MS_ASPNETIdentity)（net45）の\
    既定のエンドポイントを破棄して拡張エンドポイントを実装するか、

  - [ASP.NET Core Identity（Identity 3.0）](MS_ASPNETCoreIdentity)（netcoreapp）＋\
    [ASP.NET Identity の Community STS](MS_ASPNETIdentityCommunitySTS)を利用するか、

  > 検討を行う予定。

> **補足（OIDC 化に必要になるもの）**: [OAuth](MS_OpenIDOAuth) 2.0 の\
> 認可サーバを OpenID Connect の OP にするには、\
> 少なくとも次を追加する必要がある。\
> 「HTTP モジュールによる書換」で対応が難しいのは、\
> 大半が**新しいエンドポイント**だからである。
>
> | 追加要素 | 内容 |
> | --- | --- |
> | **ID トークン** | ユーザ認証の結果を表す [JWS](MS_JWS)。`iss` / `sub` / `aud` / `exp` / `iat` / `nonce` が必須 |
> | `nonce` | リプレイ防止。認可要求で受け取り、ID トークンに載せて返す |
> | **UserInfo エンドポイント** | 属性クレームを返す |
> | **Discovery** | `/.well-known/openid-configuration` |
> | **`jwks_uri`** | ID トークンの署名検証用公開鍵（[JWK](MS_JWK) Set） |
> | `scope=openid` | これがある要求だけが OIDC として扱われる |
>
> 特に **ID トークンの署名鍵の運用**（生成・保管・ローテーション・\
> `jwks_uri` での公開）が、自前実装で最も重くなる部分である\
> （[JWK](MS_JWK)を参照）。
>
> なお、**アクセス トークンと ID トークンを混同しない**こと。
>
> | | 宛先（`aud`） | 用途 |
> | --- | --- | --- |
> | **ID トークン** | **クライアント** | 「誰がログインしたか」をクライアントに伝える |
> | **アクセス トークン** | **リソース サーバ（API）** | API を叩く権限 |
>
> ID トークンを API の認可に使う実装が散見されるが、**誤り**である。

## 参考

- [ASP.NET IdentityのOAuth2拡張によるSTS実装](MS_ASPNETIdentitySTSOAuth2Ext)
- [ASP.NET Identity の Community STS](MS_ASPNETIdentityCommunitySTS)
- [OpenID / OAuth / OpenID Connect](MS_OpenIDOAuth)

---

Tags: 移行, .NET開発, ASP.NET, ASP.NET MVC, ASP.NET Identity, OAuth, 認証基盤, セキュリティ
