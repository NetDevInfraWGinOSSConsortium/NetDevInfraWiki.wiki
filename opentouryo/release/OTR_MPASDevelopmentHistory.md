# 汎用認証サイトの開発履歴

- [TOP](OTR_FrontPage) > [リリース](OTR_Release) > 汎用認証サイトの開発履歴
  - [汎用認証サイトのリリース情報](OTR_MPASReleaseInfo)
  - [詳細なリリース情報（汎用認証サイト）](OTR_MPASReleaseDetails)

## 概要

汎用認証サイト（MultiPurposeAuthSite、MPAS）が、**いつ・何を契機に・どう作られてきたか**を、時系列で読めるようにまとめる。\
版ごとの変更点は [リリース情報](OTR_MPASReleaseInfo)・[詳細なリリース情報](OTR_MPASReleaseDetails) に任せ、ここでは**開発の流れ（時期の区切りと、各時期の動機）**だけを書く。

- 情報源：MultiPurposeAuthSite リポジトリのクローン（Git の参照系コマンドのみ）。\
  基準は **`origin/develop`**（`8a1c8e4e`、2026-11-09、PR #349 のマージ）。\
  `origin/5th_agent` には、この後（2026-11-09 〜 11-14）の未マージの作業が 34 コミットあるが、本ページには含めない。
- コミット数は、`origin/develop` に入っているコミット（マージを含む）の、年ごとの数である。
- **事実**（日付・数・変更の内容）と、**読み取り**（なぜそうなったか）を分けて書く。読み取りは「読み取り」と明記する。

## 詳細

### 全体像

| 年 | コミット | 時期の特徴 |
| --- | --- | --- |
| 2017 | 137 | 立ち上げ。β（2017-05-19）→ 初版 01-00（09-27） |
| 2018 | 100 | OAuth2 / OIDC の周辺仕様の拡充（01-10、01-20） |
| 2019 | 128 | STS（SAML2・FAPI Part 2）と ASP.NET Core 版（01-80、01-90） |
| 2020 | 28 | CIBA・PPID（01-95） |
| 2021 | 18 | Device Flow、.NET 5（01-99） |
| 2022 | 5 | .NET 6、CIBA の Authentication Device（02-00、04-05） |
| 2023 〜 2025-11 | 0 | **停止（3 年 8 か月）** |
| 2025-12 〜 2026-03 | 4 | 再起動（Reboot 1〜3） |
| 2026-09 〜 11 | 513 | **エージェントによる分析と段階的な修正**（1st〜5th_agent） |

- 年ごとの山は、2017〜2019 年（**人が作った 3 年**）と 2026 年の 9〜11 月（**エージェントと作った 3 か月**）の 2 つ。
- 2026 年 9〜11 月の 513 コミットは、2017〜2022 年の全コミット（416）より多い。

### 第 1 期：立ち上げ（2017-05 〜 2018-03）

- 2017-05-19 に初回コミット。同日に β（v00-50）を出した。
- Open 棟梁（OpenTouryo）のライブラリを使う**認証サイトのリファレンス実装**として始まった。\
  OAuth2 / OIDC の主要なグラントを Open 棟梁の部品で組む形は、この時期に決まった。
- 2017-09-27 に **01-00**（Open 棟梁 02-10 と組み合わせ）。以降、版は Open 棟梁の版に追随する。
- 続く **01-10**（2018-03-23）で、PKCE・Token Revocation・Introspection、Hybrid Flow を足した。

### 第 2 期：仕様の拡充（2018-03 〜 2021-03）

この時期の特徴は、**新しい仕様が出るたびに、Open 棟梁側の部品とセットで MPAS に実装して確かめた**こと。

| 版 | タグの日付 | 追加した主な仕様 |
| --- | --- | --- |
| 01-20 | 2018-09-28 | FAPI Part 1、エンタープライズ IdP、GDPR |
| 01-80 | 2019-03-28 | **ASP.NET Core 版**の追加、FIDO2（WebAuthn） |
| 01-90 | 2019-09-27 | SAML2.0、FAPI Part 2（JAR・JARM） |
| 01-95 | 2020-06-16 | CIBA、PPID |
| 01-99 | 2021-03-29 | Device Authorization Grant、Keycloak 互換 |

- コミット数が最も多い区間は、**01-20 → 01-80**（127 コミット、473 ファイル）。ASP.NET Core 版を足したため。\
  この区間の 2018-12-26 〜 28 に、**ASP.NET のパイプラインからの離脱**があった（下の「転換点」を参照）。
- 2019 年を境に、**net48 版と Core 版の 2 本立て**が MPAS の構造の特徴になった。\
  以降の変更は、原則として両版に入れる。

#### 転換点：ASP.NET（OWIN・IIS）のパイプラインからの離脱（2018-12-26 〜 12-28）

**01-20 まで**の net48 版は、OAuth2 / OIDC の IdP の処理を、ASP.NET のパイプラインに**差し込む形**で作っていた。

