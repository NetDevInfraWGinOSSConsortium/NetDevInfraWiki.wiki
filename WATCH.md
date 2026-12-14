# WATCH（ウォッチ・リスト）

opentouryo の再構築ページを最新に保つために、**定期的に確認する対象と手順**の一覧。\
エージェント向けのインストラクションとして書く。

- **いつ使うか**：「ウォッチして」「更新チェックして」などと指示されたとき。指示が無いときは実行しない。
- **何をするか**：下の対象を順に確認し、前回の基準（「基準」の表）からの変化を拾う。\
  変化が Wiki のページに影響する場合は、**影響するページと直す内容を報告**する。直すのは、指示があってから。
- **終わったら**：「基準」の表を、今回確認した値に更新する（これは指示が無くても行ってよい）。

## 守ること

- AGENTS.md の規則が優先する。特に、**Git は参照系のみ**（`log` / `diff` / `show` / `tag` / `for-each-ref` / `rev-list` / `status`）。
  - リモートの最新化（`git fetch`）は、状態を変える操作なので、**人が行う**。エージェントは、指示があれば実行してよい。\
    確認の前に、各リポジトリの `origin/*` がいつ取得されたものかを報告に書く。
- **GitHub の Issue・Releases・コード・スキャンの状況**は、`gh` の参照系（`gh issue list`・`gh release list`・`gh pr list`・`gh api` の GET）で確認してよい。
  - ただし、**詳細なリリース情報は、これまでどおり Git のタグ間の差分から作る**（Issue の本文から要約しない）。
  - `gh` の書き込み系（起票・コメント・ラベル付け・マージ）は実行しない。
- **IT 関連のニュース**は、WebSearch で確認してよい。旧 Wiki（osscons.jp）のコンテンツは HTTP で取得しない。
- 数値・日付は、**どの ref・いつの値か**を併記する。

## 対象（リポジトリ）

### OpenTouryoProject

