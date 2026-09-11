# LangGraph

- 戻る（[LLMエージェント](DNET_LLMAgent)、[LangChain](DNET_LangChain)）
  - [OpenAI Agents SDK](DNET_OpenAIAgentsSDK)
  - [CrewAI](DNET_CrewAI)
  - LangGraph
  - [AutoGen](DNET_AutoGen)

## 概要

エージェントを状態機械として厳密に設計

- 開発元 / 主導：LangChain開発チーム
- 難易度：中〜高（状態グラフ設計の理解が必要）
- 強み：再現性のあるエージェント実行
- 弱み：習熟までの学習コストが高い

## 詳細

ループ・分岐・再試行を明示的に定義するHuman-in-the-Loopは暴走を抑止できる。

- エージェントやLLM処理を「状態遷移グラフ」（Node、Edge、State）として定義
- エージェント＝状態機械、「考える」より「遷移する」、再現性・デバッグ性を重視

### 特徴

- コンセプト：[LangChain](DNET_LangChain)の進化形で「状態遷移グラフ」としてエージェントやツールを組み合わせ、LLMアプリを制御可能にする。
- 設計思想：[LangChain](DNET_LangChain)のチェーン型と比べ「状態遷移グラフ」として定義するワークフロー型、状態制御・分岐・並列処理を柔軟に表現。
- 特徴的な機能：LangChain互換 / 状態遷移の可視化・制御 / Retry, ループ, 条件分岐, 並列などを自然に記述可能
- ユースケース：複雑なRAGパイプライン、条件分岐のある業務ワークフロー、マルチステップ処理

### 実装

- [The Complete Agentic AI Engineering Course (2025)](DNET_UdemyAgenticAI)の該当節
- https://github.com/OpenTouryoProject/DxCommon/blob/master/Notebook/path/ed-donner_agents/4_langgraph/

#### インストール

- pipでインストール可能

  ```
  pip install -r ../requirements.txt
  ```

- 正式には公式をご参照。\
  https://docs.langchain.com/oss/python/langgraph/install

  - pip

    ```
    pip install -U langgraph
    pip install -U langchain
    # Requires Python 3.10+
    ```

  - uv

    ```
    uv add langgraph
    uv add langchain
    # Requires Python 3.10+
    ```

#### エージェントの実装例

- [The Complete Agentic AI Engineering Course (2025)](DNET_UdemyAgenticAI)の該当節\
  https://github.com/OpenTouryoProject/DxCommon/blob/master/Notebook/path/ed-donner_agents/4_langgraph/1_lab1_ja.ipynb
  - Graph基本実装はエージェントと言うよりもプロンプトフロー定義に近い。

- [The Complete Agentic AI Engineering Course (2025)](DNET_UdemyAgenticAI)の該当節\
  https://github.com/OpenTouryoProject/DxCommon/blob/master/Notebook/path/ed-donner_agents/4_langgraph/2_lab2_ja.ipynb
  - よりエージェント風にするように、ChatBotノードとToolノード（LangChain）を連携させる。
  - また、MemoryやSqliteで履歴を実装し、LangSmithでモニタリング・ログを追加する。
  - 途中、ReducerがAction毎に更新するStateは、CheckPointでスーパーステップ毎に保存され回復できる旨の解説が有る。

#### ハンズオンのコンセプト

- [The Complete Agentic AI Engineering Course (2025)](DNET_UdemyAgenticAI)の該当節\
  https://github.com/OpenTouryoProject/DxCommon/blob/master/Notebook/path/ed-donner_agents/4_langgraph/3_lab3_ja.ipynb \
  https://github.com/OpenTouryoProject/DxCommon/blob/master/Notebook/path/ed-donner_agents/4_langgraph/4_lab4_ja.ipynb
  - 先ずは、非同期のLangGraphでPlaywrightする。
  - ユーザ入力を補助作業者エージェントがPlaywrightを使用し調査、結果を評価者エージェントが評価しユーザに情報を提供する。

- [The Complete Agentic AI Engineering Course (2025)](DNET_UdemyAgenticAI)の該当節\
  https://github.com/OpenTouryoProject/DxCommon/blob/master/Notebook/path/ed-donner_agents/4_langgraph/5_lab5_ja.ipynb
  - Sidekickアプリに様々なツールを組み込み、より強力なAIエージェントとして機能させる
  - プロンプト、ツール追加、メモリやユーザー識別機能、エージェント権限とタスクの分散

## 参考

- The Complete Agentic AI Engineering Course (2025) - Week4
  （[The Complete Agentic AI Engineering Course (2025)](DNET_UdemyAgenticAI)の該当節を参照）

### 公式

https://www.langchain.com/langgraph

### IT技術系

- 【初心者向け】LangGraphの紹介と基本的な使い方 #初心者 - Qiita\
  https://qiita.com/sakuraia/items/27db3f118e0ee41c54c1

- LangGraphの基本的な使い方\
  https://zenn.dev/pharmax/articles/8796b892eed183

- https://www.google.co.jp/search?q=site%3Adev.classmethod.jp+LangGraph

> **移行メモ**
>
> - 元 Wiki の「戻る」の並びで LangGraph が HTML 実体参照（`&#76;angGraph`）で
>   書かれていたが、PukiWiki のページ内リンク自動生成を避けるための記法と
>   思われるため、通常の文字列に戻した。
> - 「Human-in-theLoop」→「Human-in-the-Loop」に修正した。
> - 本 Wiki（dotnetdevelopmentinfrastructure.osscons.jp）への URL リンクは、
>   移行先のファイル名（予約名）に置き換えた。
>   元 Wiki ではページ内アンカで個別の節を指していたが、
>   GitHub Wiki では再現できないため「該当節」の参照に置き換えた。

---

Tags: 移行, LangGraph, LangChain, LLMエージェント, 状態遷移グラフ, ワークフロー, Human-in-the-Loop