- OWIN の `UseOAuthBearerTokens`（`StartupAuth`）：`Provider`・`AuthorizationCodeProvider`・`RefreshTokenProvider` を差し込む。\
  `UseOAuthAuthorizationServer` は、最初から「不使用」（コメントで残すのみ）。理由は「`OAuthBearerTokenEndpointPath` が動かない」と、当時のコードのコメントにある。
- IIS の `IHttpModule`（`OpenIDConnectModule`。`Web.config` の `<modules>` で登録）、`ClientCredentialsFilter`、`OidcTokenEditor`：\
  パイプラインの途中で、要求・応答を書き換えて ID トークンなどを足す。

これを、**Issue #92・#95 の対応（ブランチ `ImplSts`、2018-11-30 〜）の中で、パイプラインに頼らない自前の実装（`CmnEndpoints`）に置き換えた**。\
エンドポイントは Controller（`OAuth2EndpointApiController`・`AccountController`）から `CmnEndpoints` を呼ぶ形になった。

| 日付 | コミット | 内容 |
| --- | --- | --- |
| 2018-11-30 | `45d3e4c1` ほか | #92 の対応を開始。同日に `MultiPurposeAuthSiteCore`（ASP.NET Core 版）を初期化 |
| 2018-12-13 | `fc538891` | 「IdP の実装は、ほぼ完了。今後は STS のスクラッチ実装」 |
| 2018-12-26 | `861ac8eb`・`801ac602` | `CmnEndpoints`・`CmnAccessToken` を `TokenProviders/` 直下へ移動し、`OidcTokenEditor` を `HttpMod` の外へ出す |
| 2018-12-27 | `a5216bdf`・`7445a104` | **`ClientCredentialsFilter`・`OpenIDConnectCodeFilter`、`TokenProviders/Oasp/` の 4 ファイル**（`ApplicationOAuthBearerTokenProvider`・`AuthorizationCodeProvider`・`RefreshTokenProvider`・`AccessTokenFormatJwt`）を削除（約 1,000 行）。処理は `CmnEndpoints` に移る |
| 2018-12-28 | `fb170115` | **`OpenIDConnectModule`（`IHttpModule`。666 行）を削除** |
| 2018-12-28 | `c7cdb010` | **`StartupAuth` から `UseOAuthBearerTokens` ほか、OAuth の差し込みをすべて削除**（177 行）。パイプラインからの離脱が完了 |
| 2019-01-10 | PR #101 | `ImplSts` をマージ |
| 2019-03-28 | 01-80 | **離脱後の最初のタグ**。`Web.config` の `<modules>` から `OpenIDConnectModule` の登録も外れている |

- 今の net48 版の `ANALYSIS.md` にも、「`OAuth2 / OIDC` の IdP 側は**スクラッチ実装**で、`OAuthAuthorizationServer` ミドルウェアは使っていない」とある。
- 読み取り：離脱の目的は、**パイプラインの外から呼べる共通の核（`CmnEndpoints`）を作ること**だったと考えられる。\
  同じ日付（2018-11-30）に始めた ASP.NET Core 版（net48 版と同じ核を共有）、続く SAML2・FAPI Part 2（01-90）・CIBA・Device Flow は、この核の上に足したものである。\
  OWIN / IIS の `IHttpModule` に依存したままでは、Core 版との共有も、仕様の追加も難しかったはずである。
- 後の 2026 年のエージェント期の修正（有効期限・PKCE・クライアント認証など）も、この自前の核を対象にしている。\
  **仕様への適合と、その品質の責任が MPAS 自身にある**のは、この離脱の帰結でもある。

### 第 3 期：減速と停止（2021-03 〜 2025-11）

- **02-00**（2022-04-05）で、.NET 6、CIBA の Authentication Device（Flutter の Android・iOS アプリ）、プッシュ通知の 2FA を入れた。
- 2022-04 を最後に、`develop` へのコミットが**止まった**。次のコミットは 2025-12-19 で、**3 年 8 か月**の空白がある。
- 読み取り：この間も、Open 棟梁の側は進んでいた（02-00 の時点の Open 棟梁は 03-00。その後 03-20 まで進む）。\
  MPAS が**参照する Open 棟梁の版と、ランタイム（.NET 6）が、時間とともに古くなった**状態で止まっていた、ということになる。

### 第 4 期：再起動（2025-12 〜 2026-03）

| 日付 | コミット | 内容 |
| --- | --- | --- |
| 2025-12-19 | Reboot:1 | Open 棟梁 03-20 を参照するように（`3_BuildLibsAtOtherRepos.bat`）、パッケージの更新 |
| 2026-01-22 | Reboot:2 | **net6.0 → net10.0**、パッケージの更新、古い JavaScript の整理 |
| 2026-03-11 | #179・#180 | 不具合の修正 |
| 2026-03-30 | Reboot:3 | 開発用バッチの整備 |

