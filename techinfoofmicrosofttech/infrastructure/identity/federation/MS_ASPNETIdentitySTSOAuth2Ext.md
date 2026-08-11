# ASP.NET IdentityのOAuth2拡張によるSTS実装

- 戻る（[ASP.NET IdentityによるSTS実装](MS_ASPNETIdentitySTS)）
  - ASP.NET IdentityのOAuth2拡張によるSTS実装
  - [ASP.NET IdentityのOAuth2によるSTS実装](MS_ASPNETIdentitySTSOAuth2)
  - [ASP.NET IdentityのOIDCによるSTS実装](MS_ASPNETIdentitySTSOIDC)

## 概要

[ASP.NET Identity](MS_ASPNETIdentity)の、\
OAuth 2.0 拡張（`MS_OAuth20Extensions.md`）による\
セキュアトークンサービス（STS）の Endpoint 追加実装。

> **移行メモ**: 元ページの概要は\
> 「[OpenID Connect](MS_OpenIDOAuth) によるセキュアトークンサービス」と\
> なっていたが、それは
> [ASP.NET IdentityのOIDCによるSTS実装](MS_ASPNETIdentitySTSOIDC)の内容である。\
> 本ページの主題は **OAuth 2.0 拡張**であるため、そのように改めた\
> （元ページ側の書き間違いと判断した）。

## 詳細

- Open棟梁の[汎用認証サイト](https://opentouryo.osscons.jp/index.php?%E6%B1%8E%E7%94%A8%E8%AA%8D%E8%A8%BC%E3%82%B5%E3%82%A4%E3%83%88%EF%BC%88Multi-purpose%20Authentication%20Site%EF%BC%89)\
  では、[ASP.NET Identity（Identity 2.0）](MS_ASPNETIdentity)（net45）を使用している。

- `OAuthAuthorizationServerMiddleware` は\
  [OAuth](MS_OpenIDOAuth) 2.0 基本 4 フローのみのサポートだった。

- HTTP モジュールによる書換や拡張エンドポイントなどを使用して、\
  OAuth 2.0 拡張（`MS_OAuth20Extensions.md`）を一部サポートした。

- 将来的には、

  - [ASP.NET Identity（Identity 2.0）](MS_ASPNETIdentity)（net45）の\
    既定のエンドポイントを破棄して拡張エンドポイントを実装するか、

  - [ASP.NET Core Identity（Identity 3.0）](MS_ASPNETCoreIdentity)（netcoreapp）＋\
    [ASP.NET Identity の Community STS](MS_ASPNETIdentityCommunitySTS)を利用するか、

  > 検討を行う予定。

> **補足（「一部サポートした」拡張の中身）**: [OAuth](MS_OpenIDOAuth) 2.0 の\
> 「拡張」と呼ばれるものは多岐にわたる。\
> 実装が必要になりやすいのは次のあたりである。
>
> | 拡張 | RFC | 内容 |
> | --- | --- | --- |
> | **PKCE** | RFC 7636 | 認可コード横取りの防止。**現在は必須** |
> | Token Introspection | RFC 7662 | トークンの有効性を問い合わせる |
> | Token Revocation | RFC 7009 | トークンを失効させる |
> | JWT Bearer Grant | RFC 7523 | [JWT](MS_JWT) をクライアント認証・グラントに使う |
> | Device Authorization Grant | RFC 8628 | 入力手段の乏しい機器向け |
> | JAR / JARM | RFC 9101 ほか | 要求・応答を [JWS](MS_JWS) で保護する |
> | DPoP | RFC 9449 | 送信者制約トークン（Bearer からの脱却） |
>
> `OAuthAuthorizationServerMiddleware` は\
> **これらをまったく想定していない**（RFC 6749 の基本形のみ）。\
> そのため「HTTP モジュールによる書換」という\
> 力技（本ページで言う「魔改造」）が必要になった、という背景がある。

> **補足（HTTP モジュールによる書換の危うさ）**: パイプラインの外側で\
> レスポンスを書き換える手法は、次の理由で保守性が低い。
>
> - ミドルウェアの内部実装に依存するため、更新で壊れる
> - **署名・暗号化された値には手を出せない**
> - デバッグが困難（どこで書き換わったか追いにくい）
>
> 本ページの「将来的には…検討を行う予定」という判断は妥当であり、\
> 実際に汎用認証サイトは**スクラッチ実装**の道を選んでいる\
> （[ASP.NET Identity の Community STS](MS_ASPNETIdentityCommunitySTS)を参照）。

## 参考

- [ASP.NET IdentityのOIDCによるSTS実装](MS_ASPNETIdentitySTSOIDC)
- [ASP.NET Identity の Community STS](MS_ASPNETIdentityCommunitySTS)

---

Tags: 移行, .NET開発, ASP.NET, ASP.NET MVC, ASP.NET Identity, OAuth, 認証基盤, セキュリティ
