# LLMのRAG

- 戻る（[テキスト生成系（Transformer系）](DNET_TextGenerationTransformer) > 開発系、チューニング / 拡張系）
  - [LLMのPE](DNET_LLMPE)
  - LLMのRAG
  - [LLMのFT](DNET_LLMFT)
  - [LLMエージェント](DNET_LLMAgent)

## 概要

- RAG（Retrieval-Augmented Generation）
  - 検索拡張生成と言い、
  - LLMと情報検索を組み合わせた技術。
  - 生成を外部の事実に接地させる（グラウンディング）
  - 情報取得や質問応答の分野で強力。

- 一般的に、RAGパターンには次の手順が組み込まれている。
  - ユーザーが入力した最初のプロンプトに基づいて、グラウンディング データを取得。
  - グラウンディング データを使用してプロンプトを拡張。
  - 言語モデルを使用して、根拠のある応答を生成する。

### 開発方法

#### SaaSの活用

[LangChain、LangFlow](DNET_LangChain)など、複雑なRAGインフラをSaaSにオフロードする場合がある。

#### ローカルRAG

- [LlamaIndex](DNET_LlamaIndex)などのライブラリや [NoSQL](DNET_NoSQL)を使用する。
- NoSQL には、古くは [Elasticsearch](DNET_Elasticsearch)などを使用していたが、
- ベクトル検索（[VDB](#vdb)）だけでなく、グラフ検索に対応した新しいものが出てきている。

### 機能・コンポーネント

#### チャンク（Chunk）

- Chunkは、大量のデータを小さなSegment（Chunk）に分割する。
- このプロセスにより、特定の情報を検索し易くなる。
- 各Chunkは、独立して検索可能な単位となる。

#### 埋め込み（Embedding）

- Embeddingは、テキストデータを数値ベクトルに変換するプロセス。
- ベクトル化により、テキストデータの意味的な類似性の計算が容易になる。
- ベクトル検索のRAGでは、EmbeddingベースのRetrievalで、\
  最も関連性の高い[Chunk](#チャンクchunk)を特定する。

#### 検索（Retrieval）

- Retrievalでは、Queryに対して関連性の高い情報をDBから取得する。
- 具体的には、プロンプトに対して最も関連性の高い[Chunk](#チャンクchunk)を検索で見つけ出す。

#### 拡張（Augmented）

ユーザ入力＋取得した情報を統合して拡張。

#### 生成（Generation）

生成部分では、統合情報を入力し、LLMがユーザーに回答を提供する。

### プロセス

1. 知識情報の分割：ユーザーが知識情報を入力
2. 知識情報の埋め込み：[Embedding](#埋め込みembedding)で知識情報を埋め込みベクトルに変換
3. 質問の入力（Query Input）：ユーザーが質問を入力
4. 質問の埋め込み（Query Embedding）：Embeddingで質問を埋め込みベクトルに変換
5. 情報の検索（Information Retrieval）：\
   質問の埋め込みベクトルを使用して、DB内の関連Chunkを検索
6. 情報の生成（Information Generation）：\
   検索されたChunkを基にプロンプトを生成し、LLMが生成されたプロンプトを元に回答を生成
7. 回答の提供（Answer Delivery）：最終的にユーザーに回答を提供

### キーワード

- 埋め込みベクトル（Embedding Vector）\
  [Embedding](#埋め込みembedding)で、テキストをベクトルに変換した表現方法。

- 類似性計算（Similarity Calculation）\
  埋め込みベクトル間の類似性を内積、距離などで計算するプロセス。

## 詳細

RAGの拡張手法について

### 手法

代表的な手法

#### Chunk拡張

- 非常に単純な手法で、検索でヒットしたChunkの前後のChunkもコンテキストに含めてLLMに渡すという方法
- Chunkサイズを大きくする場合と効果は似ているが、\
  Chunkサイズを大きくすると、検索精度が落ちる問題があった。

#### Re-Rank

- 検索で得たChunkに対して、クエリとの類似度が高い順に並び変え再度ランク付けをする手法
- Chunkを得るための検索はベクトルの内積計算にして、Re-RankでTransformerやLLMを使用する。
- これにより、高コストの処理を減らし、消費するリソースを削減できる。

#### RAG-Fusion

- 入力クエリに類似したクエリをLLMにより幾つか生成し、それぞれのクエリの検索結果を統合する方法。
- 類似クエリでも上位に来るChunkは重要なChunkだと言う仮定から、投票制で重要なChunkを取得する。

#### Hybrid-Query

ハイブリッド・サーチ、ハイブリッド検索

- 性質の異なる複数の検索方式（例えばベクトル検索とキーワード検索）を\
  組み合わせて検索精度を向上させる手法
- キーワードベースの検索とベクトル検索を組み合わせたハイブリッド検索で\
  精度が高く出るという結果が報告されている。

- 検索技術

  - キーワード検索\
    「文書の内容に沿った」キーワード検索を実現
    - TF-IDF（[言語処理（AI）](DNET_NLPAI)の該当節を参照）
    - BM25（TF-IDFの進化系）

  - ベクトル検索\
    文の意味ベースの類似性によって検索する。
    - BERT
    - Sentence-Transformers

  - その他の検索（従来型）
    - 非構造化データの全文検索
    - 構造化データの検索（階層構造、テーブル構造）

  - その他の検索（新型）
    - Graph検索（LLMを使用しネットワーク構造のインデックスを構築し検索）
    - ...

#### Sub Query

- 入力クエリが複雑な場合や、複合的な意味を持っている場合に有効な手法
- 入力クエリをSub Queryに分解し、それぞれのSub Queryでのレスポンスを最後に合成して回答する

- 例

  - 入力クエリ

    ```text
    「XとYの意味をそれぞれ教えて」
    ```

  - LLMによって生成されたSub Query

    ```text
    Sub Query1: Xの詳細な定義とその意味は何ですか？
    Sub Query2: Yの詳細な定義とその意味は何ですか？
    ```

  - 最終レスポンス

    ```text
    Sub Query1への回答＋Sub Query2への回答
    ```

#### Multi Step Query

- クエリの分解と段階的な推進により、複数のChunkを取得して回答を洗練させる手法

- 例
  - データソース: 著者に関する質問に答える

  - 入力クエリ: 著者が始めた事業共創プログラムの最初のメンバーには誰が参加しましたか?

  - クエリの分解1:
    - Q：著者はどのような事業共創プログラムを開始しましたか?
    - A：著者は、Y Combinator (YC) という事業共創プログラムを開始しました。

  - クエリの分解2:
    - Q：Y Combinator の事業共創プログラムの最初のメンバーは誰ですか?
    - A：2005 年に開始された Y Combinator の事業共創プログラムの最初のバッチには、\
      次のようなスタートアップ企業が含まれていました。

  - クエリの分解3:
    - Q：なし（これ以上の質問はありません）。
    - A：

  - 最終的な回答:\
    Y Combinator 事業共創プログラムの最初のバッチには、\
    Reddit (Steve Huffman と Alexis Ohanian によって設立)、\
    Loopt、Weebly、Twitch (Justin Kan によって設立) などのスタートアップが含まれていました。

#### HyDE

- Hypothetical Document Embeddingsの略で、\
  LLMに仮の回答を作らせて、その仮の回答をベクトル化して検索に使うという方法。
- 本来はQ＆AでQからA（が書かれているだろうChunk）を当てに行くが、\
  QからLLMで生成したA'を使用してAを当てに行く。
- LLMが「A」についての基礎知識を有しており「A'」を肉付けしたものが「A」になる\
  ようなケースで利用できる可能性がある。

#### Stepback Prompt

- 入力Promptを一段抽象化させたStepback Promptをクエリに用いてChunk検索した結果と合成する。
- Promptに対してピンポイントなChunkがないケースでもStepback Promptで推論が可能になるケースがある。
  - Stepback Promptで定義、歴史、計算式などの「基礎的なChunk」を取得して回答を行う。
  - 入力PromptでChunk検索した結果の「派生のChunk」を使用すると\
    不適切な回答が生成される事がある。

- 例
  - X氏は19XX年のY月〜Z月まで何をしていたか？と言う質問があったとする。
  - X氏に関して、19XX年と言う文字列に該当する経歴の情報が無い場合がある。
  - ステップバック質問でX氏の経歴情報を取得する。\
    ココに 19YY < 19XX < 19ZZ の情報が書かれていれば回答可能。

#### Pandas Dataframe

- PandasのDFをChunkに分割せず、テーブル構造を保持したまま処理する。
- 文字列としてではなくLLM を使用しプロンプトからPandas Pythonコードの回答を得て\
  コレを実行した結果から回答を取得する。
- [LlamaIndex](DNET_LlamaIndex)では[TextToSQL](#texttosql)と共に、構造化データを処理する機能の一部。

#### TextToSQL

- [Pandas Dataframe](#pandas-dataframe)のRDB + SQLバージョン。
- [LlamaIndex](DNET_LlamaIndex)では Pandas Dataframe と共に、構造化データを処理する機能の一部。

### 体系

![体系](DNET_LLMRAG_1.png)

以下は各種、手法の分類

- [Query Translation](#query-translation)
- [Routing](#routing)
- [Query Construction](#query-construction)

- Indexing
  - [Chunking](#indexing---chunking)
  - [Embedding](#indexing---embedding)
  - [Indexing](#indexing---indexing)

- [Retrieval](#retrieval)
- [Generation](#generation)

#### Query Translation

- 適切なChunkを取得できるようにクエリを適切な形式に変換するプロセス
- 手法例：Multi-query（[Hybrid-Query](#hybrid-query)、[Sub Query（Decomposition）](#sub-query)、\
  [Multi Step Query](#multi-step-query)）、[RAG-Fusion](#rag-fusion)、[HyDE](#hyde)、\
  [Stepback Prompt](#stepback-prompt)

#### Routing

- 適切なChunkを取得できるようにデータストアやプロンプト\
  （システム・プロンプト、プロンプト・テンプレート）を選択するプロセス
- 手法例：Logical Routing（データストア）、\
  Semantic Routing（システム・プロンプト、プロンプト・テンプレート）

#### Query Construction

- 適切なChunkを取得できるように[Routing](#routing)の結果で\
  クエリをデータストアに適合した形式に変換するプロセス
- 手法例：[TextToSQL](#texttosql)、TextToCypher（[GraphRAG](#graphrag)）、Self-query Retriever

#### Indexing - Chunking

適切なChunkを取得できるようにIndexingプロセス「のChunkingを」工夫する。

- Fixed Size Chunking
  - 難易度１
  - 文書を固定長でChunking

- Recursive Chunking
  - 難易度２
  - 設定サイズを下回るまで再帰的にChunking
  - 分割は区切り文字的なモノを目安に行う。

- Document Based Chunking
  - 難易度３
  - 文書ごと(MarkdownやPythonプログラムなど)にChunking

- Semantic Chunking
  - 難易度４
  - 文単位で分割・Embeddingをして、次の文との類似度が大きく「異なる」箇所でChunking
  - EmbeddingにはLLMを使用、コサイン類似度を計算し、ClusteringアルゴリズムでChunking

- Agentic Chunking
  - 難易度５
  - LLMで文書から命題を作り、命題内容に応じたChunk作成(Dense Xと同じ)

#### Indexing - Embedding

適切なChunkを取得できるようにIndexingプロセス「のEmbeddingを」工夫する。

- Summary Embedding
  - LLMが元文書を要約し要約でIndexing
  - Index対象：元文書の要約(LLMが要約)
  - Retrieve対象：元文書

- Specialized Embeddings\
  特別なEmbedding方法

  - Fine-tuning Indexing\
    クエリと文書をEmbeddingするモデルをファインチューニング

  - ColBERT Indexing\
    クエリと文書をToken単位でEmbeddingし、両者の最大類似度でスコアリング

#### Indexing - Indexing

適切なChunkを取得できるようにIndexingプロセス「のIndexingを」工夫する。

- Multi-representation Indexing\
  文書をRetrieveしやすい単位・複数形式に変換してIndexing

- Parent Document Indexing
  - 文書(Parent)を文書(Child)に分割
  - Index対象：文書(Child)
  - Retrieve対象：文書(Parent)

- Dense X Indexing\
  LLMが元文書を複数の命題に変換し、これらの命題でIndexing
  - Index対象：元文書の命題(LLMが命題に変換)
  - Retrieve対象：元文書
  - 質問: ピサの斜塔の角度は何ですか？
    - 文章: 1990 年から 2001 年にかけて修復工事が行われる前は、塔は 5.5 度傾いていましたが、\
      現在は[約 3.99 度傾いています。]\
      これは、ピサの斜塔の頂上が中心から水平方向に 3.9 メートル (12 フィート 10 インチ)\
      ずれていることを意味します。
    - 文　: 1990 年から 2001 年にかけて修復工事が行われる前は、塔は 5.5 度傾いていましたが、\
      現在は[約 3.99 度傾いています。]
    - 命題: [ピサの斜塔は現在約 3.99 度傾いています。]

- Hierarchical Indexing\
  再帰的抽象化処理による階層的なツリー構造のIndexing

  - RAPTOR Indexing\
    元文書をEmbedding、Clustering、要約を繰り返しルート要約Embeddingまで作成して検索
    - Index対象：要約文書
    - Retrieve対象：元文書のリーフ

> **移行メモ（正誤）**: 元ページの「Retrireve」は「Retrieve」の誤記のため修正した。

#### Retrieval

- Chunkを検索・取得するRetrievalプロセスを工夫する。
- 手法例：Ranking（[Re-Rank](#re-rank), RankGPT, [RAG-Fusion](#rag-fusion)）、\
  Refinement（CRAG）、Active Retrieval（Self-RAG、RRR）

#### Generation

- RAG内で使用するLLMのGenerationプロセスを工夫する。
- 手法例：Active Retrieval（Self-RAG、RRR）

### Semantic Search

#### 概要

所謂、文書のEmbeddingによるベクトル化と内積による類似度の計算

- Sentence-Transformersなどを用いて文章をベクトル化する。

- 文全体の意味を文脈に基づいてベクトル化するため、
  - 文章間の意味合い的な比較、類似文章検索やクラスタリングなどが可能になる。
  - 短く単純な文なら加法構成性が有効に働くケースもある。

#### 実装

Sentence BERTの論文（＋α）を実装したもの

#### 処理

> **移行メモ**: 元ページでは本文が「...」のまま書きかけになっている。

### GraphRAG

#### 概要

- Graphとは主にノードとエッジから構成されるデータモデル

  - グラフ作成はデータの構造化技術の一つ。
  - ノードはモノ・概念を定義し、エッジはノード間の関係性を表す。
  - SNSのアカウント同士の関係性を表すのに使用されているアレ
  - RDBと違い、複雑なネットワーク構造を比較的容易に表現できる。
  - 次のような用途で使用される「因果関係をモデル化」「相互作用をモデル化」

- 対象のテキストが因果関係、相互作用を含むナレッジの場合、効果が高くなる。

  - ペルソナベースのレコメンデーション
  - ソーシャルネットワーク分析
  - 医療診断と治療提案
  - 法律文書の分析
  - 科学研究分野のデータ分析

- モデルの技法が複数あることに注意\
  目的やデータの性質に応じて最適なモデリング手法を選択することが重要

  - RDF (Resource Description Framework)
    - 知識を「主語 - 述語 - 目的語」のトリプル形式で分解してグラフ化。
    - チャンクからトリプル形式をLLMを使用して抽出する。

  - プロパティグラフ (Property Graph)：SNSの友人関係など
    - 知識のノードとエッジにプロパティ（属性）を付与してグラフ化。
    - チャンクからノードとエッジにプロパティ（属性）をLLMを使用して抽出する。

  - ERモデル (Entity-Relationship Model)：人事データベース
    - 知識をERモデルでグラフ化するプロパティグラフ。
    - チャンクからエンティティ、リレーションをLLMを使用して抽出する。

  - オブジェクトプロパティグラフ (Object Property Graph)
    - 知識をクラス図、オブジェクト図的にグラフ化するプロパティグラフ。
    - ノードやエッジにクラスやインスタンスの概念を導入。

  - タキソノミー (Taxonomy)：動物の分類など
    - 知識を階層的に分解して分類体系を階層構造でグラフ化。

  - フォークソノミー (Folksonomy)：ユーザー生成のメタデータ。
    - 知識をユーザーが付与したタグで非階層的にグラフ化。

  - トピックマップ (Topic Map)：知識管理システム
    - RDFよりも複雑なトピック間の関係性をグラフ化。

> **移行メモ（正誤）**: 元ページの「複座なネットワーク構造」は\
> 「複雑なネットワーク構造」の誤記のため修正した。

#### 実装

- Graph検索ではGraphを使用して検索を行い、ストアにはGraphDBを使用する。
- Vector検索に加えGraph検索の結果を使用する[Hybrid-Query](#hybrid-query)。

#### 処理

- 以下は、[参考](#graphrag-1)の内容からプロセス分解したもの。
- モデリング手法には プロパティグラフ (Property Graph) を使用している。

1. 必要なライブラリをインストール
2. Wikipediaから「サザエさん」についての情報を取得する。
3. Splitterを使用してチャンク分割する。
4. LLMでチャンクからグラフ構造（ノードとエッジ）を抽出・付加する。
5. グラフ構造を抽出・付加したデータをGraphDBにロードする。
6. グラフ構造は、ライブラリやGraphDBのUIでグラフィカル表示できる。
7. [Hybrid-Query](#hybrid-query)機能で全文検索のインデックスを作成する。
8. 質問文章から検索キーになるキーワードをLLMを用いて抽出するチェーンを定義
9. 上記チェーンで得たキーワードで全文検索した結果から\
   Cypherクエリで関連ノードを反復抽出する関数を定義
10. 上記で定義した関数を使用して質問「ワカメのお母さんは誰ですか？」を処理すると、\
    「波平 - PARENT -> 磯野ワカメ」「フネ - PARENT -> 磯野ワカメ」などの結果が得られる。
11. 上記の全文検索＋グラフ検索にベクトル検索も追加し\
    GraphRAGのパイプラインを構成して実行すると良い結果が得られる。

※ 分析：3種のIndexを使用した検索でそれぞれ、\
　どのようなチャンクが取得できているか？の情報が欲しかった。

### [その他のRAG](#その他のrag-1)

## 参考

- 深層学習についてのレポート（LLM編）\
  `https://www.osscons.jp/joho108j0-537/#_537`

### 理論

- RAGをはじめるならここから（仕組みを図解、超入門） #rag - Qiita\
  https://qiita.com/Kahiro/items/56545a93bb99d8bdd8e3
- RAGの精度を上げるために参考にした文献や情報など #rag - Qiita\
  https://qiita.com/oggata/items/0a21f63dbb5156d484de

- RAGの秘密を解き明かす：LLMの能力を最大化する実践ガイド(1) #rag - Qiita\
  https://qiita.com/dennis_wang/items/d40b848a21e4d8239472
- ゼロからはじめるRAG：クラウドに頼らない完全ローカル構築ガイド #AI - Qiita\
  https://qiita.com/dennis_wang/items/04251529a2f4fe12aa31

- RAGの実装戦略まとめ #Python - Qiita\
  https://qiita.com/jw-automation/items/045917be7b558509fdf2
- RAG精度向上のための6つのポイント #LLM - Qiita\
  https://qiita.com/hmkc1220/items/01efb6a669ba262ee514
- RAG入門: 精度改善のための手法28選 #Python - Qiita\
  https://qiita.com/FukuharaYohei/items/0949aaac17f7b0a4c807

#### Semantic Search

- 一般知識（単語を文脈予測アプローチでベクトル化の延長上）\
  （[言語処理（AI）](DNET_NLPAI)の該当節を参照）でOK
- 詳しくは、未調査。

#### GraphRAG

- GraphRAGをわかりやすく解説 #LLM - Qiita\
  https://qiita.com/ksonoda/items/98a6607f31d0bbb237ef

### 実装

- OpenAIのAssistants APIでRAG(検索拡張生成)を実装してみた #Python - Qiita\
  https://qiita.com/nabata/items/db8890da03df1d81997a

- 【令和6年最新版】Azure OpenAI でRAG構築〜各種パラメータと機能についてまとめてみた〜\
  https://zenn.dev/aidemy/articles/cd79fe964ebbff

#### Semantic Search

> **移行メモ**: 元ページでは本文が「...」のまま書きかけになっている。

#### GraphRAG

- GraphRAGをわかりやすく解説 #LLM - Qiita\
  https://qiita.com/ksonoda/items/98a6607f31d0bbb237ef
- GraphRAGを使った生成AIチャットアプリを作ってみた #LLM - Qiita\
  https://qiita.com/ssfujita/items/65a952f299190f4c1e6a
- Local-LLM+Knowledge Graph+RAG, RAG series 2/n｜Pes Cafe\
  https://note.com/pescafe/n/n1759b5f4d41b

#### その他のRAG

2025年度まとめレポート（LLM中心の生成AI編）\
https://1drv.ms/p/c/f9da3f8fc6e5ec67/IQAVMyZA8UM1SZCAKbuiBL8aAQcFH10tFAZEj5Gfh5GY8Og?e=pcmwjD

- Agentic RAG（Static/Dynamic/Web RAG、Multi-step/Self-reflection）
- Semi-static RAG（NotebookLM）
- Context Injection（GitHub Copilot）

### ライブラリ

- [LlamaIndex](DNET_LlamaIndex)
- [NoSQL](#nosql)クライアント

### NoSQL

- [Elasticsearch](DNET_Elasticsearch)\
  言わずと知れた全文検索エンジン

#### VDB

Embeddingされてベクトル化されたチャンクを格納＆検索する。

- プロダクト

  - FAISS (Facebook AI Similarity Search)\
    効率的な近似最近傍検索（ANN）アルゴリズムを実装

  - Chroma
    - Redis上に構築されているため、ベクトルの格納とクエリが非常に高速
    - 水平分散でき、データ量やクエリ量が増加しても処理能力を維持できる。

  - Pinecone\
    キーワード検索とベクトル検索を組み合わせたハイブリッド検索

  - Weaviate\
    一部、[LlamaIndex](DNET_LlamaIndex)の機能を担っているもよう。

  - Milvus
    - C++ で開発、ライセンス：Apache 2.0
    - ANN（近似最近傍探索）アルゴリズムに複数対応（HNSW, IVF, NSG, DiskANN など）。
    - スカラー値（数値・タグ）とのフィルタリング検索も可能。
    - 分散アーキテクチャにより、スケールアウトが可能。

  - Qdrant
    - Rust で実装、ライセンス：Apache 2.0
    - HNSW ベースの ANN アルゴリズムに最適化されており、高速な検索が可能。
    - JSON フォーマットの payload（メタデータ）によるフィルタリング検索が得意。
    - オンメモリ + 永続ストレージのハイブリッド構成。

#### GDB

ノード（エンティティ）とエッジ（関係）が付与されたチャンクを格納＆検索する。

- プロダクト

  - Neo4j
    - 世界で最も普及
    - Property Graph モデル
    - 独自のクエリ言語 Cypher を用いる。
    - 大規模なグラフ分析や推論に強み。

  - ArangoDB
    - マルチモデル：Graph、Document（JSON）、Key-Value の全てを統合。
    - クエリ言語は独自の AQL（ArangoDB Query Language）。
    - グラフDBとしても使えるが、NoSQL文脈でDocument DBとしても強力。

  - Amazon Neptune
    - AWSが提供
    - RDFとProperty Graph 両方に対応。
    - クエリ言語は Gremlin（Property Graph） と SPARQL（RDF）。

---

Tags: 移行, AI, LLM, RAG, 開発基盤