| リポジトリ | ローカルのクローン | 主に見るもの | 影響するページ |
| --- | --- | --- | --- |
| OpenTouryo | `C:\OpenTouryo` | 下の「観点」すべて。部品の要求の一覧（`root/programs/CS/Frameworks/Infrastructure/Framework/Authentication/ANALYSIS.requirement.md`。#756（作業中ブランチ））の「不適合」の行 | release の `OTR_ReleaseInfo`・`OTR_ReleaseDetails03`、marketing の `OTR_CurrentChallenges`、`OTR_QualityCompass` |
| MultiPurposeAuthSite | `C:\MultiPurposeAuthSite` | 下の「観点」すべて。`root/programs/ANALYSIS-IdP.md` の残り（E-1・E-8・E-15〜E-17）。`ANALYSIS-IdP/` の要求の一覧（`requirement`）・脅威の一覧（`threat`）・登録種別の表（`profile`）の「不適合」の行（品質の羅針盤の #469） | `OTR_MPASReleaseInfo`・`OTR_MPASReleaseDetails`、`OTR_CurrentChallenges`、`OTR_CoreAndBranches`、mpos（02-10 のリリース後に着手） |
| OpenTouryoCodingAgentAssets | `D:\git\local\OpenTouryoProject\OpenTouryoCodingAgentAssets` | スキルの数・構成、`install`、インストラクション | `OTR_CodingAgentAssets`、`OTR_GitHubRepositories`、`OTR_FrameworkLearningSupplyDemand` |
| VerifyCaSkillsForOT・OpenTouryoVerifyCodingAgentSkills | `D:\git\local\OpenTouryoProject\VerifyCaSkillsForOT`（後者はクローン無し） | スキルの検証の結果 | `OTR_CurrentChallenges`（3・7） |
| NorthwindDbSampleSpec・CodingAgentPlayground | `D:\git\local\OpenTouryoProject\` の下 | エージェントに渡す仕様・実験 | `OTR_Concept`（V4）、`OTR_GitHubRepositories` |
| FrontendTemplates・ResourceServerTemplates・DxCommon | `D:\git\local\OpenTouryoProject\` の下 | 枝葉の更新・入れ替わり（`old` への退避など） | `OTR_CoreAndBranches`、`OTR_SolutionSupport` |
| OpenTouryoDocuments・OpenTouryo.wiki（チュートリアル） | `D:\git\local\OpenTouryoProject\` の下 | 文書の更新 | howtouse のページ（`OTR_HowToUse` から辿れるもの） |
| OpenTouryoTemplates・SampleProgram ほか | クローン無し（`gh` で確認） | 更新の有無だけ | `OTR_GitHubRepositories` |

### NetDevInfraWGinOSSConsortium

| リポジトリ | ローカルのクローン | 主に見るもの | 影響するページ |
| --- | --- | --- | --- |
| LocalServicesOnDocker | `D:\git\local\DNDIWGOSSC\LocalServicesOnDocker` | テストで使う DB・サービスの構成 | `OTR_ReleaseEngineering`、`OTR_CoreAndBranches` |
| ASPNETMVCOnDocker | `D:\git\local\DNDIWGOSSC\ASPNETMVCOnDocker` | コンテナ化のサンプル | `OTR_CoreAndBranches` |
| VerifyCodingAgentSkillsForOtTemplate | `D:\git\local\DNDIWGOSSC\VerifyCodingAgentSkillsForOtTemplate` | スキルの検証のテンプレート | `OTR_GitHubRepositories` |
| その他（2021 年以前の Docker 系） | クローン無し | 更新の有無だけ | `OTR_CoreAndBranches` |

## 観点（OpenTouryo・MultiPurposeAuthSite）

| 観点 | 確認すること | 確認の方法 | 変化があったときに直すもの |
| --- | --- | --- | --- |
| コミット | `origin/develop` の新しいコミット。作業中ブランチ（`*_agent`）が `develop` にマージされたか | `git log <基準>..origin/develop`、`git branch -r` | 詳細なリリース情報の未リリース区間と「作業中ブランチ（develop に未マージ）」の節（マージされたら本文に統合）。`OTR_CurrentChallenges` の 5 の年ごとの表 |
| タグ・Releases | 新しいバージョン・タグ（`03-30`・`02-10` など）、GitHub の Releases | `git tag`、`gh release list` | 利用者向け・詳細なリリース情報（未リリース → リリース済みへ）。**汎用認証サイトの 02-10 のリリースは、mpos の再構築の開始の合図**（開始は人の指示を待つ） |
| Issue | 新しい Issue・閉じた Issue。`ANALYSIS.md` の項目の消化 | `gh issue list --state all`、`ANALYSIS*.md` の差分 | `OTR_CurrentChallenges`（課題の状況）、`OTR_CoreAndBranches`（D-14 など） |
| 品質関連 | カバレッジ（`COVERAGE.md`）、テストケース一覧（`TESTCASES.md`）、期待値の変更（`Result*.txt`）、CodeQL のアラート、`QUALITY.md`・フック・CI の導入（品質の羅針盤：OpenTouryo #640・MultiPurposeAuthSite #315 の進み具合） | `git log`・`git show`、`gh api repos/<owner>/<repo>/code-scanning/alerts`（権限があれば） | `OTR_CurrentChallenges` の 7 の計測、`OTR_QualityCompass`（起票・導入の状況）、`OTR_DevInfraKPIandKGI` |
| バグの収束（認証系） | 認証系のバグの Issue の週ごとの件数と、収束の傾向 | `opentouryo/release/OTR_QualityCompass_classify.py --otr <クローン> --mpas <クローン> --end <日>` で (1)〜(3) を行う（スクリプトの中身：(1) `gh issue list --state all --search 'created:>=2026-07-01' --json number,title,createdAt,labels` と、`git log --no-merges --format='%cs%x09%s%x09%(trailers:key=Found-By,valueonly,separator=;)' origin/develop` の `Found-By:` から、`bug` のラベルの Issue と `Found-By:` のある Issue の和を作る。(2) テストの足場・CI・DDL・雛形・機能の追加を除き、Open 棟梁はタイトルが認証系のものに絞り、サンプルを分ける。(3) Issue を作った日で週ごとに数え、ラプラス検定の U と、ゴエル・奥本のモデルの最尤推定を、全期間・11-09 以降・直近の山を除いた期間で出す。新しい Issue が増えたら、スクリプトの除外（`EXCL`）とサンプル（`SAMPLE`）を見直す）。(4) 判定は「新しい確かめ方を足さずに全テストを回し、2 週続けて週 1 件以下」 | `OTR_QualityCompass` の 6 の「収束の見通し」（表と予測を更新し、外れた予測はその旨を残す） |
| エージェント資産 | `AGENTS.md`・`CODING.md`・`ANALYSIS.md` の変化、スキルの数 | `git diff <基準>..origin/develop -- '*.md'` | `OTR_CodingAgentAndDevInfra`、`OTR_GitHubRepositories` |
| 依存関係 | 依存パッケージの更新・削除・リプレース | csproj の差分 | 詳細なリリース情報、`OTR_CoreAndBranches`（リプレースの事例） |

## 対象（IT 関連のニュース）

| 分野 | 確認すること | 影響するページ |
| --- | --- | --- |
| .NET | .NET のリリース・サポート期間、.NET Framework 4.8 の扱い、Visual Studio | `OTR_ReleaseInfo`（targetFramework）、`OTR_CurrentChallenges` の 1、`OTR_VersionUpgrade` |
| 認証・セキュリティの仕様 | OAuth 2.1・FAPI・OpenID Foundation の適合性テスト、SAML・JWT の脆弱性（XSW など） | `OTR_CurrentChallenges` の 2、`OTR_QualityCompass` の品質マップ |
| IdP のプロダクト | Keycloak などのリリース（汎用認証サイトの代替の選択肢） | `OTR_CoreAndBranches` |
| コーディング・エージェント | Claude Code・Copilot・Cursor などの機能（フック・スキル・インストラクション）、`AGENTS.md` などの標準化 | `OTR_CodingAgentAndDevInfra`、`OTR_QualityCompass`（3 段の仕組み） |
| AI 駆動開発の研究・調査 | エージェントの品質・レビュー・テストの研究、開発者の調査（DORA・Stack Overflow など） | `OTR_FrameworkLearningSupplyDemand`、`OTR_CurrentChallenges` の 7、`OTR_KeyMessages` のトレンド |
| ソフトウェアのサプライ・チェーン | npm などの脆弱性・マルウェアの動向 | `OTR_CoreAndBranches` の検証2、`OTR_SoftwareDevelopmentTrends` |

- ニュースは、**Wiki の主張を変えるものだけ**を拾う。出典の URL と日付を報告に書く。

## 基準（前回に確認した値）

確認が終わったら、この表を今回の値に更新する。

| リポジトリ | 基準の ref | コミット | 日付 | 備考 |
| --- | --- | --- | --- | --- |
| OpenTouryo | `origin/develop` | `3c0af9b9` | 2026-12-13 | PR #796（6th_agent）のマージ。前回の基準 `310ef369`（12-03）から PR 9 本（#746〜#796）・97 コミット。最新のタグは `03-20` のまま（`OpenTouryoVersion` は `3.3.0-alpha1`）。作業中ブランチ `6th_agent`（`1464e0e8`、2026-12-14。#756 の ph1〜ph5、5 コミット）は未マージ。OPEN の PR は Dependabot の #774（System.Text.Json）・#775（Microsoft.Bcl.Cryptography）。**詳細なリリース情報と品質の羅針盤は、この 2 つの ref で更新済み（2026-12-14）**。`origin/*` は 2026-12-14 15:09 に取得 |
| MultiPurposeAuthSite | `origin/develop` | `f9150ea7` | 2026-12-13 | PR #540（6th_agent）のマージ。前回の基準 `d4b6efed`（12-04）から PR 7 本（#481〜#540）・105 コミット。最新のタグは `02-00` のまま。作業中ブランチ `6th_agent`（`b6af421a`、2026-12-14。#486・#487 の 6 コミット。製品のコードの変更なし）は未マージ。OPEN の PR は無い。**詳細なリリース情報と品質の羅針盤は、この 2 つの ref で更新済み（2026-12-14）**。`origin/*` は 2026-12-14 15:09 に取得 |
| OpenTouryoCodingAgentAssets | `origin/main` | `786971e` | 2026-12-02 | スキル 46 本（前回 44） |
| VerifyCaTddForOT | `origin/verify` | `da28c1d` | 2026-12-04 | 新しいリポジトリ（テスト先行の検証）。`origin/main` は `6429756`（2026-11-16） |
| VerifyCaSkillsForOT | （クローン無し） | — | 2026-09-04 | GitHub の更新日（`gh repo list`）。更新なし |
| NorthwindDbSampleSpec | `origin/main` | `384818f` | 2026-12-02 | 作業中 `origin/proxy/ord-management`（`de77dfc`、2026-12-04） |
| CodingAgentPlayground | `main` | `304e009` | 2026-07-14 | |
| FrontendTemplates | `develop` | `76bd771` | 2026-05-12 | GitHub の一覧では 2026-06-21 の更新あり（クローンが古い可能性） |
| ResourceServerTemplates | `develop` | `c79b3f9` | 2026-04-03 | GitHub の一覧では 2026-10-19 の更新あり（クローンが古い可能性） |
| DxCommon | `origin/master` | `7adc6f3` | 2026-11-25 | Azure の IaC ツール・AGENTS.md の追加 |
| OpenTouryoDocuments | `master` | `ae11e39` | 2026-07-20 | |
| OpenTouryo.wiki | `master` | `1249a46` | 2026-08-11 | 2026-12-04 にはクローンが見当たらず未確認 |
| LocalServicesOnDocker | `origin/master` | `269e717` | 2026-11-13 | スクリプト 13 本を `tools/` へ移動 |
| ASPNETMVCOnDocker | `main` | `dc3bd06` | 2026-07-15 | |
| VerifyCodingAgentSkillsForOtTemplate | `origin/main` | `1070a56` | 2026-12-02 | |

- ニュースの基準日：2026-12-04（.NET 11 の GA（2026-11-10）と .NET 8・9 のサポート終了は確認済みで、`OTR_VersionUpgrade`・`OTR_CurrentChallenges` に反映した。Microsoft の一次情報は未確認）。

## 報告の形式

1. 確認した範囲（各リポジトリの `origin/*` の取得日時、ニュースの期間）。
2. 変化の一覧（対象・観点・内容・出典）。
3. 影響するページと、直す内容の案。
4. 更新した基準。
