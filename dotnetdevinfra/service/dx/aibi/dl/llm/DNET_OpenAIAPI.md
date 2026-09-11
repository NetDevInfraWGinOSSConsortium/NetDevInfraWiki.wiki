# OpenAI API

- [戻る](DNET_TextGenerationTransformer) > 開発系（[テキスト生成系（Transformer系）](DNET_TextGenerationTransformer)の該当節を参照）
  - [OpenAI](DNET_OpenAI)
    - OpenAI API
    - Library（[OpenAI](DNET_OpenAI)の該当節を参照）
    - [Agents SDK](DNET_OpenAIAgentsSDK)
  - [Azure OpenAI](MS_AzureOpenAIService)
  - [OSSのLLM](DNET_OSSLLM)
  - [LLM系ツール](DNET_LLMTools)

## 概要

大規模言語モデルを利用できる（Web）APIサービス

## 詳細

### 準備

ログインして「[Billing](#参考)」から課金して、WebAPIキーを取得＆設定
（[WSL2 Ubuntu 24.04 LTS 2025/1/21](DNET_WSL2Ubuntu2404LTS)の該当節を参照）するだけで良い。

### 実行

#### curl

```
curl https://api.openai.com/v1/responses \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $OPENAI_API_KEY" \
  -d '{
    "model": "gpt-4.1",
    "input": "Tell me a three sentence bedtime story about a unicorn."
  }'
```

#### python

```python
from openai import OpenAI

client = OpenAI()

response = client.responses.create(
  model="gpt-4.1",
  input="Tell me a three sentence bedtime story about a unicorn."
)

print(response)
```

## 参考

- https://platform.openai.com
  - Playground\
    https://platform.openai.com/playground/chat
  - Dashboard\
    https://platform.openai.com/chat-completions
  - Docs\
    https://platform.openai.com/docs/overview
  - API reference\
    https://platform.openai.com/docs/api-reference/introduction

  - Settings
    - Billing overview - OpenAI API\
      https://platform.openai.com/settings/organization/billing/overview

- OpenAIのAPIキー取得方法|2024年7月最新版|料金体系や注意事項 #DALLE - Qiita\
  https://qiita.com/kurata04/items/a10bdc44cc0d1e62dad3

> **移行メモ**
>
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [Azure OpenAI](MS_AzureOpenAIService) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, OpenAI API, LLM, WebAPI, curl, Python, 大規模言語モデル
