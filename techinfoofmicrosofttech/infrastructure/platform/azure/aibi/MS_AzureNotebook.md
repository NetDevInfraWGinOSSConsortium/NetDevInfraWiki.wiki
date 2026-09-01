# AzureのNotebook

- 戻る（[Azure](MS_Azure)）
  - AzureのNotebook
  - [Azure Machine Learning](MS_AzureMachineLearning)
  - [Azure Databricks（のNotebook）](MS_AzureDatabricksNotebook)

## 概要

Notebook ってなに？

- セルのコレクション。

- セルは、

  - コードの実行、
  - 書式設定されたテキストのレンダリング
  - またはグラフィカルな視覚エフェクトの表示

  > のために実行される。

- ...と、コレだけだと理解し難いので、\
  [Jupyter Notebook](#jupyter-notebook)を知っておくと良い。

## 詳細

### Jupyter Notebook

Jupyter Notebook（`DNET_PySpark.md` の Jupyter Notebook の節）

> **移行メモ（リンク先）**: 元ページのリンク先は\
> 開発基盤部会 Wiki（dotnetdevelopmentinfrastructure）の\
> 「PySpark」ページ内のアンカーだった。\
> 当該サイトは未移行のため、予約ファイル名で示している。

> **補足（Jupyter Notebook とは）**: ブラウザ上で\
> **コードのセルと、その実行結果と、説明文（Markdown）を\
> 1 つの文書として並べて扱える**環境。\
> 「試しながら書き、そのまま手順書になる」という性質から、\
> データ分析や機械学習の分野で標準的に使われている。\
> 拡張子は `.ipynb`（JSON 形式）。

### Azure Notebook

#### discon

- 昔あったサービスらしいが、preview から discon になっている。

- discon の理由はよく解らないが、\
  「[Azure Cosmos DB](MS_AzureCosmosDB) の [Jupyter Notebook](#jupyter-notebook)機能による脆弱性」\
  と関係があるかもしれない。

- Azure サービスに個々に実装されている Notebook は存在する。\
  （実体は、夫々で異なる...Jupyter Notebook 風のモノ、Jupyter Notebook の上モノ）
  - [Azure Databricks](#databricks-notebook)
  - [Azure Machine Learning](#azure-ml-notebooks)
  - [Azure Synapse](#azure-synapse-notebooks)
  - [Azure Data Studio](#azure-data-studio-notebooks)
  - その他
    - Azure Cosmos DB
    - Microsoft Sentinel ML

> **補足（Azure Notebooks の終了）**: **Azure Notebooks（Preview）**は\
> **2021 年 10 月に正式に終了**した。\
> 移行先としては、[Azure Machine Learning](MS_AzureMachineLearning) の\
> コンピューティング インスタンス、GitHub Codespaces、\
> Visual Studio Code のノートブック機能などが案内された。\
> 本ページが挙げている「脆弱性との関係」は著者の推測であり、\
> 公式には無償プレビュー サービスの整理として告知されている。

#### 参考（Azure Notebook）

- Azure Notebooks 活用の tips - Qiita\
  https://qiita.com/kozo2/items/cc6444e6bc02374e18ad

- [【python初学者向け】さくっとMicrosoft Azure Notebooks上でpython書いてみた – ナレコムAzureレシピ | AIに強い情報サイト](https://azure-recipe.kc-cloud.jp/2019/05/%E3%80%90python%E5%88%9D%E5%AD%A6%E8%80%85%E5%90%91%E3%81%91%E3%80%91%E3%81%95%E3%81%8F%E3%81%A3%E3%81%A8microsoft-azure-notebooks%E4%B8%8A%E3%81%A7python%E6%9B%B8%E3%81%84%E3%81%A6%E3%81%BF%E3%81%9F/)

### Databricks Notebook

[Azure Databricks](MS_AzureDatabricks)の Notebook

- Azure Databricks のワークスペース環境が Notebook 指向のサービスを提供している。

- サポートされている Databricks ノートブックの形式は、DBC ファイルの種類。

- Notebook でできること。\
  以下のことを行うことができる。
  - 大量のファイルとデータ セットを読み取って処理する
  - データ セットのクエリを実行し、調査して視覚化する
  - データ レイクで検出されたさまざまなデータ セットを結合する
  - 機械学習モデルをトレーニングして評価する
  - データのライブ ストリームを処理する
  - 大規模なグラフ データ セットとソーシャル ネットワークの分析を行う

#### Databricks Notebook の使用

以下の様な利用が可能。

- セルを追加する
- セルを削除する
- セルを切り取る
- 複数のセルまたはすべてのセルを選択する
- 既定の言語
- 混合言語
- ドキュメントを含める
- コマンドのコメント
- セル表示の変更
- 行とコマンドの番号を表示する
- テキストの検索と置換
- オートコンプリート
- SQL の書式設定
- 目次の表示
- ダークモードでのノートブックの表示

#### Databricks Notebook の管理

以下の様な管理が可能。

- ノートブックを作成する
- ノートブックを開く
- ノートブックを削除する
- ノートブック パスのコピー
- ノートブックの名前を変更する
- ノートブックへのアクセスを制御する
- ノートブックの外部形式（インポート・エクスポート）
- ノートブックとクラスター
- ノートブックのスケジュールを設定する
- ノートブックの配布

> **補足（「混合言語」）**: Databricks のノートブックは、\
> セルの先頭に `%python` / `%sql` / `%scala` / `%r` といった\
> **マジック コマンド**を書くことで、\
> 1 つのノートブック内で言語を混在させられる。\
> 「SQL で抽出して Python で加工する」といった使い方ができるのがこれである。

#### 参考（Databricks Notebook）

- Azure Databricks | Microsoft Docs
  - Notebook を使用する\
    https://docs.microsoft.com/ja-jp/azure/databricks/notebooks/notebooks-use
  - ノートブックの管理\
    https://docs.microsoft.com/ja-jp/azure/databricks/notebooks/notebooks-manage

### Azure ML Notebooks

[Azure Machine Learning](MS_AzureMachineLearning)の Notebooks

### Azure Synapse Notebooks

[Azure Synapse](MS_AzureSynapse)の Notebooks

### Azure Data Studio Notebooks

Azure Data Studio の Notebooks

> **補足（Azure Data Studio も終了）**: Azure Data Studio は\
> **2026 年 2 月に提供終了**が告知されており、\
> 後継は Visual Studio Code の **MSSQL 拡張機能**である。

## 参考

- Microsoft のノートブック - Visual Studio\
  https://visualstudio.microsoft.com/ja/vs/features/notebooks-at-microsoft/

### Microsoft Docs

- ノートブック - Azure Databricks\
  https://docs.microsoft.com/ja-jp/azure/databricks/notebooks/

### ナレコムAzureレシピ

- Excel / Azure Notebook / Databricks で同じことをやってみる
  - [#1 【はじめに】](https://azure-recipe.kc-cloud.jp/2019/09/excel-azure-notebook-databricks-01/)
  - [#2 【Excel編】](https://azure-recipe.kc-cloud.jp/2019/09/excel-azure-notebook-databricks-2/)
  - [#3 【Azure Notebook編】](https://azure-recipe.kc-cloud.jp/2019/09/excel-azure-notebooks-databricks-%e3%81%a7%e5%90%8c%e3%81%98%e3%81%93%e3%81%a8%e3%82%92%e3%82%84%e3%81%a3%e3%81%a6%e3%81%bf%e3%82%8b-3-%e3%80%90azure-notebook%e7%b7%a8%e3%80%91/)
  - [#4 【Databricks編】](https://azure-recipe.kc-cloud.jp/2019/09/excel-azure-notebooks-databricks-%e3%81%a7%e5%90%8c%e3%81%98%e3%81%93%e3%81%a8%e3%82%92%e3%82%84%e3%81%a3%e3%81%a6%e3%81%bf%e3%82%8b-4-%e3%80%90databricks%e7%b7%a8%e3%80%91/)

### 本 Wiki 内

- [Azure](MS_Azure)
- [Azure Databricks](MS_AzureDatabricks) / [Azure DatabricksのNotebook](MS_AzureDatabricksNotebook)
- [Azure Machine Learning](MS_AzureMachineLearning)
- [Azure Synapse](MS_AzureSynapse)
- [Azure DSVM / DLVM](MS_AzureDSVM)

---

Tags: クラウド, ビッグデータ, Azure
