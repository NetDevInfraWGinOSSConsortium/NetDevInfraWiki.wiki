# JWTのコンテキストで何故かSessionとかCookieとか

- 戻る（[OAuth 2.0 セキュリティ関連トピック](MS_OAuthSecurityTopics)）
  - JWTのコンテキストで何故かSessionとかCookieとか
  - [OAuth 2.0 Security Best Current Practice](MS_OAuthSecurityBCP)
  - [UserAgentでOAuth2のTokenを取得するベスト・プラクティス](MS_UserAgentOAuthBestPractice)

## 概要

[OAuth2/OIDC](MS_OpenIDOAuth)には結構詳しいつもりだケド、\
出所が長々と解らなかった話が\
「PHP Conference Japan 2021」で議論されていたので、まとめてみた。

## 詳細

[Session 云々](#session云々)とか[Cookie 云々](#cookie云々)とか

> **移行メモ（アンカーの入れ違い）**: 元ページでは、概要の\
> 「Session 云々」のリンクが **Cookie 云々の節**を、\
> 「Cookie 云々」のリンクが **Session 云々の節**を指していた\
> （アンカー ID が入れ違っていた）。移行にあたって正しい節に対応付けた。

### Session云々

- これは、Session 情報をサーバに持たせるのではなく、\
  Cookie に [JWT](MS_JWT) として持たせるとステートレスに出来るよね？\
  と言う主張が出所の話らしいが、どうも、認証機能も込で言及されているらしく、\
  ログアウトをどうやって実装するのか？みたいな問題提起がされていたりする。

- ...しかし、そんなことはしないのでパス。\
  （Web サービスだとスケーラビリティを求められるのでやりたくなるらしい）
  - ステートフルで更新に強いものがステートレスで更新に弱くなる。
  - `iat` などを付与すれば、と言う話もあるが、スライディング有効期限に対応できない。

> **補足（JWT をセッションにすると何が困るか）**: 本節の要点は\
> 「**JWT は発行後に取り消せない**」ことに尽きる。
>
> - ログアウトしても、有効期限まではそのトークンが通ってしまう。
> - 権限を剥奪しても、次の再発行まで古い権限で通ってしまう。
> - 取り消しを実装しようとすると、結局サーバ側に失効リスト（`jti`）を持つことになり、\
>   ステートレスにした意味が薄れる。
>
> 「ステートフルで更新に強いものがステートレスで更新に弱くなる」という\
> 著者の指摘はこのことを言っている。\
> 実務では**アクセス トークンは短命（数分〜15 分）にして、\
> 更新はリフレッシュ トークンで行う**ことで折り合いをつける。

### Cookie云々

- 安全に Token を取得しても、保存先の問題がある。
- 話を聞いていると、どうも、[Cookie](#cookie) vs [LocalStorage](#localstorage) と言う構図らしい。

#### Cookie

- [LocalStorage](#localstorage) より安全という主張もあるがそんな事も無い感じ。

- [JWT](MS_JWT)に限らず、認証情報を Cookie に保存して API アクセスする場合の話。

- [XSS](MS_XSSCountermeasures)がアレば、Cookie は盗まれる可能性がある。

- [CORS の Access-Control-Allow-Credentials の設定](MS_CORS)に問題があると、\
  [CSRF(XSRF)](MS_CSRFCountermeasures)的な攻撃が成立し易くなる（ただし、以下のハードルもある）。
  - POST で `SameSite=None` であること。
  - [CSRF(XSRF)](MS_CSRFCountermeasures)のチェックが実装されていないこと。

> **補足（HttpOnly なら XSS で盗まれない）**: 「XSS があれば Cookie は盗まれる」は、\
> **`HttpOnly` を付けていない場合**の話である。\
> `HttpOnly` を付ければ JavaScript から読めなくなるため、\
> `document.cookie` 経由での窃取は防げる。\
> ただし XSS があれば**その Cookie を使って攻撃者が API を叩ける**\
> （盗まなくても悪用できる）ため、\
> 「XSS があれば負け」という結論自体は変わらない。

#### LocalStorage

- LocalStorage とは Web Storage の LocalStorage（`DNET_HTML5JavaScriptAPI.md`）を指す。

- コチラは、「`Authorization: Bearer JWT`」に限定された場合の話。

- 危ないと言われているが、[Cookie](#cookie)よりは安全と言う説が有力。

  - [OAuth2/OIDC](MS_OpenIDOAuth)は、そもそも、CORS 用に考えられた仕組みで、

  - Origin が異なれば、対象の LocalStorage にアクセスできない。

  - SPA の [XSS](MS_XSSCountermeasures)対策は必要になる。

> **補足（それぞれの弱点は別方向）**: 両者は「どちらが安全か」ではなく、\
> **守れる脅威が違う**と捉えるほうが正確である。
>
> | | Cookie（HttpOnly） | LocalStorage |
> | --- | --- | --- |
> | XSS で直接読める | 読めない | **読める** |
> | XSS があれば悪用される | される（自動送信されるため） | される |
> | CSRF | **対象になる**（自動送信されるため） | 対象にならない |
> | 送信の制御 | ブラウザ任せ（SameSite で緩和） | コードで明示（Bearer ヘッダ） |
>
> 現在の [OAuth 2.0 for Browser-Based Apps](MS_OAuthForBrowserBasedApps) の\
> 推奨は、そもそも**ブラウザにトークンを置かない**（BFF でサーバ側に保持し、\
> ブラウザとは HttpOnly Cookie でやり取りする）という第 3 の選択肢である。

#### 保存先問題の対策

- セキュアと言われているモノには、SameSite が前提であるモノも多いので、\
  CORS をする場合は、結局、アプリをセキュアにして行く必要がある。
  - [XSS 対策](MS_XSSCountermeasures)
  - [CSRF(XSRF)対策](MS_CSRFCountermeasures)

- Defence in Depth しても Weakest Link になるので、\
  大差ない基盤の１層に注力しても全体としてセキュアにならない。

- SPA の [XSS](MS_XSSCountermeasures)のパターンを理解しておく必要がある。

### ステート

[ステートレス](#ステートレス)・[ステートフル](#ステートフル)

#### ステートレス

[JWT](MS_JWT)は、そもそもステートレス。

#### ステートフル

- トークン管理を実装するために、ステートフル化するケースがある。

- トークン無効化だけならステートレス（無効化するトークンの `jti` ダケを保持）に出来るが、\
  発行済トークン一覧などを実装する場合、\
  ステートフル（発行先と `jti` をサーバーに持たせるよう）にする必要がある。

（[OAuth 2.0 Token Revocation](MS_TokenRevocation)、\
[OAuth 2.0 Token Introspection](MS_TokenIntrospection)を参照）

## 参考

- 認証用トークン保存先の第4選択肢としての「Auth0」 - ログミーTech\
  https://logmi.jp/tech/articles/324349

- Web Storage: セッショントークンのマシな手段\
  cookieとセキュリティ面を比較してみる | POSTD\
  https://postd.cc/web-storage-the-lesser-evil-for-session-tokens/

- SPAセキュリティ入門～PHP Conference Japan 2021\
  https://www.slideshare.net/ockeghem/phpconf2021spasecurity

### Qiita

- JWTでセッション管理してはいけない - Qiita\
  https://qiita.com/hakaicode/items/1d504a728156cf54b3f8

- SPAのログイン認証のベストプラクティスがわからなかったので\
  わりと網羅的に研究してみた〜JWT or Session どっち？〜\
  https://qiita.com/Hiro-mi/items/18e00060a0f8654f49d6

- SPA認証トークン、Cookieに保存するか？LocalStorageに保存するか?\
  https://qiita.com/T-Tokumori/items/b531d2c8612747dabe1e

- 認証トークンをWeb Storageに保存して良いか？\
  https://qiita.com/some-nyan/items/d51c50de5f0663cf3bea

### 本 Wiki 内

- [OAuth 2.0 セキュリティ関連トピック](MS_OAuthSecurityTopics)
- [OAuth 2.0 for Browser-Based Apps](MS_OAuthForBrowserBasedApps)
- [JWT](MS_JWT)
- [CORS (Cross-Origin Resource Sharing)](MS_CORS)
- [CSRF(XSRF)対策の実装方針](MS_CSRFCountermeasures)

---

Tags: IT国際標準, 認証基盤, クレームベース認証, OAuth
