# Azure Cognitive Services

- 戻る
  - [.NET開発 > DX系 > AI](MS_DotNetDevelopment) > [ML.NET](MS_MLNET)
  - [AzureのAI系サービス](MS_AzureAIServices)
    - [Azure Machine Learning](MS_AzureMachineLearning)
    - [Azure Databricks](MS_AzureDatabricks)
    - Azure Cognitive Services
    - Azure OpenAI Service（`MS_AzureOpenAIService.md`）
    - Azure Applied AI Services（`MS_AzureAppliedAIServices.md`）
    - Azure AI インフラストラクチャ（`MS_AzureAIInfrastructure.md`）

## 概要

- 視覚、音声、言語、意思決定のためのカスタマイズ可能な API

- Microsoft Cognitive Services（`MS_MicrosoftCognitiveServices.md`）（マイクロソフト認知サービス API）\
  → Azure Cognitive Services（Azure 認知サービス API）

  - 音声を言葉に変換したり
  - 写真に写っている情報を認識して言葉で説明したり
  - あるいは写真をテーマ別に分類したり

> **補足（このサービスの意義）**: [AzureのAI系サービス](MS_AzureAIServices) の\
> 分類で言う **SaaS 層**にあたり、\
> **学習済みのモデルを API として呼ぶだけ**で使える。
>
> ```
> 【Machine Learning（PaaS）】 データを集める → 学習させる → 配信する
> 【Cognitive Services（SaaS）】 API を呼ぶ  ← 学習は済んでいる
> ```
>
> 「画像から文字を読みたい」「音声を文字にしたい」といった\
> **一般的な課題**であれば、自分でモデルを作る理由はない。\
> **まずここで足りるかを確認する**のが AI 活用の第一歩になる。

> **補足（最新化 / 名称の再編）**: **Azure Cognitive Services は\
> Azure AI サービス（Azure AI services）に改称**され、\
> 個々のサービスも次のように名前が変わっている。
>
> | 原文の名称 | 現在の名称 |
> | --- | --- |
> | Computer Vision / Custom Vision / Face | **Azure AI Vision**（Custom Vision, Face は個別に継続） |
> | Speech 系（Speech to Text ほか） | **Azure AI Speech** |
> | Text Analytics / LUIS / QnA Maker | **Azure AI Language** に統合 |
> | Translator | **Azure AI Translator** |
> | Anomaly Detector / Personalizer / Content Moderator | **提供終了**（後述） |
>
> また、開発の入口は **Azure AI Foundry**（旧 Azure AI Studio）に集約されている。

## 詳細

### 決定

意思決定をすばやく行う

#### Azure Anomaly Detector

問題の識別

#### Azure Content Moderator

不快または望ましくない可能性のあるコンテンツの検出

#### Azure Personalizer

パーソナライズされ、優れたエクスペリエンスの提供

> **補足（最新化）**: **「決定」カテゴリの 3 つはいずれも提供終了**となった。
>
> | サービス | 現況 |
> | --- | --- |
> | Anomaly Detector | **2026 年 10 月に廃止**予定 |
> | Content Moderator | **2027 年 3 月に廃止**予定（**Azure AI Content Safety** が後継） |
> | Personalizer | **2026 年 10 月に廃止**予定 |
>
> 特に **Azure AI Content Safety** は、生成 AI の普及に伴い\
> 「入力・出力の安全性を検査する」用途で重要度が上がっている。

### 言語

非構造化テキストから意味を取り出す

#### LUIS（Azure LUIS(Language Understanding Intelligent Service)（`MS_AzureLUIS.md`））

自然言語を解釈する機能をアプリ、ボット、IoT デバイスに組み込む。

#### QnA Maker

質疑応答を、会話形式で行う。

#### Text Analytics

センチメント、キー フレーズ、名前付きエンティティを検出。

#### Translator

100 を超える言語や方言を検出し、翻訳。

