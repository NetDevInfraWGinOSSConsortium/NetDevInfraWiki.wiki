# OpenAI

- [戻る](DNET_TextGenerationTransformer) > 開発系（[テキスト生成系（Transformer系）](DNET_TextGenerationTransformer)の該当節を参照）
  - OpenAI
    - [OpenAI API](DNET_OpenAIAPI)
    - [Library](#library)
    - [Agents SDK](DNET_OpenAIAgentsSDK)

  - [Azure OpenAI](MS_AzureOpenAIService)
  - [OSSのLLM](DNET_OSSLLM)
  - [LLM系ツール](DNET_LLMTools)

## 概要

### wikipediaから

https://ja.wikipedia.org/wiki/OpenAI

- 営利法人OpenAI LPとその親会社である非営利法人OpenAI Inc. からなるAI研究所
- 2015年末にサム・アルトマン、イーロン・マスクらによってサンフランシスコで設立
- アプリケーション
  - DALL-E、DALL-E 2、GPT-3、[ChatGPT](DNET_ChatGPT)
  - OpenAI Gym、Universe

- 技術的目標
  1. 自身の進歩を測定する
  1. 家庭向けロボットを作る
  1. 有益な自然言語理解を持つエージェントを作る
  1. シングル・エージェントを用いて多様なゲームを解く

### ChatGPTから

- 人工知能（AI）技術の研究と開発を行うアメリカの企業および研究組織。
- 2015年に設立され、AIを安全で人類全体に利益をもたらす形で開発することを目標とする。

- 主な目的と使命
  - 安全なAI開発：AI技術を安全かつ倫理的に発展させることを目指しています。
  - 人類全体の利益：AI技術が特定の団体や国家だけでなく、すべての人に利益をもたらすようにすることを重視しています。
  - 技術共有と透明性：研究成果やツールの公開を行い、AIの発展に寄与することを目指しています。

- 主なプロダクト
  - GPTシリーズ（Generative Pre-trained Transformer）
  - Codex（プログラミング支援に特化したモデルでGitHub Copilotなどのツールに活用される）
  - DALL·E（テキストから画像を生成するAIモデルで、ユーザーが入力した文章を元に視覚的なコンテンツを作成）
  - Whisper（高精度な音声認識技術を提供するモデルで、多言語の音声文字起こしが可能。）

- 組織構造
  - 当初は非営利組織として設立されたが、現在は「OpenAI LP」という営利部門と「OpenAI Nonprofit」という非営利部門を持つハイブリッド構造。
  - マイクロソフトが主要な投資者であり、クラウドプラットフォーム「Azure」を通じてOpenAIのモデルが提供されている。

- 最近のトピック
  - GPT-4のリリース：GPTシリーズの最新バージョンで、より高度な言語理解と生成能力を備えている。
  - AI規制と倫理：AI技術の急速な発展に伴い、倫理的な問題や規制の議論にも積極的に関与
    （[G検定：試験対策](DNET_GExamPrep)の該当節を参照）している。

## 詳細

OpenAIにログインすると、[ChatGPT](#chatgpt)、と[OpenAI API](#openai-api)の選択を迫られるので、コレが主要なコンテツだと解る。

（ChatGPTとOpenAI APIはOpenAIの主要なコンテンツであり、同社が提供するAI技術の中心的な製品）

### ChatGPT

[ChatGPT](DNET_ChatGPT)

OpenAIのGPTモデルをエンドユーザーが利用するための対話型インターフェースに該当する。

### OpenAI API

[OpenAI API](DNET_OpenAIAPI)

OpenAIのGPTモデルをプログラムから利用するためのアプリケーションインターフェース（API）に該当する。

### Library

- いろいろなLibraryがある。

- 代表的なものはPython Library

- OpenAI APIの使い方講座【公式Quickstart】 #Python\
  https://qiita.com/Isaka-code/items/b50983796636503b44c5

### Agents SDK

[OpenAI Agents SDK](DNET_OpenAIAgentsSDK)

> **移行メモ**
>
> - 元 Wiki の「戻る」の並びで OpenAI が HTML 実体参照（`&#79;penAI`）で
>   書かれていたが、PukiWiki のページ内リンク自動生成を避けるための記法と
>   思われるため、通常の文字列に戻した。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [Azure OpenAI](MS_AzureOpenAIService) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, OpenAI, ChatGPT, GPT, DALL-E, Whisper, LLM, Agents SDK
