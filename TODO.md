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

（未着手）

ただし、techinfoofmicrosofttech 側の移行済みページからリンクされているものがあるため、\
当該サイトの移行を再開する際は、これらのファイル名で作成すること。

| 元ページ名 | 予約ファイル名 | リンク元 |
| --- | --- | --- |
| 例外処理方式 | `OTR_ExceptionHandling.md` | フェーズ89 |
| 開発基盤とは | `OTR_WhatIsDevelopmentInfrastructure.md` | フェーズ93 |
| ランタイム・フレームワーク | `OTR_RuntimeFramework.md` | フェーズ93 |
| プロジェクト・テンプレート | `OTR_ProjectTemplate.md` | フェーズ93 |
| 開発基盤のKPIとKGI | `OTR_DevInfraKPIandKGI.md` | フェーズ93 |
| Jenkins構築 | `OTR_JenkinsSetup.md` | フェーズ93 |
| 汎用認証サイト（Multi-purpose Authentication Site） | `OTR_MultiPurposeAuthSite.md` | フェーズ63 |

## dotnetdevelopmentinfrastructure

数フェーズ移行を実施したが、低性能のLLMで実施した結果、精度が低かったため一度、ロールバックした。

**移行完了**（フェーズ86 時点）。未移行の dotnetdevelopmentinfrastructure ページは無い（移行対象外のシステム ページ等は DONE.md の「dotnetdevelopmentinfrastructure の移行完了」を参照）。\n以下の表に残るのは、いずれも opentouryo（`OTR_`）の未移行ページである。

### 他サイトから参照される未移行ページ

techinfoofmicrosofttech 側の移行済みページからリンクされているもの。\
当該サイトの移行を再開する際は、これらのファイル名で作成すること。

| 元ページ名 | 予約ファイル名 | リンク元 |
| --- | --- | --- |
| 脆弱性対策のポイント | `OTR_VulnerabilityCountermeasurePoints.md` | フェーズ46 |
| ファイルのアップロード | `OTR_FileUpload.md` | フェーズ86 |
| ファイルのダウンロード | `OTR_FileDownload.md` | フェーズ86 |
| ログ出力方式 (lon4net) | `OTR_LoggingLog4net.md` | フェーズ87 |
| ログ出力方式 (NLog) | `OTR_LoggingNLog.md` | フェーズ87 |
| 高信頼性設計のポイント | `OTR_HighReliabilityDesignPoints.md` | フェーズ43 |
| Docker対応 | `OTR_DockerSupport.md` | フェーズ74 |
| NuGet導入、NuGet登録 | `OTR_NuGetIntroduction.md` | フェーズ78 |
| Open棟梁のバージョン番号付与ポリシー | `OTR_VersioningPolicy.md` | フェーズ78 |
| .NET Core版の初期化処理 | `OTR_DotNetCoreInitialization.md` | フェーズ74 |
| 部会メモ（2025年） | `OTR_MeetingMemo2025.md` | フェーズ74 |
| 区間偽装のサンプル | `OTR_IntervalImpersonationSample.md` | フェーズ39 |
| 動的パラメタライズド・クエリ | `OTR_DynamicParameterizedQuery.md` | フェーズ50 |

### 当サイト内の移行済みページから参照される未移行ページ

dotnetdevelopmentinfrastructure 側の移行済みページからリンクされているもの。\
「参照元」は、そのファイル名を決めたフェーズ。

| 元ページ名 | 予約ファイル名 | 参照元 |
| --- | --- | --- |
| 開発基盤のプログラム・マネジメント | `OTR_DevInfraProgramManagement.md` | フェーズ20 |
| 部会メモ（Open棟梁 Wiki） | `OTR_MeetingMemo.md` | フェーズ21 |
| リリース情報 | `OTR_ReleaseInfo.md` | フェーズ33 |
| IE11対応（ダイアログ表示機能）の差分取込の方法 | `OTR_IE11DialogDiffImport.md` | フェーズ33 |
| 営業コンテンツ | `OTR_SalesContents.md` | フェーズ82 |
| 部会メモ（2021年） | `OTR_MeetingMemo2021.md` | フェーズ82 |
| 部会メモ（2022年） | `OTR_MeetingMemo2022.md` | フェーズ82 |
| 部会メモ（2023年） | `OTR_MeetingMemo2023.md` | フェーズ82 |
