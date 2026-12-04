# TODO（未移行ページ・ファイル名の予約）

移行済みページからリンクされているが、まだ移行していないページの一覧。\
ファイル名は先に決め打ちしてあるので、移行時はこの名前で作成し、リンク元の `` `Xxx.md` `` 表記を Markdown リンク（拡張子なし）に張り替えること。

※ AGENTS.md の改訂により、**重複が無くてもサイト別プレフィックスを必ず付与する**ルールになった。\
　 本ファイルの予約ファイル名も改訂を反映済み（`MS_` / `OTR_` / `DNET_`）。

## techinfoofmicrosofttech

**移行完了**（フェーズ121 時点）。未移行ページ・未取得の添付ファイルは無い。

- ダンプ全 1,296 ページのうち、実コンテンツ 1,192 ページをすべて移行した。
- 残る 104 ページは PukiWiki のカテゴリ ページ・設定ページ・システム ページで、
  GitHub Wiki のページとしては移行対象外である
  （内訳と理由は DONE.md の「techinfoofmicrosofttech の移行完了」を参照）。

以下は、移行の過程で判明した「元 Wiki 側にページの実体が無いリンク」の記録である。

### 元 Wiki 側のリンク切れ（移行対象外）

| 元ページ名 | 状況 |
| --- | --- |
| 新アーキテクチャ設計ガイド補足（アプリケーション・アーキテクチャ） | 3サイトのダンプいずれにも実体なし。移行済みの「初回が遅い！」からのリンクは外した。 |
| nslookupコマンド | 3サイトのダンプいずれにも実体なし（元 Wiki 側でリンクのみ存在）。`DNSサーバ` からのリンクは注記に変更した。 |
| DNSLintコマンド | 同上。`DNSサーバ` からのリンクは注記に変更した。 |
| デプロイ・ツール | 3サイトのダンプいずれにも実体なし（元 Wiki 側でリンクのみ存在）。移行済みの「開発ツール」からのリンクは注記に変更した。 |
| NuGet対応（Open棟梁 Wiki） | opentouryo のダンプに実体なし。移行済みの「NuGet」からのリンクは注記に変更した。 |
| ASP.NETのプロジェクトの種類 | 3サイトのダンプいずれにも実体なし。移行済みの「ビルド」からのリンクは、実際の参照先である「ASP.NETの構成（Webサイト・Webアプリ）」に張り替えた。 |
| Content Security Policy (CSP) | この名称のページは3サイトのダンプいずれにも実体なし（元 Wiki 側でリンクのみ存在）。移行済みの「HTTPセキュリティ・ヘッダ」からのリンクは注記に変更した。なお、別名の `Content-Security-Policy`（ハイフン区切り）は実体があり、フェーズ112 で `MS_ContentSecurityPolicy.md` として移行済み。 |
| OAuth 2.0 Pushed Authorization Requests (PAR) | 3サイトのダンプいずれにも実体なし（元 Wiki 側でリンクのみ存在）。移行済みの「FAPI」「FAPI Part 2」「JWT、OAuth 2.0の拡張仕様」からのリンクは注記に変更し、RFC 9126 を補った。 |
| OAuth 2.0 Rich Authorization Requests (RAR) | 3サイトのダンプいずれにも実体なし（元 Wiki 側でリンクのみ存在）。移行済みの「JWT、OAuth 2.0の拡張仕様」からのリンクは注記に変更し、RFC 9396 を補った。 |
| Win32 | 3サイトのダンプいずれにも実体なし（元 Wiki 側でリンクのみ存在）。移行済みの「UIオートメーション」からのリンクは注記に変更した。 |
| 便利ツール | 3サイトのダンプいずれにも実体なし（元 Wiki 側でリンクのみ存在）。移行済みの「ツール類（インデックス）」からのリンクは注記に変更した。 |

## opentouryo

**再構築中**（移行ではなく再構築。AGENTS.md の「コンテンツ再構築」を参照）。

