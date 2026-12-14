# 詳細なリリース情報（03-00〜）

- [TOP](OTR_FrontPage) > [リリース](OTR_Release) > 詳細なリリース情報（03-00〜）
  - [詳細なリリース情報（02-00〜02-70）](OTR_ReleaseDetails02)
  - [詳細なリリース情報（01-00〜01-80）](OTR_ReleaseDetails01)
  - [詳細なリリース情報（汎用認証サイト）](OTR_MPASReleaseDetails)

## 概要

OpenTouryo リポジトリの **Git のタグ間の差分を読んで**作った、詳細なリリース情報（03 系と、未リリースの `develop`）。\
利用者向けの要約は [Open 棟梁のリリース情報](OTR_ReleaseInfo) を参照。作り方は [リリース・エンジニアリング](OTR_ReleaseEngineering) を参照。

- 対象：`C:\OpenTouryo` のクローン。未リリース区間は **`origin/develop`**（`3c0af9b9`、最終コミット 2026-12-13、PR #796 のマージ）を基準にする。\
  `develop` に未マージの作業中ブランチ（`origin/6th_agent`、`1464e0e8`、2026-12-14）は、[別の節](#作業中ブランチdevelop-に未マージ)に分けて書く。\
  （2026-12-14 に、同日 15:09 に取得したローカルの参照で確認。前回（12-04）に作業中ブランチだった `6th_agent`（`602a4424` まで。#743〜#745）は、PR #746 でマージされたので、[2026-12-03 〜 12-13 にマージした変更](#2026-12-03--12-13-にマージした変更)に統合した）
- **パス**は `root/programs/` からの相対で書く。`Infra/` は `CS/Frameworks/Infrastructure/` の略。
- **#番号**は OpenTouryo リポジトリの Issue。内容は、差分とリポジトリ内の文書（`ANALYSIS.md` など）から読んだものである。

| 区間 | 期間 | コミット（マージ除く） | 差分 |
| --- | --- | --- | --- |
| [02-70 → 03-00](#02-70--03-00) | 2021-03-30 〜 2022-04-04 | 59 | 381 ファイル、+11,675 / −7,100 |
| [03-00 → 03-10](#03-00--03-10) | 2022-04-04 〜 2025-07-01 | 34 | 1,327 ファイル、+346,469 / −196,363 |
| [03-10 → 03-20](#03-10--03-20) | 2025-07-01 〜 2025-12-17 | 12 | 288 ファイル、+4,879 / −15,733 |
| [03-20 → develop](#03-20--develop未リリース) | 2025-12-17 〜 2026-12-13 | 605（PR 67） | 1,696 ファイル、+289,383 / −12,573（うち 119,176 行は、サンプルに同梱した Bootstrap（2 組）、5,428 行は npm・Dart のロック ファイル） |
| （参考）[develop → 作業中ブランチ](#作業中ブランチdevelop-に未マージ) | 2026-12-13 〜 2026-12-14 | 5 | 6 ファイル、+1,905 / −0 |

## 詳細

### 02-70 → 03-00

Issue 単位の修正（#390〜#412）。差分の中心は**サンプルとテンプレート**で、フレームワーク本体の変更は通信制御に集中している。

#### フレームワーク本体

| Issue | ファイル | 変更 |
| --- | --- | --- |
| #393 | `Infra/Framework/Transmission/CallController.cs` | **SOAP・WebAPI の Cookie コンテナ対応。** Web 参照（`Reference`）を 1 つ持つ形から、**プロパティ文字列ごとに保持する辞書**（`WEB_REF`、`syncObject` で排他）に変更。`CookieContainer` を `CallController` のプロパティとして公開 |
| #395 | `CallController.cs`、`ServiceInterface/*/FxController.cs` | **ASP.NET WebAPI（JSON）の例外処理を修正。** サーバ側で業務例外を返す形を見直し、クライアント側の再スロー部分を整理 |
| #399 | `CallController.cs` | **`HttpClient` をサーバ側でも使えるようにした。** 都度生成せず、**サービス名ごとにプール**する。代わりに「マルチスレッドのクライアントからは使えない（クリティカル・セクション内で使う）」制約が付いた |
| #400 | `Infra/Business/Presentation/MyBase*Controller*.cs` | **キャッシュ制御ヘッダの二重追加エラー。** `AppendHeader` をやめ、既存のヘッダを消してから設定する |
| #412 | `Infra/Framework/` | `JwkSetStore` のコンストラクタの `TypeInitializationException` |

#### ツール・サンプル

- `Tools/DistributeFile_Tool` を追加（#408。テンプレートにはマージしない）。→ 03-10 で削除。
- CLI テンプレート（`Samples/CLI_sample`、`Samples4NetCore/Legacy/CLI_sample`。#398、19 コミット）。
- 設定ファイル：`root/files/resource/Log/*Log*.xml` のインデントをスペースに、パス区切りを `/` に（#407）。接続文字列から `sqlexpress` を削除（#401・#403・#404）。
- ASP.NET Core MVC サンプル：`Startup.cs` の修正、`Crud2Controller` の追加（#410・#411）。
- NuGet の登録バッチの修正（#394）。

#### 後方互換性

- `CallController` の Web 参照の持ち方が変わったが、公開メンバー（`CookieContainer`）は維持。
- **`HttpClient` 利用時のスレッドの制約**が増えた（#399）。

### 03-00 → 03-10

**3 年の間隔があり、「migration branch」で 16 段に分けて移行した区間**（2025-04〜06）。差分が大きいのは、旧ターゲットのプロジェクトと、同梱の JavaScript ライブラリの入れ替えによる。

#### ターゲット・フレームワークとプロジェクト

| | 03-00 | 03-10 |
| --- | --- | --- |
| フレームワーク本体のプロジェクト | `*_net45` / `_net46` / `_net47` / `_net48` / `_netstd20` / `_netstd21` | **`*_net48` / `*_netcore80`** |
| パッケージ参照 | `packages.config` | **`PackageReference`** |
| ビルド・バッチ | net4x・netstd 系 | `2_Build_NuGet_net48.bat` / `2_Build_NuGet_nettcore80.bat` など |

- 条件付きコンパイルのシンボル（`NETSTD` など）は残し、`NET45` / `NET46` の分岐はこの時点では残った（03-20 で除去）。

#### フレームワーク本体の構造の変化

| 区分 | 内容 |
| --- | --- |
| 追加 | `Infra/Public/Log/BaseLog.cs`・`Log_log4net.cs`・`Log_nlog.cs`・`LogManager_nlog.cs`（**NLog のサポート**。log4net と同じ窓口 `LogIF` から使う） |
| 改名 | `Public/Log/LogManager.cs` → `LogManager_log4net.cs` |
| 削除 | `Public/Db/DamOraOdp.cs`（旧 ODP.NET。`DamManagedOdp` へ） |
| 削除 | `ServiceInterface/ASPNETWebService` の `ServiceForFx.asmx.cs`（ASMX）・`WCFHTTPSvcForFx.svc.cs`（WCF-HTTP）・`IWCFHTTPSvcForFx.cs` |
| 削除 | `ServiceInterface/ASPNETWebServiceCore`（.NET 側の通信制御のサービス。`Samples4NetCore/Backend/ASPNETWebService` に置き換え） |
| 再構成 | `ServiceInterface/ASPNETWebService` を `Global.asax` ＋ `App_Start/*Config.cs` の構成に作り直し |
| 削除 | `Tools/DistributeFile_Tool` |

- `DamSqlSvr` の参照を `System.Data.SqlClient` → `Microsoft.Data.SqlClient` に変更。
- `DamPstGrS`（Npgsql）は .NET 側のみに。

#### テスト

- テスト・プロジェクトを移行（`Frameworks/Tests`）。`root/files/resource/Sql/` のテスト用 SQL を整理。

#### 後方互換性

- **通信制御で ASMX・WCF-HTTP のプロトコルが使えなくなった。** WebAPI（JSON）か、WCF-TCP を使う。
- **`DamOraOdp` を使っていた場合は `DamManagedOdp` に置き換える。**
- `System.Data.SqlClient` の型を直接扱っていた場合は、`Microsoft.Data.SqlClient` に置き換える。
- .NET Framework 4.5〜4.7・.NET Standard 向けのビルドは無くなった。

### 03-10 → 03-20

.NET 10 への移行（「dotnet10 branch」）と、NuGet パッケージ作成の整備（2025-07〜12）。

#### .NET 10 への移行

- プロジェクトを `*_netcore80` → **`*_netcore100`** に。
- **`NET45` / `NET46` の条件付きコンパイルの分岐を除去。** 例：`CmnJwtToken` の Unix 時間、`SAML2Client` の `HashNameConst.SHA1` / `HashAlgorithmName.SHA1` の分岐、FAPI2 の `NotSupportedException`。
- **.NET 10 で非推奨になった API の置き換え**：`new X509Certificate2(path, pwd)` → `X509CertificateLoader.LoadPkcs12FromFile`（`NETSTD` 側のみ）、パスワードからの鍵の導出 など（`Public/Security/` の `SymmetricCryptography`・`Pwd/GetPasswordHashV1` / `V2`・`HashAlgorithmCmnFunc`・`DigitalSignX509`・`DigitalSignECDsaCng` ほか）。
- `ASymmetricCryptography` の旧実装の一部を削除。
- `Public/Diagnostics/MyDebug.cs` → `Public/Security/MyDebug.cs`（Security のプロジェクトへ移動）。

#### 削除

- **`Tools/DeployZipPackWithHTTP`**（DotNetZip の廃止に伴う）。→ develop で復活（#528）。
- 非同期イベントのサンプル（`Samples4NetCore/Legacy/2CS_sample/AsyncEvent_sample`。`BinarySerialize` に依存）。
- `Tests/ExecOnLinux`。

#### NuGet

- `CS/NuGet/` を整理：テスト用のパッケージ（`T_*.nuspec`・`T_NuGetPack.bat`・`_T_NuGetPush.bat`。偽名 `Erutcurtsarfni.Oyruot.Public` のα版でシンボル・サーバーを確かめる）を追加。
- **このタグの時点の `*.nuspec` は、版が `3.0.0` 固定・依存の `group` が `net8.0` のままだった。** → develop で `$version$` 化・`net10.0` 化（#531）。

#### 後方互換性

- .NET 8 向けのビルドは無くなった（.NET 10 のみ）。
- `MyDebug` の名前空間・アセンブリが変わった。

### 03-20 → develop（未リリース）

**未リリース。** 次版（03-30、`OpenTouryoVersion` は `3.3.0-alpha1`）に入る予定の変更で、確定ではない。\
**コーディング・エージェントを使って進めた区間**で、PR は「1st_agent」〜「6th_agent」の 6 段（2026-07〜12）。\
コミットの約半分が、**検証の機械化・文書・テスト・サンプル**であり、フレームワーク本体（`CS/Frameworks/Infrastructure`）の変更は 174 ファイル（+23,217 / −4,330）。\
下の領域ごとの表は 2026-10-30（`0be547ca`）までの変更で、その後の変更は [2026-10-30 〜 12-03 にマージした変更](#2026-10-30--12-03-にマージした変更) と [2026-12-03 〜 12-13 にマージした変更](#2026-12-03--12-13-にマージした変更) に分けて書く。

#### 段階

| 段 | 期間 | 主な Issue | 内容 |
| --- | --- | --- | --- |
| 1st_agent | 2026-07-31〜08-02 | #501・#508・#509・#512・#513・#515 | `AGENTS.md` などの文書、ビルドの機械化（`1_BuildAll.ps1` ほか）、D 層自動生成ツールの CUI 化 |
| 2nd_agent | 08-05〜08-08 | #517・#520・#522・#524・#528 | GitHub Actions の CI、単体テストの機械比較、ZIP 部品の作り直しと `DeployZipPackWithHTTP` の復活 |
| 3rd_agent | 08-09〜08-21 | #531〜#582 | リリース作業の整理（版の一括更新）、CodeQL 対応、構成の突き合わせ、Docker のサンプル、疎通確認（`3_SmokeTest.ps1`） |
| 4th_agent | 09-10〜10-22 | #584〜#634 | 認証・暗号の部品の修正、NUnit の単体テストとカバレッジ、Linux での単体テスト、汎用認証サイトからの部品の移設 |
| 5th_agent | 10-28〜11-20 | #636〜#720 | SQL のリテラルの生成を `SQLSanitizer` に寄せる、**品質の羅針盤**（`QUALITY.md`・期待値の変更の承認・期待値の根拠）、**認証の部品の厳格化**（汎用認証サイトの適合性テストへの追随）、`HttpClient` を渡せる版、`Sample4SpRp`、Keycloak の E2E、Linux・WSL2 の CI |
| 6th_agent | 11-20〜12-13 | #573・#607・#721〜#794 | 文書の改名、03-20 からの差分の分析（`REFACTORING.md`）と、そこから起票した不具合（ハッシュ・クレーム、UTF-8、定数時間の比較、OS ごとの ECDSA）の修正、**サンプルの外部ログインの SameSite への対応**。12-03 以降は、ブラウザの E2E（#743〜#745）、**03-20 との差分の「名前・文書と振る舞い」の見直し**（#776〜#788）、SAML2 の相互運用（#763・#769・#777・#792〜#794）、RSA の鍵の長さ（#749・#754・#755）、汎用 DTO の SPA（#573）、部品を使わない SP / RP のサンプル（#762） |

#### フレームワーク本体：認証（`Infra/Framework/Authentication/`）

| Issue | 変更 |
| --- | --- |
| #504 | `SAML2Client` の要求の作成・応答の検証に `hashAlgorithmName` 引数を追加し、**既定を SHA1 → SHA256 に変更** |
| #584 | `IdToken` の hash クレーム（`at_hash` など）の計算で、ハッシュの左半分の切り出しを `ShortenByteArray` から `CopyArray` に置き換え |
| #586 | `AuthenticationHeader`：スキームの後ろが空・Base64 でない場合に例外にせず、照合失敗として扱う |
| #587 | `OAuth2AndOIDCConst`：`active`、RFC 6750 の `invalid_token`、OIDC Core の `login_required` / `consent_required` / `interaction_required` / `account_selection_required`、CIBA の `unknown_user_id` を追加 |
| #592 | `OAuth2AndOIDCClient`：**クライアント認証の方式を選べる**ようにした（`client_secret_basic` / `_post` / `_jwt`、`private_key_jwt`）。Basic の資格情報を **URL エンコードしてから** Base64 にする（RFC 6749 §2.3.1）。`AuthenticationHeader.GetCredentials` に、復号前後の両方を返す版を追加 |
| #598 | `SAML2Bindings` の検証が、`StatusCode` を見ずに Assertion を必須にしており、**Assertion を持たない正当なエラー応答を弾いていた**のを修正。`VerifyResponse` の `out statusCode` を検証の前に設定 |
| #600・#606 | `SAML2Client`：応答の検証に**証明書のパスを渡す**オーバーロード、要求の署名鍵を渡すオーバーロード（**null・空は受けない**） |
| #601 | `AccessToken` / `IdToken` の検証に、**`jws`・`iss`・`aud` を引数で受けるオーバーロード**を追加（複数の認可サーバを相手にできる）。`ResponseObject.Verify` も同様 |
| #603 | `aud` の照合を `OAuth2AndOidcClientID` / `OAuth2AndOidcClientIDs` のいずれかを含むか、に統一（配列の `aud` に対応） |
| #604 | **SAML2 の `SigAlg` を、実際の署名から決める**（`GetSigAlg`。RSA の SHA1/256/384/512、DSA）。**それまでは SHA256 で署名しても `rsa-sha1` を名乗っていた。** `VerifyRedirect` が 2 つに（名乗りどおりに検証する版と、互換の版）。引数名 `dsRSAwithSHA1` → `ds` |
| #634 | **汎用認証サイトから部品を移設**（すべて追加。既存のシグネチャは変えていない）：`DPoPProof`、`OAuth2AndOIDCClient` の DPoP・DCR、`RemoteJwkSetStore`、`SAML2Metadata`、`SAML2Attributes`、`SAML2Client.VerifyResponseWithReason`・`VerifyRequest`・`CreateRedirectResponse` / `CreatePostResponse`、`OAuth2AndOIDCSpec`、`JwkSetDocument`、`CmnServerParams`。`SAML2Client` などを partial class に分割 |
| #640 | コメントのみ：`remarks` の仕様の節番号の誤りを直した（`OAuth2AndOIDCSpec`・`SAML2Bindings`・`SAML2Client.CreateResponse`・`SAML2Metadata`・`RegisterRequestObjectAsync`）。テストに根拠を付ける際に、原典で確かめて見つかったもの |
| — | `Public/Security/Xml/SignedXml2.Verify` が**署名の数学的な正しさだけを見ていた**のを修正。**参照（`Reference`）が 1 つで、その URI が検証対象の要素の ID と一致し、同じ ID の要素が 1 つだけ**であることを確かめる（署名ラッピング攻撃への対策） |

#### フレームワーク本体：暗号・JWT（`Infra/Public/Security/`）

| Issue | 変更 |
| --- | --- |
| #374 | `EccPublicKeyConverter`：`jose-jwt` の `EccKey` をやめ、`ECParameters` から `ECDsaCng` を作る（依存の削減） |
| #595・#596 | `DigitalSignECDsaCng` にハッシュ・アルゴリズムを受けるコンストラクタを追加（**既定は従来どおり SHA-256**）。ES384 / ES512 の検証が Windows と Linux で食い違っていた問題。**PS256 / PS384 / PS512**（`JWS_PS*`・`_Param`・`_X509`）を追加 |
| #608 | **共通鍵暗号のパスワードからの鍵の導出**：net48 で `StackOverflowException`（catch できない）でプロセスが落ちていた。net10.0 では鍵と IV を 2 回に分けて導出しており、**IV が鍵の先頭と同じ**になっていた（net48 とも暗号文が食い違う）。**1 回で鍵＋IV の長さを導出し、切り分ける**形に統一 |
| #611 | `JWS.Verify(jwt, typ)` を追加（`typ` を照合する版。`Verify(jwt)` は照合しない） |
| #615 | `JWS` / `JWE` のヘッダを基底が持つ形に整理。`JWEHeader` を `public get / protected set` のプロパティに。**`JWE.Decrypt` が `typ` を照合しなくなった**（照合するなら `Decrypt(jwt, typ, out ...)`） |
| #626 | `DigitalSignX509`：.NET 側で DSA の公開鍵を `GetDSAPublicKey` で取る。net48 の DSACng の秘密鍵が平文でエクスポートできない場合は、写し直さずにそのまま使う |
| #627 | `AsymmetricAlgorithmCmnFunc`：生成する ECDSA（CNG）の鍵を、**平文でエクスポートできる鍵**にした（`JWS_ES*_Param` の秘密鍵の取り出しが例外になっていた） |
| #628 | `AsymmetricAlgorithmCmnFunc.CreateCryptographySP`：**`RsaCng` の指定が効いていなかった**のを修正（`new RSACng()` で作る）。`RsaCsp` は `RSA.Create()` のまま（net48 では `RSACryptoServiceProvider`、.NET では環境の既定の実装。.NET の `RSACryptoServiceProvider` は OAEP-SHA256 などを持たないため） |
| #629 | 鍵交換（`BaseKeyExchange`）：暗号文の文字列化を UTF-8 から **Base64** に（バイナリを UTF-8 で文字列にすると壊れる） |
| #630 | `RsaBob`：証明書の読み込みに `X509KeyStorageFlags.Exportable` を付ける |
| #631 | **DSA の署名：`DsaOpenSsl_SHA256` を指定しても SHA1 で署名していた**のを修正 |
| #634 | `JwsFactory`（`alg` から署名器を作る）、`JwtReader`（検証せずに読む）、`JwkOperator`（RFC 7638 の指紋、公開鍵だけか、秘密鍵の項目を落とす）、`RsaKeyConverter` |
| #536 | **`EnumSymmetricAlgorithm.CipherMode_ECB` に `[Obsolete]`**（CodeQL。既定ではなく、削除は互換を壊すため非推奨化に留めた） |

#### フレームワーク本体：共通部品（`Infra/Public/`）

| Issue | ファイル | 変更 |
| --- | --- | --- |
| #405 | `IO/ResourceLoader`、`Util/GetConfigParameter`、`Framework/Util/GetMessage`・`GetSharedProperty`、`Log/LogManager_*` | 存在確認と読み込みを別々に行っていたのを、**`ResourceLoader.ResolveFilePath` で解決したパスを使う**形に統一 |
| #515 | `Db/SQLUtility` | バッチ更新の SQL 生成：**SET・WHERE の列が空なら何もしない**ガード、列名の括弧付け、複合主キーの条件（`GetPrimaryKeyCondition`） |
| #522 | `Util/ArrayOperator` | `GetLongFromByte` の**桁の重み**の修正（結果ファイルの比較で、不具合が「正」として固定されていた） |
| #524 | `IO/ZipperV2`・`UnZipperV2`・`ZipBaseV2`・`ZipEnumV2` | **DotNetZip を使わない ZIP 部品**（`System.IO.Compression`）を追加 |
| #544 | `Dto/DTTables`・`DTTable` ほか、`Util/CustomMarshaler` | **`DataSet` との相互変換**（`FromDataSet` / `ToDataSet`）。`null` を `DBNull.Value` に |
| #563 | `Xml/XmlLib` | `GetAttributeFromXPath` の `index` が効いていなかった。`GetAttributeFromXmlNode(XmlNode, string, int)` を `[Obsolete]` |
| #567 | `Dto/DTRow`・`DTRowVersion`・`DTTableStatus` ほか | **変更前の値（`Original`）を保持**（`row[colName, DTRowVersion.Original]`）。WebAPI 越しに楽観排他ができる |
| #612 | `Db/SQLUtility`、`Str/FormatConverter`、`Util/PubCmnFunction` | `null` を `NULL`（PostgreSQL は `DEFAULT`）に変換、**文字列リテラルの `'` のエスケープ** |
| — | `Db/SQLSanitizer`（新規）、`Db/SQLUtility` | **リテラル・識別子の生成を `SQLSanitizer` に寄せた**（`QuoteIdentifier`・`ToStringLiteral`）。MySQL で `\` を含む値のリテラルが正しく閉じない問題を修正。PostgreSQL は `E'～'`、MySQL は 16 進リテラル（`_utf8mb4 0x～`）になる |
| #636 | `Db/SQLSanitizer` | **SQL Server の文字列リテラルを `N'～'` にした**。`N` が無いと照合順序のコード・ページで解釈され、そこに無い文字（絵文字・ハングルなど）が `?` などに化けていた |
| #637 | `Db/SQLUtility` | `ConvertParameterToSQL`：**数値・日時を `InvariantCulture` で文字列化**（de-DE などで `1.5` が `1,5` になり、SQL の値の数がずれていた。日時の `/` も `.` になっていた）。`double`・`float` は往復できる桁（`R`）。**`bool` を DBMS ごとの値に**（SQL Server・Oracle・DB2 は `1` / `0`、PostgreSQL・MySQL は `TRUE` / `FALSE`。以前は `True` / `False`） |
| #616 | `Diagnostics/StackFrameOperator` | JIT のインライン展開でフレームがずれないよう `NoInlining` |
| #618〜#621 | `Dto/DataToPoco`・`PocoToPoco`、`FastReflection/CompiledExpressionCreater` | **書き込めない・読めない項目を飛ばす**（以前は `NullReferenceException`）、**同名で型が違う項目を `Convert.ChangeType` で移す**（以前は `InvalidCastException`）、**移送先に構造体を許す**（以前は値が入らなかった） |
| #622 | `Dto/DataToDictionary` | 重複キーで、専用のメッセージ（`DUPLICATE_DICTIONARY_KEY`）の例外 |
| #632 | `IO/DeflateCompression` | 出力パスを `Path.Combine` で作る（Linux 対応） |
| #634 | `Log/LogSanitizer`、`Str/UriOperator` | ログに出す値の改行を落とす。URI の小物 |

#### フレームワーク本体：P 層・通信制御

| Issue | 変更 |
| --- | --- |
| #536・#549 | `FxCmnFunction`：**Cookie に `Secure` 属性**（HTTPS のときのみ）。リバース プロキシで TLS を終端する場合は `UseForwardedHeaders` が要る旨をコメントと文書に記載 |
| #594 | **`FxCookieNamePrefix`** で Cookie 名に接頭辞（`FxCmnFunction.GetCookieName`。書く側と読む側の両方で通す）。`BaseController`・`BaseMVController`・`BaseMVControllerCore` |
| #543 | `CallController`：未定義のプロトコルで **`null` ではなく `FrameworkException`**（`PRT_NAMESERVICE_XML_FORMAT_ERROR`）。サンプルの `TMProtocolDefinition.xml` から ASMX・WCF-HTTP を外した |
| #546・#561 | `CallController`：WCF-TCP の呼び出しをメソッドに切り出した際の欠落と、その修正 |
| #575 | `MyMVCCoreFilterAttribute`：`HttpWebRequest` → `HttpClient` |

#### ツール

- **D 層自動生成ツール（`DaoGen_Tool`）の CUI モード**（`/CUI /MODE ...`。#508）。
- **`DeployZipPackWithHTTP` の復活**（#528。`ZipperV2` / `UnZipperV2` を使う。設定と履歴は JSON）。

#### 検証・ビルド・CI（リポジトリの運用）

- 3 本のスクリプト：`1_BuildAll.ps1`（#513）・`2_RunAllTests.ps1`（#520 ほか）・`3_SmokeTest.ps1`（#546・#571 ほか）、`0_RunAll.ps1`、`0_SetVersion.ps1`（#531）。
- 単体テスト：**NUnit のテスト・プロジェクト**（`Tests/NUnit/TestPublic`・`TestFramework`）とカバレッジの自動集計（`Tests/COVERAGE.md`）。結果ファイルによる比較（`Tests/Golden/`）。
- **Linux での単体テスト**（docker。#632）、クロス DB（#623）。
- GitHub Actions：`build-windows.yml`・`build-windows-vb.yml`、Dependabot、CodeQL、Secret scanning、ブランチ保護（#517・#536・#542・#588・#610）。
- 構成の突き合わせ：`CompareConfig.ps1`・`CompareRedirect.ps1`・`ComparePackage.ps1`（CS 版と VB 版、`bindingRedirect`、パッケージの版。#553・#556・#557・#569）。
- 脆弱性の確認：`CheckVulnerability.ps1`、`SelectTargets.ps1`（変更から回す範囲を決める。#610）。
- NuGet：`*.nuspec` の版を `$version$` に、依存を `net10.0` に、パッケージ化の時に net48 と net10.0 のアセンブリの版の一致を検査（#531）。
- **品質の羅針盤**（#640。[品質の羅針盤](OTR_QualityCompass)）：`QUALITY.md`（品質マップ・レビューの観点）、期待値の変更の承認（`Expectation-Change:` トレーラー。`.githooks/commit-msg`・`CheckExpectationChange.ps1`・CI の必須のチェック `expectation-change`）、\
  テストの期待値の根拠の属性（`[Basis]`・`[Observation]`）、`CompareResult.ps1`。カバレッジの HTML の生成（`CoverageHtml`）。

#### サンプル

- **Docker**：`Samples4NetCore/Docker/MVC_Sample`（#548）・`Docker/ASPNETWebService`（#582）。環境で切り替える設定（`appsettings.Container.json`、`UseForwardedHeaders`。#541・#549）。
- ASP.NET Core WebAPI のサンプルで **OpenAPI** を標準機能で出す（`/openapi/v1.json`。#580）。
- `Samples/WS_sample/ASPNETWebService` の引き戻し（#566）。

#### 文書

- `AGENTS.md`・`CODING.md`・`CONFIGURATION.md`・`CHEATSHEET.md`・`BUILDING.md`・`TESTING.md`・`SMOKETEST.md`・`RELEASE.md`（後に番号付きの名前に改名。#721）・`GitHubUsage.md`、各領域の `ANALYSIS.md`（#613 で区画ごとに再編）。
- エージェント用スキルの取得（`GetAgentSkills.ps1`。#577）。

#### 依存パッケージ

- log4net 3.3.0、System.Security.Cryptography.Xml 9.0.18、System.Security.Cryptography.Pkcs（#617 で版を揃えた）など。

#### 後方互換性

| 変更 | 影響 | 対処 |
| --- | --- | --- |
| SAML2 の署名の既定 SHA1 → SHA256（#504） | 既定のまま相手と通信している場合、相手が SHA1 を前提にしていると失敗 | 引数 `hashAlgorithmName` で SHA1 を指定する |
| SAML2 の `SigAlg` を実際の署名から決める（#604） | **#604 より前の Open 棟梁が送った要求・応答（`rsa-sha1` と名乗る SHA256 の署名）は検証に失敗する** | 送り手・受け手を揃えて上げる |
| `EncodeAndSignRedirect` / `VerifyRedirect` の引数名 `dsRSAwithSHA1` → `ds`（#604） | 名前付き引数で呼んでいる場合にコンパイル・エラー | 引数名を直す |
| パスワードからの鍵の導出（#608） | **net10.0 で暗号化したデータが、新版では復号できない**（IV が変わる） | 旧データは旧版で復号して再暗号化する |
| `JWE.Decrypt` が `typ` を照合しない（#615） | `typ` の照合に頼っていた場合、照合されなくなる | `Decrypt(jwt, typ, out ...)` を使う |
| `XmlLib.GetAttributeFromXmlNode(..., int)` の非推奨（#563） | 警告 | 2 引数の版を使う |
| `CipherMode_ECB` の非推奨（#536） | 警告 | CBC などを使う |
| 未定義のプロトコルで `FrameworkException`（#543） | 以前は `null` が返っていた | 設定（`TMProtocolDefinition.xml`）を直す |
| `DataToPoco` / `PocoToPoco` の振る舞い（#618〜#620） | 例外になっていた入力が、通るようになった | 例外を前提にした処理があれば見直す |
| `SQLUtility` が生成する SQL の文字列（`SQLSanitizer`・#636・#637） | SQL Server の `N'～'`、MySQL の 16 進リテラル、PostgreSQL の `E'～'`、数値・日時の書式、`bool` の値が変わる | 生成された SQL の文字列を比較・保存している場合は見直す |

#### 2026-10-30 〜 12-03 にマージした変更

前回（11-05）は作業中ブランチだった分（`5th_agent` の前半）と、その後の `5th_agent` の後半・`6th_agent`（PR #646 〜 #742 の 18 本）。\
`0be547ca` からの規模は、207 コミット（マージ除く）、465 ファイル、+99,498 / −3,736（うち 59,588 行は、#649 の Blazor のサンプルに同梱した Bootstrap）。\
中心は、**認証の部品を仕様どおりに厳しくしたこと**（汎用認証サイトの適合性テストと、別モデルのレビューで見つかったもの）、**呼び出し側から `HttpClient` を渡せる版**、**SP / RP のサンプル（`Sample4SpRp`）と、Keycloak・汎用認証サイトのスタブを相手にした E2E**、**Linux・WSL2 の CI** である。

**フレームワーク本体：認証（`Infra/Framework/Authentication/`）**

| Issue | 対象 | 変更 |
| --- | --- | --- |
| #642 | `DPoPProof` | **`htu` を、RFC 3986 の正規化の後に完全一致で比べる**（RFC 9449 4.3）。以前は、末尾の `/` とパスの大文字小文字を区別せずに比べていた。`%` エンコードの正規化を net48 と net10.0 で揃えた |
| #643 | `OAuth2AndOIDCSpec`、`AuthenticationHeader` | **`response_type`・`prompt`・PKCE のメソッド名の大文字小文字を区別する**（RFC 6749 1.9・OIDC Core 3.1.2.1・RFC 7636 6.2.1。以前は小文字にしてから比べ、`CODE`・`NONE`・`s256` を受けていた）。**Basic の資格情報を最初の `:` で分ける**（RFC 7617 2。以前は 3 つ以上に分かれると `false`）。`GetCredentials(..., out bool usedRawValue)` を追加（復号前の値で通ったときだけ `true`。**復号前の値での照合は、4.0 で既定ではやめる予定**。#645） |
| #643 | `Public/Security/Jwt/JWS_*`・`JWE`・`Rsa*KeyConverter`、`JwtAssertion` | **JOSE の `alg`・`enc`・`kty`・`use` の大文字小文字を区別する**（RFC 7515・7516・7517。以前は `rs256`・`"kty":"rsa"` を受けていた）。`typ` は区別しない |
| #643 | `SAML2Const`・`SAML2Bindings` | **Redirect の `SigAlg` を、RSA-PSS・ECDSA でも RFC 9231 の URI にする**（以前は `rsa-sha1` と名乗っていた）。決められないアルゴリズムは `ArgumentException` |
| #644 | `ResponseObject` | **JARM の `error` の応答も `iss`・`aud`・`exp` を確かめる**（JARM 2.1・2.4。以前は署名だけで `true`） |
| #647・#661・#662 | `CmnJwtToken`、`IdToken`・`AccessToken`・`JwtAssertion`・`DPoPProof` | **`exp`・`nbf`・`iat` を、小数・指数表記でも読む**（RFC 7519 2）。**無い・読めない値は、例外ではなく検証の失敗（`false`）**（以前は `long.Parse` の例外）。読む補助関数（`TryReadNumericDate`・`VerifyExpClaim`・`VerifyNbfClaim`）を公開した（#661）。**`TryGetStringClaim` を追加**（無い・読めないクレームは `invalid_request`）し、`CheckClaims` を `[Obsolete]` に（値がオブジェクト・配列のとき、`ArgumentException` ではなく `false`。#662） |
| #653・#660・#664・#675・#709 | `RequestObject` | **`Verify`・`VerifyCiba` が、署名に加えて必須のクレームと `exp`・`nbf` を確かめる**（以前は署名が正しければ `true`）。**期待する `aud` を受ける版**を追加し、受けない従来の 4 つの版を `[Obsolete]` に（振る舞いは変えない。RFC 9101 10.8）。検証鍵の `JWS` を受ける版で、**署名の `alg` を呼び出し側が選べる**（ヘッダの `alg` と鍵の `alg` が違えば `false`。RFC 8725 3.1。#664。以前は RS256・ES256 に固定）。`Create` に、有効期間を受けて `exp`・`nbf`・`iat` を入れる版（#660）、`code_challenge`・`code_challenge_method` を入れる版（method が空なら S256 を明示。#675）、署名の `alg`（RS・PS 系）を選ぶ版（#709） |
| #654・#697・#709 | `JwtAssertion` | **期待する `iss`・`aud` を受ける `Verify`・`VerifyByRsa`・`VerifyByECDsa` を追加**（RFC 7523 3）。`iss` の一致、`sub` が在ること、**`aud` が唯一の値**で期待値のいずれかと完全一致すること、`exp`・`nbf` を確かめる。要素 2 つ以上の配列の `aud` は、issuer を含んでも断る（RFC 10070 4。#697 は根拠の書き換えのみ）。以前の版は `iss`・`aud` を返すだけで照合せず、`[Obsolete]` にした。`Create` が `sub`（= `iss`）を入れる。形の壊れた入力は例外にせず `false`。署名の `alg` を選ぶ `CreateByRsa` の版（#709） |
| #655 | `AccessToken`、`ServiceInterface/*/app.config` | **設定を読む `AccessToken.Verify` が、`OAuth2AndOidcClientID` / `ClientIDs` が在れば、`aud` がそのいずれかを含むことを確かめる**（基盤の Web API に効く。以前は確かめなかった）。設定が無ければ従来どおり（4.0 で断る予定。#656）。数値・オブジェクトの `aud` は `false` |
| #683・#730・#734 | `CmnJwtToken.Verify`、`IdToken`、`HashClaimType` | **署名の `alg` を JWE の有無で決め打ちしない**：鍵を渡せば、RS・PS・ES の 256/384/512 のうち鍵の `alg` と同じものを受ける。扱わない `alg`・**復号できない JWE は、`NotSupportedException` ではなく `false`**（#683）。**`at_hash`・`c_hash`・`s_hash` を、署名した JWS の `alg` のハッシュで照合する**（OIDC Core 3.2.2.9・3.3.2.10。以前は SHA-256 固定で、RS384・ES512 などの正しいハッシュが一致しなかった。#730）。**必須のハッシュ・クレームを受ける `Verify(…, HashClaimType requiredHashes)`**（FAPI 1.0 Advanced 5.2.3.1。#734） |
| #689 | `CmnJwtToken`、`JwtAssertion`・`RequestObject` | **時計のずれの許容幅 `ClockSkewSeconds`**（既定 10 秒、0〜60。プロセス全体に効く）。`iss`・`aud` を受ける検証は、**許容幅までの未来の `nbf` を受け、許容幅を超える未来の `iat` を断る**（FAPI 2.0 Security Profile 5.3.2.1 の 13）。`exp` は許容しない。以前は許容幅 0 |
| #688 | `OAuth2AndOIDCSpec.GetClientAssertion` | **`client_assertion_type` の無い `client_assertion` を受けない**（RFC 7521 4.2。以前は型が無ければ受けていた） |
| #731・#732 | `AuthenticationHeader`、`CmnJwtToken` | **認証スキーム（`Basic`・`Bearer`）を大文字小文字を区別せずに比べる**（RFC 7235 2.1）。Basic の資格情報と、署名を確かめた JWT のペイロードを、**`us_ascii` ではなく UTF-8 で読む**（以前は ASCII 以外の文字が `?` に潰れ、中身の違う値を同じ値として照合しえた） |
| #650・#663 | `OAuth2AndOIDCClient`、`OAuth2AndOIDCConst` | Device AuthZ の認可要求に `scope` を受ける版（RFC 8628 3.1）。ログアウト・DCR・JAR などの定数（`sid`・`events`・`logout_token`・`token_endpoint_auth_method`・`invalid_request_object` ほか） |
| #666 | `CmnClientParams`・`OAuth2AndOIDCParams` | **設定キーの改名**：`SpRp_Isser` → `SpRp_Issuer`（綴りの誤り。新しい名前が空なら古い名前を読む）、`JwkSetUri`・`RequestObjectRegUri`・`AuthRequestPushUri` → `SpRp_*`（**古い名前は読まない**）。古い名前の残りを調べる `OldKeysStillUsed()`・`RenamedKeysInConflict()` |
| #670・#676・#677・#678 | `OAuth2AndOIDCClient`（トークン エンドポイント系） | `private_key_jwt` ＋ PKCE の `GetAccessTokenByCodeWithPkceAsync`（#670）。認可コード・refresh_token・取り消し・照会に、**クライアント認証の方式（`private_key_jwt`・`tls_client_auth` を含む）を受ける版**（#676。以前は `client_secret` かアサーションに固定）。**`redirect_uri` を HtmlEncode せずに送る**（RFC 6749 4.1.3。以前は `&` などを含む値が変わって送られていた。#677）。PAR・CIBA・DPoP の口で、方式に必要な値が空なら送る前に `ArgumentNullException`（#678） |
| #707・#718・#719・#727 | `RemoteJwkSetStore`、`OAuth2AndOIDCClient`（各 partial）、`SAML2Metadata` | **取りに行く `HttpClient` を、呼び出し側から渡せるようにした**（静的な `RemoteJwkSetStore.HttpClient`（#707）、呼び出しごとの版（#718。`OAuth2AndOIDCClient` の各口と `SAML2Metadata.GetAsync` で 40 口。#719））。渡した `HttpClient` で失敗しても、共有のものには倒さない。#719 の版で `ConfigureAwait(false)` が抜け、net48 の ASP.NET で同期で待つとデッドロックしえたのを直した（#727。未リリースの区間の中での修正） |
| #686・#715 | `RemoteJwkSetStore` | **同じ URL の取得を、同時には 1 本にまとめる**（以前は `await` する経路が重ねて取りに行っていた）。**キャッシュから引くときも `expectedIssuer` を照合する**（以前は取得のときだけで、別の issuer を期待する呼び出しにもキャッシュの鍵を返していた） |
| #728 | `Public/Str/UriOperator`、`RemoteJwkSetStore`・`DPoPProof` | **OS・TFM によらず、書かれたとおりの絶対 URI を読む `UriOperator.TryCreateAbsoluteUri`**（ASCII の印字できる文字だけ、`file` は断る。RFC 3986）。以前は `Uri.TryCreate` だけで、Linux では `/authorize` のようなパスを `file:` の URL として読み、`ftp:` も通していた |
| #700 | `SAML2Bindings`（IdP）・`SAML2Client.CreateResponse` | **応答・アサーションの値（issuer・destination・NameID・Audience など）を、文字列の置換ではなく DOM の API で入れる**（以前は引用符・`<`・`&` で署名する XML の構造が変わりえた）。`inResponseTo` が空なら属性ごと省く（SAML Core 3.2.2） |
| #733 | `SAML2Client.VerifyResponseWithReason`・`VerifyResponse`、`SAML2VerifyResult` | **SP 側の応答の検証で、Assertion の `NotBefore` を確かめる**（SAML Core 2.5.1.2。未来の側は `ClockSkewSeconds` まで許す）。落ちた理由 `Reasons.NotYetValid` を末尾に追加。以前はまだ有効でない Assertion も通していた |
| #736 | `SAML2Bindings`（Encoding） | **`EncodeAndSignRedirect`・`DecodeRedirect`・`EncodeAndSignPost`・`DecodePost` が、SAML の XML を UTF-8 で符号化・復号する**。正しくない UTF-8 は例外。以前は `us_ascii` で、ASCII 以外の NameID・属性が `?` に潰れていた |
| — | `SAML2Client.VerifyResponse` | 従来の 2 つの版を `[Obsolete]`（Issuer・Audience・Recipient・InResponseTo を照合しないため。`VerifyResponseWithReason` を使う）。振る舞いは変えない |
| #737 | `SAML2Client.CreateResponse` | remarks のみ：Web SSO の応答は `CreatePostResponse`（HTTP-POST）で返す（SAML Profiles 4.1.2 は応答の HTTP-Redirect を禁じる） |

**フレームワーク本体：暗号・共通部品・P 層**

| Issue | 対象 | 変更 |
| --- | --- | --- |
| #729 | `Public/Security/Jwt/JWS_ES256_Param`・`ES384`・`ES512`、新規 `Jwt/EcdsaParamSigner`（internal）、`AsymmetricAlgorithmCmnFunc` | OS ごとの実装の振り分けを 1 か所に寄せ、**構築子・署名・検証・鍵の取り出しのすべてで「Windows は CNG、Linux は OpenSSL、それ以外は `NotImplementedException`」に揃えた**。以前は alg と口ごとに扱いが違い、macOS では `NullReferenceException` だった |
| #735 | 新規 `Public/Security/FixedTimeComparer`、`JWS_HMACSHA`・`MsgAuthCode`・`AeadAesCbc`・`GetPasswordHashV1` / `V2` | **MAC・署名の値・パスワードのハッシュを定数時間で比べる**（net10.0 は `CryptographicOperations.FixedTimeEquals`）。以前は `==`・`SequenceEqual` で、不一致の位置で打ち切っていた |
| #739 | `Public/Security/Xml/SignedXml2` | **`Verify` が、署名の要素を XML 署名の名前空間と局所名で探す**。以前は名前（`Signature`）だけで探し、接頭辞の付いた署名（Keycloak の `<dsig:Signature>` など）を正しくても `false` にしていた。SAML2 の HTTP-POST Binding の検証すべてに効く |
| #651 | `Business/Presentation/MyBaseAsyncApiController`・`MyBaseAsyncApiControllerCore`・`MyMVCCoreFilterAttribute` | **要求ごとの値（性能測定の記録器、Controller / Action 名）をフィールドに持っていた**ため、同時の要求で `NullReferenceException`（500）になり、ACCESS ログの名前も入れ替わりえた。ローカル変数（net48 は要求の `Properties`）に持つようにした |
| #740 | （文書のみ） | セッション タイムアウトの検出（`FxSessionTimeOutCheck`）の Cookie は `SameSite` を指定しておらず、別のサイトからの POST（SAML2 の ACS など）でタイムアウトと誤検出しうることと、アプリ側の対処を `13_CONFIGURATION.md` 8 節に書いた。**基盤の振る舞いは変えていない** |
| — | `Business_netcore100`・`Framework_netcore100` の csproj | `Microsoft.AspNetCore.*` を 2.3.0 → 2.3.14 に上げ、`Microsoft.AspNetCore.WebUtilities` 2.3.14 を直接参照に足した（WebUtilities の脆弱性 GHSA-6527-9fp8-r4x6 への対処。Issue なし） |

**ツール・検証・CI（リポジトリの運用）**

- 補助スクリプトを `root/programs` の直下から `root/files/tools/PowerShell/{Verify,SmokeTest,Dev,Monitor,RepoPaths}` へ移した（#687）。関連リポジトリの場所を、**`OT_` 付きの環境変数**（`OT_OTR_PATH` など 6 つ）で引く（引数 ＞ 環境変数 ＞ CSV の既定。`Register-RepoPaths.ps1`。#652）。
- ワークフローの改名：`build-windows.yml` → **`build-and-test.yml`**、`build-windows-vb.yml` → `build-and-test-vb.yml`（必須のチェック `build` は変わらない。#716）。
- CI の SQL Server の導入を、第三者製のアクションから ISO の直接取得に替えた（#701）。
- **Linux のジョブ**：`linux`・`linux-crossdb`・`linux-kck`（Keycloak の E2E）・`linux-stub`（汎用認証サイトのスタブの E2E）（#703）。**Windows ランナー上の WSL2 の Docker** で Linux コンテナを動かし（#711）、`win-crossdb`・`win-kck`・`win-stub` を足した（#712・#713）。
- 依存パッケージの脆弱性を CI でも見る（push・PR では警告、週 1 回の実行では落とす。#681）。E2E の結果を JSON にも書き、スタブと Keycloak の結果を比べる（`linux-idp-compare`。#726）。疎通の後に Open 棟梁のログを一覧にし、名前の二重を警告する（#722）。
- `SelectTargets.ps1`・`2_RunAllTests.ps1 -CrossDb`・`3_SmokeTest.ps1`・クリーンのバッチの修正（#669・#672・#674・#704・#706・#723）。
- **品質の羅針盤の運用**：期待値の変更の検出器を、共通の本体（OpenTouryoCodingAgentAssets）の写しとこのリポジトリの規則（`rules.psd1` ほか）に置き換え、バグの修正のコミットに `Found-By:` を付ける（#657）。`Assert.` の削除を期待値の変更として検出（#671）。別モデルのレビューをサブエージェント `quality-reviewer` で回す（#680）。`QUALITY.common.md`（共通）と `QUALITY.md`（固有）に分けた（#640）。

**サンプル**

- **`Sample4SpRp`（新規。#649）**：SP / RP のサンプルを、汎用認証サイトのスタブで動かす。CLI（Device・PKCE・LIR）、WebApp（MVC・WebForms の C#・VB。OIDC と SAML2 の外部ログイン）、WS クライアント、SPA（React・Blazor）。\
  汎用認証サイトの自己テストにしか無かったフローを移した：`SpRp_MVC`（net10.0。FAPI 1.0・FAPI 2.0（PAR・`/ros`、JARM、暗号化した `id_token`、MTLS）。#668）、`SpRp_CLI`（cc・jwtbearer・ropc）。PS256 の署名（#709）、FAPI 2.0 の DPoP（#725）。
- IdP のコンテナを `Sample4SpRp/container/Stub`・`container/KCK`（**Keycloak 26.8.1**）に並べ、E2E を両方で回す（#690・#692）。SAML2 を仕様どおりの IdP・SP と通す（#693）。サンプルの `SpRp_Saml2SpEntityId` の既定を SP の entityID に（#708）。
- **WebApp のサンプルの外部ログイン**（C# の MVC net48・net10.0・WebForms、VB の MVC・WebForms）：
  - SAML2 の応答を HTTP-POST Binding で求め、ACS が POST も受ける（以前は GET だけで、POST で返す IdP とログインできなかった。#737）。
  - **IdP が別のサイトにあると、戻りでセッションの Cookie（SameSite）が送られず失敗していた**。途中の状態（state・nonce・RelayState・要求の ID）を、SameSite=None・Secure の Cookie `exlogin_state`（DataProtection で包み、期限 20 分、1 回だけ読む）に移し、MVC の戻りの口を画面の基底クラスを継がない `ExternalLoginController` に移した（#738・#740）。net10.0 の MVC は、サイン インの後に meta refresh の中継のページを返す（#741）。
- Docker のサンプル（`Samples4NetCore/Docker`）を、リポジトリ直下の `container/` へ移した。

**文書**

- `root/programs` の文書 7 本に番号を付けた（#721）：`CHEATSHEET.md` → `10_CHEATSHEET.md`、`CODING.md` → `11_CODING.md`、`BUILDING.md` → `12_BUILDING.md`、`CONFIGURATION.md` → `13_CONFIGURATION.md`、`TESTING.md` → `14_TESTING.md`、`SMOKETEST.md` → `15_SMOKETEST.md`、`RELEASE.md` → `16_RELEASE.md`。
- 03-20 からの差分の分析と、後続の Issue の分け方を `Frameworks/REFACTORING.md` に（#607。不具合の候補を #727〜#731 として起票）。`AGENTS.md` に「Issue に対応する流れ」。
- 4.0 で既定を変える予定の Issue を起票した：Basic の復号前の値での照合をやめる（#645）、`AccessToken.Verify` で期待する `aud` が無いときも断る（#656）、鍵を渡さない `CmnJwtToken.Verify` から `JwkSetFilePath` の枝を外す（#685）。

**後方互換性に影響する変更**

| 変更 | 影響 | 対処 |
| --- | --- | --- |
| 大文字小文字の区別（#643） | `CODE`・`NONE`・`S256` や `rs256`・`"kty":"rsa"` を送る相手は断られる | 相手の値を仕様どおりにする |
| Basic を最初の `:` で分ける（#643）、スキームの大文字小文字（#731）、UTF-8 で読む（#732） | `:` を含むパスワード、`basic` などのスキームが通るようになる。ASCII 以外を含む資格情報・クレームは、潰れていない値で照合される（`?` に潰れた値に合わせた登録とは一致しない） | クライアントには UTF-8 で送らせる。登録した値を見直す |
| DPoP の `htu` の完全一致（#642） | 末尾の `/`・大文字小文字の違う `htu` が断られる | 期待値を、ディスカバリで広告した URL と同じ書き方にする |
| JARM の `error` の応答（#644） | `iss`・`aud`・`exp` を入れない認可サーバの `error` の応答が `false` になる | 認可サーバ側で入れる |
| `exp`・`nbf`・`iat` の例外（#647）、`CheckClaims`（#662）、`CmnJwtToken.Verify`（#683） | 例外が出ていた入力が `false` になる（`NotSupportedException`・`ArgumentException` を含む） | 例外を捕まえて判定していた処理を、戻り値で判定するように変える |
| **`[Obsolete]`（警告）** を付けた：`RequestObject.Verify`・`VerifyCiba`（`aud` を受けない 4 つ）、`JwtAssertion.Verify`・`VerifyByRsa`・`VerifyByECDsa`（`iss`・`aud` を受けない版）、`SAML2Client.VerifyResponse`（2 つ）、`CmnJwtToken.CheckClaims`（#653・#654・#662） | CS0618 の警告（警告をエラーにしていればビルドが失敗する）。振る舞いは変わらない | 期待する `aud`・`iss` を受ける版、`VerifyResponseWithReason`、`TryGetStringClaim` に移る |
| `JWS` を受ける版の追加（#664） | 鍵の引数に `null` のリテラルを書いた呼び出しが、CS0121（あいまいな呼び出し）になる | `(string)null` のように型を明示する |
| `RequestObject` の検証（#653）、`JwtAssertion` の新しい検証（#654） | **`client_id` が新たに必須**。`aud` は唯一の値だけを受ける | 期待する `aud`（OP の `issuer`）を受ける版に移る。E2E で確かめる |
| 時計のずれの許容（#689・#733） | 既定で 10 秒先までの `nbf`・`NotBefore` を受ける（緩くなる）。許容幅を超える未来の `iat` を断る（厳しくなる）。`Reasons.NotYetValid` が増えた | 従来どおりにするなら `CmnJwtToken.ClockSkewSeconds = 0`（プロセス全体に効く）。`Reasons` を switch で網羅している箇所に分岐を足す |
| 設定を読む `AccessToken.Verify` の `aud` の照合（#655） | `OAuth2AndOidcClientID(s)` を設定していると、ほかのクライアント向けのトークンが 401 になる。`ServiceInterface` の `app.config` は、並べた 5 件以外を断る | 受けるクライアントの `client_id` を `OAuth2AndOidcClientIDs` に並べる |
| **設定キーの改名**（#666） | `SpRp_Isser` は引き続き読む。**`JwkSetUri`・`RequestObjectRegUri`・`AuthRequestPushUri` は古い名前を読まないので値が空になり、JWK Set の取得・Request Object の登録・PAR が動かなくなる** | 設定ファイルと環境変数を `SpRp_Issuer`・`SpRp_JwkSetUri`・`SpRp_RequestObjectRegUri`・`SpRp_AuthRequestPushUri` にする |
| `redirect_uri` を HtmlEncode しない（#677） | 特殊文字を含む `redirect_uri` は、送る値が変わる | エンコードした値に合わせて登録していたなら、元の値に戻す |
| 空の認証情報で `ArgumentNullException`（#678） | PAR・CIBA・DPoP の口を空の `client_id`・`client_assertion` で呼ぶと、送る前に例外 | 方式に必要な値を渡す |
| 型の無い `client_assertion` を断る（#688） | `client_assertion_type` を付けないクライアントは認証されない | 付けさせる（`OAuth2AndOIDCClient` は常に付ける） |
| ハッシュ・クレームを `alg` のハッシュで照合する（#730） | `alg` が 256 以外なのに SHA-256 でハッシュを入れる OP の ID トークンは `false` | OP 側を直す |
| `RemoteJwkSetStore` のキャッシュの issuer の照合（#715） | 違う `expectedIssuer` で呼び分けていた呼び出しは、鍵が取れない（null） | 正しい issuer を渡す |
| URL の読み方（#728） | 符号化していない空白・非 ASCII（IDN を含む）を含む URL を断る。DPoP の `htu` も同様 | 符号化した URL を渡す（IDN は Punycode） |
| SAML の値を DOM で入れる（#700） | エスケープ済みの値を渡していると、二重にエスケープされる | 生の値を渡す |
| **SAML の XML を UTF-8 で符号化・復号**（#736） | ASCII 以外を含む SAML を、#736 より前の Open 棟梁とやり取りすると、相手側で潰れ、POST は署名の検証で落ちる。UTF-8 でない SAML は例外（`VerifyResponseWithReason` は Unreadable） | 双方を #736 以降に揃える |
| SAML2 の RSA-PSS・ECDSA の `SigAlg`（#643） | 古い版の `rsa-sha1` の名乗りは、照合で落ちる | 送り手・受け手の版を揃える |
| 署名を名前空間と局所名で探す（#739） | 接頭辞の付いた正しい署名が `true` になる | 以前の `false` を前提にした回避（接頭辞を外す処理など）を外す |
| `JWS_ES*_Param`・`CreateDigitalSignSP(ECDsaOpenSsl_*)` の例外（#729） | macOS では `NotImplementedException`。`ECDsaOpenSsl_*` を Linux 以外で指定すると、null ではなく `NotImplementedException` | Windows では `ECDsaCng_*` を使う |
| 定数時間の比較（#735） | 結果は変わらない。null の MAC・タグは、例外ではなく `false` / null | 戻り値で判定する |
| `Microsoft.AspNetCore.*` 2.3.14 | アプリ側が 2.3.0 を参照していると、版の降格（NU1605）になりうる | アプリ側も 2.3.14 以上に揃える |
| フィルタの `protected` の `ControllerName` / `ActionName` / `UserInfo`（#651） | 互換のために残るが、同時の要求では当てにならない | 要求のコンテキストから取る |
| 文書の改名（#721）、ワークフローの改名（#716）、スクリプトの移動（#687）、環境変数の `OT_` 化（#652） | 古い名前・パスへのリンク・参照が切れる。古い環境変数は読まない | 新しい名前で参照する。`Register-RepoPaths.ps1` で登録し直す |
| サンプルの外部ログイン（#737・#738・#741）、`SpRp_Saml2SpEntityId` の既定（#708） | サンプルを写したアプリは、IdP が別のサイトにあると戻りで失敗する。古い汎用認証サイトと組み合わせると Audience が合わない | 途中の状態は SameSite=None・Secure の Cookie に置き、戻りの口は基底クラスの外に置く（`13_CONFIGURATION.md` 8 節）。汎用認証サイトを MPAS #389 以降にする |

#### 2026-12-03 〜 12-13 にマージした変更

前回（12-04）は作業中ブランチだった分（#743 〜 #745。PR #746）と、その後の `6th_agent`（PR #748 〜 #796 の 8 本。合わせて 9 本）。\
`310ef369` からの規模は、97 コミット（マージ除く）、572 ファイル、+92,490 / −1,953。うち 59,588 行は、#573 の Blazor のサンプル（`JS/Samples/App_Blazor`）に同梱した Bootstrap、4,128 行は npm・Dart のロック ファイル（`package-lock.json` 3 本・`pubspec.lock`）で、残りは +28,774 行である。\
（#751 で `SpRp_Blazor` を移した際の Bootstrap は、移動なので行数に入らない。Git の改名の検出は、同じ中身の 2 組を `App_Blazor` の側に対応づけて表示するが、実際に増えたのは 1 組である）\
中心は、**03-20 タグとの差分を「名前・XML ドキュメントと振る舞いの食い違い」の観点で見直して直したこと**（#776・#779 〜 #788）、**SAML2 の部品を、ほかの実装（ITfoxtec.Identity.Saml2・Keycloak）と相互運用させ、外から受ける XML の読み方を固めたこと**（#763・#769・#770・#777・#792 〜 #794）、**RSA の鍵を 2048 ビット以上に揃えたこと**（#749・#754・#755）、**秘密を持たないクライアントと空の `client_id` の扱い**（#758・#768・#784）、**通信制御の ASP.NET WebAPI の呼び出しの修正**（#783・#791）である。\
サンプルでは、**汎用 DTO（`DTTables`）で SPA を作るためのフロントエンドのライブラリとサンプル**（#573）と、**Open 棟梁の部品を使わない SP / RP のサンプル**（#762）を足した。\
フレームワーク本体（`CS/Frameworks/Infrastructure`）の変更は 51 ファイル（+2,188 / −399）で、ファイルの追加・削除・改名は無い。

**フレームワーク本体：認証（`Infra/Framework/Authentication/`）**

| Issue | 対象 | 変更 |
| --- | --- | --- |
| #749 | `DPoPProof.Verify` | **証明のヘッダの `jwk` が RSA で 2048 ビットより短ければ断る**（RFC 7518 3.3・3.5。`errDescription` を返して `false`）。以前は、鍵の長さを見ずに、署名が合えば通していた |
| #754 | `CmnJwtToken.Verify`、`JwtAssertion.VerifyByRsa`・`Verify`（JWK の版）、`RequestObject.Verify`（`RSAParameters`・JWK の版） | **RSA の検証鍵が 2048 ビットより短ければ `false`**（署名を見る前に断る。`kid` で JWK Set・`jwks_uri` から引いた JWK も同じ）。外すスイッチは無い。`JWS` を受ける版・証明書の経路・`VerifyCiba`（ES256）は長さを見ない |
| #758 | `OAuth2AndOIDCClient.GetAccessTokenByCodeAsync`（`code_verifier` を受ける PKCE の版） | **`client_secret` を渡したら、PKCE を併用してもクライアント認証を付ける**（RFC 6749 3.2.1。`client_secret_post` は本文、`client_secret_basic` は `Authorization` ヘッダ。付け方は PKCE を使わない版と同じ `SetClientAuthentication`）。以前は `client_secret` を送らず（`client_id` だけ）、`client_secret_basic` は `ArgumentException` だった。`client_secret` が空なら、従来どおり `client_id` だけを送る |
| #768 | `OAuth2AndOIDCClient.UpdateAccessTokenByRefreshTokenAsync`（`authMethod` を受ける版）、`RevokeTokenAsync`（両方の版） | **`client_secret` が空で、方式が `client_secret_basic`・`client_secret_post` なら、秘密を持たない公開クライアントとして、認証を付けずに本文に `client_id` だけを載せる**（RFC 6749 2.3.1・3.2.1・6、RFC 7009 2.1・5）。以前は、空の Basic のヘッダか、空の `client_secret=` を送っていた。`client_id` も空なら `ArgumentNullException`。Basic だけの更新の版と `IntrospectTokenAsync` は変えていない（照会は保護されたリソースが呼ぶ。RFC 7662 2.1） |
| #784 | `OAuth2AndOIDCClient`（`SetClientAuthentication` を通らない版：`client_id`・`client_secret` を受ける `GetAccessTokenByCodeAsync`、`ClientCredentialsGrantAsync`、`ResourceOwnerPasswordCredentialsGrantAsync`、Basic だけの更新、アサーションを受けない取り消し・照会・`GetAccessTokenByCibaAsync`、デバイス フローの `DeviceAuthZRequestAsync`・`GetAccessTokenByDeviceAuthZAsync`） | **`client_id` が空（null も）なら、送らずに `ArgumentNullException`**（RFC 6749 2.3.1、RFC 8628 3.1・3.4）。以前は、Basic は `Authorization` ヘッダを付けずに、本文の版は空の `client_id` で送り、認可サーバに断られていた。知らない方式は従来どおり `ArgumentException` |
| #788 | `OAuth2AndOIDCClient` | **`CibaAuthZRequestAsync` の、`request_uri` だけを送る版（2 つ。`HttpClient` を受ける版を含む）を削除**（CIBA Core 1.0 に無い独自の形で、クライアント認証を付けない）。アサーションを受ける `GetAccessTokenByCodeAsync(…, assertion, authMethod)`（2 つ）は `private_key_jwt` しか使えないので、**`authMethod` を受けない版（2 つ）を追加**し、古い版を `[Obsolete]`（`private_key_jwt` なら新しい版を呼ぶ。ほかの方式は従来どおり `ArgumentException`）。`IntrospectTokenAsync` の summary（取り消しの写しだった）を直した |
| #779 | `IdToken.Verify`・`ResponseObject.Verify`・`AccessToken.Verify`（設定を読む版） | **期待する `iss`（`CmnClientParams.Isser`。設定 `SpRp_Issuer`、空なら改名前の `SpRp_Isser`）が空なら `false`**（OIDC Core 3.1.3.7・RFC 9068 4・JARM 2.4）。以前は null どうしが一致し、設定が無いと `iss` の無いトークンを通していた |
| #780 | `RequestObject` | **期待する `client_id` を受ける `Verify(ro, aud, clientId, out iss, JWS)` を追加**（ペイロードの `client_id` が、認可要求のパラメタの `client_id` と完全一致すること。RFC 9101 6.3）。**`VerifyCiba(ro, aud, clientId, out iss, JWS)` を追加**（`iss` が、認証したクライアントの `client_id` と完全一致すること。CIBA Core 7.1.1）。従来の版は照合しないことを remarks に書いた（振る舞いは変えていない） |
| #786 | `IdToken`・`ResponseObject`・`AccessToken`（`jws`・`iss`・`aud` を受ける版）、`CmnJwtToken`、`RemoteJwkSetStore`、`AuthenticationHeader`、`JwtAssertion` | **`aud` の照合を `CmnJwtToken.ContainsAud` に寄せ、文字列でも文字列の配列でもない `aud` は、例外ではなく `false`**（RFC 7519 4.1.3。以前はオブジェクトで `ArgumentException`、`AccessToken` は数値を文字列にして照合していた）。**`RemoteJwkSetStore.ResolveJwksUriAsync` は、期待する Issuer が空なら取りに行かずに `""`**（以前は、discovery にも issuer が無いと空どうしが一致した）。**`WarmUpAsync` の戻り値を、今回の取得で読めて鍵が載ったか、に変えた**（読めなければ、前の鍵がキャッシュに残っていても `false`。前の鍵は従来どおり残す）。**`CmnJwtToken.CreateJtiClaim` を追加し、綴りの違う `CreateJitClaim` を `[Obsolete]`**。そのほかは XML ドキュメントの訂正（`CmnJwtToken.Verify` は署名と復号だけを見てクレームは見ない、`AuthenticationHeader.GetCredentials` は取り出すだけで照合しない、`JwtAssertion` の `forExp` の型は `TimeSpan`） |
| #763 | `SAML2Bindings.VerifyByXPath`（要求） | **AuthnRequest の `NameIDPolicy` を任意（無いか 1 つ）にした**（SAML Core 3.4.1）。以前はちょうど 1 つを求め、`NameIDPolicy` を付けない SP（ITfoxtec の既定など）の要求を、署名が正しくても断っていた。無いときの NameID の形式は IdP が決める（`GetNameIDPolicyFormatInRequest` は空を返す） |
| #769 | `SAML2Client.VerifyResponseWithReason`・`VerifyResponse`（bool） | **Assertion だけを署名した（Response を署名しない）HTTP-POST の応答を受ける**（SAML Profiles 4.1.4.3・4.1.4.5）。Response の直下に署名が在れば従来どおり Response の署名を確かめ（失敗したら Assertion の署名には逃げない）、無ければ Response の直下のただ 1 つの Assertion の署名を確かめる。そのときは `Issuer`・`InResponseTo` を、署名した Assertion から採る。以前は `SignatureInvalid` で断っていた |
| #777 | `SAML2Bindings.VerifyByXPath`（応答） | **Response の直下の `Issuer` を任意（無いか 1 つ）にした**（SAML Core 3.2.2・Profiles 4.1.4.2）。以前はちょうど 1 つを求め、省く IdP の応答を、署名が正しくても `SignatureInvalid`（bool の版は `false`）で断っていた。無ければ Assertion の `Issuer` で照合し、両方に在って食い違えば `Conflicted`。Assertion の `Issuer` は従来どおり必須 |
| #770 | `SAML2Client.VerifyResponseWithReason`・`VerifyResponse`・`VerifyRequest`、`SAML2Bindings.VerifyPost` | **外から受けた SAML の XML を、DTD を処理せずに読む**（`XmlLib.LoadXmlWithoutDtd`。下の表）。DTD（`<!DOCTYPE ...>`）を含む XML は、`VerifyResponseWithReason` は `Unreadable`、`VerifyRequest`・`VerifyPost` は `false`、bool の `VerifyResponse` は `XmlException`。以前は DTD を処理し、実体を .NET の上限まで展開していた（XML 爆弾） |
| #785 | `SAML2Client.CreatePostRequest` | 引数の `relayState` を受けるが使っていなかった（HTTP-POST Binding の RelayState は、SAMLRequest とは別のフォームの項目で送る。SAML Bindings 3.5.4）。**`relayState` を受けない `CreatePostRequest2`（設定の鍵の版と、`rsa` を受ける版。どちらも `destination` が必須）を追加**し、**`CreatePostRequest` の 4 つを `[Obsolete]`**（4.0 で消す予定）。振る舞いは変えていない |
| #787 | `SAML2Bindings.CreateRequest`（SP）・`CreateMetadata`（IdP）、`SAML2VerifyResult`、`SAML2Bindings.Encoding` | **要求の `issuer`、メタデータの値（entityID・証明書・SSO の口の URL）を、文字列の置換ではなく、読み込んだ後に DOM の API で入れる**（#700 の応答と同じ形）。以前は `&` で `XmlException` になり、要素を閉じる文字列なら別の要素を差し込めた。普通の値と null では、作る XML は変わらない。使われていない private の `VerifyByXsd` を削除。`SAML2VerifyResult` の `Valid`・`ErrorStatus`・`SignatureVerified`、`EncodeAndSignPost`（`rsa` が null なら署名しない）・`VerifyPost`・`GetIdInAssertion` の XML ドキュメントを振る舞いに合わせた |
| #792 | `SAML2Client.VerifyResponseWithReason`、`SAML2VerifyResult` | **署名した応答（Response を署名した POST と、Redirect）の `Destination` を、受けた場所（`expectedAcsUrl`。設定を読む版は `SpRp_Saml2AcsUri`）と照合する**（SAML Bindings 3.5.5.2・3.4.5.2）。違う・無い・空なら、新しい理由 `Reasons.DestinationMismatch`（末尾に追加）で断る。Assertion だけを署名した応答では照合しない（`Destination` が署名の外にあるため。宛先は Assertion の `Recipient` の照合が見る）。`expectedAcsUrl` が空なら照合しない。結果に `DestinationMatched`（照合しなければ null）・`Destination` を追加。以前は `Destination` を読まず、別の SP の ACS URL にして署名し直した応答も `Valid` だった。`[Obsolete]` の bool の `VerifyResponse` は照合しない |
| #793 | `SAML2Bindings.CreateMetadata`（IdP）、`SAML2Const` | **根の `EntityDescriptor` に `cacheDuration` を入れる**（既定 `PT1H`。`SAML2Bindings.DefaultMetadataCacheDuration`。SAML Metadata 2.3.2 は `validUntil` か `cacheDuration` を求める）。**`TimeSpan cacheDuration` を受ける版を追加**（0 以下は `ArgumentOutOfRangeException`）。定数 `AttrCacheDuration`。SP の側（`SAML2Metadata`）は従来どおり `cacheDuration` を読まず `CacheLifetime` で保持する |
| #794 | `SAML2Enum`・`SAML2Const`、`SAML2Bindings.CreateResponse`、`SAML2Client.CreatePostResponse`・`CreateRedirectResponse`、`VerifyResponseWithReason` | **IdP の応答に 2 段目の状態コード（`NoPassive` など）を書けるようにした**（SAML Core 3.2.2.2）：`SAML2Enum.SecondLevelStatusCode`（19 個）と URI の定数、2 段目を受ける版（`CreateResponse`、`CreatePostResponse`・`CreateRedirectResponse` の設定を読む版・Audience を指定する版）。渡したときだけ、最上位の `StatusCode` の中に入れ子で書く（`Success`、または最上位が `Requester`・`Responder`・`VersionMismatch` 以外なら `ArgumentException`）。**`SAML2Enum.StatusCode.AuthnFailed`・`UnknownPrincipal`（最上位に置けない値）を `[Obsolete]`**（作る応答・読む値は変えていない）。SP 側は 2 段目を読み、`SAML2VerifyResult.SecondLevelStatusCode`・`SecondLevelStatusCodeValue` に入れる（判定は変えない） |

**フレームワーク本体：暗号・共通部品・通信制御**

| Issue | 対象 | 変更 |
| --- | --- | --- |
| #749・#754 | `Public/Security/Jwt/JwsFactory` | **`MinRsaKeyBits`（2048）と `HasAcceptableKeyLength(JObject jwk)`・`HasAcceptableKeyLength(RSAParameters)` を追加**（法 `n` のビット数を、先頭の 0 のバイトを除いて数える）。JWK の版は、RSA 以外の鍵は `true`、`n` が読めなければ `false`（例外にしない）。`alg` と鍵の種類の照合（`IsSameKeyType`）は先に行う前提 |
| #755 | `Public/Security/AsymmetricAlgorithmCmnFunc` | **鍵を渡さずに作る RSA の鍵を 2048 ビットにした**（`DefaultRsaKeySize`。RFC 7518 3.3・3.5・4.2・4.3）：`CreateDigitalSignSP` の `RSACryptoServiceProvider`（引数の無い `JWS_RS256/384/512_Param()`・`DigitalSignParam(Rsa_*)`）、`CreateCryptographySP` の `RsaCsp`、`RsaFactory()`。以前は 1024 ビット（`RsaCsp`・`RsaFactory` は net48 だけ）で、#754 の後は自分で作った鍵の署名を、基盤の検証が断っていた。net48 は `new RSACryptoServiceProvider(2048)` で型を保ち（#628）、.NET は `RSA.Create()` のまま（既定が 2048） |
| #786 | `Public/Security/AsymmetricAlgorithmCmnFunc.CreateCryptographySP` | コメントのみ：summary の「対称」を「非対称」に直し、`RsaOpenSsl` は環境の既定の実装を返す（Windows は CNG）ことを書いた |
| #763 | `Public/Security/Xml/SignedXml2.Create` | **`SignedInfo` の正規化を Exclusive C14N にした**（SAML Core 5.4.3）。以前は `SignedXml` の既定（Inclusive C14N）で、Exclusive C14N しか受けない検証の側（ITfoxtec など）が、SAML2 の応答の署名を検証できなかった。検証は署名に書かれた方式で正規化するので、以前の署名も検証できる |
| #769・#776 | `SignedXml2.Create`・`Verify`、`Public/Xml/XmlLib` | **署名の対象を、ID 属性（`Id`・`ID`・`id` など）が一致する、文書の中でただ 1 つの要素にした**（入れ子でもよい）。以前は `XmlLib.GetXmlNodeById`（名前で探し、無ければルートの id）で探しており、Response の中の Assertion のように ID と名前が違う入れ子の要素は、正しく署名されていても `Verify` が `false` だった。**`Create` は、ただ 1 つに決まらなければ、署名を計算する前に `CryptographicException`**（#776。以前は、別の要素に署名を付けるか `NullReferenceException` になりえた）。接頭辞の付いた ID 属性（`wsu:Id`）だけの要素は、.NET の `SignedXml` が参照を解決しないので署名できない。**`XmlLib.GetXmlElementById`（ID 属性で、入れ子も、ただ 1 つのときだけ返す）・`GetXmlNodeByName`（名前で探す）を追加**。`GetXmlNodeById` は振る舞いを変えず、名前に反して入れ子を ID 属性で探さないことを書いた |
| #770 | `XmlLib`、`SignedXml2.Verify` | **`XmlLib.LoadXmlWithoutDtd` を追加**（`DtdProcessing.Prohibit`・`XmlResolver = null`。DTD のほかは `XmlDocument.LoadXml` と同じ `XmlTextReader` の読み方）。**`SignedXml2.Verify` は、DTD を含む XML・読めない XML・署名の値が Base64 でない XML で、例外ではなく `false`**（以前は DTD を処理して実体を展開し、`XmlException`・`FormatException` を投げていた） |
| #787 | `XmlLib.ValidateByEmbeddedXsd` | **ルートの要素がスキーマに無い XML を `false` にした**。.NET はスキーマの情報が無い要素を警告に留めるので、無関係な XML でも何も検証せずに `true` を返していた。ルートより下の `xs:any`（lax）は従来どおり通す |
| #760 | `Public/Dto/DTTable.ToDataTable` | **変更してから削除した行（Deleted で変更前の値を持つ行）を、変更前の値で作る**。以前は変更後の値で作り、`DataRowVersion.Original` が変更後の値になって、全列の `Original` を WHERE に使う楽観排他で DELETE が 0 件になっていた |
| #788 | `DTTables.Add`、`PocoToPoco`、`DTTable`・`DTTables` の remarks | **`DTTables.Add` は、表名の重複を表を足す前に確かめる**（以前は例外の後も表が残り、表の数と表名の対応がずれた。例外の型は従来どおり `Exception`）。`PocoToPoco` の private の `TryConvert` を `ConvertForDestination` に改名（振る舞いは同じ）。`KeepOriginal` は JSON と `DataTable` の往復で残り、テキストの `Save`・`Load` では失われることを書いた |
| #781 | `Public/Db/SQLUtility.GetUpdateSQLParts` | **`primaryKeys` に `DataTable` に無い列名（空・null を含む）が 1 つでもあれば、空の配列を返す**。主キーの列名を大文字小文字を区別せずに照合する（同じ列を 2 度渡しても WHERE には 1 度）。以前は大文字小文字を区別し、無い列名を黙って捨てていたので、複合主キーの一部を誤ると、WHERE が緩んで意図しない行まで更新する SQL を返していた |
| #782 | `Public/Str/UriOperator.GetParameterFromQueryString` | **`?`・`&`・`#` で区切った「名前=値」のうち、名前が完全一致する最初のものの値を返す**。以前は「名前=」の部分文字列を正規表現で探しており、後方が一致する別のパラメタ（`xstate=1&state=2` の `state` が `1`）、空の値で続く文字列（`state=&a=b` が `&a=b`）、末尾の値に素片が付く、記号を含む名前で例外、`rawUrl` が null で `NullReferenceException`、という誤りがあった。名前・URL が空なら `""` |
| #783 | `Framework/Transmission/CallController`（ASP.NET WebAPI。net48） | **`HttpClient` を、サービス名ごとに辞書に入れて使い回す**（remarks の「プールする」のとおりにした。#399 以来、ハンドラだけをプールし、`HttpClient` は呼ぶたびに作っていた）。**クライアント証明書はハンドラを作るときに 1 度だけ足す**（以前は呼ぶたびに同じハンドラへ足し、溜まった一覧ごと送っていた）。タイムアウトは `HttpClient` を作るときに 1 度だけ設定し、User-Agent は要求ごとのヘッダに付ける。プールはインスタンスの中だけで、インスタンスは複数のスレッド・要求・利用者で共有しないこと、ハンドラを作った後に変えた `ProxyUrl`・`CookieContainer` はそのサービスに使われないことを remarks に書いた |
| #790 | `CallController`、`Framework/Util/FxLiteral`（`CONNGROUPNAME`） | コメントのみ：net48 でも接続プールの単位がハンドラであること（`WebRequestHandler` がインスタンスごとに一意の接続グループの名前を付ける）を確かめて書いた。要求ごとに `CallController` を作ると、接続も要求ごとに新しくなる |
| #791 | `CallController`、`FrameworkExceptionMessage`・リソース | **2xx 以外の応答で、状態コード・理由句・サービス名・URL の分かる `FrameworkException`（`TransmissionHttpStatusError`）を投げる**。2xx でも、本文が期待する形（JSON の `Return`・`ContextObject`・`ReturnValueObject` が Base64）でなければ `FrameworkException`（`TransmissionResponseFormatError`）。どちらも本文はメッセージに入れない。以前は本文を JSON として読み、`NullReferenceException`・`JsonReaderException` などになっていた。メッセージ `TRANSMISSION_HTTP_STATUS_ERROR`・`TRANSMISSION_RESPONSE_FORMAT_ERROR`（英語・日本語）を追加 |
| — | `Public_net48`・`Public_netcore100`・`Framework_netcore100`・`Business_netcore100` の csproj、`ServiceInterface/ASPNETWebService`（C#・VB）、`NuGet/Symbol_*.nuspec` | 依存パッケージの脆弱性への対処（Issue なし。2026-12-10）：`System.Security.Cryptography.Pkcs` 10.0.13 → 10.0.16。netcore100 で `Microsoft.AspNetCore.Mvc.Core`・`Mvc.Formatters.Json` 2.3.15 を直接の依存に足した（`Mvc` 2.3.14 が引く版に、コミットに書かれた CVE-2026-133298・CVE-2026-133292）。net48 の `ASPNETWebService` の `System.Text.Json`・`Microsoft.Bcl.Cryptography` と、その依存を 10.0.5 → 10.0.16 にし、`bindingRedirect` を `10.0.0.16` に（GHSA-jhxf-6qff-p2jg）。Dependabot の PR（#774・#775）は次の系列（11.0.1）に上げていたので使わず、同じ系列の修正版で直した |

**公開 API の追加・削除・非推奨（この区間）**

- 追加：`JwsFactory.MinRsaKeyBits`・`HasAcceptableKeyLength`（2 つ）、`AsymmetricAlgorithmCmnFunc.DefaultRsaKeySize`、`XmlLib.LoadXmlWithoutDtd`・`GetXmlElementById`・`GetXmlNodeByName`、`RequestObject.Verify` / `VerifyCiba`（`clientId` を受ける版）、`CmnJwtToken.CreateJtiClaim`、`OAuth2AndOIDCClient.GetAccessTokenByCodeAsync`（`authMethod` を受けないアサーションの版。2 つ）、`SAML2Client.CreatePostRequest2`（2 つ）、`SAML2Bindings.CreateMetadata`（`cacheDuration` の版）・`DefaultMetadataCacheDuration`、`SAML2Enum.SecondLevelStatusCode` と 2 段目を受ける `CreateResponse`・`CreatePostResponse`・`CreateRedirectResponse`、`SAML2VerifyResult.Destination`・`DestinationMatched`・`SecondLevelStatusCode`・`SecondLevelStatusCodeValue`・`Reasons.DestinationMismatch`、`SAML2Const` の定数（`AttrCacheDuration`・2 段目の状態コードの URI など）、`FrameworkExceptionMessage.TRANSMISSION_HTTP_STATUS_ERROR`・`TRANSMISSION_RESPONSE_FORMAT_ERROR`
- **削除**：`OAuth2AndOIDCClient.CibaAuthZRequestAsync(Uri, string)`（03-20 にも在った）と、`HttpClient` を受ける同じ形の版（03-20 の後に足した、未リリースの版）（#788）
- `[Obsolete]`：`CmnJwtToken.CreateJitClaim`（#786）、`OAuth2AndOIDCClient.GetAccessTokenByCodeAsync(…, assertion, authMethod)`（2 つ。#788）、`SAML2Client.CreatePostRequest`（4 つ。うち 03-20 に在ったのは 1 つ。#785）、`SAML2Enum.StatusCode.AuthnFailed`・`UnknownPrincipal`（#794）

**ツール・検証・CI（リポジトリの運用）**

- **ブラウザの E2E**（#743 〜 #745。前回の作業中ブランチ）：外部ログイン（OIDC・SAML2）の戻った直後の画面を、**ヘッドレス ブラウザ（Playwright）で確かめる** `Samples4SpRp/E2E/BrowserLoginE2E.ps1`。HttpClient の E2E は Cookie の SameSite を見ず、localhost どうしではブラウザでも別のサイトにならないため、#738・#740・#741 の発見が遅れた。アプリを 127.0.0.1、IdP を localhost で開いて別のサイトの構成を作る。net48 の MVC_Sample・WebForms_Sample も対象（IIS Express のバインドを 127.0.0.1 に）。`-Idp Stub|KCK` で、汎用認証サイトのスタブでも SAML2 まで回す（MPAS #463・#464 が前提）。E2E 3 本が、起動の後に環境変数 `appSettings__<キー>` を `Remove-Item` で消すようにした（#744。PowerShell 7 の `SetEnvironmentVariable(名前, $null)` は空文字列で残り、後から起動するアプリの設定を空で上書きしていた）。
- **SAML2 の SP の役の攻撃のテスト**（#753）：単体テスト `SAML2AttackTests`（署名の付け替え（XML Signature Wrapping）の型）・`SAML2XmlParsingTests`（XXE・XML 爆弾・コメントの挿入。入力は共有の `Tests/NUnit/Common/XmlAttackPayloads.cs`）、`SignedXml2Tests` への追加。書き換えた SAML の応答をサンプルの SP へ届ける `ExternalLoginE2E.ps1 -Tamper`。ここでの観測から #769・#770・#777 を起票した。
- **E2E の追加**：`Mvc2E2E.ps1`・`Spa2E2E.ps1`（#762 の部品を使わないサンプル）、鍵の入れ替え（`-KeyRotation`、`StubKeyRotation.ps1`。#762・#752）、Assertion だけを署名した応答（`ExternalLoginE2E.ps1 -AssertionSigned`。#769）。CI の `linux-stub` に `Mvc2E2E.ps1`、`linux-kck` に `ExternalLoginE2E.ps1 -AssertionSigned`・`Mvc2E2E.ps1 -Idp KCK` を足した。
- **CI の `MPAS_REF`**（`linux-stub`・`win-stub` のスタブの元）：`b9eaaca8` → `d4b6efed`（#745）→ `ffc60ee3`（MultiPurposeAuthSite#512。#762）→ `dd1b5caa`（MultiPurposeAuthSite#530）→ **`f9150ea7`**（MultiPurposeAuthSite#540。PR #796）。#788 で消した `CibaAuthZRequestAsync(Uri, string)` を MPAS が呼んでいたので、`dd1b5caa` のままでは MPAS の publish がコンパイル・エラーになる。上げる前に、同じ組み合わせを手元の E2E で通している。
- **品質の羅針盤の運用**：期待値の変更の検出器を、共通の本体（OpenTouryoCodingAgentAssets@`9941bab62c41`）に写し直し、リポジトリ独自の語（`individual:<語>`。`rules.psd1` の `IndividualVocabulary`）と `Found-By: none`（バグの修正でない fixed）を入れた（#747）。NUnit のカバレッジを `602a4424` で測り直した（`OpenTouryo.Framework` の対象の計が行 94.6% → 97.1%・分岐 86.3% → 91.8%、`OpenTouryo.Public.Security` が 93.3% → 94.2%、`CmnJwtToken` が 32.4% → 84.0%）。
- スモーク テストの `Stop-DeployWeb` が、機械の上のすべての `iisexpress` を強制終了していたのを、配信用のポート（51084）で起動したものだけにした（#778。ほかのリポジトリの IIS Express も止めていた）。
- `SelectTargets.ps1`：`root/programs/JS` を「手で確かめる」に振り分け、`Samples4SpRp` のパスに追随（#750・#751）。`root/files/tools/PowerShell/Verify` の `CheckoutTestsGolden.bat` → `RestoreTestsGolden.bat`（Golden の `Result*.txt` だけを `git restore` で戻す。フォルダごと戻すとテストのコードの変更も消え、#754 の修正が漏れた）、`ChangeListsLikeTortoiseGit.bat` を追加。
- GitHub の運用：2026-12-02 から公開リポジトリの `pull_request_target` が既定で止められ、`dependabot-retarget.yml` が `startup_failure` で終わるようになったことと、Actions event policy でこのファイルに限って許していることを `GitHubUsage.md` に書いた。

**サンプル**

- **改名と移動**：`CS/Sample4SpRp` → **`CS/Samples4SpRp`**（`Samples`・`Samples4NetCore` と複数形で揃えた。スタブの設定も `Samples4SpRp.stub.json`。CI・ビルドのバッチ・E2E・文書の 176 か所。#750）。SPA のサンプル（`SpRp_React`・`SpRp_Blazor`）を、altJS のサンプルの置き場所として設けた **`root/programs/JS/Samples4SpRp`** へ移した（`SPA` の階層は無くした。#751）。
- **汎用 DTO による SPA の実装サポート**（#573）：
  - フロントエンド向けのライブラリ：C#（Blazor。`JS/Libraries/CS` の `OpenTouryo.Frontend.Dto`。`Public/Dto` の `DT*.cs` をリンクし、WebAssembly に載らない `OpenTouryo.Public.dll` を参照しない）、TypeScript（React・JavaScript。`JS/Libraries/TS` の `opentouryo-frontend-dto`）、Dart（Flutter。`JS/Libraries/Dart` の `opentouryo_frontend_dto`）。表へのバインドの補助（`DTTableBinder`・`DTRowBinder`）を持ち、削除した行と変更前の値は画面に出さずに送り返す。3 つの版の JSON の形が同じことを、C# の出力で作った見本で確かめる。
  - サンプル：`JS/Samples/App_Blazor`・`App_React`・`App_Flutter`（Suppliers の表編集、Shippers の CRUD、Products の表編集（外部キーの選択肢付き））。リソース サーバ（`Samples4NetCore/Backend/ASPNETWebService`）に `ShippersController`・`ProductsController` を足した（全列の `Original` を WHERE に使う楽観排他）。使い方は `JS/README.md`。
  - TypeScript 版・Dart 版の、セルの値の正規表現の ReDoS を直した（#766。CodeQL の `js/polynomial-redos`。C# 版は正規表現を使っていない）。途中で見つけた基盤の不具合は #760。
- **Open 棟梁の部品を使わない SP / RP のサンプル**（#762）：`SpRp_MVC2`（ASP.NET Core の OIDC、ITfoxtec.Identity.Saml2 の SAML2 SP）、`SpRp_React2`（oidc-client-ts）、`SpRp_Blazor2`（Blazor 標準の認証）、`SpRp_CLI2`（Duende.IdentityModel.OidcClient）。汎用認証サイトのスタブと Keycloak で E2E を通し、鍵の入れ替えの振る舞いも確かめた。ほかの実装を相手にして、#763 の不適合（`NameIDPolicy` の必須、Inclusive C14N）を見つけた。部品を使う版と使わない版の比較を README に書いた。
- **SpRp のサンプルの確認の拡充**（#752）：秘密を持つクライアントの `refresh_token` の更新（`SpRp_CLI` の ROPC）、Open 棟梁の形の SPA（`SpRp_React`・`SpRp_Blazor`）のサインインをヘッドレス ブラウザで確かめ、SPA の中の部品に `refresh_token` での更新（`refreshAccessToken`・`RefreshAccessTokenAsync`）を足した。IdP が署名の鍵を入れ替えた後も、長く動く RP（リソース サーバと外部ログインの MVC_Sample）が `jwks_uri` を読み直して受けることを確かめた。`SpRp_CLI` の device・pkce（公開クライアント）で、#768 の扱いで更新・取り消しまで確かめる。
- **FAPI のサンプル**（#767）：`SpRp_MVC` の FAPI 1.0 を、MultiPurposeAuthSite#512 の後の汎用認証サイト（署名した Request Object・送信者の拘束・クライアント認証の強制）に合わせ、署名した Request Object（PS256）を PAR に `private_key_jwt` で預け、トークン要求・UserInfo に DPoP の証明を付けるようにした。FAPI 2.0 の `/ros` は、どの IdP でも断られる例として残した。
- Keycloak の realm に、Assertion だけを署名する SAML のクライアントを足した（#769）。

**文書**

- `13_CONFIGURATION.md` 13 節に、使うポートの一覧（値・使うもの・定義する場所・同時に動かさないもの）を足した。
- `JS/README.md`（汎用 DTO の使い方）と、各ライブラリ・サンプルの README。`CS/Samples4SpRp/README.md`・`JS/Samples4SpRp/README.md`（比較の早見表）。
- Framework の `ANALYSIS.md`（SAML2 の IdP と SP の対応の表、`CallController` のプールとサーバでの使い方、`CmnJwtToken.Verify` が見るもの）、`Public/Security/ANALYSIS.md`（RSA の鍵の長さ）、`QUALITY.md` 4 節（SAML2 の観点、正規表現の ReDoS）、`REFACTORING.md`。
- エージェントのダッシュボードの雛形（`AGENT-DASHBOARD.sample.md`）を更新した。

**後方互換性に影響する変更**

| 変更 | 影響 | 対処 |
| --- | --- | --- |
| RSA の検証鍵の長さ（#749・#754） | 2048 ビットより短い RSA の鍵で署名した JWT・DPoP の証明は、署名が正しくても `false` になる（外すスイッチは無い） | 相手（OP・クライアント）の鍵を 2048 ビット以上にする |
| 鍵を渡さずに作る RSA の鍵（#755） | net48 で、引数の無い `JWS_RS*_Param()`・`DigitalSignParam(Rsa_*)`・`RsaCsp`・`RsaFactory()` の鍵が 1024 → 2048 ビットになる（署名・暗号文の長さが変わり、鍵の生成が遅くなる。型は変わらない） | 署名・暗号文の長さを固定で扱っていれば見直す |
| **`CibaAuthZRequestAsync(Uri, string)` の削除**（#788） | 呼んでいるとコンパイル・エラー（汎用認証サイトも追随した。MultiPurposeAuthSite#540） | Request Object を `request` で送り、資格情報を受ける版を使う |
| **`[Obsolete]`（警告）** を付けた：`CreateJitClaim`（#786）、アサーションと `authMethod` を受ける `GetAccessTokenByCodeAsync`（#788）、`CreatePostRequest`（#785）、`StatusCode.AuthnFailed`・`UnknownPrincipal`（#794） | CS0618 の警告（警告をエラーにしていればビルドが失敗する）。振る舞いは変わらない | `CreateJtiClaim`、`authMethod` を受けない版、`CreatePostRequest2`（RelayState はフォームの別の項目に入れる）、最上位を `Requester`・`Responder` にして 2 段目に `SecondLevelStatusCode` を渡す |
| PKCE の版が `client_secret` を送る（#758） | 秘密を渡すと、クライアント認証が付く。`client_secret_basic` が `ArgumentException` にならず送られる。アサーションの方式を渡すと `ArgumentNullException` | 公開クライアントなら `client_secret` を空にする |
| 公開クライアントの更新・取り消し（#768） | `client_secret` が空なら、空の Basic のヘッダ・`client_secret=` ではなく、`client_id` だけを送る。`client_id` も空なら `ArgumentNullException`（取り消しの一部の版は、以前は送っていた） | 空の Basic を前提にした認可サーバの設定があれば見直す |
| 空の `client_id` で `ArgumentNullException`（#784） | クライアント認証を自分で組み立てる版・デバイス フローを、空の `client_id` で呼ぶと、送る前に例外 | 設定を直す。例外を捕まえる |
| 期待する `iss` が空なら `false`（#779） | 設定 `SpRp_Issuer`（`SpRp_Isser`）が無いまま設定を読む `Verify` を使っていると、`iss` の無いトークンも断られる | `SpRp_Issuer` を設定する |
| 文字列でない `aud` は `false`（#786） | `jws`・`iss`・`aud` を受ける 3 つの `Verify` で、オブジェクトの `aud` が `ArgumentException` ではなく `false`、`AccessToken` で数値の `aud` が `false` になる | 例外を捕まえて判定していた処理を、戻り値で判定する |
| `RemoteJwkSetStore`（#786） | `WarmUpAsync` は、取り直しに失敗すると、前の鍵が残っていても `false`。`ResolveJwksUriAsync` は、期待する Issuer が空なら `""` | 戻り値の意味の変化に合わせる。Issuer を渡す |
| SAML2 の `Destination` の照合（#792） | 署名した応答の `Destination` が ACS URL と違う・無い・空なら `DestinationMismatch` で断る（`expectedAcsUrl`・`SpRp_Saml2AcsUri` を渡している場合）。`Reasons` の値が増えた | IdP に `Destination` を入れさせる（Open 棟梁の `CreateResponse` と汎用認証サイトは入れる）。`Reasons` を switch で網羅している箇所に分岐を足す |
| SAML2 の受ける範囲が広がった（#763・#769・#777） | `NameIDPolicy` の無い要求、Response の `Issuer` の無い応答、Assertion だけを署名した POST の応答が通るようになる。Assertion だけを署名した応答では、`Issuer`・`InResponseTo` を Assertion から採る | 以前の「断られる」ことを前提にした処理があれば見直す |
| DTD を含む XML（#770） | SAML の要求・応答・`SignedXml2.Verify` が、DTD を含む XML を断る（署名が正しくても）。`SignedXml2.Verify` は、`XmlException`・`FormatException` ではなく `false` を返す。bool の `VerifyResponse` は `XmlException` | DTD を付けずに送らせる。例外を前提にした処理を戻り値で判定する |
| 署名の正規化を Exclusive C14N に（#763） | `SignedXml2.Create`（SAML2 の応答・POST の要求の署名を含む）の出力が変わる。Exclusive C14N を受けない検証の側は検証できない（まず無い） | 署名した XML を比較・保存している場合は見直す |
| 署名の対象を ID 属性で 1 つに決める（#769・#776） | `SignedXml2.Create` は、ID の一致する要素が 0 個か 2 個以上なら `CryptographicException`。`wsu:Id` だけの要素には署名できない。`Verify` は、入れ子の Assertion なども検証できるようになった | 署名の対象の ID を文書の中で一意にし、接頭辞の無い `Id`・`ID`・`id` 属性を付ける |
| `ValidateByEmbeddedXsd`（#787） | ルートの要素がスキーマに無い XML は `false`（以前は `true`） | 名前空間・ルートの要素を正す |
| SAML の値を DOM で入れる（#787）、メタデータの `cacheDuration`（#793） | `CreateRequest` の `issuer`、`CreateMetadata` の値をエスケープ済みで渡していると、二重にエスケープされる。メタデータに属性 `cacheDuration="PT1H"` が増える | 生の値を渡す。メタデータを文字列で比較していれば見直す |
| `SQLUtility.GetUpdateSQLParts`（#781） | `DataTable` に無い主キーの列名があると、空の配列（SQL を作らない）。主キーの列名の大文字小文字を区別しない | 主キーの列名を正す。空の配列の扱いを確かめる |
| `UriOperator.GetParameterFromQueryString`（#782） | 後方一致・空の値・素片の付いた値で、返る値が変わる。null の URL で例外ではなく `""` | 以前の誤った値に合わせた処理があれば外す |
| `DTTable.ToDataTable`・`DTTables.Add`（#760・#788） | 変更してから削除した行の `Original` が、変更前の値になる（楽観排他の DELETE が通るようになる）。表名が重複すると、表が足されない | 以前の値を前提にした処理があれば見直す |
| `CallController`（ASP.NET WebAPI。#783・#791） | 2xx 以外・形の不正な応答で、`NullReferenceException` などではなく `FrameworkException`（`TransmissionHttpStatusError`・`TransmissionResponseFormatError`）。`HttpClient` を使い回すので、タイムアウトなどは最初の呼び出しの値になる | 例外の型・メッセージ ID で判定している処理を直す。1 つのインスタンスを要求・利用者の間で共有しない |
| 依存パッケージの更新（Pkcs 10.0.16、`Mvc.Core`・`Mvc.Formatters.Json` 2.3.15、net48 の `System.Text.Json`・`Bcl.Cryptography` 10.0.16） | アプリ側が古い版を参照していると、版の降格（NU1605）になりうる。net48 は `bindingRedirect` が要る | アプリ側の参照と `bindingRedirect` を揃える（`ComparePackage.ps1`・`CompareRedirect.ps1`） |
| フォルダの改名・移動（#750・#751）、バッチの改名 | `Sample4SpRp`・`Sample4SpRp/SPA` へのパス・リンク、`CheckoutTestsGolden.bat` が切れる | `Samples4SpRp`・`root/programs/JS/Samples4SpRp`・`RestoreTestsGolden.bat` で参照する |

#### 作業中ブランチ（develop に未マージ）

**`develop` にもまだ入っていない。** `origin/6th_agent`（`1464e0e8`。2026-12-14、5 コミット、6 ファイル、+1,905 / −0）の内容で、\
レビュー・マージの前なので、変わりうる。分岐元は `370e45a8`（PR #796 でマージした最後のコミット）で、`origin/develop`（`3c0af9b9`）との差はこの 5 コミットだけである。\
**フレームワーク本体のコードの変更は無い**（`Infra/` の下で変わるのは文書 `Framework/Authentication/ANALYSIS.requirement.md`（新規、542 行）だけで、ほかは NUnit のテスト 5 本）。\
#756 で、**認証の部品が受け持つ仕様の MUST を「要求の一覧」に並べ、受け持つ部品とテストを対応させ、測るテストの無かった行にテストを足す**。各段のコミットに「製品のコードは変えていない」とあり、見つかった不適合は Issue に起票して、直すのは別の Issue に分けている。

| 段 | 一覧の節（`ANALYSIS.requirement.md`） | 仕様 | 行数 | 足したテスト | 起票した不適合 |
| --- | --- | --- | --- | --- | --- |
| ph1（`00eb97f4`） | 1 節 SAML 2.0 | Core・Bindings・Profiles・Metadata（Errata 05） | 59 行（役ごと。署名の組の表も） | `SAML2RequirementTests`（10 件：Redirect・POST の署名が無い・空・壊れている・付け替え、XPath の変換、Issuer の完全一致、作る要求・応答・メタデータの形） | #798（bearer の確認・知らない条件）・#799（ID の乱数）・#800（Assertion の有効期間）・#801（メタデータの署名）・#802（メタデータの保持の期間） |
| ph2（`24d22525`） | 2 節 JWT の検証 | RFC 7519・RFC 7523（RFC 10070 による更新）・RFC 9101・RFC 9068・OIDC Core 1.0・JARM | 50 行 | `JwtRequirementTests`（5 件：同じ名前のクレーム、知らないクレームの無視、`iss`・`aud` の大文字小文字の区別、`alg` が `none` の JWT を断る） | #803（`IdToken`・`AccessToken`・`ResponseObject` が `nbf` を見ない）・#804（ID トークンの `aud` に信頼しない相手が並んでも通す）・#805（アクセス トークンの `typ` を見ない） |
| ph3（`83836a2a`） | 3 節 OAuth 2.0 のクライアント | RFC 6749・6750・7617・7636・7009・7662・9126・9207 | 32 行 | `OAuth2RequirementTests`（2 件：トークン・取り消し・照会・PAR を POST で送る、Basic のヘッダで制御文字と `:` を符号化する） | #806（送り先が https かを確かめずに、資格情報・トークンを送る） |
| ph4（`c7aba86d`） | 4 節 DPoP・CIBA・デバイス グラント | RFC 9449・CIBA Core 1.0・RFC 8628 | 66 行 | `DPoPAndGrantsRequirementTests`（6 件：`jti` が重ならない、`alg` が `none`・HS256 の証明を断る、`jkt` が RFC 9449 の例の値、200 の応答の `DPoP-Nonce` を次に使う、`use_dpop_nonce` を読む、CIBA・デバイス グラントを POST で送る） | #807（DPoP の証明を共通鍵の署名器で作れる）・#808（DPoP のチャレンジのパラメタを読まずに送り直す）・#809（CIBA の署名した認証要求の時刻を文字列で入れる）・#810（デバイス グラントでクライアント認証できない） |
| ph5（`1464e0e8`） | 5 節 動的登録・メタデータと鍵の取得 | RFC 7591・7592・8414・OpenID Connect Discovery 1.0 | 19 行 | `MetadataAndRegistrationRequirementTests`（4 件：登録の設定の口に registration access token を Bearer で付ける、`registration_client_uri` を組み立て直さずに使う、メタデータを GET で取る、`issuer` を符号位置ごとの一致で比べる） | #811（鍵・メタデータを http からも取る）・#812（メタデータの `issuer` の照合が、取得の URL の元の Issuer に届かない） |

- テストのファイルは `Tests/NUnit/TestFramework/Authentication/` に新規で 5 本（`SAML2RequirementTests.cs` 470 行・`DPoPAndGrantsRequirementTests.cs` 295 行・`JwtRequirementTests.cs` 248 行・`MetadataAndRegistrationRequirementTests.cs` 230 行・`OAuth2RequirementTests.cs` 120 行）。
- 起票した #798 〜 #812 は、このブランチでは直していない（テストは、今の振る舞いを観測として記録しているものを含む）。

## 参考

- [Open 棟梁のリリース情報](OTR_ReleaseInfo)
- [リリース・エンジニアリング](OTR_ReleaseEngineering)
- OpenTouryo リポジトリ：`root/programs/CS/Frameworks/ANALYSIS.md`、`Infra/Framework/ANALYSIS.md`、`Infra/Public/ANALYSIS.md`、`Infra/Public/Security/ANALYSIS.md`、`Frameworks/REFACTORING.md`、`13_CONFIGURATION.md`、`GitHubUsage.md`
- [Compare 03-20...develop · OpenTouryoProject/OpenTouryo](https://github.com/OpenTouryoProject/OpenTouryo/compare/03-20...develop)

---

Tags: 再構築
