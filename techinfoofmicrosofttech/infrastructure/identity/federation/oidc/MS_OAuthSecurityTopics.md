# OAuth 2.0 セキュリティ関連トピック

- 戻る（[OAuth 2.0](MS_OAuth20)）
  - OAuth 2.0 セキュリティ関連トピック
  - [OAuth 2.0 拡張](MS_OAuth20Extensions)
  - [OAuth 2.0 for Native Apps](MS_OAuthForNativeApps)
  - [OAuth 2.0 for Browser-Based Apps](MS_OAuthForBrowserBasedApps)

## 概要

セキュリティに関する考察と、考慮点。

## 詳細

### 基礎

#### 脅威モデルとセキュリティ考慮事項

[OAuth 2.0 Threat Model and Security Considerations](MS_OAuthThreatModel)

#### 基礎の参考

- slideshare.net

  - 今更聞けないOAuth2.0 - セキュリティ対策\
    http://www.slideshare.net/ph1ph2sa25/oauth20-46144252/54

  - OAuth 2.0の概要とセキュリティ\
    http://www.slideshare.net/charlier-shoe/oauth-20-29540466

- デジタルID最新動向（2） - ＠IT
  - 「OAuth 2.0」の基本動作を知る\
    http://www.atmarkit.co.jp/ait/articles/1708/31/news124.html
  - 図解：OAuth 2.0に潜む「5つの脆弱性」と解決法\
    http://www.atmarkit.co.jp/ait/articles/1710/24/news011.html

- 第3回　Webセキュリティのおさらい\
  その3 CSRF・オープンリダイレクト・クリックジャッキング：\
  JavaScriptセキュリティの基礎知識｜gihyo.jp … 技術評論社
  - http://gihyo.jp/dev/serial/01/javascript-security/0003?page=1
  - http://gihyo.jp/dev/serial/01/javascript-security/0003?page=2

- HTTPS でも Full URL が漏れる？OAuth の Code も漏れるんじゃね？？\
  http://oauth.jp/blog/2016/07/27/https-full-url-leaks/

### 認証に使用する

#### 認証に使用する場合の問題点

認証ではなく認可のためのプロトコル（権限委譲プロトコル）である。\
OAuth 2.0 の仕様を熟読しても OAuth 2.0 を認証に使用しても問題ないように見える。

以下の Blog を参照して、

- 認可のためのプロトコルの OAuth が認証に使えることの説明 | ありえるえりあ\
  http://dev.ariel-networks.com/wp/archives/258

  - 「OAuth が権限委譲(認可伝達)プロトコルなのは事実です。\
    ・・・権限委譲プロトコルのひとつの利用方法に過ぎないからです。」

  - 「権限委譲プロトコル OAuth で、事実上、認証伝達ができる。」

の部分を見ると、全権限の認可は ≒ 認証で、\
OAuth 2.0 による認証も、OAuth 2.0 の一利用方法と捉えることができる。

従って、「OAuth 2.0 は認証で使用できる。」と考える。\
ただし、「OAuth 2.0 には以下の問題がある。」と考える。

- Open な仕掛けで、インターネット上の野良 Client、Resource Owner から攻撃され得る。
- また、Authorization Server に脆弱性があった場合、攻撃対象になり得る。
- さらに、Client の作り次第で、Access Token が露見し得る。

このため、これらの問題がある状態で、OAuth 2.0 を認証に使用すると、

> 「Resource Server で公開しているリソースへのアクセスを認可する。」

という限られた権限より、（システムにログインできるということは）大きい権限を\
委譲することになるので、\
この発言の背景では、「認可に比べ、認証に使用した場合、リスクが大きい。」という\
問題が懸念されている。

> **補足（認証に必要なものが仕様に無い）**: 上記に加えて実務上より重い問題は、\
> **Access Token には「誰が・いつ認証されたか」が書かれていない**ことである。\
> Access Token を受け取れたことをもってログインさせると、
>
> - 別のクライアント向けに発行されたトークンを持ち込まれても気付けない\
>   （Token Substitution / 混同攻撃）
> - トークンが盗まれた場合、そのまま「その人」としてログインされる
>
> という穴が残る。\
> [OpenID Connect](MS_OpenIDConnect) が\
> **`aud`（宛先）・`nonce`・`auth_time` を含む署名付きの ID トークン**を\
> 別立てで発行するのは、まさにこの穴を塞ぐためである。

