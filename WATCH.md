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
| OpenTouryo | `C:\OpenTouryo` | 下の「観点」すべて | release の `OTR_ReleaseInfo`・`OTR_ReleaseDetails03`、marketing の `OTR_CurrentChallenges`、`OTR_QualityCompass` |
| MultiPurposeAuthSite | `C:\MultiPurposeAuthSite` | 下の「観点」すべて。`root/programs/ANALYSIS-IdP.md` の残り（D-14・E-1・E-8） | `OTR_MPASReleaseInfo`・`OTR_MPASReleaseDetails`、`OTR_CurrentChallenges`、`OTR_CoreAndBranches`、mpos（02-10 のリリース後に着手） |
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
| OpenTouryo | `origin/develop` | `0be547ca` | 2026-10-30 | PR #641（5th_agent。#640 の羅針盤）のマージ。最新のタグ `03-20`。作業中ブランチ `5th_agent`（`f88db882`、2026-11-05。#643・#647・#649・#651・#653）は未マージ。詳細なリリース情報は、この 2 つの ref で更新済み（2026-11-05） |
| MultiPurposeAuthSite | `origin/develop` | `d72c6a0f` | 2026-11-01 | PR #326（5th_agent）のマージ。最新のタグ `02-00`。#315（羅針盤）は完了。作業中ブランチ `5th_agent`（`1920decc`、2026-11-05。#320・#331・#332・#334 ほか）は未マージ。詳細なリリース情報は、この 2 つの ref で更新済み（2026-11-05。10-28 時点の作業中ブランチの分は本文に統合） |
| OpenTouryoCodingAgentAssets | `main` | `0f29d29` | 2026-09-03 | |
| VerifyCaSkillsForOT | `main` | `fef435b` | 2026-09-04 | |
| NorthwindDbSampleSpec | `main` | `6545f92` | 2026-08-05 | |
| CodingAgentPlayground | `main` | `304e009` | 2026-07-14 | |
| FrontendTemplates | `develop` | `76bd771` | 2026-05-12 | GitHub の一覧では 2026-06-21 の更新あり（クローンが古い可能性） |
| ResourceServerTemplates | `develop` | `c79b3f9` | 2026-04-03 | GitHub の一覧では 2026-10-19 の更新あり（クローンが古い可能性） |
| DxCommon | `master` | `1ce0a13` | 2026-03-30 | |
| OpenTouryoDocuments | `master` | `ae11e39` | 2026-07-20 | |
| OpenTouryo.wiki | `master` | `1249a46` | 2026-08-11 | |
| LocalServicesOnDocker | `master` | `388ccb4` | 2026-10-17 | |
| ASPNETMVCOnDocker | `main` | `dc3bd06` | 2026-07-15 | |
| VerifyCodingAgentSkillsForOtTemplate | `main` | `43ef65d` | 2026-09-04 | |

- ニュースの基準日：2026-11-05（この日までの情報は、Wiki に反映済みとみなす。ただし .NET 11 の GA（2026-11-10 の予定）は未確認なので、次回に確かめる）。

## 報告の形式

1. 確認した範囲（各リポジトリの `origin/*` の取得日時、ニュースの期間）。
2. 変化の一覧（対象・観点・内容・出典）。
3. 影響するページと、直す内容の案。
4. 更新した基準。