- ここまでは**人の作業**で、中身は**今のランタイム・今の Open 棟梁に載せ替える**ことに絞られている。
- 機能は増やしていない。**まず動くところまで戻す**、という順序。

### 第 5 期：エージェントによる分析と段階的な修正（2026-09 〜 11）

2026-09-07 から、**コーディング・エージェントに分析と修正を任せる**形で再開した。\
作業は、ブランチ（`1st_agent_ph1`・`2nd_agent`〜`5th_agent`）ごとに区切り、**人が PR で検収してマージ**した。

| 段 | 期間 | PR のマージ | 中心になった作業 |
| --- | --- | --- | --- |
| 1st_agent | 09-07 〜 09-17 | #192〜#217（6 本） | **適合性の分析**（`ANALYSIS-IdP.md`）。応答形式の不適合・異常系の 500・セキュリティ上の弱点を洗い出して直す。E2E テストの土台 |
| 2nd_agent | 09-17 〜 10-02 | #225〜#259（6 本） | 有効期限・PKCE・クライアント認証、PAR、ログアウト、署名鍵のローテーション、ID 連携 |
| 3rd_agent | 10-02 〜 10-08 | #268・#274 ほか | `redirect_uri`・CORS・`response_type`、同意の永続化、**WebAuthn の作り直し** |
| 4th_agent | 10-08 〜 10-23 | #301・#312・#313 | ID 連携の n 件化、**DCR**、**DPoP**、ログアウトの拡充、レート制限 |
| 5th_agent | 10-23 〜 11-09 | #319〜#349（6 本） | 責務ごとの分割とレビュー、設定の再編、テスト用のスタブ、**品質の羅針盤**、同時実行と DB の方言の見直し、FAPI の要件の登録ごとの強制 |

- 規模：2026-09-07 〜 11-09 の 64 日間に、513 コミット（1 日あたり平均 8、最大 18）。
- 02-00 から `origin/develop` までの差分は、**923 ファイル、+328,376 / −57,542 行**。\
  行数の多くは、E2E テスト（`Tests/E2ETests`）と、再配置・分割による移動。

#### 作業の進め方の変化

この 3 か月の間に、**進め方そのもの**が段階的に整っていった。ここが、機能の追加と並ぶ、この期の成果である。

1. **分析が先**（1st）：まず適合性の分析表（`ANALYSIS-IdP.md`）を作り、項目に番号（A・B・C・D・E）を振って、Issue に紐付けた。\
   作業は、この表を埋めていく形になった。
2. **テストが先**（1st〜2nd）：E2E テスト（`TESTCASES.md`）を足してから直す。修正の前後で、テストの結果が変わることを確かめる。
3. **類似不良の水平展開**（5th：#294・#331）：1 件直したら、同じ型の不具合を**全モジュールで探す**。再現したものは直し、再現しなかったものは理由を残す。
4. **品質の羅針盤**（5th：#315・#335・#347）：`QUALITY.md` をインストラクションにし、期待値（テストの検証）を弱める変更を、フックと CI で検出する。\
   名前空間の単位でレビューし、**別モデルのサブエージェント**（`quality-reviewer`）に独立してレビューさせる。\
   詳細は [品質の羅針盤](OTR_QualityCompass) を参照。
5. **Open 棟梁との往復**（4th〜5th：#336・#337・#341・#345 ほか）：MPAS で見つけた制約・汎用的な部品を、**Open 棟梁側に戻す**（OTR #634・#643・#654・#670・#675・#676 など）。\
   戻した部品に、MPAS 側が切り替える。MPAS が**Open 棟梁の部品の実地検証の場**になっている。

- 読み取り：2017〜2021 年は**仕様を足す**ことが開発の中心だったが、2026 年は**足した仕様の品質を保証する**ことが中心になっている。\
  これは、[コアと枝葉](OTR_CoreAndBranches) にある、リファレンス実装から**品質保証されたプロダクト（3.0）**を目指す方針と整合する。

### 現在地と次

- `origin/develop` は **02-10 の候補**である。未リリースで、確定ではない（[詳細なリリース情報](OTR_MPASReleaseDetails#02-00--develop未リリース)）。
- 残り（`ANALYSIS-IdP.md`）：D-14（適合性テスト：OpenID Foundation Conformance Suite を回す手順）、E-1（Minimal Hosting への移行）、E-8（`AccountController` からの STS 部分の切り出し）。
- 02-10 のリリース後に、mpos（汎用認証サイト）の再構築を始める予定（開始は指示待ち）。

## 参考

- [汎用認証サイトのリリース情報](OTR_MPASReleaseInfo)
- [詳細なリリース情報（汎用認証サイト）](OTR_MPASReleaseDetails)
- [品質の羅針盤](OTR_QualityCompass)
- [コアと枝葉](OTR_CoreAndBranches)
- MultiPurposeAuthSite リポジトリ：`root/programs/ANALYSIS-IdP.md`、`QUALITY.md`、`root/TESTING.md`

---

Tags: 再構築