#### 対応方法１

従って、この問題は、特に脆弱な [Implicit Flow](MS_OAuthThreatModelImplicitFlow) を\
対象に、以下のように対策できる。

- Implicit を Authorization Code に変更する。
  - Implicit を利用している場合、Authorization Code を利用できないか確認する。
  - Authorization Code であれば、Access Token の露見の可能性は低い\
    （ただし、Client の作り次第）。

- 基本実装を拡張する。
  - [Bearer Token を JWT アサーションに変更する。](MS_JWTAndOAuth2)
  - [OAuth 2.0 拡張](MS_OAuth20Extensions)で
    - 追加のクライアント認証をサポートする。
    - 追加された仕様をサポートする。
  - [OpenID Connect](MS_OpenIDConnect)をサポートする。

#### 対応方法２

更に、昨今、Implicit フロー非推奨\
（[UserAgentでOAuth2のTokenを取得するベスト・プラクティス](MS_UserAgentOAuthBestPractice)）の流れが。

> **補足（Implicit は廃止された）**: 「非推奨の流れ」と書かれていた Implicit Flow は、\
> その後 **OAuth 2.0 Security BCP と [OAuth 2.1](MS_OAuth21) で正式に廃止**された。\
> 現在は、パブリック クライアントであっても\
> **Authorization Code ＋ [PKCE](MS_OAuthPKCE)** を使うのが唯一の選択肢である。

### 拡張のフロー

#### スマホ向け

[OAuth 2.0 拡張](MS_OAuth20Extensions)のスマホ向けの節を参照\
（[OAuth 2.0 for Native Apps](MS_OAuthForNativeApps)）。

#### デバイス向け

[OAuth 2.0 拡張](MS_OAuth20Extensions)のデバイス向けの節を参照\
（[Device Authorization Grant](MS_DeviceAuthorizationGrant)）。

### ベスト・プラクティス

#### OAuth 2.0 Security Best Current Practice

[OAuth 2.0 Security Best Current Practice](MS_OAuthSecurityBCP)

#### UserAgentでOAuth2のTokenを取得するベスト・プラクティス

[UserAgentでOAuth2のTokenを取得するベスト・プラクティス](MS_UserAgentOAuthBestPractice)

UserAgent ＝ SPA、スマホの意

- [OAuth 2.0 for Native Apps](MS_OAuthForNativeApps)
- [OAuth 2.0 for Browser-Based Apps](MS_OAuthForBrowserBasedApps)

#### JWTのコンテキストで何故かSessionとかCookieとか

[JWTのコンテキストで何故かSessionとかCookieとか](MS_JWTSessionCookie)

## 参考

### OAuth 1.0 のほうが OAuth 2.0 より安全なの？

- OAuth 1.0 のほうが OAuth 2.0 より安全なの？ - Qiita\
  http://qiita.com/TakahikoKawasaki/items/3600b28af7b63671b968
  - 「OAuth 2.0 は OAuth 1.0 よりも安全ではない」とは言えない。
  - OAuth 1.0 で Client を作る方こそ安全ではない。
  - OAuth 1.0 ではなく OAuth 2.0 を採用するのが良い。

- OAuth 2.0 and the Road to Hell – hueniverse\
  http://hueniverse.com/2012/07/26/oauth-2-0-and-the-road-to-hell/

### qiita.com/TakahikoKawasaki

- OAuth 2.0 のフローとクライアントタイプの関係\
  https://qiita.com/TakahikoKawasaki/items/13a3e935b29cd9a997d6
- OAuth 2.0 の認可レスポンスとリダイレクトに関する説明\
  https://qiita.com/TakahikoKawasaki/items/8567c80528da43c7e844

### r-weblife

https://ritou.hatenablog.com/archive/category/Security

- OAuth 2.0 / OpenID Connectにおけるstate, nonce, PKCEの限界を意識する\
  https://ritou.hatenablog.com/entry/2019/07/08/070000

### 本 Wiki 内

- [OAuth 2.0](MS_OAuth20)
- [OAuth 2.0 拡張](MS_OAuth20Extensions)
- [OAuth PKCE](MS_OAuthPKCE)
- [OpenID Connect](MS_OpenIDConnect)
- [JWTとOAuth2.0](MS_JWTAndOAuth2)

---

Tags: IT国際標準, 認証基盤, クレームベース認証, OAuth
