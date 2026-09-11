# コーディング向けLLM

- [戻る](DNET_TextGenerationTransformer)（の該当節）

## 概要

未記載（元 Wiki も見出しのみ）。

## 詳細

### Leaderboardも見よう

- Leaderboard（[テキスト生成系（Transformer系）](DNET_TextGenerationTransformer)の該当節を参照）

#### Hugging Face BigCode

- https://huggingface.co/bigcode
- https://huggingface.co/spaces/bigcode/bigcodebench-leaderboard

### プロダクト系

#### Claude

Anthropic製、Claude 3.5 Sonnetは、通常の自然言語処理に加え、コード理解・リファクタリング・デバッグ能力が非常に高い。非公開モデルだが対話性能も良い。

#### GPT-4.1

OpenAI製、コーディングに特化したAIモデルでChatGPTからは使用できない。APIからのみ使用できる。

#### GitHub Copilot

- [GitHub Copilot](MS_GitHubCopilot)

OpenAI Codexベース

#### Gemini 1.5 Pro

Google製、コード生成だけでなく、長いコードの一括理解や修正に強み。Google Colab との連携なども強力。

#### DeepSeek-Coder

DeepSeek製、英語と中国語のソースコードに強い。パスコンパイルと自然言語指示の両対応。

#### Code Llama

Meta製OSS、Python、C++、JavaScriptなどに強く、Codex代替として人気。Code Llama 70B は特に性能が高い。

#### StarCoder

Hugging Face + ServiceNow製OSS、多言語（60+）対応。StarCoder2 は Code Llama に迫る精度。

#### WizardCoder

WizardLM製、Instruction tuning によって優れたプログラミング能力を発揮。Code Llama ベース。

#### Phind-CodeLlama/Phind-Solar

Phind製、エンジニア向けの検索＆解説特化。ハルシネーション少なめ。Phind-SolarはSoTA級。

## 参考

未記載（元 Wiki も見出しのみ）。

> **移行メモ**
>
> - 元 Wiki では見出しそのものが他ページ・他ページのアンカへのリンクに
>   なっていた箇所（「Leaderboardも見よう」「GitHub Copilot」）は、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [GitHub Copilot](MS_GitHubCopilot) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 本文の無い見出しは、その旨を明示した。

---

Tags: 移行, コーディング向けLLM, Claude, GPT-4.1, GitHub Copilot, Code Llama, StarCoder, DeepSeek-Coder, BigCode
