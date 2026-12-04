# リリース

- [TOP](OTR_FrontPage) > リリース
  - [マーケティング](OTR_Marketing)
  - [プロモーション](OTR_Promotion)
  - [使い方](OTR_HowToUse)

## 概要

Open 棟梁（OpenTouryo）と汎用認証サイト（MultiPurposeAuthSite）の、**リリース・エンジニアリングとリリース情報**を整理する。

リリース情報は、次の 2 段で作っている。

| 段 | 読み手 | 内容 |
| --- | --- | --- |
| **利用者向け** | アプリケーションの開発者・PM | 版ごとの、サポート終了・追加物件・追加機能・エンハンス・**後方互換性に影響する変更** |
| **詳細** | リードエンジニア・纏め者・コーディング・エージェント | **Git のタグ間の差分を読んで**作った、何が・どこで・なぜ変わったか |

詳細は、バージョンアップの影響調査の入力になる。\
コーディング・エージェントにバージョンアップを任せるときも、まずこれを読ませる（[バージョンアップの進め方](OTR_VersionUpgrade)）。

## 詳細

### リリース・エンジニアリング

- [リリース・エンジニアリング](OTR_ReleaseEngineering)（リリースまでの流れ、エージェントと人の分担、リリース情報の作り方）
- [バージョンアップの進め方](OTR_VersionUpgrade)（Open 棟梁を使ったアプリケーションの、Open 棟梁と targetFramework のバージョンアップ）
- [品質の羅針盤](OTR_QualityCompass)（エージェントに書かせる開発で、人が決めるレビューの方針。品質マップ・テストの保護・レビュー観点）
- 関連（使い方）
  - [Open棟梁のバージョン番号付与ポリシー](OTR_VersioningPolicy)
  - [NuGet導入、NuGet登録](OTR_NuGetIntroduction)

### Open 棟梁

- [Open 棟梁のリリース情報](OTR_ReleaseInfo)（利用者向け。01-10 〜 03-20、03-30（開発中））
- 詳細なリリース情報（タグ間の差分から）
  - [03-00〜（03-20 → develop を含む）](OTR_ReleaseDetails03)
  - [02-00〜02-70](OTR_ReleaseDetails02)
  - [01-00〜01-80（02-00 まで）](OTR_ReleaseDetails01)

### 汎用認証サイト

- [汎用認証サイトのリリース情報](OTR_MPASReleaseInfo)（利用者向け。01-00 〜 02-00、02-10（開発中。2026-12-04 時点））
- [詳細なリリース情報（汎用認証サイト）](OTR_MPASReleaseDetails)（タグ間の差分から。02-00 → develop（2026-12-04 時点）を含む）
- [汎用認証サイトの開発履歴](OTR_MPASDevelopmentHistory)（時期の区切りと、各時期の動機。2017 〜 2026）
- [汎用認証サイトの振り返り](OTR_MPASRetrospective)（TDD・適合性テスト・リファレンス実装の骨格。関連する研究つき）

### 未リリース区間の基準

開発中の版（Open 棟梁 03-30、汎用認証サイト 02-10）の記述は、次の時点の `origin/develop` を基準にしている。確定ではなく、リリースまでに変わりうる。

| 対象 | 基準 | 最終コミット | 作業中ブランチ（develop に未マージ） |
| --- | --- | --- | --- |
| 汎用認証サイト（02-10） | `d4b6efed` | 2026-12-04（PR #464） | `origin/6th_agent`（`de8797ce`、2026-12-04） |
| Open 棟梁（03-30） | `310ef369` | 2026-12-03（PR #742） | `origin/6th_agent`（`602a4424`、2026-12-04） |

### 版の対応

| Open 棟梁 | 汎用認証サイト | 時期 |
| --- | --- | --- |
| 03-30（開発中） | 02-10（開発中） | 2026 |
| 03-20 | — | 2025-12 |
| 03-10 | — | 2025-07 |
| 03-00 | 02-00 | 2022-04 |
| 02-70 | 01-99 | 2021-03 |
| 02-60 | 01-95 | 2020-03（汎用認証サイトは 2020-06） |
| 02-50 | 01-90 | 2019-09 |
| 02-40 | 01-80 | 2019-03 |
| 02-30 | 01-20 | 2018-09 |
| 02-20 | 01-10 | 2018-03 |
| 02-10 | 01-00 | 2017-09 |
| 02-00 | β（v00-50） | 2017-04（汎用認証サイトは 2017-05） |

## 参考

- [Releases · OpenTouryoProject/OpenTouryo](https://github.com/OpenTouryoProject/OpenTouryo/releases)
- [Releases · OpenTouryoProject/MultiPurposeAuthSite](https://github.com/OpenTouryoProject/MultiPurposeAuthSite/releases)
- [GitHub上の成果物](OTR_GitHubRepositories)

---

Tags: 再構築
