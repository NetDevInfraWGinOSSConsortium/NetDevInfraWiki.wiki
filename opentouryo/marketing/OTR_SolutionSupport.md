# ソリューション提供のサポート

- [TOP](OTR_FrontPage) > [マーケティング](OTR_Marketing) > ソリューション提供のサポート

## 概要

Open 棟梁の今後の建付けを纏める。

- 特定のプロダクト（フレームワーク）の利用を推進するのではなく、
- **リードエンジニアが、Open 棟梁のノウハウとコーディング・エージェントを活用して、ソリューションの提供をサポートする。**

Open 棟梁は、そのための「ノウハウの集積」と「エージェントのガードレール」として位置付ける。

## 詳細

### なぜ建付けを変えるのか

- プロダクトの利用推進だけだと、「古い殻に閉じこもった」印象になる。\
  利用者が求めているのはフレームワークではなく、ソリューション（課題の解決）である。
- 一方、Open 棟梁が積み上げてきたものの多くは、特定のプロダクトに依存しない**ノウハウ**である。
  - レイヤの切り方、処理方式、緩衝層の置き方（[開発基盤とは](OTR_WhatIsDevelopmentInfrastructure)）。
  - 標準化・共通化で品質を揃える方法（[開発基盤のKPIとKGI](OTR_DevInfraKPIandKGI)）。
  - 文脈を共有しない実装者に、方式どおりに書かせる方法（[コーディング・エージェント時代の開発基盤](OTR_CodingAgentAndDevInfra)）。
- このノウハウは、Open 棟梁の守備範囲（.NET の業務システム）の外でも使える。

### 役割分担

| 役割 | 担うこと |
| --- | --- |
| リードエンジニア | 課題とアーキテクチャを決める。方式を決め、`AGENTS.md`・スキル・テンプレートとして書き出す。エージェントの成果物を検証・検収する |
| Open 棟梁のノウハウ | 方式の雛形、テンプレート、スキル、検証の手順。リードエンジニアが方式を決めるときの「型」 |
| コーディング・エージェント | 決められた方式の中で、実装・調査・テスト・ドキュメント作成を行う |

- 従来、リードエンジニアがプロジェクト・テンプレートを作り、開発者が中を埋めていた分担と同じ構図である\
  （[営業コンテンツ](OTR_SalesContents)の「習得について」）。
- 中を埋める側がエージェントになったことで、1 人のリードエンジニアがサポートできる範囲が広がる。

### 守備範囲

SoR（System of Record）の業務システムから、SoE（System of Engagement）・SoI（System of Insight）へ広がりつつある。

| 領域 | 内容 | 主な物件・ノウハウ |
| --- | --- | --- |
| SoR | 業務システム、既存 .NET 資産の移行・再構築 | Open 棟梁（net48 / net10.0）、[適用効果](OTR_ApplicationEffects)のマイグレーション・再構築 |
| SoE | OAuth2 / OIDC アーキテクチャ（Frontend、WebAPI、Docker 活用） | 汎用認証サイト（[MultiPurposeAuthSite](https://github.com/OpenTouryoProject/MultiPurposeAuthSite)）、[FrontendTemplates](https://github.com/OpenTouryoProject/FrontendTemplates)、Resource Server テンプレート、[OAuth 2.0](MS_OAuth20)・[OpenID Connect](MS_OpenIDConnect) |
| SoI | Jupyter 系を用いた AI / BI の開発 | [Jupyter Notebook](DNET_JupyterNotebook)、[Python](DNET_Python)、[ビジネス インテリジェンス（BI）](DNET_BusinessIntelligence)、[人工知能（AI）](DNET_ArtificialIntelligence)、[データ・パイプライン](DNET_DataPipeline) |
| 横断 | コンテナ化、クラウド・デプロイ | [Docker](DNET_Docker)、[Kubernetes](DNET_Kubernetes)、[Azure上に素早く環境を構築する](MS_AzureQuickSetup)、[AWS上に素早く環境を構築する](DNET_AWSQuickSetup) |

- SoR と SoE の関係は、[DXのポイント](DNET_DXPoints)の「SoE で収集したデータを SoR / SoI で活用する」を参照。

### SoE・SoI の技術を吸収できる見込み

ここ十年、SoE・SoI 界隈の技術は、コスト・パフォーマンスの問題で取り込みが遅れてきた。

- **不安定**：JavaScript の MV* フレームワーク、モバイル、npm 文化圏など、世代交代が速く、維持のコストが高い\
  （[開発基盤のKPIとKGI](OTR_DevInfraKPIandKGI)の「バージョンアップの指標」）。
- **広い**：フロントエンド・認証・API・コンテナ・クラウド・データ分析と、追うべき技術が多い。
- **割に合わない**：人月で追随すると、習得と維持のコストが成果に見合わなかった。

コーディング・エージェントの活用で、この前提が変わりつつある。

- 追随と維持（バージョンアップ、移行、調査）の手間をエージェントに任せられる。
- 一方、方式がブレると品質がブレるのは変わらない。そこで、Open 棟梁で培った標準化のノウハウ\
  （安定した中核と、変化の速い周辺を緩衝層で分ける）を、ガードレールとして使う。
- 結果として、これまでコスパの合わなかった SoE・SoI の技術を、ソリューションに取り込める可能性がある。

> この見込みの定量的な裏付けは、まだ無い。実際のソリューション提供の中で検証していく。

- コアを持つことが枝葉（SoE・SoI）を伸ばす足場になり、枝葉は使い捨てが効く、という見方の検証は [コアと枝葉](OTR_CoreAndBranches) を参照。

## 参考

- [コーディング・エージェント時代の開発基盤](OTR_CodingAgentAndDevInfra)
- [開発基盤のプログラム・マネジメント](OTR_DevInfraProgramManagement)（スタック＆コラボレーション）
- [スタック＆コラボレーション](DNET_StackAndCollaboration)
- [DXのポイント](DNET_DXPoints)

---

Tags: 再構築
