# Hugging Face

- 戻る（[データサイエンス力](DNET_DataScienceSkill)、[LLM系ツール](DNET_LLMTools)）\
  LLM界隈のPFっぽいヤツ
  - [Kaggle](DNET_Kaggle)
  - [Ollama](DNET_Ollama)
  - Hugging Face
    - [huggingface/transformers Trainer](DNET_HFTransformersTrainer)
    - [huggingface/trl SFTTrainer](DNET_HFTRLSFTTrainer)

## 概要

- Hugging Face社は、自然言語処理（NLP）を中心とした機械学習のOSS-PFを提供する米国のAI企業。

- Hugging Face Hubは、GitHub、Docker Hub、[Kaggle](DNET_Kaggle) に似ている。
  - 多くのAI開発者が利用する[OSSのLLM](DNET_OSSLLM)モデル・ライブラリのホスティングPF
  - 様々なファインチューニングされたモデルがアップロードされている。
  - Libraryは「Transformer」が有名、Datasetsでデータセットを非常に簡単に使える。

- [Kaggle](DNET_Kaggle)と似た界隈のPFっぽいヤツだが、以下のような違いがある。
  - [Kaggle](DNET_Kaggle)：「実践で腕試しし、学ぶ」
  - Hugging Face：「モデルを使い、広める」

- [Ollama](DNET_Ollama)と同様にLLM界隈のPFっぽいヤツだが、機能的には補完関係にある。
  - Hugging Face：OSSのLLMを学習させ、その結果をホスティングするPF&ツール
  - Ollama：OSSのLLMをローカル実行させるためのPF&ツール

## 詳細

Hugging Face（以下、HFと略す）

### モデル

https://huggingface.co/models

- 世界中の研究者・開発者が作成した モデルの共有・検索プラットフォーム
- LLM（Llama、Phi、Gemma、Qwen）など特にファインチューニングされたもの。
- その他、CV（画像）、音声など幅広い分野に対応
- [Use this model] → [Google Colaboratory]で簡単に試用可能。
- 他にも、[Deploy]から、[エンドポイント](#エンドポイント)、[プロバイダ](#プロバイダ)を選択できる。

### データセット

https://huggingface.co/datasets

- 機械学習向けの大規模な公開データセット を簡単にダウンロード・前処理できるツール

### スペース

https://huggingface.co/spaces

- Notebookではなく、Gradio や Streamlit をベースにした AIアプリのホスティング環境
- GUIでモデルのデモが作成可能、コードをアップロードしてすぐ共有できる
- 無料枠や共有リソースを使用している場合、混雑で使用できないことがある。

### エンドポイント

https://endpoints.huggingface.co

- HFの[モデル](#モデル)を Web APIとしてデプロイし、外部から呼び出せるようにする仕組み。
- 無料ではなく有料（定額＋利用量ベース）で、別サイトになっており、HFと認証連携してログイン。
- HFの[モデル](#モデル)の[Deploy]から、HF Inference Endpointを選択する。

### プロバイダ

https://huggingface.co/inference/get-started

- HFの[モデル](#モデル)をバックエンド（プロバイダ）で推論させるか選択できる柔軟な仕組み。
- 選択肢の「委任先インフラ」には、前述の[エンドポイント](#エンドポイント)も含まれ、HF社がルーティングする。
- HFの[モデル](#モデル)の[Deploy]から、HF Inference Providersを選択する。

### ライブラリ

https://huggingface.co/docs

#### モデル（ライブラリ）

- 言語系
  - Transformer（[huggingface/transformers Trainer](DNET_HFTransformersTrainer)）
  - Tokenizers

- 画像系
  - Diffusers

#### 推論

- Pipeline

#### 学習

- Transformer（[huggingface/transformers Trainer](DNET_HFTransformersTrainer)）
- Accelerate
- TRL
  - SFTTrainer（[huggingface/trl SFTTrainer](DNET_HFTRLSFTTrainer)）

- PEFT

#### パラメタ系

- Safetensors
- Bitsandbytes

#### データ

- Datasets

### APIキー

https://huggingface.co/settings/tokens

## 参考

- https://huggingface.co/
- https://ja.wikipedia.org/wiki/Hugging_Face
- LLM系ツール > Hugging Face（[LLM系ツール](DNET_LLMTools)の該当節を参照）

> **移行メモ**
>
> - 元 Wiki の `[[Google Colaboratory]]` はリンク先のページが元 Wiki 側に
>   存在しない（リンク切れ）ため、プレーン・テキストとした。
> - 同名の見出し（「モデル」）が複数あり GitHub Wiki でアンカが衝突するため、
>   括弧で文脈を補って一意にした。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, Hugging Face, LLM, モデル, データセット, Transformers, 推論エンドポイント, Kaggle, Ollama
