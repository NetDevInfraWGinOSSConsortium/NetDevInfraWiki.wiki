# GitHub上の成果物

- [TOP](OTR_FrontPage) > [プロモーション](OTR_Promotion) > GitHub上の成果物

## 概要

[OpenTouryoProject](https://github.com/OpenTouryoProject)（GitHub の Organization）上の成果物を纏める。

## 詳細

### Open 棟梁

| リポジトリ | 用途 | ライセンス |
| --- | --- | --- |
| [OpenTouryo](https://github.com/OpenTouryoProject/OpenTouryo) | 開発母体（フレームワーク・ツール・サンプル）。チュートリアルは同リポジトリの Wiki | Apache License 2.0 |
| [OpenTouryoTemplates](https://github.com/OpenTouryoProject/OpenTouryoTemplates) | 利用者用。[プロジェクト・テンプレート](OTR_ProjectTemplate)作成のベース。チュートリアルと併せて評価に使える | Apache License 2.0 |
| [OpenTouryoDocuments](https://github.com/OpenTouryoProject/OpenTouryoDocuments) | 紹介資料、機能一覧、利用ガイド、チュートリアル | CC BY 2.1 JP |
| [OpenTouryoCodingAgentAssets](https://github.com/OpenTouryoProject/OpenTouryoCodingAgentAssets) | コーディング・エージェント用のスキル（処理方式ごと。2026-12 時点で 46 本）と、アプリ開発向けの導入スクリプト。テスト先行の手順・エージェントの役の定義・[品質の羅針盤](OTR_QualityCompass)の原本も配る | — |

- OpenTouryoCodingAgentAssets のスキルは、OpenTouryo 本体の開発でも `GetAgentSkills.ps1` で取得して使っている\
  （本体側では、アプリの新規構築・移行・プロジェクト方針・コメント規約・基底クラスの改造のスキルを除いた 36 件。2026-12 時点。2026-10 時点は 28 件）。
- スキルの例：B 層 / D 層 / P 層（MVC・Web Forms・Windows Forms）の実装、例外処理、ログ出力、トランザクション制御、\
  画面遷移、Dao 自動生成（CLI）、クエリ定義、OAuth2 クライアント、など。

### 追加リポジトリ

見出しの V1〜V4（V2.5 を含む）は、コンセプトのバージョンで、プロダクト（アセンブリ）のバージョン（`01-00`〜`03-xx`）とは別物である（[コンセプト](OTR_Concept)）。

#### V1（追加）

| リポジトリ | 内容 |
| --- | --- |
| [AsynchronousProcessingService](https://github.com/OpenTouryoProject/AsynchronousProcessingService) | 非同期処理サービス。DBMS をキューとして使う、Windows サービスの非同期処理インフラストラクチャ |
| [Workflow](https://github.com/OpenTouryoProject/Workflow) | ヒューマン・ワークフロー機能を分離したもの |

#### V2

| リポジトリ・構成 | 内容 |
| --- | --- |
| [MultiPurposeAuthSite](https://github.com/OpenTouryoProject/MultiPurposeAuthSite) | 汎用認証サイト。ASP.NET Identity と JWT による、OAuth 2.0 / OpenID Connect の IdP・STS |
| OAuth2 / OIDC アーキテクチャ対応版 | 単体のリポジトリは無い。汎用認証サイト＋Frontend テンプレート（Web 系）＋Resource Server テンプレート |
| 汎用モバイルバックエンド | 単体のリポジトリは無い。汎用認証サイト＋Frontend テンプレート（スマホ系）＋Resource Server テンプレート |

#### V3

| リポジトリ | 内容 |
| --- | --- |
| [DxCommon](https://github.com/OpenTouryoProject/DxCommon) | DX の共通部品。クラウドの IaC、エッジ（MQTT・AMQP のクライアント）、Jupyter Notebook など |
| [DataPipeline](https://github.com/OpenTouryoProject/DataPipeline) | IoT 向けのデータ・パイプライン |
| [HubAndMsgSrv](https://github.com/OpenTouryoProject/HubAndMsgSrv) | IoT 向けのハブ＆メッセージ・サービス |

#### V4（AI 駆動の開発基盤）

| リポジトリ | 内容 |
| --- | --- |
| [OpenTouryoCodingAgentAssets](https://github.com/OpenTouryoProject/OpenTouryoCodingAgentAssets) | コーディング・エージェント用のスキルと導入スクリプト（上記） |
| [VerifyCaTddForOT](https://github.com/OpenTouryoProject/VerifyCaTddForOT) | **テスト先行（TDD）でのアプリ開発の検証**（2026-11-13〜）。NorthwindDbSampleSpec の受注管理を、司令役・実装役・レビュー役（別モデル）のエージェントで、テスト仕様 → テスト → 実装の順に作る。2026-11-24 からは、人の判断を代行役のエージェントに任せる形も試している（2026-12-04 時点で 14 回目を実施中） |
| [VerifyCaSkillsForOT](https://github.com/OpenTouryoProject/VerifyCaSkillsForOT) | Open 棟梁向けのエージェント用スキルの検証（いきなり実装する形。更新は 2026-09-04 まで） |
| [OpenTouryoVerifyCodingAgentSkills](https://github.com/OpenTouryoProject/OpenTouryoVerifyCodingAgentSkills) | 同上（実験と検証） |
| [NorthwindDbSampleSpec](https://github.com/OpenTouryoProject/NorthwindDbSampleSpec) | エージェントに渡す、Northwind DB のサンプル・アプリの仕様 |
| [CodingAgentPlayground](https://github.com/OpenTouryoProject/CodingAgentPlayground) | コーディング・エージェントの実験 |
| [VerifyCodingAgentSkillsForOtTemplate](https://github.com/NetDevInfraWGinOSSConsortium/VerifyCodingAgentSkillsForOtTemplate) | Open 棟梁向けのエージェント用スキルを検証するためのテンプレート（開発基盤部会の Organization） |

### その他

- [SampleProgram](https://github.com/OpenTouryoProject/SampleProgram)：様々なサンプル・プログラム。
- [NetDevInfraWGinOSSConsortium](https://github.com/NetDevInfraWGinOSSConsortium)：開発基盤部会の Organization（V2.5 系：既存リソースのクロスプラットフォーム化・コンテナ化）。

## 参考

- [営業コンテンツ](OTR_SalesContents)
- [サポートについて](OTR_Support)
- [GitHub](DNET_GitHub)

---

Tags: 再構築
