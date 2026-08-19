# Bing Search API

- 戻る（[Azure](MS_Azure)）

## 概要

[Azure Cognitive Services](MS_AzureCognitiveServices) から移行された。

> **補足（最新化 / 重要）**: **Bing Search API は 2025 年 8 月に提供終了**した。\
> 以下は当時の記録である。
>
> 現在、同種の用途（アプリから Web 検索結果を取得する）には、
>
> - **Grounding with Bing Search**（Azure AI Foundry のエージェント機能）\
>   … LLM の回答を Web 検索で裏付ける用途に限定された形で提供
> - サードパーティの検索 API
>
> が案内されている。\
> 「検索結果を自由に取得して自社サービスに使う」という\
> 従来の使い方は、**LLM のグラウンディング用途に絞られた**という変化がある。

## 詳細

### 機能

#### Bing Web Search

#### Bing Image Search

#### Bing News Search

#### Bing Video Search

#### Bing Entity Search

#### Bing Autosuggest

#### Bing Spell Check

> **補足（原文が見出しのみのため、要点を補う）**: いずれも\
> **Bing の検索インデックスに REST API でアクセスする**もので、\
> 返り値は JSON だった。
>
> | API | 用途 |
> | --- | --- |
> | Web Search | 一般的な Web 検索結果 |
> | Image / Video / News Search | 種類を絞った検索 |
> | **Entity Search** | 検索語が指す**実体**（人物・場所・組織）の情報を返す |
> | **Autosuggest** | 入力補完の候補を返す |
> | **Spell Check** | スペル修正（検索クエリ向けの緩い判定） |
>
> **利用規約が厳しい**のが特徴で、
>
> - 検索結果の**キャッシュ・保存が原則禁止**（表示のみ）、
> - **結果の改変や順序の入れ替えが禁止**、
> - Bing のブランド表示が必要、
>
> といった制約があった。\
> 「検索結果を自社の分析に使う」用途には元々向いていなかった点は、\
> 現在の Grounding with Bing Search でも同様である。

## 参考

### microsoft.com

#### Microsoft Learn

- Bing Search API のドキュメント（提供終了）\
  https://learn.microsoft.com/ja-jp/bing/search-apis/

- Grounding with Bing Search（現行）\
  https://learn.microsoft.com/ja-jp/azure/ai-foundry/agents/how-to/tools/bing-grounding

---

Tags: 移行, インフラストラクチャ, クラウド, Azure