> **補足（最新化 / 生成 AI による地殻変動）**: 「言語」カテゴリは\
> 大規模言語モデル（LLM）の登場で最も影響を受けた領域である。
>
> | 原文 | 現況 |
> | --- | --- |
> | **LUIS** | **2025 年 10 月に廃止**。**Conversational Language Understanding (CLU)** が後継 |
> | **QnA Maker** | **2025 年 3 月に廃止**。**Custom Question Answering** が後継 |
> | Text Analytics | **Azure AI Language** に統合（継続） |
> | Translator | **Azure AI Translator**（継続） |
>
> さらに実務では、\
> **意図解釈や質疑応答を Azure OpenAI（`MS_AzureOpenAIService.md`）＋ RAG で\
> 実装する**選択肢が主流になりつつある。\
> 「意図を事前に定義して学習させる」LUIS 型のアプローチから、\
> 「モデルに文脈を渡して解釈させる」LLM 型へ移った、という構図。

### 音声

カスタマー エクスペリエンスを向上させる

#### Speech to Text

音声を、テキストに書き起こす。

#### Text to Speech

テキストを音声に変換。

#### Speech Translation

リアルタイムの音声翻訳をアプリに統合。

#### Speaker Recognition

音声に基づいて人々の話を識別し、検証。

### 視覚

画像やビデオ内のコンテンツを特定して分析。

#### Computer Vision

画像と動画のコンテンツを分析

#### Custom Vision

画像認識をビジネス ニーズに合わせてカスタマイズ

#### Face API

画像内の顔と表情を検出して識別

> **補足（Face API の利用制限）**: 顔認識は**責任ある AI**の観点から\
> 制限が強化されており、
>
> - **顔識別・照合（Identify / Verify）機能は申請と承認が必要**、
> - 感情・性別・年齢の推定など一部の属性推定は**提供終了**、
>
> となっている。技術的に可能でも**使えるとは限らない**点に注意が要る。

### 検索

ラインナップから外された（→ [コチラ](MS_Azure)）。

> **補足**: [Bing Search API](MS_BingSearchAPI) のこと。\
> Cognitive Services から独立したサービスに移された経緯を指している。\
> なお **Bing Search API 自体も 2025 年 8 月に提供終了**しており、\
> 現在は Azure AI Foundry の\
> **Grounding with Bing Search**（LLM の回答を Web 検索で裏付ける機能）に\
> 役割が移っている。

## 参考

- Microsoft Cognitive Services の概要【第10回】 | IT Leaders\
  http://it.impressbm.co.jp/articles/-/14406

### YouTube

- Azure Cognitive Services / Azure Applied AI Services アップデート\
  Ignite & Build 2021 最新アップデート Analytics&AI\
  https://www.youtube.com/watch?v=CTdSSUdtetY

#### [#くらでべ]

- Azure | IoT / Data / AI 編
  - 05 AI Cognitive って何?\
    https://www.youtube.com/watch?v=XRFdayaqztk
  - 06 チャットボットを使いたい!\
    https://www.youtube.com/watch?v=dP-AckJY6FA

#### Tech Briefing

- Azure Cognitive Search 概要\
  https://www.youtube.com/watch?v=jOzA48ZDyC4

- AI powered apps と Knowledge mining\
  https://www.youtube.com/watch?v=XpCSP_Z_2-g
  - Computer Vision 入門 ( Cognitive Services )\
    https://www.youtube.com/watch?v=p7vhg8KZsms
  - Custom Speech, Speech Translation, Speaker Recognition ( Cognitive Services )\
    https://www.youtube.com/watch?v=bkV-sOx5POY
  - Cognitive Search カスタム スキル作成編\
    https://www.youtube.com/watch?v=3bAqBKKmwcA

### microsoft.com

#### Microsoft Azure

- Azure AI サービス\
  https://azure.microsoft.com/ja-jp/products/ai-services/

#### Microsoft Learn

- Azure AI サービスのドキュメント\
  https://learn.microsoft.com/ja-jp/azure/ai-services/

- Azure AI サービスとは\
  https://learn.microsoft.com/ja-jp/azure/ai-services/what-are-ai-services

---

Tags: 移行, クラウド, BI/AI, Azure