旧 Wiki のページを 1 対 1 で移行せず、情報源（`_dump/opentouryo_20260729`、OpenTouryo・MultiPurposeAuthSite のリポジトリ）から\
以下のカテゴリ単位でページを再構築する。したがって、旧ページ名と再構築ページは 1 対 1 に対応しない。

| カテゴリ | フォルダ | インデックス ページ | 状況 |
| --- | --- | --- | --- |
| マーケティング | `opentouryo/marketing/` | `OTR_Marketing.md` | 17 ページ（インデックス ページを含む。フェーズ1・6・11・12。`OTR_SolutionSupport`・`OTR_CurrentChallenges`・`OTR_CoreAndBranches` を含む。DONE.md 参照） |
| プロモーション | `opentouryo/promotion/` | `OTR_Promotion.md` | 10 ページ（インデックス ページを含む。フェーズ2。DONE.md 参照） |
| 使い方（API 単体レベル） | `opentouryo/howtouse/` | `OTR_HowToUse.md` | 64 ページ（インデックス ページ・FAQ 7 ページを含む。フェーズ3〜9・15。DONE.md 参照） |
| リリース | `opentouryo/release/` | `OTR_Release.md` | 10 ページ（インデックス ページを含む。フェーズ10・12。利用者向けと、Git のタグ間の差分からの詳細、`OTR_QualityCompass`。DONE.md 参照） |
| 汎用認証サイト | `opentouryo/mpos/` | `OTR_MPOS.md`（予定） | 保留（02-10 リリース以降、開始時期は指示待ち） |

- インデックス ページは、AGENTS.md では各フォルダの `index.md` と記載されているが、\
  GitHub Wiki はファイル名がフラットに一意である必要があるため、上表の名前とした。
- 情報源のリポジトリ（ローカル クローン）：OpenTouryo は `C:\OpenTouryo`、MultiPurposeAuthSite は `C:\MultiPurposeAuthSite`、\
  OpenTouryoCodingAgentAssets は `D:\git\local\OpenTouryoProject\OpenTouryoCodingAgentAssets`。

フェーズ1 で作成済みの予約名 5 件（開発基盤とは、ランタイム・フレームワーク、プロジェクト・テンプレート、\
開発基盤のKPIとKGI、開発基盤のプログラム・マネジメント）、フェーズ2 で作成済みの予約名 1 件（営業コンテンツ）、\
フェーズ3・4 で作成済みの予約名 12 件（howtouse）、フェーズ10 で作成済みの予約名 1 件（リリース情報）は、下表から削除し DONE.md に記録した。

### 計画（残りのフェーズ）

| フェーズ | 対象 | 予定ファイル名 | 主な情報源 |
| --- | --- | --- | --- |
| ~~5~~ | ~~howtouse：P 層と連携~~ | 完了（DONE.md 参照） | |
| ~~6~~ | ~~howtouse：ツールと運用、marketing の残り~~ | 完了（DONE.md 参照） | |
| ~~7~~ | ~~howtouse：導入・纏め者向け~~ | 完了（DONE.md 参照） | |
| ~~8~~ | ~~howtouse：残りの設計事項~~ | 完了（DONE.md 参照） | |
| ~~9~~ | ~~howtouse：FAQ~~ | 完了（DONE.md 参照）。汎用認証サイトの FAQ は mpos で扱う | |
| ~~10~~ | ~~release：リリース・エンジニアリングとリリース情報~~ | 完了（DONE.md 参照） | |
| 保留 | mpos（汎用認証サイト） | `OTR_MPOS` ほか | 02-10 リリース以降。開始時期は指示待ち |
| ~~保留~~ | ~~再構築対象外のリンク元の処理~~ | 完了（2026-10-29。下表） | |

- ページ数は 2026-10-29 時点のファイル数。
- howtouse は、OpenTouryoCodingAgentAssets のスキル（44 件）と `opentouryo-app-design` の設計事項を一通り網羅した。\
  以降は、スキルの追加・更新、旧 Wiki の個別トピック（FAQ 等）の要否を見て、必要に応じてフェーズを起こす。

- フェーズ 5 以降のページ名は予定。情報源を読んだうえで、統合・分割することがある。

