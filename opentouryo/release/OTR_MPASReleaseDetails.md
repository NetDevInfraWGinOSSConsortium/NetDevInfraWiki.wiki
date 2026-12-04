# 詳細なリリース情報（汎用認証サイト）

- [TOP](OTR_FrontPage) > [リリース](OTR_Release) > 詳細なリリース情報（汎用認証サイト）
  - [汎用認証サイトのリリース情報](OTR_MPASReleaseInfo)
  - [詳細なリリース情報（03-00〜）](OTR_ReleaseDetails03)

## 概要

MultiPurposeAuthSite（汎用認証サイト、MPAS）リポジトリの **Git のタグ間の差分を読んで**作った、詳細なリリース情報。\
利用者向けの要約は [汎用認証サイトのリリース情報](OTR_MPASReleaseInfo) を参照。

- 対象：`C:\MultiPurposeAuthSite` のクローン。未リリース区間は **`origin/develop`**（`d4b6efed`、最終コミット 2026-12-04、PR #464 のマージ）を基準にする。\
  `develop` に未マージの作業中ブランチ（`origin/6th_agent`、`de8797ce`、2026-12-04）は、[別の節](#作業中ブランチdevelop-に未マージ)に分けて書く。\
  （2026-12-04 に、同日 04:08 に取得したローカルの参照で確認。前回（2026-11-14）に作業中ブランチだった #350〜#371 などは、PR #357 以降でマージされたので、[2026-11-09 〜 12-04 にマージした変更](#2026-11-09--12-04-にマージした変更)に統合した）
- **パス**は `root/programs/` からの相対で書く。
- **#番号**は MultiPurposeAuthSite リポジトリの Issue（Open 棟梁の Issue は「OTR #」と書く）。
- 未リリース区間の **A-1・C-7 などの記号**は、リポジトリの `ANALYSIS-IdP.md`（IdP / STS の適合性分析）の項目番号である。

| 区間 | 期間 | コミット（マージ除く） | 差分 |
| --- | --- | --- | --- |
| [01-00 → 01-10](#01-00--01-10) | 2017-09-27 〜 2018-03-23 | 33 | 90 ファイル、+6,921 / −2,498 |
| [01-10 → 01-20](#01-10--01-20) | 2018-03-23 〜 2018-09-28 | 20 | 122 ファイル、+3,613 / −3,856 |
| [01-20 → 01-80](#01-20--01-80) | 2018-09-28 〜 2019-03-28 | 127 | 473 ファイル、+70,725 / −34,468 |
| [01-80 → 01-90](#01-80--01-90) | 2019-03-28 〜 2019-09-27 | 60 | 153 ファイル、+8,903 / −4,541 |
| [01-90 → 01-95](#01-90--01-95) | 2019-09-27 〜 2020-06-16 | 4 | 67 ファイル、+4,018 / −895 |
| [01-95 → 01-99](#01-95--01-99) | 2020-06-16 〜 2021-03-29 | 26 | 64 ファイル、+3,415 / −853 |
| [01-99 → 02-00](#01-99--02-00) | 2021-03-29 〜 2022-04-05 | 21 | 124 ファイル、+3,303 / −411 |
| [02-00 → develop](#02-00--develop未リリース) | 2022-04-05 〜 2026-12-04 | 669（PR 41） | 1,050 ファイル、+374,690 / −57,882 |
| （参考）[develop → 作業中ブランチ](#作業中ブランチdevelop-に未マージ) | 2026-12-04 | 2 | 11 ファイル、+382 / −219 |

## 詳細

### 01-00 → 01-10

- **JWT Bearer Token Flow**：アサーションを作るツール（`CreateJwtBearerTokenFlowAssertion`）と、`ClientCredentialsFilter`。
- **Token Revocation**（`OAuth2RevocationProvider`）。
- **OIDC**：`OidcTokenEditor`（Hybrid Flow の hash クレーム、`HashClaimType`）、`OpenIDConnectModule` の作り直し。
- **FIDO2**（`FIDO2Helper`。ドラフト）。
- Cordova からの PKCE、汎用モバイル・バックエンドを見据えた変更。
- #5・#6・#9・#50・#52〜#54・#62〜#67・#75 ほか。

### 01-10 → 01-20

- **`jwks_uri` による JWK Set の発行**（`CreateJwkSetJson` ツール）。鍵 ID（`kid`）の変更への追随。
- 非同期処理サービスの部品を、同梱の Open 棟梁（`Frameworks/Infrastructure`）から削除（AsynchronousProcessingService リポジトリへ）。
- 同梱の Open 棟梁に、ASP.NET Core 用のベースクラス（`MyBase*Core`）を追加。
- #69〜#73・#79〜#83・#86・#90・#91、リリース作業（#85）。

### 01-20 → 01-80

**ASP.NET Core 版の追加と、両系統の共通化の区間**（#74・#89・#92・#95 ほか）。

| 区分 | 内容 |
| --- | --- |
| 追加 | **`MultiPurposeAuthSiteCore/`**（ASP.NET Core MVC 版：`AccountController`・`ManageController`・`OAuth2EndpointController`・`OAuth2ResourceServerController`・`Startup` ほか） |
| 追加 | **`CommonLibrary/`**（両系統が使う実装の実体）：`Data/`（ユーザ・ロールのストア）、`Extensions/`（`DataProvider`・`WebAuthnHelper`）、`Notifications/`（Email・SMS）、`TokenProviders/`（`AuthorizationCodeProvider`・`CmnAccessToken`・`CmnEndpoints`・`CmnIdToken`）、`ViewModels/` |
| 追加 | net48 版：`Fido2ServerController`・`OAuth2EndpointController`・`OAuth2ResourceServerController` |
| 削除 | 同梱の Open 棟梁（`Frameworks/Infrastructure`。35 ファイル）を削除し、Open 棟梁のビルド成果物を参照する形に |
| 削除 | net48 版の旧 STS の実装（`AccessTokenFormatJwt`・`ApplicationOAuthBearerTokenProvider`・`OpenIDConnectCodeFilter` ほか）→ **既製フレームワークの実装から、スクラッチの実装へ** |

- Entity Framework の利用を取りやめ。Oracle（`Oracle.ManagedDataAccess.Core`）のサポート。
- 外部ログインの確認（#102）、Open 棟梁側の変更（OTR #319・#322・#325・#326）への追随。

### 01-80 → 01-90

- **SAML2.0**：`SamlProviders/CmnEndpoints`、`HomeSaml2OAuth2StartersViewModel`（#77・#104・#111）。
- **FAPI Part 2**：`RequestObjectProvider`（JAR）、`CmnResponseObject`（JARM）、`IssuedTokenProvider`（#68 が 28 コミット）。
- WebAuthn のスクリプト（`Scripts/esm`・`umd`）、`CommandLineTools` の拡充。
- #107・#108・#116・#117・#122〜#124、プレリリース版の後始末（`-preview` の削除）。

### 01-90 → 01-95

- **CIBA**（`Extensions/CibaProvider`）、**FCM のプッシュ通知**（`Notifications/FcmService`）、**PPID**（`Util/PPIDExtension`）。
- SQL Server での動作確認（net48・netcoreapp）。

### 01-95 → 01-99

- **Device Authorization Grant**（`Extensions/DeviceAuthZProvider`。#125 を `CommonLibrary`・net48 版・Core 版に）。
- 利用者ストアのコンテナ化、`nuget.exe` の更新。
- #128・#132・#133・#135・#138・#141・#142・#144、Open 棟梁側の変更（OTR #362・#365・#367・#382）への追随。

### 01-99 → 02-00

- **CIBA の Authentication Device**（`authentication_device/`。Flutter の Android・iOS アプリ）。
- 開発環境でのテスト用コード。
- #139・#152〜#154・#156、OpenTouryoTemplates #108、Open 棟梁側の変更（OTR #398・#410）への追随。

### 02-00 → develop（未リリース）

**未リリース。** 次版（02-10）に入る予定の変更で、確定ではない。\
3 年余りの停止の後、**再起動（Reboot）→ エージェントによる分析 → 段階的な修正**の順で進めた。

| 段 | 期間 | 主な Issue | 内容 |
| --- | --- | --- | --- |
| Reboot 1〜3 | 2025-12-19 〜 2026-03-30 | #179・#180 | Open 棟梁 03-20 の参照（`3_BuildLibsAtOtherRepos.bat` の `branchName`）、**net6.0 → net10.0**、パッケージの更新 |
| 1st_agent | 2026-09-07 〜 09-17 | #182〜#216 | 文書（`AGENTS.md`・`ANALYSIS*.md`）、**適合性の分析（`ANALYSIS-IdP.md`）**、応答形式・異常系の修正、E2E テスト |
| 2nd_agent | 09-17 〜 10-02 | #129・#140・#151・#188・#205・#218〜#258 | セキュリティ（有効期限・PKCE・クライアント認証）、PAR、ログアウト、ID 連携、署名アルゴリズム |
| 3rd_agent | 10-02 〜 10-08 | #137・#260〜#284 | `redirect_uri`・CORS・`response_type`・同意の永続化、WebAuthn の作り直し |
| 4th_agent | 10-08 〜 10-23 | #277・#286〜#311 | ID 連携の n 件化、DCR、DPoP、ログアウトの拡充、レート制限 |
| 5th_agent | 10-23 〜 11-21 | #294・#314〜#418 | **責務ごとの分割と、分割した単位ごとのレビュー**（#294。106 コミット。A-15〜A-17・B-9〜B-12・C-26〜C-57 を検出して修正）、設定の再編、Open 棟梁へ移した部品への切り替え、テスト用のスタブ、**品質の羅針盤**（#315）、**同時実行と DB の方言の不具合の水平展開**（#331・#332）、単体テスト（#324）、Open 棟梁の検証の厳格化への追随（#336・#337）、**FAPI の要件の登録ごとの強制**（#346）、**適合性テストの土台**（#350。D-14）と、それで見つかった不適合の修正、**FAPI 1.0・CIBA の要件の強制**、OP が外へ出す要求のポリシー、**SAML2 の IdP の仕様への適合** |
| 6th_agent | 11-21 〜 12-04 | #348・#399・#419〜#463 | 適合性テストの拡充（56 の組・REVIEW の判定・**CI**）と、それで見つかった不適合の修正（認可コードの再利用、FAPI の要件、`request` パラメタ）、**SAML2 の応答を HTTP-POST に**、**別のサイトの RP・SP との Cookie（SameSite）への対応**、CI（Windows・Linux の E2E）、`ANALYSIS-IdP.md` の分割 |

#### A. 応答形式の不適合（RP・適合性テストが通らない）

| 項目 | Issue | 内容 |
| --- | --- | --- |
| A-1 | #182 | `expires_in` が常に `0`（`.Seconds` → `.TotalSeconds`） |
| A-3・A-4 | #184・#201 | JWT の `exp` / `nbf` / `iat`、`email_verified` / `phone_number_verified` が文字列だった（JARM を含む） |
| A-5 | #186・#197 | OIDC のとき `redirect_uri` が code に紐付かない（条件が反転していた） |
| A-6・A-8 | #187 | 認可エンドポイントのエラー応答が独自形式で、コードが全て `server_error` だった |
| A-7 | #196 | エラーの HTTP ステータスが 200 だった |
| A-8-2 | #218 | トークン応答にキャッシュ制御のヘッダが無かった |
| A-9・A-10 | #189・#228 | discovery のキー名の末尾スペース、その他の不整合と未広告 |
| A-11 | #200 | `/revoke` `/introspect` がヒントを必須にし、無効なトークンをエラーにしていた（RFC 7009 / 7662） |
| A-12 | #247・#254 | `max_age` を超えたとき・未サインインで `prompt=none` のときの応答（`login_required`） |
| A-13 | #245 | `refresh_token` で更新すると、登録種別のクレーム（`fapi`）が消えた |
| A-14 | #140 | `pairwise` のクライアントに `sub` 以外を返せていなかった |
| A-15 | #294 | トークン エンドポイントと照会・広告の取りこぼし（Device の `refresh_token` を返さない、`expires_in` が実際の期間と違うなど） |
| A-16 | #294 | 標準のクライアントが通らない・同意の後で失敗する経路 |
| A-17 | #294 | 合わない `code_verifier` を `invalid_client` で返していた（`invalid_grant` に） |
| — | #317 | JARM の応答で `client_id` を必須にした（`iss`・`aud`・`exp` の無い応答を作らない。JARM 2.1） |
| （A-2） | #183 | **誤検出**（`nonce` が無いと `id_token` が発行されない、という指摘は誤り。見誤った理由を記録として残している） |

#### B. 異常系で HTTP 500 になる

- `kid` の無い JWT、`/token` の異常系、使用済み・不正な `code` / `device_code`、他クライアントの `refresh_token`、存在しない `request_uri`、JWT でない値（#185・#199・#241）。
- 利用者が引けないメアド検証・パスワード リセット（B-9）、自己テストの受け口の JARM（B-10）、外から来た値・登録の値を確かめずに読む箇所（B-11）、`scope` を省いた認可要求と配列の `aud` の assertion（B-12）（#294）。

#### C. セキュリティ上の弱点

| 項目 | Issue | 内容 |
| --- | --- | --- |
| C-1 | #193 | `/device_authz` にクライアント認証が無かった |
| C-2 | #194 | `/revoke` `/introspect` がトークンの所有者を確認しなかった |
| C-3 | #272 | `prompt=none` が同意画面を無条件にスキップしていた |
| C-4・C-5・C-11 | #188・#229 | 認可コード・refresh_token・Request Object に有効期限が無かった（ワンタイム化・再利用検知も追加） |
| C-6 | #187 | `state` を URL エンコードせずに連結していた |
| C-7 | #220・#221・#224 | PKCE の扱いが OAuth 2.1 と噛み合わない（`plain`、`code_challenge` の必須化、クライアント単位の必須化） |
| C-8 | #129 | トークンの `alg` ヘッダで検証器を選んでいた |
| C-9 | #265 | CORS が全エンドポイントで `AllowAnyOrigin` だった |
| C-10 | #263 | `redirect_uri` の比較が大文字小文字を無視していた。テスト用の抜け道の削除 |
| C-12・C-13 | #223・#251 | Cookie 認証の有効期限が 2 分にハードコード、DataProtection の鍵が永続化されていなかった |
| C-14・C-16 | #190・#191 | `nonce` が implicit / hybrid で必須でなかった、送られていない `nonce` を `state` から捏造していた |
| C-15 | #267 | `response_type` の照合が文字列の完全一致だった（順不同の集合に） |
| C-17 | #198 | 要求したスコープがそのまま発行されていた |
| C-18 | #224 | Device AuthZ グラントが登録種別を判定していなかった |
| C-19 | — | mTLS のトークンの紐付け（`cnf`）が形式違いで、照合もしていなかった（RFC 8705 形式にし、`/userinfo` で照合） |
| C-20・C-21 | #238・#237 | `private_key_jwt` が仕様と違う名前でしか通らなかった、Basic の資格情報を復号せずに照合していた |
| C-22 | #245 | `code_challenge` を送った認可コードが、`code_verifier` 無しで交換できた |
| C-25 | #305 | mTLS で、登録が空のときに空の Subject DN が一致していた |
| C-26・C-27 | #294 | 独自 scope：`userid` が `pairwise` のクライアントにも共通の利用者 ID を渡していた（廃止）。`auth` で、どのクライアントも同意画面を飛ばせた（登録に明記したクライアントだけに） |
| C-28〜C-31・C-33 | #294 | アカウントの画面：確認待ちの利用者の登録し直し、パスワードの失念の画面でメアドの登録の有無が分かる・リセットの画面が code を確かめずにメアドを出す、確認・リセットのメールの送らせ放題、確認待ちの利用者への応答の違い |
| C-32・C-34・C-39・C-49・C-51 | #294 | サインインとセッション：WebAuthn のロックアウト（UTC と現地時刻）、TOTP・回復コードでのセッションの初期化、`auth_time` と再認証の印を署名の無い Cookie で持っていた、管理画面の再サインインで `auth_time` を更新していた、手段の追加・2FA を弱める操作がセッションだけで通っていた |
| C-35・C-36・C-37 | #294 | `ReturnUrl` の符号化（2FA のプッシュ承認）、メールの送信の失敗でプロセスが落ちうる（`async void`）、`/device_verify` の AntiForgery |
| C-38・C-40〜C-42・C-44・C-46 | #294 | トークンの発行：Implicit・Hybrid で同意を確かめていなかった、コンフィデンシャル クライアントの code が `code_verifier` だけで引き換えられた、PAR・`/ros` の Request Object の `client_id` の照合、他のクライアントの refresh_token の消費、client_credentials・JWT Bearer のトークンの利用者への結び付き |
| C-43・C-45 | #294 | クライアント認証：Basic の失敗の二重の数え、秘密の照合と利用者の有無による応答の時間の差 |
| C-47・C-48・C-50・C-52・C-53 | #294 | 利用者の管理：改名で WebAuthn の資格情報が残る、外部ログインの結び付けでブラウザ記憶（2FA）を発行、登録済みの TOTP の鍵の再表示、mem ストアのロール、SQL Server での外部ログインの `sub` / NameID の大文字小文字 |
| C-54・C-55・C-57 | #294 | トークンの失効：消した利用者・パスワードを変えた利用者の refresh_token、pairwise での消した利用者の access_token、認証デバイス用の口がどの RP のアクセス トークンでも通っていた |
| C-56 | #294 | 自己テストの口の 1 つを本番で閉じられなかった。自己テストの ROPC が管理者のトークンを配っていた |
| C-58 | #323 | fapi2 のクライアント認証で、`client_assertion` の `aud` にトークン エンドポイントの URL も受けていた（`issuer` の文字列だけに。FAPI 2.0 Security Profile 5.3.2.1） |
| — | #322 | 失効の記録（`OAuth2Revocation`）に access_token の `exp` を持たせ、過ぎた記録を消す |
| C-59 | #336 | Request Object（`/ros`・PAR）の `aud` を照合していなかった（`issuer` と照合）。FAPI の登録は `exp`・`nbf` を必須にし、寿命を 60 分以内に限る。`client_assertion` は `iss`・`aud` を渡して検証し、クライアント認証では `sub` が `client_id` であることを確かめる（Open 棟梁 OTR #647・#651・#653〜#655 の厳格化への追随） |

#### D. 機能の追加

| 項目 | Issue | 内容 |
| --- | --- | --- |
| D-1・D-1-2 | #232・#310 | RP-Initiated Logout（`/end_session`）、`sid`（RP ごとに別の値）、Back-Channel Logout（`logout_token`）、Front-Channel Logout（`iframe`）。Session Management は見送り |
| D-2 | #229 | **PAR**（`/par`）。`/ros` は RFC 9101 §5.2.1 の任意機能として残す |
| D-3 | #311 | **DPoP**（`/token` で証明を受け、`cnf.jkt` で発行。7 つのグラント全部） |
| D-4 | #307・#308・#309 | **Dynamic Client Registration**（登録・管理・クライアント認証の方法、`software_statement` の発行者の台帳、`jwks_uri`） |
| D-5 | #231・#252 | 認可応答の `iss`（RFC 9207） |
| D-6 | #272 | 同意の永続化（`ConsentGrant` 表。DDL 3 方言） |
| D-7 | #230 | `profile` / `address` スコープのクレーム（設定 `UserClaimsMapping` で対応付け） |
| D-8 | #306 | クライアントあたり複数の `redirect_uri`（空白区切り） |
| D-9・D-9-2 | #129・#151 | 署名鍵のローテーション（`SigningKeys` の表）、PPID の秘密のローテーション（`sub` の対応表） |
| D-10 | #302 | access_token の `typ: at+jwt`（OTR #611 の追随）、`jku` を出さない |
| D-12 | #220 | OAuth 2.1 への整合（雛形の Implicit / ROPC を無効に） |
| D-13 | #305 | レート制限 / ブルートフォース対策（`slow_down` など） |
| D-15 | #292 | ID 連携の上流を n 件に（設定 `IdFederationUpstreams` ＋ 利用者ストア、管理画面 `/IdFederationAdmin`） |
| — | #129 | 署名アルゴリズム：RS384 / RS512、ES384 / ES512、PS256 / PS384 / PS512 を登録で選べる。検証する側の `alg` もクライアント単位（#262） |
| — | #140・#286・#289・#291 | ID 連携：認可コード ＋ PKCE(S256) ＋ `client_secret_post`、`(iss, sub)` で連携、`iss`・`aud` の照合、SAML2 での委譲、上流の discovery・メタデータから鍵を引く |
| — | #213・#216 | 2FA のプッシュ承認（`MobileApp`。net10.0 / net48） |
| — | #137 | **WebAuthn の作り直し**（net10.0 は `FIDOServerMode`。net48 は削除。`Users.FIDO2PublicKey` → `FIDO2Data` 表） |
| D-16 | #346 | **FAPI の要件を登録ごとに強制**。登録の 4 項目（`require_pushed_authorization_requests`・`require_signed_request_object`・`dpop_bound_access_tokens`・`tls_client_certificate_bound_access_tokens`。構成ファイル・管理画面・動的登録で読み書き。`Saml2OAuth2Data` に列を追加）と、サーバ全体の設定（`RequirePushedAuthorizationRequests`・`RequireSignedRequestObject`。Discovery に出す）。認可エンドポイントは、使わない要求（PAR・署名付き Request Object の必須）を `invalid_request` で断り、トークン エンドポイントは全グラントで DPoP・クライアント証明書の無い要求を（消費する前に）断る。`client_credentials`・ROPC・`device_code` のトークンを `tls_client_auth` の証明書に縛る。送信者の拘束を必須にした登録に、`token` を含む `response_type` を `unauthorized_client` で断る |

#### E. 品質

| 項目 | Issue | 内容 |
| --- | --- | --- |
| E-2 | #256 | セッションの置き場を選べるように（`SessionStoreType`：`mem` / `sql` / `redis`） |
| E-3 | #265 | CORS の 3 重定義の整理 |
| E-4 | #304 | ファイルの文字コード（UTF-8 ＋ BOM） |
| E-5 | — | log4net 3.2.0 → 3.3.0 |
| E-7 | #303 | JWK Set の配信（ファイルの変更を検知、`ETag`・`304`） |
| E-9〜E-12 | #140 | ID 連携の `/token` の宛先の書き換え、`code_verifier` の空文字、`iss` を見ていない、独自スコープの要求 |
| — | #277 | ブラウザでしか測れないもの（描画・JavaScript）のテスト（`Tests/WebUI`）など、段階 1〜7 |
| — | — | 管理画面のトークン取得処理、オンライン決済サービス（支払い情報）の削除 |
| E-8（途中） | #294 | `AccountController`・`ManageController` などを、責務ごとの partial に分けた（別の Controller への切り出しは、まだ） |
| — | #314 | `EnableImplicitGrantType` が `false` のとき、access_token をフロント・チャネルで返す Hybrid / OIDC の Implicit（`code token`・`code id_token token`・`id_token token`）も断り、ディスカバリで広告しない（`code id_token` は通る）。設定キー `EnableOpenIDConnect` を削除 |
| — | #294 | **設定の再編**（`CommonLibrary/Co/` の `Config.*` に分割）、登録種別の項目名 `oauth2_oidc_mode` → `client_mode`、エラー応答と外部ログインの失敗の理由を OPERATION ログに記録、設計の経緯を `DesignNotes/` へ |
| — | #294・#318 | **テスト用のスタブ**（汎用認証サイトを docker compose で起動。Open 棟梁のサンプルの接続先になる）。コンテナの定義を `Container/` の下に用途別に分けた（Store・E2E・Stub・Common） |
| — | #315 | **品質の羅針盤**（[品質の羅針盤](OTR_QualityCompass)）：`QUALITY.md`、期待値の変更の検出（`CheckExpectationChange.ps1`）、E2E の観測の比較（`CompareObservations.ps1`）、品質マップの単位のカバレッジ（`CoverageReport.ps1`）。E2E の根拠を原典で確かめ、誤っていた 7 件を直した |

- **残り**（2026-12-04 の `develop` の時点）：E-1（Minimal Hosting への移行）、E-8（`AccountController` からの STS 部分の切り出し。partial への分割までは済）、E-15〜E-17。**D-14（適合性テスト）は仕組みを入れた**（[2026-11-09 〜 12-04 にマージした変更](#2026-11-09--12-04-にマージした変更)）。

#### 構造の変化

| 区分 | 内容 |
| --- | --- |
| 追加 | `Tests/E2ETests`（126 ファイル）・`Tests/MtlsTestHook`、`test.ps1`・`TESTCASES.md` |
| 追加 | `CommonLibrary/Co/`（設定と定数。3 ファイル） |
| 追加 | `CommonLibrary/Extensions/`（PAR・DPoP・DCR・ログアウト・ID 連携などの Provider。28 ファイル） |
| 追加 | `CommonLibrary/TokenProviders/`：`ClientModePolicy`・`CmnDPoP`・`CmnLogoutToken`・`SigningKeys` |
| 追加 | `CommonLibrary/SamlProviders/`：`CmnSaml2Response`・`CmnSamlAttributes`・`CmnSamlMetadata`・`IdFederationSaml2Metadata`・`IdFederationSaml2Request` |
| 追加 | `CommonLibrary/Data/EnumSessionStoreType`、`CommonLibrary/Manager/MobileAppTokenProvider` |
| 削除 | `CommonLibrary/Extensions/FIDO/MsPassHelper`・`FIDO/DataProvider`（FIDO 系の作り直し）、`ViewModels/ManageAddPaymentInformationViewModel`、net48 版の `Fido2ServerController` |
| 再配置 | `CommonLibrary` の配置の見直し（#294）：`TokenProviders`（OAuth2・OIDC）、`SamlProviders`（SAML2）、`Extensions/Sts`（拡張仕様）、`Util/Sts`（STS の部品）、`Util/IdP`（IdP の部品）、`Util/Test`（自己テスト・E2E） |
| 分割 | partial への分割（#294）：`AccountController`・`ManageController`・`OAuth2EndpointController`・`HomeController`・`CmnEndpoints`・`CmnUserStore`・`CmnAccessToken`・`Util/Sts/Helper`（net10.0 版と net48 版の両方）。DCR の Provider を 4 分割、`DataProvider` → `Saml2OAuth2DataProvider` |
| 分割 | `CmnEndpoints` の拡張仕様の分を `Extensions/Sts` の `CmnRequestObjectEndpoint`・`CmnCibaEndpoint`・`CmnLogoutEndpoint`・`CmnDiscoveryEndpoint` へ（#321） |
| 削除 | `JwkSetDocument`・`DiscoveryJwks`・`CmnSamlAttributes`（Open 棟梁の部品に切り替え）、書くだけで読まれていない `IssuedTokenProvider` と `IssuedToken` 表（#321） |
| 追加 | `Tests/UnitTests`（単体テスト。net10.0。`[Basis]` 必須。#324）、`CommonLibrary/Data/MemoryStoreList`・`UserManagerCore`、`Util/Test/TestOutbox`、`AccountController.TestData.cs`（製品のコードに混ざったテストの処理の切り出し） |
| 追加 | 品質の羅針盤の道具：`root/rules.psd1`・`rules.common.psd1`・`ExpectationGuard.Tests/`（判定の用例）、`.claude/agents/quality-reviewer.md`（別モデルのレビュー。#335・#347） |
| 改名・追加 | `Container/` → `container/`（#340。`Stub`・`E2E`・`Store` に起動・停止のバッチを揃えた。`E2E/0_PublishIdP.ps1` → `1_PublishIdP.ps1`）、`container/Common/CheckPublishFreshness.ps1` |

- 汎用的な部品の一部は、**Open 棟梁へ移した**（OTR #634。`DPoPProof`・`RemoteJwkSetStore`・`SAML2Metadata` など）。\
  汎用認証サイト側も、移した後の部品に切り替えた（「OTR移行後取込」。#294）。

#### 後方互換性

| 変更 | 影響 |
| --- | --- |
| `subject_types` の既定 `public`、`uname` の廃止（#151） | `sub` の値が変わりうる。対応表（`SubjectIdentifier`）で引き継ぐ |
| `redirect_uri` の厳密比較（#263） | 大文字小文字の違う登録値では通らない |
| PKCE・Implicit / ROPC の既定（#220） | 雛形のままでは Implicit / ROPC が使えない（設定で戻せる） |
| 有効期限の検証（#188・#229） | 期限切れの code・refresh_token・Request Object が拒否される |
| DDL の追加・変更（`ConsentGrant`・`SubjectIdentifier`・`FIDO2Data` ほか） | 既存の DB にスキーマの移行が要る（`CompareDdl.ps1` で突き合わせ） |
| WebAuthn（#137） | net48 版では使えない。net10.0 版は登録をやり直す |
| 独自 scope `userid` の廃止（C-26） | 要求すると `invalid_scope` になりうる |
| 独自 scope `auth` の登録要（C-27） | 同意画面を飛ばしていたクライアントは、登録に `auth` を明記する必要がある |
| 登録種別の項目名 `client_mode`（#294） | 設定・DB の項目名の書き換えが要る |
| 設定の再編、`EnableOpenIDConnect` の削除（#294・#314） | 設定ファイルの移行が要る |
| Implicit を閉じた配備での Hybrid の拒否（#314） | `code token` などを使う RP は、`EnableImplicitGrantType` を `true` にするか、フローを変える |
| fapi2 の `client_assertion` の `aud`（#323） | 既存の fapi2 のクライアントは、`aud` を `issuer` にする |
| `OAuth2Revocation.ExpiresAt` の追加、`IssuedToken` 表の削除（#322・#321） | 配備済みの DB に列を足す（`CONFIGURATION.md`） |
| Open 棟梁の部品の利用 | Open 棟梁の 03-30（OTR #634 を含む版）が必要。Basic の `:` の扱い（OTR #643）は、Open 棟梁の作業中ブランチの変更を前提にしたテストになっている |
| `Users.ConcurrencyStamp` の追加、外部キーの子の列のインデックス（#316・#329） | 配備済みの DB に列とインデックスを足す（手順は `CONFIGURATION.md`） |
| 楽観排他の競合（#316・#331） | 同じ利用者への同時の更新が、失敗として返ることがある（数え・スタンプなどは内部でやり直す） |
| 雛形のクライアント名、`SPA_Application` のパブリック化、`AuthenticationDevice` の追加（#334 ほか） | 雛形から設定を作っている場合は、名前で参照している箇所と、`SPA_Application` の `client_secret` を見直す |
| スタブの環境変数の廃止、`Container` → `container`（#340 ほか） | スタブの管理者・テスト利用者・テスト用の口の設定は、`appsettings.json` に書く。大文字小文字を区別する環境では、パスを直す |
| Request Object・`client_assertion` の検証の厳格化（#336） | `aud` が `issuer` でない、FAPI の登録で `exp`・`nbf` が無い・寿命が 60 分を超える、`sub` が `client_id` でない要求が断られる |
| 認可サーバ自身の口と証明書の設定の分離（#339） | `/jwkcerts`・`/ros`・`/par` のパスと、自分の証明書（`RsaCerFilePath`・`EcdsaCerFilePath` ほか。空なら `SpRp_*CerFilePath`）を Config で読む。`SpRp_Isser` → `SpRp_Issuer`（雛形・コンテナ・ツール）。改名前の名前・新旧の食い違いは、起動時に警告する |
| FAPI の要件の登録ごとの強制（#346） | `Saml2OAuth2Data` に 4 列を追加（既定は false。ALTER は `CONFIGURATION.md`）。登録で有効にすると、PAR・署名付き Request Object・DPoP・証明書の無い要求が断られる。`tls_client_auth` で認証した `client_credentials`・ROPC・`device_code` のトークンは、証明書に縛られる |
| `mpas_dev.bat` の環境変数（#344） | `OT_OTR_PATH`・`OT_MPAS_PATH` で Open 棟梁・MPAS の場所を指定できる（古い名前は読まない） |

#### 2026-11-02 〜 11-09 にマージした変更

前回（11-05）は作業中ブランチだった分（PR #330・#333・#338）と、その後の #336〜#347（PR #349 まで）。\
中心は、**同時実行と DB の方言による不具合を、型ごとに全モジュールで見直したこと**（#331）と、**Open 棟梁の厳格化・部品の追加への追随**、**FAPI の要件の登録ごとの強制**（#346）である。

| Issue | 内容 |
| --- | --- |
| #316（E-14） | `Users` に楽観排他の列（`ConcurrencyStamp`）を足した。並行した更新が消し合っていた。競合したら失敗にし、失敗の数え・スタンプ・2FA の切り替えは読み直してやり直す |
| #327 | DB のストアで、WebAuthn の資格情報を持つ利用者の名前を変えると、外部キーで 500 になっていた（1 つのトランザクションで消す・更新する・入れ直す） |
| #328 | poll の CIBA が DB のストアで 500 になっていた（`client_notification_token` を保存のキーに使っていた） |
| #329 | DB のストアで、利用者の削除がデッドロックで 500 になることがあった。外部キーの子の列にインデックスが無く、連鎖削除が表全体をロックしていた（3 方言の DDL にインデックスを追加） |
| #331 | **類似不良を全モジュールで見直した**。型ごとに再現したものを直し、再現しなかったものは理由を残した。読んで書き戻す形（失敗の数え・同意の記録）、読み取りの失敗を「無い」として返していた、結果を見ない更新、確かめてから入れる形、画面からの更新と同じ利用者の行の更新の競合（読み直して当て直す）、Oracle で 4000 文字を超える値で 500（引かずに「無い」とする）、テストの時間依存と Playwright の読み込み待ち |
| #332 | 認可コード・`device_code`・`auth_req_id`・refresh_token の引き換えを原子的にした（同じ値の同時の要求に、1 回だけ発行する）。SQL Server のデッドロックは、やり直しても結果が変わらない書き込みに限ってやり直す |
| #320 | Basic 認証が復号前の値で通ったら、`client_id` を OPERATION ログに警告として記録する（Open 棟梁の `GetCredentials(..., out bool usedRawValue)`。OTR #643 の作業中ブランチ）。振る舞いは変えない。Open 棟梁 4.0 で復号前の値の照合をやめることへの備え |
| #334 | 雛形の ID 連携の設定をコメントにした（既定では使わない）。認証デバイスの Android / iOS 版を専用のクライアント（`AuthenticationDevice`）に分けた（`Native_Application` と共用で、端末の登録が 401 になっていた） |
| #324 | 単体テストのプロジェクトを新設（`Tests/UnitTests`。net10.0。`[Basis]` 必須）。WebAuthn のアサーションの検証、`SigningKeys`、`SelectJwsFromCertificate` など。E2E が通っていなかった管理の画面と自己テストの入口に E2E を追加 |
| #325 | E2E の断続的な失敗の修正（net48 版のロールの詳細、mem のストアでの読み取り中の書き換え、2 つのサイトが同時に E2E 用のクライアントを作る場合、Playwright の待ち） |
| #294 | net48 版と net10.0 版の差を揃えた。製品のコードに混ざったテストの処理を切り出した |
| — | 雛形（`_app.config`・`_appsettings.json`）：テスト用のクライアントを役割の名前に改名（`TestClient1`〜`4`・`6` → `FAPI1_Client`・`FAPI2_Client`・`Device_Client`・`FAPI_CIBA_Client`・`RequirePKCE_Client`。`client_id` は変わらない。`TestClient5` は E2E の種データへ）。`SPA_Application` をパブリック クライアントに。`MVC_Sample`・`WebForms_Sample` に SAML2 の ACS を追加（OTR #649 のサンプル用） |
| — | スタブ：`.env.sample` の値を消し、手元の `appsettings.json` を土台にした（`STUB_ADMIN_*`・`STUB_TEST_USER_PWD`・`STUB_LOCKDOWN_TEST_ENDPOINTS` を廃止）。`Container` を `container` に改名 |
| #336 | Open 棟梁の検証の厳格化（OTR #647・#651・#653〜#655）を取り込んだ（C-59 の表を参照）。自己テストの access_token は、期待値を渡す版の `AccessToken.Verify` で検証（`CS0618` をすべて解消） |
| #337 | Open 棟梁側で解消した制約（OTR #592・#601・#603・#654・#661〜#664）への回避策と、古いコメントを整理。自己テストの CIBA の要求を Open 棟梁の `CibaAuthZRequestAsync` で送る、CIBA のクレームを `TryGetStringClaim` で読む、`exp`・`nbf` を補助関数で読む |
| #339 | 認可サーバ自身の口（`/jwkcerts`・`/ros`・`/par`）と公開鍵を、Open 棟梁のクライアント役の設定から分けた（OTR #666 への追随）。証明書は `*CerFilePath` で読み、空なら従来の `SpRp_*CerFilePath`。`SpRp_Isser` → `SpRp_Issuer` |
| #340・#342 | E2E の IdP コンテナを Stub と同じ作法に（`1_PublishIdP.ps1`・`2_DockerComposeUp.bat`・`3_DockerComposeDown.bat`）。publish の成果物がソースより古ければ警告。`container\` などのバッチを ASCII（英語）に（コード ページ 932 で化けるため） |
| #341・#345 | 自己テストの FAPI1・FAPI2 のボタンを、Open 棟梁の部品で仕様に沿った形に（`private_key_jwt` ＋ `code_verifier`、`RequestObject.Create`、PKCE（S256）、`token_endpoint_auth_method` に沿ったクライアント認証、「FAPI2 CC, PAR, MTLS」のボタン）。MTLS の `invalid_client` の理由をログと画面で分かるように（判定は変えていない） |
| #344 | `mpas_dev.bat` が、Open 棟梁と MPAS の場所を環境変数 `OT_OTR_PATH`・`OT_MPAS_PATH` から読む（OTR #652） |
| #346 | D-16（上記の D の表）。段階 1（登録と列）→ 段階 2（判定）。別モデルのレビューの指摘で、送信者の拘束を必須にした登録への、`token` を含む `response_type` の拒否を追加 |
| #335・#347・#343 | **品質の羅針盤の運用**：期待値の変更の検出器を、共通の本体（`OpenTouryoCodingAgentAssets`）の写しと、このリポジトリの規則（`root/rules.psd1`）に置き換え。別モデルのレビューをサブエージェント `quality-reviewer`（`sonnet`）で回す形に。Open 棟梁との差から、エージェント向けのインストラクション（`AGENTS.md`・`CODING.md`・Issue テンプレート）を取り込んだ |

#### 2026-11-09 〜 12-04 にマージした変更

前回（11-14）は作業中ブランチだった分（`5th_agent` の後半。#350〜#371）と、その後の `5th_agent`・`6th_agent`（PR #357 〜 #464 の 17 本）。\
`8a1c8e4e` からの規模は、176 コミット（マージ除く）、389 ファイル、+53,203 / −7,229。\
中心は、**OpenID Foundation の Conformance Suite（適合性テスト）を手元と CI で回す仕組み**（#350・#415〜#417・#426・#439。D-14）と、それで見つかった**仕様への不適合の修正**、**FAPI 1.0 / 2.0・CIBA の要件の強制**、**OP が外へ出す要求のポリシー**、**SAML2 の IdP の仕様への適合**、**別のサイトに置かれた RP・SP との間の Cookie（SameSite）への対応**である。

**適合性テスト（D-14）**

| Issue | 内容 |
| --- | --- |
| #350 | **適合性テストの土台**（`container/CTS`。Conformance Suite を release-v5.3.4 に固定し、相手の OP（net10.0 版・mem）と 1 つの compose に置く。`RunTestPlan.ps1`）。OIDC（Basic・Config・Implicit・Hybrid・form_post・ログアウト 3 種・動的登録）、FAPI 2.0 Security Profile（`private_key_jwt`＋DPoP、MTLS）、FAPI 2.0 Message Signing、FAPI 1.0 Advanced、FAPI-CIBA を回せるようにし、品質の羅針盤と文書に組み込んだ |
| #351・#369・#385 | スタブがクライアント証明書（MTLS）を受けられるように。適合性テストの OP の TLS 1.2 の暗号スイートを BCP 195 のものに絞った。FAPI 2.0 Message Signing・FAPI 1.0 Advanced・FAPI-CIBA の前提に合わせた登録と設定（アプリのコードは変えていない） |
| #415・#416・#417 | #398（`aud` を issuer に限る）で止まる 24 モジュールを、`aud` を緩めた手元の版で最後まで回した（#415）。FAPI 2.0 Security Profile の 4 プランなどを足し、**リリースの前には全 25 プランを回す**と決めた（#416）。REVIEW（画面の写しで合否を付ける判定）の基準 `ReviewBaseline.csv` と比べる `ExtractReview.ps1` を足し、**合否はエージェントが付けて人が承認する**形にした（否の 5 件は #422・#427 で直した。#417） |
| #426・#439・#440 | OIDC の動的登録版・`code` 以外の `response_type` を足し、**全 56 の組**（OIDC 42・FAPI 14。所要 3 時間）になった（#426）。**Linux の pwsh で回せる**ようにし、モジュールごとの基準 `ResultBaseline.csv` と比べる `CompareResults.ps1`・`RunPlans.ps1` を足した。CI は **`conformance.yml`**（`ubuntu-latest`。56 の組を 10 の群に分けて並列。契機は master 宛ての PR・手動・週 1 回。#439）。自動操作が時々落ちた原因（サインインの画面のボタンのハンドラを jQuery の ready の中で付けていた）を直した（#440） |
| #414 | **署名した UserInfo の応答**（OIDC Core §5.3.2）は**対応を見送った**（D-17）。適合性テストの `oidcc-userinfo-rs256` が落ちる理由を `container/CTS/README.md` に書いた |

**応答・認可要求の仕様への適合**

| Issue | 内容 |
| --- | --- |
| #352・#355 | fapi2 の暗号化した `id_token`（Nested JWT）の中の JWS：`kid` を署名した IdP の鍵のものに（以前は暗号化に使うクライアントの鍵の `kid` で、RP が検証できなかった）。署名の `alg` を登録の `id_token_signed_response_alg` に |
| #353・#354 | トークン応答と PAR の応答の `expires_in` を JSON の数値で返す（RFC 6749 §5.1・RFC 9126 §2.2。以前は文字列）。値の無い `email`・`phone_number` を、名前ごと返さない（OIDC Core §5.3.2） |
| #359・#360・#361 | POST の認可要求を受ける（OIDC Core §3.1.2.1。GET の認可要求へ 303 で送り返す。POST のまま処理するのは #372 で残件）。access token を返さない応答の `id_token` を仕様に合わせた。`response_type=code token` で `nonce` を必須にしない |
| #362・#446 | 引けない `request_uri` を、クエリだけで続けずに断る（OIDC Core §3.1.2.6）。**`request` パラメタ（値で渡す Request Object）を黙って無視せず、`request_not_supported` のエラー画面にした**（OIDC Core §6.1。PAR は従来どおり `request` を受ける） |
| #374 | **外部の `request_uri` に対応した**（OIDC Core §6.2・§15.2。C-70）。登録の `request_uris`（https・5 件まで。`Saml2OAuth2Data.RequestUris` 列）だけを専用の `HttpClient`（10 秒・64KB）で取りに行き、署名を検証して `urn:` に預ける。Discovery で `require_request_uri_registration: true` を広告 |
| #377・#380・#403・#404 | PAR・`/ros` に預ける Request Object：認可要求の値が JSON の文字列でなければ `invalid_request_object`（以前は預かって 500 になっていた。C-65）。中の `request_uri` を断る（RFC 9126 §2.1）。日付の形の文字列（`state` など）を `Date` に変えずに読む（C-66）。payload を UTF-8 で読む（以前は日本語の `state` が `?` になっていた。C-67） |
| #378・#379 | JARM：`state` を送らない要求の応答に `"state": null` を入れない。Discovery の `response_modes_supported` に `jwt` を広告 |
| #413・#420 | PAR・`/ros` で預けた `request_uri` を、redirect_uri へエラーを返したとき（`access_denied`・`login_required` など）にも消す（RFC 9126 §4・§7.3。以前は成功したときだけ） |
| #433 | `response_mode=form_post` の応答を、redirect_uri が http・https のときだけ返す（以前は `javascript:` などでも OP のオリジンで自動 submit されていた。C-74） |
| #443 | ROPC で資格情報が通らないときの error を、`access_denied` から **`invalid_grant`** に（RFC 6749 §5.2） |
| #453 | **id_token の `at_hash`・`c_hash`・`s_hash` を、署名の `alg` のハッシュで作る**（384 は SHA-384、512 は SHA-512。OIDC Core §3.1.3.6）。以前は SHA-256 固定で、Open 棟梁の `IdToken.Verify`（OTR #730）に断られていた。SAML2 の応答を断った理由に `NotYetValid`（OTR #733）（OTR #742 への追随） |

**クライアント認証・トークンの発行と失効**

| Issue | 内容 |
| --- | --- |
| #363・#408・#410 | `jwks_uri` の鍵：入れ替えた RP の `client_assertion` は、知らない `kid` ならその場で取り直す（上限 3 秒）。**Request Object・CIBA の署名した要求・JWT Bearer グラントの `assertion` の検証にも、`jwks_uri` の鍵を使う**（以前は登録の列の鍵だけで、`jwks_uri` だけを登録したクライアントは使えなかった。C-71・C-72）。JWT Bearer は RS256・PS256・ES256 を受ける |
| #368・#371・#397・#398 | `client_assertion_type` の無い `client_assertion` を断る（RFC 7521 §4.2）。**クライアント認証の `aud` は issuer の唯一の値だけを受ける**（RFC 10070 §4・§5。以前はトークン エンドポイント・PAR の口の URL も受けていた）。CIBA の流れと JWT Bearer グラントは、トークン エンドポイントの URL も受けるまま。配列の `aud` は断るまま |
| #370・#395 | Request Object を、登録の鍵とヘッダの `alg`（RS256・PS256・ES256）で検証する。JARM の署名 `alg` を登録の `authorization_signed_response_alg` で選べる。`client_assertion` も受ける `alg` を決めてから、合う鍵で検証する（OTR #664）。**FAPI の登録（fapi1・fapi2・fapi_ciba）は PS256・ES256 だけで、RS256 を断る**。CIBA の署名した要求も PS256・ES256 |
| #394 | **FAPI の登録は、署名の `alg` を登録していなければ ES256 で署名する**（以前は RS256。id_token・access_token・logout_token・JARM に効く。FAPI 1.0 Advanced §8.6） |
| #387 | CIBA・Device のトークン要求で、`auth_req_id`・`device_code` を出したクライアントとの照合を、**状態を見る前に**行う（以前は、値を知る別のクライアントが先に引くと、正規のクライアントが結果を受け取れなかった。`CibaData.ClientID` 列を追加。C-60） |
| #421 | **認可コードが再利用されたら、そのコードから出したトークンを失効させる**（RFC 6749 §4.1.2）。コードに認可の ID を持たせ（access_token のクレーム `urn:mpas:authorization_id`、refresh_token の一族）、引き換えたコードは消さずに使用済みの印（`AuthenticationCodeDictionary.UsedDate`）を立てる。refresh_token の失効でも、同じ認可から出した access_token を失効させる（RFC 7009 §2.1。E-13） |
| #412 | Open 棟梁の 5th_agent（OTR #714・#717）に追随し、上流で直った分の回避を外した。受ける JWT は `nbf` が 10 秒先までなら受け、`iat` も確かめる（OTR #689。C-73） |
| #461 | `tls_client_auth` の証明書の認証を、`/par`・`/ciba_authz`・`/introspect`・`/revoke` でも E2E で測る。net48 版（IIS）で、クライアント証明書を求める口にこれらが抜けていたので、`13_CONFIGURATION.md` に足した |

**FAPI・CIBA の要件の強制**

| Issue | 内容 |
| --- | --- |
| #365・#366・#367 | PAR の DPoP ヘッダの鍵に認可コードを縛る（RFC 9449 §10.1）。**FAPI 2.0 の登録では S256 の PKCE が必須**。`refresh_token` を入れ替えず、秘密を持つクライアントの `refresh_token` は DPoP の鍵に縛らない（FAPI 2.0 Security Profile §5.3.2） |
| #381・#382・#383 | **fapi1 の登録の認可要求を、FAPI 1.0 の MUST どおりに断る**：code を出す要求は JARM の `response_mode` だけ（#381）、`openid` の要求は Request Object の中に `nonce` が必須（#382）、PAR の要求は S256 の PKCE が必須（#383） |
| #422・#424・#429 | FAPI の登録では redirect_uri を省けない（#422）。fapi2 でも、非対称の証明（`private_key_jwt`・mTLS）なら `client_credentials` を使える（#424）。**fapi2 は、登録の項目によらず、DPoP の鍵にも証明書にも縛れないトークン要求を断る**（FAPI 2.0 SP §5.3.2.1 の 4。D-16。#429） |
| #423 | `tls_client_auth` で認証し DPoP で縛るトークンは、証明書を必須にしていない登録なら DPoP の鍵だけに縛る（以前は証明書にも縛っていた） |
| #384・#388 | FAPI の登録のトークンの `/userinfo` に `x-fapi-interaction-id` を付けてログに残す。CIBA の署名した要求の寿命を 60 分までに（FAPI-CIBA ID1 §5.2.2 の 9） |

**OP が外へ出す要求**

| Issue | 内容 |
| --- | --- |
| #375・#376・#405・#406 | 外へ出す要求に**時間 30 秒・応答 1MB の上限**（`OutboundHttpTimeoutSeconds`・`OutboundHttpMaxResponseBytes`。以前は 100 秒・上限なし。C-69）。動的登録で取りに行く URL（`jwks_uri`・`sector_identifier_uri`）を**アドレスでも絞る**（内部のアドレス・ループバックの `http` を既定で断る。`OutboundUrlAllowLoopbackHttp`・`OutboundUrlAllowedHosts`。C-68）。登録の `jwks_uri` は、リダイレクトを追わない専用の `HttpClient` で（OTR #718 の版）。要求先の分類ごとにプロキシの組を選ぶ（`ProxyFor*`。Back-Channel Logout は OP のクライアント証明書を出さない。E-18） |
| #364 | 動的登録の `sector_identifier_uri` を取りに行って検証し、保存し、`pairwise` の登録ではそのホストを Sector にした（`SectorIdentifierUri` 列） |
| #407 | アクセス トークンの検証と `/jwkcerts` を、控えた署名鍵の表（`SigningJwkSet`）から引く。`JwkSet.json` の置き換えと重なっても 500 にしない（B-13） |

**SAML2・ID 連携・ログアウト・画面**

| Issue | 内容 |
| --- | --- |
| #389・#390・#391・#392・#393・#400 | **SAML2 の IdP を SAML の仕様に合わせた**：応答の `Audience` を ACS の URL から **SP の entityID** に（SAML Profiles §4.1.4.2。#389）。形の合わない要求の ID・マークアップの文字を含む NameID を入れない（部品の文字列置換で、署名する応答の構造を外から変えられた。C-62。#390）。SP の役で作る要求に `Destination` を入れる（OTR #693。#391）。**要求の `Destination` を受けた口の URL と照合**し、合わなければ捨てる（C-63。#392）。Redirect の送り先がクエリを持つと `?` が 2 つになっていた（#393）。**署名を確かめられない要求（鍵を登録していない SP を含む）を断る**（以前は「鍵が無ければ通す」。C-64。#400） |
| #445・#450・#463 | **SAML2 の IdP の応答を、要求の `ProtocolBinding` によらず HTTP-POST だけで返す**（SAML Profiles §4.1.2 の MUST NOT。以前は指定が無ければ HTTP-Redirect で返していた）。ID 連携の AuthnRequest の `ProtocolBinding` も HTTP-POST に。SP の ACS URL（`redirect_uri_saml`）を空白区切りで n 件登録できる（#463） |
| #448・#449・#455・#456・#457 | **別のサイトに置かれた RP・SP・上流 IdP との間で、認証 Cookie（SameSite=Lax・Strict）が付かずに失敗していた箇所を直した**：ID 連携の途中の状態を SameSite=None・Secure の Cookie（`IdFederationStateCookie`。20 分、1 回だけ読む）に移し、**開始で控えた状態の無い戻りを断る**（以前は連携を始めていないブラウザでも上流の応答でサインインできた。#449）。未サインインで POST で届いた AuthnRequest を Cookie に預け、サインインの後に続きの口（`?saml2_resume=1`）で続ける（#448・#456）。RP のサイトから POST した `/end_session` で、サインインが見えなければ同じサイトから送り直させる（以前はログアウトせずに RP へ戻していた。#455）。下流 IdP の一巡・Front-Channel Logout・iframe の中の `prompt=none` をブラウザの E2E で測る（#457） |
| #358 | OIDC の ID 連携で、**上流の鍵（期待する issuer ＋ `jwks_uri` か証明書）が決まらなければ断る**（以前はこの配備の鍵と `SpRp_Issuer` で検証していた） |
| #426 | `post_logout_redirect_uri` を空白区切りで n 件。**動的登録でログアウトの登録項目を受ける**（`post_logout_redirect_uris`・`frontchannel_logout_uri`・`backchannel_logout_uri` ほか。URI の確かめつき。C-77） |
| #427・#430 | 承認の画面に、`logo_uri`・`policy_uri`・`tos_uri`・`client_name` を出す（https だけ。D-18）。画面に出す名前を、識別の名前とは別の列 `ClientDisplayName` に持つ |
| #437・#459 | 動的登録の `redirect_uris` を整形された絶対 URI に限り、`file` を断る（以前は Linux で相対パスが通っていた。C-76）。ほかの 9 つの URI 項目は http・https の絶対 URI だけ（以前は `javascript:`・`data:` も登録できた。E-19。OTR #728 の `TryCreateAbsoluteUri`）。秘密の比較を OTR #735 の `FixedTimeComparer` に |
| #425・#431 | テスト用の資源 `/TestResource`（`TestResourceWebAPI`。`IsDebug` かつ閉じていない配備だけ）。テスト用の口 `TestHybridFlow` を、既定の経路から来ても閉じる（以前は既定の経路で 500。C-75） |

**CI・Linux・文書・テスト**

| Issue | 内容 |
| --- | --- |
| #348・#435・#401 | **GitHub Actions の `build-and-test.yml`**：build（net48・net10.0 と単体テスト）、`e2e-windows`（両版の E2E、ストアの種類 mem・sql・ora・npg。DB と上流 IdP は WSL2 の Docker）、`e2e-linux`（net10.0 版。Windows と同じ数で通る）。スタブを Linux の pwsh で扱える |
| #434 | clone と雛形だけで net10.0 版が起動する（`_appsettings.json` のリソースの参照先を、このリポジトリに。ログ名に `_Core` を付ける） |
| #419・#399 | `root/` の運用文書 5 本を番号付きの名前に（`CHEATSHEET.md` → `10_CHEATSHEET.md`、`CODING.md` → `11_CODING.md`、`BUILDING.md` → `12_BUILDING.md`、`CONFIGURATION.md` → `13_CONFIGURATION.md`、`TESTING.md` → `14_TESTING.md`）。**`ANALYSIS-IdP.md` を観点ごとの 5 本**（`ANALYSIS-IdP/ANALYSIS-IdP.{history,function,configuration,testcase,implementation}.md`）に分け、入口にした。分析の中で #445・#446 を見つけた |
| #335 | 品質の検出器の写しを上げた（後のコミットでの承認 `Expectation-Change-For:`、提案の検査 `-Proposed`）。判定の用例を `root/files/tools` へ |
| #356・#373・#409・#447・#454・#460 | E2E の足場の修正（毎回観測に落ちて何も判定していなかった RT-184.2、送信箱の読み直し、`max_age` の窓、直列化と待ち）。製品のコードは変えていない |

- **ANALYSIS-IdP の状態**（`origin/develop` の時点）：区間で解決したのは B-13・C-74〜C-77・D-16（強化）・D-18・E-13・E-18・E-19。D-17 は見送り。**D-14 は仕組みを入れた**（行の本文は OIDC 11・FAPI 5 プランの頃の記述のままで、56 の組・CI は `container/CTS/README.md` にある）。\
  **残りは E-1**（Minimal Hosting への移行）、**E-8**（`AccountController` からの STS の切り出し。partial への分割までは済）、**E-15〜E-17**（#294 で記録に留めたもの：複数のクライアント認証の方法を送っても断らない、CIBA のプッシュを送れなかった要求が期限まで残る、`user_code` の大文字小文字の区別がストアで違う）。

**構造の変化**

| 区分 | 内容 |
| --- | --- |
| 追加 | `container/CTS`（適合性テスト。`RunTestPlan.ps1`・`RunPlans.ps1`・`CompareResults.ps1`・`ResultBaseline.csv`・`ExtractReview.ps1`・`ReviewBaseline.csv`） |
| 追加 | `.github/workflows/build-and-test.yml`・`conformance.yml`・`otr-assemblies.yml`、`root/programs/3_BuildLibsFromLocalRepo.bat` |
| 追加 | `CommonLibrary/Extensions/Sts/OutboundUrlPolicy`・`ExternalRequestUri`、`Network/OutboundHttpLimits`、`Util/Sts/SigningJwkSet`・`ClientDisplay`、`Util/IdP/IdFederationStateCookie`・`Saml2PendingRequestCookie`、`Util/Test/TestResource` |
| 追加 | 両版の画面：`Views/Account/EndSessionResubmit.cshtml`・`_ClientDisplayPartial.cshtml` |
| 改名・分割 | `root/` の運用文書 5 本（#419）、`root/programs/ANALYSIS-IdP.md` → 入口 ＋ `ANALYSIS-IdP/` の 5 本（#399） |
| 変更 | スタブ・適合性テストの起動・停止を `.ps1` に（`.bat` は `.ps1` を呼ぶだけ。#401・#439） |

**後方互換性に影響する変更**

| 変更 | 影響 |
| --- | --- |
| **DDL**：`Saml2OAuth2Data` に `SectorIdentifierUri`（#364）・`RequestUris`（#374）・`ClientDisplayName`（#430）、`CibaData` に `ClientID`（#387）、`AuthenticationCodeDictionary` に `UsedDate`（#421）。`RedirectUriSaml`・`PostLogoutRedirectUri` を 2000 文字に（#463・#426） | 配備済みの DB に列を足す（ALTER は `13_CONFIGURATION.md`）。**`CibaData.ClientID` を足さないと `/ciba_authz` が失敗する** |
| `expires_in` の型（#353）、値の無い `email`・`phone_number`（#354）、JARM の `"state": null`（#378） | 文字列で読んでいた RP は数値で読む。クレーム・パラメタが名前ごと無くなる |
| **クライアント認証の `aud` は issuer だけ**（#398）、型の無い `client_assertion` を断る（#368） | トークン エンドポイント・PAR の口の URL を `aud` にする RP は `invalid_client` になる（CIBA の流れと JWT Bearer グラントは除く） |
| **FAPI の登録**：既定の署名 `alg` が ES256（#394）、`client_assertion`・Request Object・CIBA の要求の RS256 を断る（#370・#395）、fapi1 で JARM・`nonce`・PAR の S256 が必須（#381〜#383）、redirect_uri が必須（#422）、fapi2 で S256 の PKCE・送信者の拘束が必須で `refresh_token` を入れ替えない（#366・#367・#429）、CIBA の要求の寿命は 60 分まで（#388） | **OP に EC の署名鍵が要る**（RSA のまま移るなら登録に PS256 を書く）。条件を満たさない要求は `invalid_request` などで断られる |
| `tls_client_auth` ＋ DPoP の拘束（#423）、fapi2 の `client_credentials`（#424） | 証明書を必須にしていない登録のトークンは `cnf` から証明書の拘束が外れる。fapi2 の非対称の証明の `client_credentials` が通るようになる（緩和） |
| 認可要求：引けない `request_uri`（#362）、`request` パラメタ（#446）、文字列でない値・中の `request_uri`（#377・#380）、http・https 以外の form_post（#433） | 以前は通っていた（または 500 になっていた）要求が、エラー画面・`invalid_request_object` で断られる |
| ROPC の error が `invalid_grant`（#443） | error の値で分岐していたクライアントは直す |
| 認可コードの再利用・refresh_token の失効で、同じ認可のトークンをまとめて失効（#421） | access_token に `urn:mpas:authorization_id` が入る。更新の前に作ったコードは失効させられない（従来どおり） |
| `jwks_uri`・`sector_identifier_uri` の行き先の制限、外へ出す要求の上限（#375・#376・#405） | **ループバックの `http`・内部のアドレスに解決される URL を既定で断る**。1MB を超える応答・リダイレクトする `jwks_uri` は取得の失敗 |
| プロキシの組（#406） | Back-Channel Logout は OP のクライアント証明書を出さず、リダイレクトを追わない。外部ログインのプロキシの選び方が、net48 版・net10.0 版で一部変わった（`ProxyForExternalLogin` で指定する） |
| 動的登録の確かめ（#426・#430・#437・#459） | 以前は登録できた URI・`client_name` が `invalid_client_metadata` になる。PUT でログアウトの項目を省くと消える |
| **SAML2 の IdP**：`Audience` が SP の entityID（#389）、署名の無い要求・`Destination` の合わない要求を断る（#392・#400）、応答は常に HTTP-POST（#445） | `Audience` を ACS の URL と照合する SP（`SpRp_Saml2SpEntityId` の無い Open 棟梁の SP など）は通らない。**SP の鍵の登録が必須**。応答を HTTP-Redirect で受けていた SP は、ACS で POST を受ける |
| OIDC の ID 連携で上流の鍵が必須（#358）、控えた状態の無い戻りを断る（#449） | 上流と下流が鍵を共有する 1:1 の構成は、エラー画面になる。途中の状態の Cookie は https が前提（`13_CONFIGURATION.md`） |
| POST の `/end_session` の応答（#455） | サインインが見えないとき、302 ではなく 200（送り直しのページ）になる |
| net10.0 版の設定の雛形・ログ名（#434）、設定キー `TestResourceWebAPI`・`Outbound*`・`ProxyFor*`（#425・#375・#376・#406） | 既存の `appsettings.json` は手で合わせる |
| net48 版（IIS）の mTLS の口（#461） | クライアント証明書を求める口に、`/par`・`/ciba_authz`・`/introspect`・`/revoke` を足す |
| 運用文書の改名（#419）、`ANALYSIS-IdP.md` の分割（#399） | 古い名前へのリンクは切れる |
| `nbf` の許容幅 10 秒（#412） | 1 秒先でも断っていた JWT を受ける（緩和）。未来の `iat` を断る |

#### 作業中ブランチ（develop に未マージ）

**`develop` にもまだ入っていない。** `origin/6th_agent`（`de8797ce`。2026-12-04、2 コミット、11 ファイル、+382 / −219）の内容で、\
レビュー・マージの前なので、変わりうる。**製品のコードの変更は無く、テストと CI だけ**である（このブランチには、`develop` 側の PR #464 のマージ分がまだ入っていない）。

| Issue | 内容 |
| --- | --- |
| #465 | ブラウザの E2E の RT-449.1・RT-457.1 の「別のサイト」のケースを、本物の別サイト構成で回す（以前は上流のページを Playwright の経路で横取りして見立てていた）。下流を `127.0.0.1` でもう 1 つ起動する |
| #466 | RT-457.3 で、受け口への移動が確定するまで待ってから次の移動を始める（CI の負荷で割り込まれていた） |

## 参考

- [汎用認証サイトのリリース情報](OTR_MPASReleaseInfo)
- [詳細なリリース情報（03-00〜）](OTR_ReleaseDetails03)（Open 棟梁側の対応する変更）
- MultiPurposeAuthSite リポジトリ：`root/programs/ANALYSIS-IdP.md`（と `ANALYSIS-IdP/` の 5 本）、`root/13_CONFIGURATION.md`、`root/14_TESTING.md`、`container/CTS/README.md`
- [Compare 02-00...develop · OpenTouryoProject/MultiPurposeAuthSite](https://github.com/OpenTouryoProject/MultiPurposeAuthSite/compare/02-00...develop)

---

Tags: 再構築
