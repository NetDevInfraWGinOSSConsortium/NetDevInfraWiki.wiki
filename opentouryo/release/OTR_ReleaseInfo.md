# Open 棟梁のリリース情報

- [TOP](OTR_FrontPage) > [リリース](OTR_Release) > Open 棟梁のリリース情報
  - [汎用認証サイトのリリース情報](OTR_MPASReleaseInfo)
  - 詳細なリリース情報（[03-00〜](OTR_ReleaseDetails03)、[02-00〜02-70](OTR_ReleaseDetails02)、[01-00〜01-80](OTR_ReleaseDetails01)）

## 概要

Open 棟梁（OpenTouryo）の、**利用者向けのリリース情報**をまとめる。

- 各版で、**サポート終了・追加物件・追加機能・エンハンス・後方互換性に影響する変更**を挙げる。
- 旧版も、GitHub のタグ（`03-20` の形式）で取得できる。
- **タグ間の差分から作った詳細**は、版の系統ごとの「詳細なリリース情報」を参照（各節の末尾にリンク）。
- 汎用認証サイト（MultiPurposeAuthSite）は、[汎用認証サイトのリリース情報](OTR_MPASReleaseInfo)に分けた。

| 版 | タグの日付 | ターゲット・フレームワーク | 主な内容 |
| --- | --- | --- | --- |
| [03-30（開発中）](#03-30開発中) | — | .NET Framework 4.8 / .NET 10 | 品質の作り直し（検証の機械化・単体テスト・CI）、認証・セキュリティ部品の厳格化と修正、汎用認証サイトからの部品の移設、SP / RP のサンプル |
| [03-20](#03-20) | 2025-12-17 | .NET Framework 4.8 / .NET 10 | .NET 10 対応、.NET 8 のサポート終了 |
| [03-10](#03-10) | 2025-07-01 | .NET Framework 4.8 / .NET 8 | 旧ターゲットの整理、NLog のサポート |
| [03-00](#03-00) | 2022-04-04 | .NET Framework 4.5.2〜4.8 / .NET Standard 2.0・2.1（.NET 6） | .NET 6 対応、DX 系リポジトリの追加 |
| [02-70](#02-70) | 2021-03-30 | 〃（.NET 5） | .NET 5 対応、Docker のパラメタ置換 |
| [02-60](#02-60) | 2020-03-31 | 〃（.NET Core 3） | .NET Core 3 Desktop Packs |
| [02-50](#02-50) | 2019-09-27 | .NET Framework 4.5.2〜4.8 / .NET Standard 2.0・2.1（.NET Core 3） | SAML2・FAPI2、暗号の強化 |
| [02-40](#02-40) | 2019-03-28 | .NET Framework 4.5.2〜4.7 / .NET Standard 2.0（.NET Core 2） | 暗号・JWT の拡充、Linux（OpenSSL） |
| [02-31, 02-32](#02-31-02-32) | 2018-10 | 〃 | POCO 変換の性能修正 |
| [02-30](#02-30) | 2018-09-19 | .NET Framework 4.5.2〜4.7 / .NET Standard 2.0（.NET Core 2） | .NET Core 2・Docker 対応 |
| [02-20](#02-20) | 2018-03-23 | .NET Framework 4.5.2〜4.7 | アセンブリ名の変更、NuGet の拡充 |
| [02-13](#02-13) | 2017-12-18 | .NET Framework 4.5.2〜4.7（4.5.2 を追加サポート） | 不定期リリース |
| [02-10](#02-10) | 2017-09-27 | .NET Framework 4.6・4.7 | WebAPI 対応、OAuth2 / OIDC、NuGet 登録 |
| [02-00](#02-00) | 2017-04-03 | .NET Framework 4.6 | ASP.NET のモダナイズ、汎用認証サイト（β） |
| [01-80](#01-80) | 2016-10-07 | .NET Framework 3.5〜4.6（Visual Studio の版ごとのテンプレート） | モダン ブラウザ対応 |
| [01-72](#01-72) | 2016-04-08 | 〃 | IE11 対応、NuGet からのライブラリ取得 |
| [01-71](#01-71) | 2016-01-04 | 〃 | Visual Studio 2015 テンプレート |
| [01-70](#01-70) | 2015-10-19 | 〃 | 非同期処理サービス |
| [01-50](#01-50) | 2014-10-08 | 〃 | P 層イベント処理、ワークフロー、自動生成 |
| [01-10](#01-10) | 2014-09-30 | 〃 | OSS としての初期リリース |

- 日付は Git のタグの日付である。発表（OSSコンソーシアムのお知らせ）とは数日ずれることがある。
- ターゲット・フレームワークは、フレームワーク本体（`Public` など）のプロジェクトから読んだもの。
  02-30〜03-00 の .NET（Core）側は .NET Standard のライブラリで、括弧内はテンプレートの .NET の版である。
- 「〃」は前の行と同じ、の意。

## 詳細

### 03-30（開発中）

**未リリース。** 2026-12-03 時点の `develop` ブランチ（`origin/develop` の `310ef369`。`OpenTouryoVersion` は `3.3.0-alpha1`）の内容で、確定ではない。\
`develop` に未マージの作業中ブランチの変更は、末尾の「作業中ブランチの変更」に分けて書く（`origin/6th_agent` の `602a4424`、2026-12-04 時点）。\
詳細は [詳細なリリース情報（03-20 → develop）](OTR_ReleaseDetails03) を参照。

#### サポート終了

- なし。次を**非推奨**（`[Obsolete]`）にした（削除はしていない）：`EnumSymmetricAlgorithm.CipherMode_ECB`、期待する `aud`・`iss` を受けない `RequestObject.Verify`・`VerifyCiba`・`JwtAssertion.Verify` 系、`SAML2Client.VerifyResponse`、`CmnJwtToken.CheckClaims`（#653・#654・#662）

#### 追加物件

- **品質の仕組み**：検証の 3 本のスクリプト（全ビルド・単体テスト・疎通）、NUnit の単体テストとカバレッジの集計、GitHub Actions の CI、Linux での単体テスト
- **品質の羅針盤**（#640。[品質の羅針盤](OTR_QualityCompass)）：`QUALITY.md`、テストの期待値の変更の承認（コミットのトレーラーと CI の必須のチェック）、期待値の根拠の属性（`[Basis]`・`[Observation]`）
- **エージェント向けの文書**：`AGENTS.md`・`CODING.md`・`CONFIGURATION.md`・各領域の `ANALYSIS.md`・`RELEASE.md` など
- **Docker のサンプル**：ASP.NET Core MVC と WebAPI のサンプルを Linux コンテナで動かす一式
- **ツールの復活**：`DeployZipPackWithHTTP`（DotNetZip を使わない ZIP 部品 `ZipperV2` / `UnZipperV2` に置き換えて復活）
- **SP / RP のサンプル `Sample4SpRp`**（#649・#668）：CLI・WebApp（MVC・WebForms の C#・VB）・WS クライアント・SPA（React・Blazor）、FAPI 1.0 / 2.0 の `SpRp_MVC`。相手の IdP は、汎用認証サイトのスタブと Keycloak（コンテナ）で、E2E を両方で回す（#690・#692）
- **CI の拡充**：Linux のジョブ、Windows ランナー上の WSL2 の Docker を使うクロス DB・外部ログインの E2E、依存パッケージの脆弱性の確認（#681・#703・#712・#713）

#### 追加機能

- **汎用認証サイトから部品を移設**（#634）：DPoP（RFC 9449）の証明、Dynamic Client Registration のクライアント、相手の `jwks_uri` から鍵を引く `RemoteJwkSetStore`、SAML2 のメタデータ・属性、IdP 側の SAML2 応答の作成・要求の検証 など
- **JWT**：PS256 / PS384 / PS512（RSASSA-PSS）、`alg` から署名器を作る `JwsFactory`、検証せずに読む `JwtReader`、JWK の指紋（RFC 7638）、`typ` の照合（`Verify(jwt, typ)`）
- **DTO**：`DTTables` と `DataSet` の相互変換、変更前の値（`Original`）の保持
- **Cookie**：`FxCookieNamePrefix` で、フレームワークの Cookie 名に接頭辞を付けられる（同じホストに複数配備したときの衝突を避ける）
- **ログ**：ログに出す値の改行を落とす `LogSanitizer`（ログ・インジェクション対策）
- **D 層自動生成ツール**：CUI モード（`/CUI`）
- **OAuth2 / OIDC のクライアント**（`OAuth2AndOIDCClient`）：トークン エンドポイント系の口で、クライアント認証の方式（`private_key_jwt`・`tls_client_auth` を含む）を選べる版、`private_key_jwt` ＋ PKCE（#670・#676）。**呼び出しごとに `HttpClient` を渡せる版**（40 口。`RemoteJwkSetStore`・`SAML2Metadata` も。#707・#718・#719）
- **JWT の検証**：期待する `iss`・`aud` を受ける `JwtAssertion.Verify`・`RequestObject.Verify`（#653・#654）、署名の `alg` を選べる版（PS256 など。#664・#709）、時計のずれの許容幅 `CmnJwtToken.ClockSkewSeconds`（既定 10 秒。#689）、必須のハッシュ・クレームを指定する `IdToken.Verify`（#734）、`TryGetStringClaim`（#662）
- **`RequestObject.Create`**：有効期間（`exp`・`nbf`・`iat`）、PKCE の値、署名の `alg` を入れる版（#660・#675・#709）
- **共通部品**：定数時間の比較 `FixedTimeComparer`（#735）、OS によらず絶対 URI を読む `UriOperator.TryCreateAbsoluteUri`（#728）

#### エンハンス

- **セキュリティ部品の不具合修正**
  - 共通鍵暗号のパスワードからの鍵の導出で、net48 が `StackOverflowException` で落ちる問題と、net10.0 で初期化ベクタが鍵の先頭と同じになる問題
  - SAML2 の `SigAlg` が、実際の署名（SHA256）にかかわらず `rsa-sha1` を名乗っていた問題
  - `SignedXml2.Verify` が、署名の数学的な正しさしか見ていなかった問題
  - DSA の署名で、SHA256 を指定しても SHA1 で署名していた問題
- **SQL の生成（`SQLUtility`）**：リテラル・識別子の生成を `SQLSanitizer` に寄せた（MySQL で `\` を含む値のリテラルが閉じない問題を修正）。SQL Server の文字列リテラルを `N'～'` に（絵文字などの文字化けを防ぐ。#636）。数値・日時をカルチャに依らず文字列化し、`bool` を DBMS ごとの値に（#637）
- **POCO 変換**：書き込めない・読めない項目を飛ばす、型が違う同名の項目を変換して移す、移送先に構造体を許す
- **Cookie の `Secure` 属性**：HTTPS のときに付ける（リバース プロキシで TLS を終端する場合は `UseForwardedHeaders` が要る）
- **通信制御**：未定義のプロトコルを指定したとき、`null` ではなく `FrameworkException` を投げる
- **認証の部品を仕様どおりに厳しくした**（汎用認証サイトの適合性テストと、別モデルのレビューで見つかったもの）：`response_type`・PKCE・JOSE の値の大文字小文字（#643）、DPoP の `htu` の完全一致（#642）、JARM の `error` の応答の検証（#644）、`RequestObject` の必須のクレーム（#653）、設定を読む `AccessToken.Verify` の `aud` の照合（#655）、`client_assertion_type` の無い `client_assertion` を断る（#688）、SAML2 の Assertion の `NotBefore`（#733）
- **認証の部品の不具合修正**
  - `at_hash` などを、署名の `alg` のハッシュで照合する（SHA-256 固定だった。#730）。JWT の `exp` などの小数・指数表記（#647）。署名の `alg` を JWE の有無で決め打ちしていた（#683）
  - SAML2：応答の値を文字列の置換で埋め込み、XML の構造が変わりえた（#700）。XML を `us_ascii` で扱い、ASCII 以外の文字が潰れていた（#736）。接頭辞の付いた署名（Keycloak など）を見つけられなかった（#739）
  - Basic の資格情報と JWT のペイロードを `us_ascii` で読んでいた（#732）。MAC・パスワードのハッシュの比較が定数時間でなかった（#735）
  - `RemoteJwkSetStore`：同じ URL を重ねて取りに行く、キャッシュの issuer を照合しない（#686・#715）
  - ASP.NET の WebAPI・MVC のフィルタが要求ごとの値をフィールドに持ち、同時の要求で 500 になりえた（#651）
  - ES256 / 384 / 512（`JWS_ES*_Param`）の OS ごとの扱いを揃えた（#729）
- **サンプルの外部ログイン**：IdP が別のサイトにあると、戻りで SameSite の Cookie が送られず失敗していたのを直した（#737・#738・#741）。セッション タイムアウトの検出の誤検出と対処を文書にした（#740）
- **依存パッケージの更新**（log4net 3.3.0、System.Security.Cryptography.Xml / Pkcs、`Microsoft.AspNetCore.*` 2.3.14 など）と、脆弱性の確認スクリプト

#### 後方互換性に影響する変更

- **SAML2 の署名の既定を SHA1 → SHA256 に変更**（`SAML2Client` の要求・応答の作成）。\
  03-20 以前の Open 棟梁と相互に通信する場合、相手側で `SigAlg` が `rsa-sha1` であることを前提にしていると失敗する。
- `SAML2Bindings.EncodeAndSignRedirect` / `VerifyRedirect` の引数名を `dsRSAwithSHA1` → `ds` に変更（名前付き引数で呼んでいる場合に影響）。
- **共通鍵暗号（パスワード版）の暗号文が変わる**（上記の鍵の導出の修正）。旧版で暗号化したデータは、旧版の導出で復号する必要がある。
- `JWE` の復号で `typ` を照合しなくなった（照合するなら `Decrypt(jwt, typ, out ...)`）。`JWEHeader` は `public` プロパティになった。
- `XmlLib.GetAttributeFromXmlNode(XmlNode, string, int)` を非推奨にした（`index` は意味を持たなかった）。
- `DataToDictionary` の重複キーで、専用のメッセージの例外を投げる。
- **`SQLUtility` が生成する SQL の文字列が変わる**（SQL Server の `N'～'`、MySQL の 16 進リテラル、数値・日時の書式、`bool` の値）。生成された SQL を比較・保存している場合は見直す。
- **設定キーの改名**（#666）：`SpRp_Isser` → `SpRp_Issuer`（古い名前も読む）。**`JwkSetUri`・`RequestObjectRegUri`・`AuthRequestPushUri` → `SpRp_JwkSetUri` ほか（古い名前は読まない）**。
- **認証の部品が仕様どおりに厳しくなった**：`response_type`・`prompt`・PKCE・JOSE の `alg` などの大文字小文字を区別する（#643）。DPoP の `htu` は完全一致（#642）。JARM の `error` の応答も `iss`・`aud`・`exp` を確かめる（#644）。`RequestObject` の検証で `client_id` などが必須（#653）。`client_assertion_type` の無い `client_assertion` を断る（#688）。`OAuth2AndOidcClientID(s)` を設定していると、`AccessToken.Verify` が `aud` を照合する（#655）。
- **例外から `false` へ**：JWT の検証の多く（読めない `exp`、扱わない `alg`、復号できない JWE、`CheckClaims`）は、例外ではなく検証の失敗を返す（#647・#662・#683）。
- **時計のずれ**：既定で 10 秒先までの `nbf`・SAML の `NotBefore` を受け、未来の `iat` を断る（`ClockSkewSeconds = 0` で以前の幅）（#689・#733）。
- **文字コード**：SAML2 の XML、Basic の資格情報、JWT のペイロードを UTF-8 で扱う。ASCII 以外を含む SAML を、古い Open 棟梁とやり取りすると失敗する（#732・#736）。
- SAML2 の Redirect の `SigAlg` を、RSA-PSS・ECDSA でも RFC 9231 の URI にする（古い版と相互に通信するなら版を揃える。#643）。
- 非推奨（`[Obsolete]`）にした版を呼ぶと CS0618 の警告が出る（上の「サポート終了」）。
- **4.0 で既定を変える予定**（Issue を起票済み）：Basic 認証の復号前の値での照合をやめる（#645）、`AccessToken.Verify` で期待する `aud` が設定されていないときも断る（#656）、鍵を渡さない `CmnJwtToken.Verify` から `JwkSetFilePath` の枝を外す（#685）。
- **リポジトリの運用**：`root/programs` の文書を番号付きの名前に（`CODING.md` → `11_CODING.md` など。#721）、ワークフローを `build-and-test.yml` に（#716）、補助スクリプトを `root/files/tools/PowerShell` へ（#687）、関連リポジトリの環境変数を `OT_` 付きに（#652）。

#### 作業中ブランチの変更（develop に未マージ）

2026-12-04 時点で `develop` にまだ入っていない変更（`origin/6th_agent`。10 コミット）。マージされれば 03-30 に入る見込み。フレームワーク本体の変更は無い。

- **追加物件**：外部ログインの戻った直後の画面を、ヘッドレス ブラウザ（Playwright）で確かめる E2E。IdP が別のサイトにある構成を作り、Keycloak と汎用認証サイトのスタブの両方で回す（#743・#745）。
- E2E が後から起動するアプリの設定を空で上書きしていた問題の修正（#744）。

### 03-20

- タグの日付：2025-12-17
- ターゲット・フレームワーク：.NET Framework 4.8、.NET 10

#### サポート終了

- ターゲット・フレームワーク：.NET 8
- DotNetZip の廃止に伴い、`DeployZipPackWithHTTP` ツールを廃止（03-30 で復活）
- `BinarySerialize` の完全廃止に伴い、非同期イベントのサンプル（.NET 版）を削除
- `ExecOnLinux` テスト・プログラムを一旦削除（Linux での確認は `EncAndDecUtilCUI` で行う）

#### 追加物件

- なし

#### 追加機能

- .NET 10 対応（ワーニングとエラーへの対応）
- NuGet パッケージ作成の整備（シンボル・サーバーと Source Link、テスト用パッケージによる確認）

#### エンハンス

- なし

#### 詳細情報

- Milestone なし
- [The 03-20 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/03-20)
- [詳細なリリース情報（03-10 → 03-20）](OTR_ReleaseDetails03)

### 03-10

- タグの日付：2025-07-01
- ターゲット・フレームワーク：.NET Framework 4.8、.NET 8

#### サポート終了

- ターゲット・フレームワーク：.NET Framework 4.5〜4.7、.NET Core 2〜6、.NET Standard
- Visual Studio 2017・2019、テンプレートの NuGet 参照のサポート終了に伴い、OpenTouryoTemplates リポジトリも終了
- `BinarySerialize` の完全廃止（.NET 側）に伴い、通信制御機能の一部
- 通信制御機能を **WebAPI に一本化**（ASMX を削除。ただし TCP の WCF は残す）
- `DamOraOdp`（旧 ODP.NET）→ `DamManagedOdp`（ODP.NET Managed Driver）へ
- `DamSqlSvr`：`System.Data.SqlClient` → `Microsoft.Data.SqlClient`
- `DamPstGrS`（Npgsql）と Sharprompt の .NET Framework のサポート
- `DistributeFile_Tool`（利用頻度の低いツール）

#### 追加物件

- なし

#### 追加機能

- NLog のサポート（log4net と併存）

#### エンハンス

- jQuery・Bootstrap などの OSS パッケージのバージョンアップ
- 旧 devenv のドロップにより、`packages.config` を廃止し `PackageReference` に移行
- ビルド・システムのエンハンス（`nuget.exe` の最新化、一時ファイルの削除の集約）

#### 詳細情報

- [「Open棟梁」v03-10をリリースしました。](https://www.osscons.jp/joh28xbiy-537/)
- [Release of 03-10 version Milestone](https://github.com/OpenTouryoProject/OpenTouryo/milestone/13?closed=1)
- [The 03-10 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/03-10)
- [詳細なリリース情報（03-00 → 03-10）](OTR_ReleaseDetails03)

### 03-00

- タグの日付：2022-04-04（発表は 2022-04-05。予定より半年遅れ）

#### サポート終了

- Visual Studio 2015 テンプレート

#### 追加物件

- コンセプト V3（DX 開発基盤：IoT、ビッグデータ、BI / AI アーキテクチャ対応版）のリポジトリ\
  （V3 はコンセプトのバージョンで、このリリースの番号 03-00 とは別物。[コンセプト](OTR_Concept)）
  - [DxCommon](https://github.com/OpenTouryoProject/DxCommon)：クラウド、Jupyter Notebook などの IaC とサンプル
  - [DataPipeline](https://github.com/OpenTouryoProject/DataPipeline)：データ・パイプライン関連の IaC とサンプル
  - [HubAndMsgSrv](https://github.com/OpenTouryoProject/HubAndMsgSrv)：ハブ & メッセージ・サービス関連の IaC とサンプル
- CLI テンプレート
- Visual Studio 2022 テンプレート（.NET 6 対応）
- Frontend テンプレート：Flutter テンプレート

#### 追加機能

- .NET 6 対応（Open 棟梁本体・テンプレート・汎用認証サイト・Frontend / Resource Server テンプレート）
- ツールの追加（テンプレートにはマージしない）

#### エンハンス

- 通信制御（`CallController`・`FxController`）の修正：SOAP・WebAPI の Cookie コンテナ対応、WebAPI（JSON）の例外処理、`HttpClient` のサーバ側での実行（サービス名ごとにプール）
- テンプレート：壊れたメディア・クエリの削除、バッチの設定ファイルの初期化、ASP.NET Core の `Startup.cs` の修正、MVC サンプルに `Crud2Controller` を追加
- 設定ファイル：接続文字列のコンテナ対応（`sqlexpress` を削除）、`*Log*.xml` のインデントをスペースに、パス区切りを Linux 風に
- `JwkSetStore` のコンストラクタの `TypeInitializationException`、キャッシュ制御ヘッダの二重追加エラー

#### 後方互換性に影響する変更

- なし

#### 詳細情報

- [「Open棟梁」v03-00リリースは半年遅れます。](https://www.osscons.jp/jodw2kkkw-537/)
- [Release of 03-00 version Milestone](https://github.com/OpenTouryoProject/OpenTouryo/milestone/12?closed=1)
- [The 03-00 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/03-00)
- 汎用認証サイト：[02-00](OTR_MPASReleaseInfo)
- [詳細なリリース情報（02-70 → 03-00）](OTR_ReleaseDetails03)

### 02-70

- タグの日付：2021-03-30（予定より 1〜3 か月遅れ）

#### 追加機能

- .NET 5 対応（Open 棟梁本体・テンプレート・汎用認証サイト）
- [Docker対応](OTR_DockerSupport)：パラメタ置換機能

#### エンハンス

- SameSite Cookie のサポート
- `jwks_uri`・JWK Set を扱うライブラリの修正
- 自動生成 Dao で、パラメタの型などの属性を指定できるように（`DaoParam`）
- ビルド・システム：MSBuild のパス問題、NuGet の新しいシンボルの作成・登録方法への対応

#### 後方互換性に影響する変更

- `GetConfigSection` メソッドを廃止

#### 詳細情報

- [新Organization＆Repository公開、Linux開発環境等。](https://www.osscons.jp/joez0yt30-537/)
- [リリース遅延中の「Open棟梁」v02-70、.NET5対応し、先日、リリース。](https://www.osscons.jp/jotq81r7w-537/)
- [Release of 02-70 version Milestone](https://github.com/OpenTouryoProject/OpenTouryo/milestone/11?closed=1)
- [The 02-70 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/02-70)
- 汎用認証サイト：[01-99](OTR_MPASReleaseInfo)
- [詳細なリリース情報（02-60 → 02-70）](OTR_ReleaseDetails02)

### 02-60

- タグの日付：2020-03-31

#### 追加物件

- テンプレート：.NET Core 3（Windows Desktop Packs）の Windows Forms・WPF（C# のみ）
- OAuth2 / OIDC アーキテクチャ対応版（2020-06-16 にリリース）
  - Frontend テンプレート
  - Resource Server テンプレート：ASP.NET WebAPI テンプレートを移植

#### 追加機能

- .NET Core 3（Windows Desktop Packs）：開発支援ツール、リッチクライアント対応フレームワーク、通信制御機能（WebAPI）

#### エンハンス

- モダン ブラウザ対応の制限事項の解除（ダイアログ表示機能）
- データプロバイダの Command Timeout 値に 0 を指定可能に

#### 後方互換性に影響する変更

- `GetHash.GetHashBytes` の `StretchCount` の既定値を 1 → 0 に変更

#### 詳細情報

- [.NET Core 3 DesktopPack対応等「Open棟梁」v02-60リリース（のお知らせ）](https://www.osscons.jp/jo9z6daxg-537/)
- [Open棟梁 OAuth2 / OIDC アーキテクチャ対応版リリース（のお知らせ）](https://www.osscons.jp/jow52vlpx-537/)
- [Release of 02-60 version Milestone](https://github.com/OpenTouryoProject/OpenTouryo/milestone/10?closed=1)
- [The 02-60 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/02-60)
- 汎用認証サイト：[01-95](OTR_MPASReleaseInfo)
- [詳細なリリース情報（02-50 → 02-60）](OTR_ReleaseDetails02)

### 02-50

- タグの日付：2019-09-27

#### サポート終了

- 02-10 で追加した JSON 形式の個別サービス・インターフェイスを削除（Resource Server テンプレートに移行）

#### 追加物件

- Visual Studio 2019 テンプレート（.NET Framework 4.8、.NET Core 3）

#### 追加機能

- .NET Core 3 対応
- 暗号の強化：RS384 / RS512、ES384 / ES512
- SAML2.0 のヘルパ・ライブラリ（SAML2・Deflate 圧縮・XML 署名）

#### エンハンス

- 自動生成 Dao の性能対策
- `MyBaseAsyncApiController` に、コントローラ名・メソッド名の取得処理を追加
- `MyBaseControllerWin` の、ダイアログ再利用時のイベント・ハンドラの二重登録を解消

#### 後方互換性に影響する変更

- `PubCmnFunction` クラスを分割：`StringVariableOperator`（`Public.Str`）・`StackFrameOperator`（`Public.Diagnostics`）・`ArrayOperator`
- 名前空間の整理：`Latebind` を `Public.Util` → `Public.Reflection`
- プロパティ文字列処理の仕様変更

#### 詳細情報

- [SAML2、FAPI2、.NET Fx 4.8、.NET Core 3.0対応等「Open棟梁」v02-50リリース（のお知らせ）](https://www.osscons.jp/jon0ilkrf-537/)
- [Release of 02-50 version Milestone](https://github.com/OpenTouryoProject/OpenTouryo/milestone/9?closed=1)
- [The 02-50 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/02-50)
- 汎用認証サイト：[01-90](OTR_MPASReleaseInfo)
- [詳細なリリース情報（02-40 → 02-50）](OTR_ReleaseDetails02)

### 02-40

- タグの日付：2019-03-28

#### 追加機能

- 暗号の強化：Linux（OpenSSL）のサポート、楕円曲線暗号（ECDsa・ECDiffieHellman）、鍵交換（RSA・ECDH）、認証付き暗号（AES-GCM、AES-CBC + HMAC）
- JWT ライブラリ：JWS（ES256）、JWE（RSAES-OAEP & AES GCM、RSAES-PKCS1-v1_5 & A128CBC-HS256）、JWK（RSA・ECDsa の鍵）

#### エンハンス

- POCO 変換部品の性能向上とバグ修正
- ビルド・システム：Business 名前空間の重複排除、nuspec に `dependency` の `group` を導入
- `DamManagedOdp` の .NET Core 対応
- 二重送信防止機能のモダン ブラウザ対応、Bootstrap 3.3.7 → 4.3.1、jQuery 3.1.1 → 3.3.1

#### 後方互換性に影響する変更

- `Framework.Authentication` 名前空間のインターフェイスの見直し
- `Public.Security` 名前空間のインターフェイスの見直しと、**別プロジェクト・別 NuGet パッケージ化**（機能は維持。`EncAndDecUtil` を参考に移行する）
- `Public` 名前空間の下位の名前空間階層の整理

#### 詳細情報

- [FIDO2(WebAuthn)、FAPI2(Confidential Client) 対応等「Open棟梁」v02-40リリース（のお知らせ）](https://www.osscons.jp/joyvexbrx-537/)
- [Release of 02-40 version Milestone](https://github.com/OpenTouryoProject/OpenTouryo/milestone/8?closed=1)
- [The 02-40 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/02-40)
- 汎用認証サイト：[01-80](OTR_MPASReleaseInfo)
- [詳細なリリース情報（02-32 → 02-40）](OTR_ReleaseDetails02)

### 02-31, 02-32

- タグの日付：2018-10-15（02-31）、2018-10-30（02-32）。不定期リリース

#### エンハンス

- POCO 変換部品（System.Data ⇔ POCO のマッパ）の性能問題を修正（リフレクションを式木に置き換えた `FastReflection`）

#### 詳細情報

- [リフレクション性能を式木でアップした話（POCO対応）](https://www.osscons.jp/jo1e4pqn2-537/)
- 当時は tag・Release を作らず、NuGet パッケージのみのリリースとしていた（現在はタグがある）。
- [詳細なリリース情報（02-30 → 02-32）](OTR_ReleaseDetails02)

### 02-30

- タグの日付：2018-09-19（発表は 2018-09-28）

#### サポート終了

- .NET Framework 用の陳腐化した旧 SPA テンプレート（FrontendTemplates リポジトリに保存）

#### 追加物件

- 非同期処理サービス（AsyncProcessingService）リポジトリ：既存の同梱物の分割と、実装のエンハンス
- Frontend テンプレート：React・Redux テンプレートの追加、UWP・旧 SPA テンプレートの移動
- Visual Studio 2017 テンプレート：.NET Framework 4.7、.NET Core 2（バッチ・ASP.NET Core MVC・ASP.NET Core WebAPI）

#### 追加機能

- .NET Core 2 対応
- [Docker対応](OTR_DockerSupport)
- POCO 変換部品、JSON 文字列返却部品
- OAuth2 / OIDC のヘルパ・ライブラリの拡充（汎用認証サイトから `Framework` 名前空間へ）

#### エンハンス

- `ProcessLISTTag` の文字列連結の性能向上
- 通信制御：WebAPI の場合のプロパティ文字列の設定値を反映
- D 層自動生成ツール：UI と EntityTemplate の改善
- テンプレート：MVC・WebAPI を POCO ベースのスタイルに
- NuGet パッケージのバージョンと DLL のバージョンを一致

#### 後方互換性に影響する変更

- **フォルダ名の変更**：`C#` → `CS`（.NET Core のコンパイルに失敗するため）
- `JWT` クラスを `JWS` クラスに名称変更
- `OAuth2AndOIDCClient` のメソッド名の変更
  - `CallUserInfoEndpointAsync` → `GetUserInfoAsync`
  - `ClientCredentialsFlowAsync` → `ClientCredentialsGrantAsync`
  - `GetAccessTokenByROPAsync` → `ResourceOwnerPasswordCredentialsGrantAsync`

#### 詳細情報

- [.NET Core、Frontend、Financial-API1対応等、「Open棟梁」v02-30 リリースのお知らせ](https://www.osscons.jp/jo728w1hr-537/)
- [Release of 02-30 version Milestone](https://github.com/OpenTouryoProject/OpenTouryo/milestone/7?closed=1)
- [The 02-30 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/02-30)
- 汎用認証サイト：[01-20](OTR_MPASReleaseInfo)
- [詳細なリリース情報（02-20 → 02-30）](OTR_ReleaseDetails02)

### 02-20

- タグの日付：2018-03-23

#### 追加機能

- JWT（JWS・JWK）生成ライブラリの拡充

#### エンハンス

- NuGet：デバッグ用のシンボル・パッケージの格納、パッケージの作成・登録用のバッチ
- ビルド・システム：テンプレートの既定のデータプロバイダのサポートと、NuGet の依存関係パッケージのポリシーの変更
- P 層イベント処理機能：ネストされたユーザ・コントロールへの対応

#### 後方互換性に影響する変更

- **アセンブリ名の変更**（NuGet 参照は `Update-Package` で済む。DLL 参照は貼り直しが要ることがある）
  - `Business.dll` → `OpenTouryo.Business.dll`
  - `CustomControl.dll` → `OpenTouryo.CustomControl.dll`（`.RichClient` も同様）
  - `Framework.dll` → `OpenTouryo.Framework.dll`（`.RichClient` も同様）
  - `Public.dll` → `OpenTouryo.Public.dll`
  - `DamManagedOdp.dll` / `DamMySQL.dll` / `DamPstGrS.dll` → `OpenTouryo.Public.Dam*.dll`

#### 詳細情報

- [進歩し続けるフレームワーク「Open棟梁」v02-20 リリースのお知らせ](https://www.osscons.jp/joudsqq8b-537/)
- [Release of 02-20 version Milestone](https://github.com/OpenTouryoProject/OpenTouryo/milestone/5?closed=1)
- [The 02-20 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/02-20)
- 汎用認証サイト：[01-10](OTR_MPASReleaseInfo)
- [詳細なリリース情報（02-13 → 02-20）](OTR_ReleaseDetails02)

### 02-13

- タグの日付：2017-12-18。不定期リリース

#### エンハンス

- .NET Framework 4.5.2 の追加サポート
- その他、軽微な問題の修正

#### 詳細情報

- [The 02-13 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/02-13)

### 02-10

- タグの日付：2017-09-27（発表は 2017-10-02）

#### サポート終了

- WebAPI 対応：汎用 DTO、汎用サービス・インターフェイスの DTO インターフェイス・REST インターフェイス
- 旧版の B 層ベースクラス 2（Obsolete）
- `System.Data.OracleClient` 用の Dam（Obsolete）

#### 追加物件

- ASP.NET WebAPI に対応した、JSON 形式の個別サービス・インターフェイス

#### 追加機能

- ODP.NET Managed Driver のサポート（`DamManagedOdp`）
- WebAPI 対応の強化：ASP.NET WebAPI 用のベースクラス 2 相当、通信制御機能のプロトコルに JSON-RPC を追加
- 認証処理の強化：OAuth2・OpenID Connect のヘルパ・ライブラリ、テンプレートへ汎用認証サイトを使った認証処理を追加

#### エンハンス

- ASP.NET Web Forms のサンプルを Web サイトから Web アプリケーションに変更（`ProjectX_sample` → `WebForms_Sample`）
- JWT アサーションの生成・検証ライブラリの不具合を修正

#### 後方互換性に影響する変更

- ダイアログ表示機能のモダン ブラウザ対応
- `Public` 名前空間の下位の名前空間階層の整理（`Public.Util` → `Public.Security` など）
- カスタマイズ対象でないライブラリを NuGet に登録（[NuGet導入、NuGet登録](OTR_NuGetIntroduction)）
- ASP.NET Web Service のサンプル・プロジェクトを分割（通信制御機能用と、個別サービス・インターフェイス用）

#### ドキュメント

- チュートリアルを、オンライン・ドキュメントとして [GitHub Wiki](https://github.com/OpenTouryoProject/OpenTouryo/wiki) に移行

#### 詳細情報

- [Microservices 開発にも対応した「Open棟梁 02-10」リリースのお知らせ](https://www.osscons.jp/jo649rubf-537/)
- [Release of 02-10 version Milestone](https://github.com/OpenTouryoProject/OpenTouryo/milestone/4?closed=1)
- [The 02-10 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/02-10)
- 汎用認証サイト：[01-00](OTR_MPASReleaseInfo)
- [詳細なリリース情報（02-00 → 02-10）](OTR_ReleaseDetails02)

### 02-00

- タグの日付：2017-04-03（汎用認証サイト β（v00-50）は 2017-05-19）

#### サポート終了

- .NET Framework 4.6 未満
- テンプレート：Visual Studio 2010〜2013、Windows ストア アプリ、Microsoft Azure 旧 PaaS
- Challenge & Response の Web Service 用認証処理

#### 追加物件

- 汎用認証サイト（MultiPurposeAuthSite）リポジトリ：ASP.NET Identity を使った認証サイト
- UWP アプリケーション用テンプレート

#### 追加機能

- キャッシュ制御機能
- Base64Url のエンコード・デコード
- 暗号化処理の強化：パスワード生成、ハッシュ関数（パスワード用・HMAC）、PKI によるデジタル署名
- JWT アサーションの生成・検証

#### エンハンス

- 例外処理・ログ出力の強化
- ビルド・システム：サブコンポーネントの追加とバージョンアップ、NuGet 2.7 以降の自動復元への移行
- テンプレート：ASP.NET の HTML5 化・OWIN パイプライン化・Web Optimization（bundle & minify、CDN）、MVC5 のモデル・バインディング化・非同期コントローラ化、レスポンシブな 2 カラム・レイアウト、jQuery UI のダイアログから Bootstrap のダイアログへ

#### ドキュメント

- 日本語版チュートリアルの更新（ASP.NET SPA、データメンテナンス自動生成）、英語版チュートリアルの追加（ASP.NET Web Forms（VB）、2 層 C/S Windows Forms（VB））
- サポート終了ドキュメントの削除（Microsoft Azure 旧 PaaS）

#### 詳細情報

- OSSコンソーシアム「Open棟梁2.0」：[第1回](https://www.osscons.jp/joltwvyc1-537/)、[第2回](https://www.osscons.jp/jo24f2khj-537/)、[第3回](https://www.osscons.jp/jo9proccg-537/)
- [Release of 02-00 version Milestone](https://github.com/OpenTouryoProject/OpenTouryo/milestone/3?closed=1)
- [The 02-00 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/02-00)
- [詳細なリリース情報（01-80 → 02-00）](OTR_ReleaseDetails01)

### 01-80

- タグの日付：2016-10-07

#### 追加機能

- Azure SQL Database Elastic Database 対応
- モダン ブラウザ対応：二重送信防止機能、IE11 における F1 キー防止
- ASP.NET MVC：VB 版のベースクラスとテンプレート、モダン ブラウザ対応のマージ

#### エンハンス

- ビルド・システム：MSBuild におけるビルド・エラーの解消
- ASP.NET Web サイトの Web アプリケーション化
- Session タイムアウト防止機能のキャッシュ問題への対応
- D 層自動生成ツールの UI の改善、データメンテナンス自動生成機能の問題対応、非同期処理サービスの起動時の問題への対応

#### ドキュメント

- 紹介資料の一覧化、README のセットアップ手順の修正、英語版チュートリアルの更新
- ビデオ・コンテンツの追加（[セットアップ手順](https://www.youtube.com/watch?v=n0n2sAIizOA)、[動的パラメタライズド・クエリ分析ツールのデモ](https://www.youtube.com/watch?v=6_8baBTVcRM)）

#### 詳細情報

- [Release of 01-80 version Milestone](https://github.com/OpenTouryoProject/OpenTouryo/milestone/2?closed=1)
- [The 01-80 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/01-80)
- [詳細なリリース情報（01-72 → 01-80）](OTR_ReleaseDetails01)

### 01-72

- タグの日付：2016-04-08

#### サポート終了

- .NET Framework 4 未満（本体のみ、.NET Framework 3.5 での開発を継続）
- テンプレート：.NET Framework 4、Silverlight、XBAP

#### 追加機能

- IE11 対応（ダイアログ表示機能）
- ASP.NET MVC：二重送信防止機能、Session タイムアウト防止機能

#### エンハンス

- ビルド・システム：ライブラリの取得方法を NuGet に変更
- セットアップの簡略化：コード変更なしで IIS / IIS Express を切り替え

#### 詳細情報

- [「Open棟梁 v01-72」リリースのお知らせ](https://www.osscons.jp/jom2extb2-537/)
- [Release of 01-72 version Milestone](https://github.com/OpenTouryoProject/OpenTouryo/milestone/1?closed=1)
- [The 01-72 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/01-72)
- [詳細なリリース情報（01-71 → 01-72）](OTR_ReleaseDetails01)

### 01-71

- タグの日付：2016-01-04

#### 追加物件

- Visual Studio 2015 テンプレート（.NET Framework 4.6）

#### 追加機能

- Session タイムアウト検出機能を ASP.NET MVC に移植

#### 詳細情報

- [The 01-71 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/01-71)

### 01-70

- タグの日付：2015-10-19

#### 追加機能

- 非同期処理サービス（Windows サービス）
- 汎用 DTO の機能強化（jqGrid 対応）

#### 詳細情報

- [The 01-70 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/01-70)

### 01-50

- タグの日付：2014-10-08（発表は 2014-10-20）

#### 追加機能

- P 層イベント処理機能：コントロール・イベントのサポート
- ヒューマン・ワークフロー機能（02-70 で削除）
- テーブル・メンテナンス、データ・メンテナンスの自動生成機能（DB のスキーマ情報または SQL 文から、条件検索・一覧・詳細の画面とプログラムを生成）
- ツール類の国際化（英語表記）
- 最新の Azure SDK へのバージョンアップ

#### ドキュメント

- チュートリアル（英語版を含む）の拡充：テーブル・メンテナンス自動生成、ASP.NET MVC、ASP.NET MVC SPA

#### 詳細情報

- [Open 棟梁 01-50 リリース](http://www.osscons.jp/joi94ey46-537/)
- [The 01-50 version was released.](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/01-50)

### 01-10

- タグの日付：2014-09-30（初回の公開は 2014-04-21 の 01-00）

OSS としての初期リリース（ライセンス・ヘッダの誤りの修正版）。

- [Release 01-10 (Fixed an error in the license header).](https://github.com/OpenTouryoProject/OpenTouryo/releases/tag/01-10)
- [.NETアプリケーション開発用フレームワークをOSSとして公開（日立ソリューションズ）](http://www.hitachi-solutions.co.jp/company/press/news/2014/0423.html)

### 関連リポジトリのリリース

| リポジトリ | 状況 | Releases |
| --- | --- | --- |
| OpenTouryoTemplates | 03-00 で終了（03-10 で役割終了） | [Releases](https://github.com/OpenTouryoProject/OpenTouryoTemplates/releases) |
| OpenTouryoDocuments | 02-10 まで | [Releases](https://github.com/OpenTouryoProject/OpenTouryoDocuments/releases) |
| MultiPurposeAuthSite | 継続（[汎用認証サイトのリリース情報](OTR_MPASReleaseInfo)） | [Releases](https://github.com/OpenTouryoProject/MultiPurposeAuthSite/releases) |
| FrontendTemplates | 01-30（03-00 と同時） | [Releases](https://github.com/OpenTouryoProject/FrontendTemplates/releases) |
| ResourceServerTemplates | 01-30（03-00 と同時） | [Releases](https://github.com/OpenTouryoProject/ResourceServerTemplates/releases) |
| AsynchronousProcessingService | 01-10（02-40 と同時） | [Releases](https://github.com/OpenTouryoProject/AsynchronousProcessingService/releases) |
| DxCommon・DataPipeline・HubAndMsgSrv | バージョニングは未開始 | — |

## 参考

- [Releases · OpenTouryoProject/OpenTouryo](https://github.com/OpenTouryoProject/OpenTouryo/releases)
- [Milestones · OpenTouryoProject/OpenTouryo](https://github.com/OpenTouryoProject/OpenTouryo/milestones?state=closed)
- [リリース・エンジニアリング](OTR_ReleaseEngineering)
- [バージョンアップの進め方](OTR_VersionUpgrade)
- 旧 Open 棟梁 Wiki：[リリース情報](https://opentouryo.osscons.jp/index.php?%E3%83%AA%E3%83%AA%E3%83%BC%E3%82%B9%E6%83%85%E5%A0%B1)

---

Tags: 再構築