### 予約ファイル名の扱い

techinfoofmicrosofttech・dotnetdevelopmentinfrastructure 側の移行済みページから、\
予約ファイル名（`` `OTR_Xxx.md` `` 表記）で参照されているページがある。\
再構築に方針が変わったため、次のように扱う。

- **再構築先あり**：再構築ページの内容が対応するものは、予約ファイル名をそのまま再構築ページ名に採用する。\
  作成時に、参照元の `` `OTR_Xxx.md` `` 表記を Markdown リンク（拡張子なし）に張り替えること。
- **再構築対象外**：再構築ページに対応しないもの。参照元は、注記化または代替先へのリンク張替えを行う（「リンク元の処理」列）。
- 「参照元」は、そのファイル名を決めたサイトとフェーズ。「リンク元」は、現在 `` `OTR_Xxx.md` `` 表記で参照しているファイル。

#### 再構築先あり

| 元ページ名 | 予約ファイル名 | 再構築先 | 参照元 | リンク元 |
| --- | --- | --- | --- | --- |
| 汎用認証サイト（Multi-purpose Authentication Site） | `OTR_MultiPurposeAuthSite.md` | mpos（保留） | techinfoofmicrosofttech フェーズ63 | DNET_AuthenticationInfrastructure |

#### 再構築対象外

| 元ページ名 | 予約ファイル名 | 理由 | リンク元 | リンク元の処理 |
| --- | --- | --- | --- | --- |
| 高信頼性設計のポイント | `OTR_HighReliabilityDesignPoints.md` | opentouryo のダンプに実体なし（旧 Open 棟梁 Wiki からも techinfoofmicrosofttech 側へリンクしていた） | MS_CloudApplicationArchitectureGuide, MS_RedundancyArchitecture | `MS_HighReliabilityDesignPoints` へ張替え |
| Jenkins構築 | `OTR_JenkinsSetup.md` | Open 棟梁自体の CI 環境構築の記録で、プロダクトの利用者向け情報ではない | MS_JenkinsSetup | 注記化（旧 Wiki の URL を残す） |
| IE11対応（ダイアログ表示機能）の差分取込の方法 | `OTR_IE11DialogDiffImport.md` | IE11 サポート終了済みの差分取込手順 | DNET_GithubUseCases | 注記化 |
| 部会メモ（Open棟梁 Wiki） | `OTR_MeetingMemo.md` | 部会の活動記録で、プロダクト情報ではない | DNET_DockerNetworking, DNET_MeetingMemo | 注記化（旧 Wiki の URL を残す） |
| 部会メモ（2021年） | `OTR_MeetingMemo2021.md` | 同上 | DNET_MeetingMemo | 同上 |
| 部会メモ（2022年） | `OTR_MeetingMemo2022.md` | 同上 | DNET_MeetingMemo | 同上 |
| 部会メモ（2023年） | `OTR_MeetingMemo2023.md` | 同上 | DNET_MeetingMemo | 同上 |
| 部会メモ（2025年） | `OTR_MeetingMemo2025.md` | 同上 | MS_MigrationToDotNet8, MS_MigrationToDotNet10, DNET_MeetingMemo | 同上 |

- 再構築対象外のリンク元の処理は実施済み（2026-10-29）。\
  注記化したものは、旧 Open 棟梁 Wiki の URL（ページ名を UTF-8 でパーセント エンコード）へのリンクにし、「再構築の対象外」と添えた。\
  予約ファイル名は使わなくなったが、経緯として上表に残す。

## dotnetdevelopmentinfrastructure

数フェーズ移行を実施したが、低性能のLLMで実施した結果、精度が低かったため一度、ロールバックした。

**移行完了**（フェーズ86 時点）。未移行の dotnetdevelopmentinfrastructure ページは無い（移行対象外のシステム ページ等は DONE.md の「dotnetdevelopmentinfrastructure の移行完了」を参照）。\
当サイトから参照される opentouryo（`OTR_`）の未移行ページは、「opentouryo」節にまとめた。
