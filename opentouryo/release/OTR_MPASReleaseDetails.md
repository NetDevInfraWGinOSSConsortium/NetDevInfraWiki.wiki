# 詳細なリリース情報（汎用認証サイト）

- [TOP](OTR_FrontPage) > [リリース](OTR_Release) > 詳細なリリース情報（汎用認証サイト）
  - [汎用認証サイトのリリース情報](OTR_MPASReleaseInfo)
  - [詳細なリリース情報（03-00〜）](OTR_ReleaseDetails03)

## 概要

MultiPurposeAuthSite（汎用認証サイト、MPAS）リポジトリの **Git のタグ間の差分を読んで**作った、詳細なリリース情報。\
利用者向けの要約は [汎用認証サイトのリリース情報](OTR_MPASReleaseInfo) を参照。

- 対象：`C:\MultiPurposeAuthSite` のクローン。未リリース区間は **`origin/develop`**（`d72c6a0f`、最終コミット 2026-11-01、PR #326 のマージ）を基準にする。\
  `develop` に未マージの作業中ブランチ（`origin/5th_agent`、`1920decc`、2026-11-05）は、[別の節](#作業中ブランチdevelop-に未マージ)に分けて書く。\
  （2026-11-05 に確認。2026-10-28 時点の作業中ブランチの内容は、PR #319・#326 でマージされたので、未リリース区間の本文に統合した）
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
| [02-00 → develop](#02-00--develop未リリース) | 2022-04-05 〜 2026-11-01 | 431（PR 20） | 879 ファイル、+313,881 / −57,417 |
| （参考）[develop → 作業中ブランチ](#作業中ブランチdevelop-に未マージ) | 2026-11-01 〜 2026-11-05 | 38 | 176 ファイル、+8,246 / −1,581 |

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
| 5th_agent | 10-23 〜 11-01 | #294・#314〜#323 | **責務ごとの分割と、分割した単位ごとのレビュー**（#294。106 コミット。A-15〜A-17・B-9〜B-12・C-26〜C-57 を検出して修正）、設定の再編、Open 棟梁へ移した部品への切り替え、テスト用のスタブ、**品質の羅針盤**（#315） |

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

- **残り**：D-14（適合性テスト：OpenID Foundation Conformance Suite を回す手順）、E-1（Minimal Hosting への移行）、E-8（`AccountController` からの STS 部分の切り出し。partial への分割までは済）。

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

#### 作業中ブランチ（develop に未マージ）

**`develop` にもまだ入っていない。** `origin/5th_agent`（`1920decc`。2026-11-01 〜 11-05、38 コミット）の内容で、\
レビュー・マージの前なので、変わりうる。中心は、**同時実行と DB の方言による不具合を、型ごとに全モジュールで見直したこと**（#331）である。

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

後方互換性に影響する変更（マージされた場合）

| 変更 | 影響 |
| --- | --- |
| `Users.ConcurrencyStamp` の追加、外部キーの子の列のインデックス（#316・#329） | 配備済みの DB に列とインデックスを足す（手順は `CONFIGURATION.md`） |
| 楽観排他の競合（#316・#331） | 同じ利用者への同時の更新が、失敗として返ることがある（数え・スタンプなどは内部でやり直す） |
| 雛形のクライアント名、`SPA_Application` のパブリック化、`AuthenticationDevice` の追加（#334 ほか） | 雛形から設定を作っている場合は、名前で参照している箇所と、`SPA_Application` の `client_secret` を見直す |
| スタブの環境変数の廃止 | スタブの管理者・テスト利用者・テスト用の口の設定は、`appsettings.json` に書く |

## 参考

- [汎用認証サイトのリリース情報](OTR_MPASReleaseInfo)
- [詳細なリリース情報（03-00〜）](OTR_ReleaseDetails03)（Open 棟梁側の対応する変更）
- MultiPurposeAuthSite リポジトリ：`root/programs/ANALYSIS-IdP.md`、`root/CONFIGURATION.md`、`root/TESTING.md`
- [Compare 02-00...develop · OpenTouryoProject/MultiPurposeAuthSite](https://github.com/OpenTouryoProject/MultiPurposeAuthSite/compare/02-00...develop)

---

Tags: 再構築
