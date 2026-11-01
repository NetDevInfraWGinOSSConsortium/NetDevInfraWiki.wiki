# AzureのAI系サービス

- 戻る（[Azure](MS_Azure)）
  - AzureのAI系サービス
  - [AzureのBI系サービス](MS_AzureBIServices)

## 概要

[Azure](MS_Azure) の AI 系サービス

> **補足（最新化 / 名称の再編）**: 本ページ執筆後、Azure の AI サービスは\
> **Azure AI サービス（Azure AI services）** という名称に統合された。
>
> | 原文の名称 | 現在の名称 |
> | --- | --- |
> | Azure Cognitive Services | **Azure AI サービス**（Azure AI Vision / Speech / Language など） |
> | Azure OpenAI Service | **Azure OpenAI**（Azure AI Foundry に統合） |
> | Azure Applied AI Services | 各サービスに分解・吸収（AI Document Intelligence 等） |
> | Azure Machine Learning | **Azure Machine Learning**（変わらず） |
>
> さらに、開発・運用の入口として **Azure AI Foundry**（旧 Azure AI Studio）が\
> 用意され、モデルの選択・評価・デプロイを一元的に行えるようになっている。\
> ただし、**本ページの分類の考え方（SaaS / PaaS / IaaS の三層）は\
> 現在も有効**である。

## 詳細

### プロダクト

#### [Azure Machine Learning](MS_AzureMachineLearning)

機械学習モデルを構築、トレーニング、デプロイが可能なプラットフォーム

#### [Azure Databricks](MS_AzureDatabricks)

分散処理基盤を活かした、機械学習モデル構築プラットフォーム。最近は推論環境も提供。

#### [Azure Cognitive Services](MS_AzureCognitiveServices)

視覚、音声、言語、意思決定のためのカスタマイズ可能な API

#### [Azure OpenAI Service](MS_AzureOpenAIService)

OpenAI の機械学習モデルを Azure プラットフォーム上で利用できるようにするもの。

#### [Azure Applied AI Services](MS_AzureAppliedAIServices)

特定のビジネス シナリオ向けの特殊な AI サービス

#### [Azure AI インフラストラクチャ](MS_AzureAIInfrastructure)

高度で大規模な AI インフラストラクチャと革新的なトレーニング ツール

### その他の分類

#### XaaS

- SaaS
  - [Azure Applied AI Services](MS_AzureAppliedAIServices)
  - [Azure Cognitive Services](MS_AzureCognitiveServices)

- PaaS
  - [Azure Databricks](MS_AzureDatabricks)
  - [Azure Machine Learning](MS_AzureMachineLearning)

- IaaS\
  [Azure DSVM / DLVM](MS_AzureDSVM)

> **補足（この三層が選定の軸）**: 「AI を使う」と言っても、\
> **どこまで自分でやるか**で選ぶものがまったく変わる。
>
> ```
> 【SaaS】学習済みモデルを API で呼ぶだけ
>    Cognitive Services / Azure OpenAI
>    → 「画像から文字を読みたい」「文章を要約したい」
>       ＝ 自分でモデルを作る必要がない
>
> 【PaaS】自分のデータでモデルを作る（基盤は借りる）
>    Azure Machine Learning / Databricks
>    → 「自社の需要予測モデルを作りたい」
>
> 【IaaS】GPU つき VM を借りて全部自分でやる
>    DSVM / DLVM
>    → 「特殊なフレームワークを使いたい」「完全に制御したい」
> ```
>
> **上から順に検討し、足りないときだけ下に降りる**のが原則。\
> いきなり IaaS から始めると、環境構築だけで時間を使い果たす。

#### ML 系

ML（Machine Learning）＝マシン・ラーニング（機械学習）は、深層学習も含む、\
構造化、非構造化データを学習させる系の Notebook 環境を提供する様なサービス。

- [Machine Learning Studio](MS_AzureMachineLearning)
- [Azure Databricks](MS_AzureDatabricks)
- [Azure DSVM / DLVM](MS_AzureDSVM)

### 資格

#### [Azure AI 資格（AI-900）](MS_AzureAI900)

#### [Azure AI 資格（AI-102）](MS_AzureAI102)

> **補足**: **AI-900**（Azure AI Fundamentals）は\
> AI の基礎概念と Azure のサービス群を俯瞰する入門資格、\
> **AI-102**（Azure AI Engineer Associate）は\
> 実際に AI ソリューションを実装する能力を問う実務資格である。\
> 本ページの分類を理解しているかどうかが、そのまま AI-900 の範囲にあたる。

## 参考

- [Azure が提供する AI サービス 10 選｜AWS との比較ポイントも紹介 | テックマガジン from FEnet インフラ](https://www.fenet.jp/infla/column/network/azure%E3%81%8C%E6%8F%90%E4%BE%9B%E3%81%99%E3%82%8Bai%E3%82%B5%E3%83%BC%E3%83%93%E3%82%B910%E9%81%B8%EF%BD%9Caws%E3%81%A8%E3%81%AE%E6%AF%94%E8%BC%83%E3%83%9D%E3%82%A4%E3%83%B3%E3%83%88%E3%82%82/)

- Azure で使える AI サービス一覧〜Azure ブログ〜｜SB C&S 株式会社\
  https://licensecounter.jp/azure/blog/series/azureai.html

- Azure で提供される AI サービスについて 全体像と３つの領域から解説\
  https://www.cloud-for-all.com/blog/ai-service-of-azure.html

- Azure　AI プラットフォームとは？ – Azure 導入開発支援\
  https://www.acrovision.jp/service/azure/?p=705

### Qiita

- Azure AI 系サービスの概要を学ぶ(Azure Cognitive Services, Azure Machine Learning など)\
  https://qiita.com/nvtomo1029/items/e28ede62964a98e39430
- 【Azure AI/ML】 Microsoft Azure の機械学習系のサービスまとめてみた【2021年】\
  https://qiita.com/mochan_tk/items/04eb25c4ec1308a4be68

### microsoft.com

#### Microsoft Azure

- AI プラットフォーム - 人工知能\
  https://azure.microsoft.com/ja-jp/solutions/ai/

#### Microsoft Learn

- 人工知能 (AI) - Azure Architecture Center\
  https://learn.microsoft.com/ja-jp/azure/architecture/ai-ml/
  - ガイド
  - アーキテクチャ
  - ソリューションのアイデア

#### Tech Briefing

- Azure AI 概要\
  https://www.youtube.com/watch?v=h0RYgwl5_N8

  - [Azure Machine Learning](MS_AzureMachineLearning)
  - [Azure Cognitive Services](MS_AzureCognitiveServices)

### 人工知能（AI）

[人工知能（AI）](DNET_ArtificialIntelligence)

---

Tags: 移行, クラウド, BI/AI, Azure
