# 機能一覧

- [TOP](OTR_FrontPage) > [マーケティング](OTR_Marketing) > [コンセプト](OTR_Concept) > 機能一覧

## 概要

Open 棟梁の機能を、スタック構成とコンセプトのバージョン（V1〜V4）の区分で俯瞰する。\
V1〜V4 はコンセプトのバージョンで、プロダクト（アセンブリ）のバージョン（`01-00`〜`03-xx`）とは別物である（[コンセプト](OTR_Concept)）。\
個々の機能の使い方は[使い方](OTR_HowToUse)を参照。

- Excel 版の機能一覧：[Functional_list.xlsx（OpenTouryoDocuments）](https://github.com/OpenTouryoProject/OpenTouryoDocuments/blob/master/documents/0_Introduction/ja-JP/Functional_list.xlsx)

## 詳細

### スタック構成

[プロジェクト・テンプレート](OTR_ProjectTemplate)は、次のスタックから構成される。

| スタック | 内容 |
| --- | --- |
| ランタイム | .NET（CLR） |
| [ランタイム・フレームワーク](OTR_RuntimeFramework) | デファクト・スタンダードな標準技術（ASP.NET、ADO.NET など） |
| 部品・ライブラリ | [共通部品](OTR_CommonParts)、フレームワーク機能 |
| 標準化の骨格 | P・B・D 層の論理 3 層構成、ベースクラス1・2 とサブクラスから成る構成 |
| カスタマイズ可能レイヤ | ベースクラス2 など、プロジェクトごとにカスタマイズするレイヤ（下位スタックに手を加えずにカスタマイズできる） |

### V1：エンタープライズ・システム開発基盤

| 区分 | 機能 |
| --- | --- |
| フレームワーク | [P層（Web Forms）](OTR_PLayerWebForms)・[P層（MVC）](OTR_PLayerMVC)・[P層（Windows Forms）](OTR_PLayerWinForms)、[B層](OTR_BusinessLogicLayer)、[D層](OTR_DataAccessLayer)、[例外処理](OTR_ExceptionHandling)、[ログ出力](OTR_LoggingLog4net)、[トランザクション制御](OTR_TransactionControl)、[画面遷移制御](OTR_ScreenTransition)、[不正操作防止](OTR_IllegalOperationPrevention) |
| 開発支援ツール | [動的パラメタライズド・クエリ](OTR_DynamicParameterizedQuery)、[分析ツール](OTR_DPQueryTool)、バッチクエリ作成支援、[D層自動生成ツール](OTR_DaoGenerator)、P 層自動生成（テーブル・データ・メンテナンス画面）、Web デプロイ・ツール、暗号化ツール |
| 処理方式とテンプレート | Web（Web Forms・MVC・Web API）、C/S（2 層・3 層）、コンソール（[バッチ](OTR_BatchProcessing)・CLI）、非同期（非同期イベント処理、非同期処理サービス）、ヒューマン・ワークフロー |

- C/S 3 層は、クライアント・ライブラリとサービス・インターフェイスで構成され、物理 3 層の実装を容易にする。

### V2：サービス開発基盤

| 区分 | 機能 |
| --- | --- |
| 標準に準拠した認証基盤 | シングル・サインオン、アプリケーション間連携、オープン・プロトコル（SAML 2.0、OAuth 2.0、OIDC、FAPI） |
| 処理方式とテンプレート | 汎用認証サイト、Frontend テンプレート（SPA・Hybrid・X-Plat・Native）、Resource Server テンプレート |

- クライアント側の実装は[OAuth2 / OIDC クライアント](OTR_OAuth2Client)。

### V3：DX 開発基盤

| 区分 | 機能 |
| --- | --- |
| 各種レイヤ | デバイス（センサー・データの取得）、エッジ（MQTT / AMQP ブローカ、Node-RED）、ゲートウェイ（Apache Kafka、Azure IoT Hub / Event Hubs）、ストア（NoSQL、Azure ストレージ）、分散処理（Apache Spark）、AI / BI（ML.NET など） |
| 処理方式とテンプレート | 共通基盤・共通レイヤ、[データ・パイプライン](DNET_DataPipeline)、ハブ＆メッセージ |

### V4：AI 駆動の開発基盤

| 区分 | 機能 |
| --- | --- |
| 方式の配布 | `AGENTS.md`・`11_CODING.md`・`QUALITY.md`・領域ごとの `ANALYSIS.md`、処理方式ごとのエージェント用スキルと導入スクリプト（OpenTouryoCodingAgentAssets） |
| 検証の基盤 | NUnit・Golden（net48・net10.0・Linux）・3 方言の DB のテスト、カバレッジの自動集計、汎用認証サイトの E2E（根拠付きのテストケース一覧） |
| 品質の羅針盤 | 品質マップ、期待値の変更の承認（フック・CI）、レビューの観点（[品質の羅針盤](OTR_QualityCompass)） |
| 変更の情報 | Git のタグ間の差分から作る詳細なリリース情報（バージョンアップを任せるときの入力。[リリース](OTR_Release)） |
| スキルの検証 | エージェント用スキルの検証用リポジトリ、エージェントに渡す仕様のサンプル（Northwind） |

### 守備範囲の広がり

V2・V3 の領域（SoE・SoI）は、プロダクトの機能として揃えるだけでなく、\
リードエンジニアが Open 棟梁のノウハウとコーディング・エージェントを使ってソリューションを組み立てる領域になりつつある\
（[ソリューション提供のサポート](OTR_SolutionSupport)）。

## 参考

- [コンセプト](OTR_Concept)
- [使い方](OTR_HowToUse)
- [GitHub上の成果物](OTR_GitHubRepositories)

---

Tags: 再構築
