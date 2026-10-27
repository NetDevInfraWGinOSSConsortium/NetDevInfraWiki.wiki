# OAuth2 / OIDC クライアント

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > OAuth2 / OIDC クライアント

## 概要

アプリケーションを OAuth2 / OpenID Connect のクライアント（RP）にして、外部の IdP（汎用認証サイトなど）でログインさせる。

- 認可コード・グラントを、Open 棟梁の部品（`OAuth2AndOIDCClient`、`IdToken`）で実装する。
- **認証が成功した後の処理は、通常のログインと同じ**（.NET 側の認証と、Open 棟梁のユーザ情報の両方を設定する）。
- OAuth2 / OIDC アーキテクチャ（Frontend、WebAPI、汎用認証サイト）でソリューションを組む際の、クライアント側の基本になる（[ソリューション提供のサポート](OTR_SolutionSupport)）。

## 詳細

### 認可コード・グラントの流れ

```
① 「外部ログイン」→ IdP の認可エンドポイントへリダイレクト
     client_id / response_type=code / scope / state / nonce / redirect_uri を付ける
② IdP で認証・同意
③ IdP が redirect_uri へ code と state を返す
④ state を検証する（CSRF 対策。必須）
⑤ code をトークンに交換する（GetAccessTokenByCodeAsync）
⑥ id_token を検証し、nonce を突き合わせる（IdToken.Verify）
⑦ 必要なら userinfo を取得する（GetUserInfoAsync）
⑧ .NET 側の認証＋ユーザ情報（MyUserInfo）を設定する（通常のログインと同じ）
```

### ① 認可エンドポイントへ

```csharp
// Web Forms：イベント処理の戻り値（遷移先 URL）として返す
protected string UOC_btnExtLogin_Click(FxEventArgs fxEventArgs)
{
    return CmnClientParams.SpRp_AuthRequestUri
        + "?client_id=" + OAuth2AndOIDCParams.ClientID
        + "&response_type=code"
        + "&scope=profile%20email%20openid"
        + "&state=" + this.State
        + "&nonce=" + this.Nonce
        + "&redirect_uri=" + CustomEncode.UrlEncode(CmnClientParams.SpRp_RedirectUri);
}
```

- `state` / `nonce` は推測できない乱数にする（`GetPassword.Base64UrlSecret` など。[共通部品](OTR_CommonParts)）。
- MVC では `Redirect(url)` を返す。

### ⑤〜⑦ トークンの取得と検証

```csharp
using Touryo.Infrastructure.Framework.Authentication;

if (state == this.State)   // ★ state の検証は省かない
{
    string response = await OAuth2AndOIDCClient.GetAccessTokenByCodeAsync(
        new Uri(CmnClientParams.SpRp_TokenRequestUri),
        OAuth2AndOIDCParams.ClientID, OAuth2AndOIDCParams.ClientSecret, "", code);

    Dictionary<string, string> dic =
        JsonConvert.DeserializeObject<Dictionary<string, string>>(response);

    string sub, nonce; JObject jobj;
    if (IdToken.Verify(dic["id_token"], dic["access_token"],
        code, state, out sub, out nonce, out jobj) && nonce == this.Nonce)
    {
        // 必要なら userinfo
        response = await OAuth2AndOIDCClient.GetUserInfoAsync(
            new Uri(CmnClientParams.SpRp_UserInfoUri), dic["access_token"]);

        // ⑧ sub をユーザ名としてログイン処理へ
    }
}
```

- **`state` の検証と `nonce` の突き合わせは省かない。**
- `sub`（OIDC の subject）がユーザ名になる。

### その他

- SAML2 のクライアント機能（`SAML2Client` / `SAML2Bindings`）もある。
- IdP 側（汎用認証サイト）は、[TOP](OTR_FrontPage) の「汎用認証サイト」（準備中）で扱う予定。

### コーディング・エージェントに任せる場合

- スキル `opentouryo-oauth2-client` と、ログイン処理の `opentouryo-auth` を使わせる。
- 認証まわりはセキュリティ上の影響が大きいので、`state` / `nonce` / `redirect_uri` の扱いを人がレビューする。

## 参考

- [OAuth 2.0](MS_OAuth20)
- [OpenID Connect](MS_OpenIDConnect)
- [ソリューション提供のサポート](OTR_SolutionSupport)
- [MultiPurposeAuthSite - GitHub](https://github.com/OpenTouryoProject/MultiPurposeAuthSite)

---

Tags: 再構築
