# Azure Machine Learningチュートリアル

- 戻る（[Azure Machine Learning](MS_AzureMachineLearning)）
  - Azure Machine Learningチュートリアル
  - [Azure Machine Learningのアルゴリズム・モデル](MS_AzureMachineLearningAlgorithms)
  - [Azure Machine Learningのモデルのデプロイ](MS_AzureMachineLearningDeploy)

## 概要

[Azure Machine Learning](MS_AzureMachineLearning)（AzML）のチュートリアル。

> **補足（3 つの入口）**: 本ページの「学習と推論」は、AzML の\
> **Automated ML（自動）／Designer（GUI）／Notebooks（コード）**という\
> 3 つの入口をそれぞれ試す構成になっている。\
> どれを使っても、後段の「モデルの登録 → デプロイ」は共通である\
> （「[Azure Machine Learningのモデルのデプロイ](MS_AzureMachineLearningDeploy)」の\
> 「開発系の機能別」に「差異があるか？と言うと、無さそう」とあるのはこの意味）。

## 準備

### 契約

#### Azureの契約

[AzureのPoC環境を契約する](MS_AzurePoCContract)

#### AzMLの契約

[Azure Databricksチュートリアル](MS_AzureDatabricksTutorial)と異なり、無料アカウントが利用できるらしい。

### 環境

#### ワークスペース

（[Azure Machine Learning](MS_AzureMachineLearning)のワークスペース）

- 作成開始の方法

  - ポータルで [リソースの作成] > [AI + Machine Learning] > [Machine Learning] の順に選択

- 値を指定

  - ワークスペース名\
    `myazmlws` とか

  - サブスクリプション\
    任意の値

  - リソース グループ\
    `DplRG` とか

  - 場所（リージョン）
    - データ・パイプライン系は「West US 2」辺りが良いかも。
    - リージョン別の Azure 製品 | Microsoft Azure\
      https://azure.microsoft.com/ja-jp/global-infrastructure/services/?products=databricks

  - その他、ストレージ系

    - ストレージ・アカウント\
      新規

    - キー・コンテナー\
      新規

    - Application Insight\
      新規

    - コンテナ・レジストリ\
      新規（なしのままでも OK）
      - `osscjpdevinfraacr`
      - 標準

  - ネットワーク
    - ○：パブリック・エンドポイント
    - プライベート・エンドポイント

  - 詳細\
    既定値

- [作成] ボタンを押下\
  ワークスペースの作成には数分かかる。
  - 「デプロイが完了しました」が表示されたら、
  - [リソースに移動] ボタンを押下する。
  - [スタジオの起動] ボタンを押下する。
  - Azure Machine Learning Studio に移動する。
  - スタジオ起動後、右上の「⚙」メニューから言語の設定が可能。

- 使用量 + クォータ
  - Azure Machine Learning のリソース画面で設定可能
  - [インスタンス](#インスタンス)、[クラスタ](#クラスタ)作成の時、適宜、増やす必要がある。

- エンドポイントの保護\
  パブリック・エンドポイントの場合
  - IP アドレス制限
  - [Azure AD](MS_AzureActiveDirectory)の認証が必要

- IaC 化

  - [PowerShell](MS_PowerShell)で

    - 情報なし。

  - [Azure CLI](MS_AzureCLI)で

    - v1.0 では以下のように作成可能。

      ```text
      >az login
      >az account subscription list --output table
      >az account set --subscription xxxxx
      >az ml workspace create --workspace-name [名称] --resource-group [既存のRG名] --location [場所（リージョン）]
      ```

    - v2.0 では YAML を使用可能になり\
      [Azure Private Endpoint](MS_AzurePrivateEndpoint)を使用するような\
      ケースでの対応が容易になる。

    - 参考\
      ・https://github.com/OpenTouryoProject/DataPipeline/blob/develop/AiBi/AI/AzML/README.md

> **移行メモ（誤字・空節）**: 「データ・**パープライン**系」→\
> 「データ・**パイプライン**系」を修正した。\
> また、本節の末尾にあった空の「参考」項目は内容が無いため落とした。

#### インスタンス

＜Azure Machine Learning Studio から＞

- 作成開始の方法
  - 左メニューから [コンピューティング] に移動し、
  - [コンピューティング インスタンス] タブから [新規] を押下。

- 値を指定

  - コンピューティング名\
    `myazmlcomp` とか

  - 仮想マシンの種類\
    (CPU)　or GPU

  - 仮想マシンのサイズ\
    既定値

  - 詳細 > 設定の構成\
    既定値

- [作成] ボタンを押下\
  コンピューティング インスタンスの作成には数分かかる。

＜スクリプトから＞

- [Azure CLI](MS_AzureCLI)
  - 割愛
  - 参考\
    https://github.com/OpenTouryoProject/DataPipeline/blob/develop/AiBi/AI/AzML/README.md

- [Python](MS_VisualStudioCode)

> **補足（インスタンスとクラスタの違い）**: **コンピューティング インスタンス**は\
> 開発者 1 人が使う常設の VM（Notebook や VS Code の実行環境）で、\
> **止め忘れるとその分課金され続ける**。\
> 一方**コンピューティング クラスタ**はジョブ実行用で、\
> 次項のとおり最小ノード数を 0 にしておけば\
> アイドル時に自動で縮退し、待機中の課金が発生しない。

#### クラスタ

＜Azure Machine Learning Studio から＞

- 作成開始の方法
  - 左メニューから [コンピューティング] に移動し、
  - [コンピューティング クラスタ] タブから [新規] を押下。

- 値を指定

  - 場所\
    [ワークスペース](#ワークスペース)の場所

  - バーチャル マシン層\
    (専用)　or 低優先度

  - 仮想マシンの種類\
    (CPU)　or GPU

  - 仮想マシンのサイズ\
    既定値

  - 設定の構成

    - コンピューティング名\
      `myazmlclst` とか

    - ノード数\
      ・最小：0\
      ・最大：1（クォータによって可変）

    - スケール ダウンする前のアイドル時間 (秒)\
      既定値（120 秒）

- [作成] ボタンを押下\
  コンピューティング クラスタの作成には数分かかる。

＜スクリプトから＞

- [Azure CLI](MS_AzureCLI)
  - 割愛
  - 参考\
    https://github.com/OpenTouryoProject/DataPipeline/blob/develop/AiBi/AI/AzML/README.md

- [Python](MS_VisualStudioCode)

## 学習と推論

### Automated ML（自動機械学習）で、

（[Azure Machine Learning](MS_AzureMachineLearning)の Automated ML）

#### タイタニック生存者予測

https://aka.ms/titanic0611

をデータセットとして使用。

- データセット

  - 作成開始の方法
    - 左メニューから [データセット] に移動し [データセットの作成] を押下。
    - [ローカル ファイルから] を選択して、以下の手順でアップロード

  - 値を指定

    - 基本情報\
      ・名前：`Titanic.csv`\
      ・データセットの種類：表形式\
      ・説明：任意の文字列\
      ・[次へ] ボタンを押下

    - データストアとファイルの選択\
      ・[参照] -> [ファイルの参照] でアップロード\
      ・[次へ] ボタンを押下

    - 設定とプレビュー\
      ・設定とプレビューを確認\
      ・必要に応じて設定を修正\
      ・[次へ] ボタンを押下

    - スキーマ\
      ・スキーマを確認\
      ・必要に応じてスキーマを修正\
      　・スキーマの変更\
      　・列の論理削除\
      ・[次へ] ボタンを押下

    - 詳細の確認\
      ・詳細を確認\
      ・[作成] ボタンを押下

- 学習と推論

  - 作成開始の方法
    - 左メニューから [自動 ML] に移動し [新しい自動 ML の実行] を押下。
    - 以下の手順で [新しい自動 ML の実行] を作成。

  - 値を指定

    - データセットの選択\
      ・データセットを選択\
      ・[次へ] ボタンを押下

    - 実行の構成\
      ・実験名 -> 新規作成 -> 新しい実験名：`Titanic-AutoML`\
      ・ターゲット列：`Survived (Integer)`\
      ・コンピューティングの種類を選択：コンピューティング クラスタ\
      ・Azure ML コンピューティング XXX を選択する：[myazmlclst](#クラスタ)\
      ・[次へ] ボタンを押下

    - タスクと設定の選択\
      ・タスクと設定の選択：(分類)、回帰、時系列の予測\
      ・追加の構成設定を表示する -> 終了条件 -> トレーニング ジョブ時間 (時間単位)：0.5\
      ・特徴量化設定の表示 -> 手動での特徴量の設定（除外、型指定、補完方法）

    - [オプション] 検証とテスト\
      ・検証の種類：既定値\
      ・[終了] ボタンを押下

  - 実験の実行画面に飛ぶ。

- 評価とデプロイ
  - 左メニューから [実験] に移動し、
  - 実験名 -> 実験 ID から実験を表示する。

  - 評価

    - [詳細] タブ

    - [データ ガードレール] タブ\
      どんな条件でクロスバリデーションや欠損値の補完が実行されたか？

    - [モデル] タブ\
      テストされたすべてのモデルの比較、モデルのダウンロード\
      ・特定のアルゴリズムをクリック：各種メトリクスの確認\
      ・...

    - [出力とログ] タブ
    - [子の実行] タブ
    - [スナップショット] タブ

  - デプロイ
    - [モデル] タブを選択
    - モデル（アルゴリズム名）を選択
    - [デプロイ] ボタンを押下\
      ・Web サービスへの配置\
      ・色々入力\
      　・名前：`mytitanicautoml`\
      　・推論クラスタ（[AKS](MS_AKS)）は\
      　　高価そうなので[インスタンス](#インスタンス)を選択\
      　・念の為、認証は有効にしておく。\
      　・[デプロイ] ボタンを押下
    - [ダウンロード] ボタンでダウンロードも。

- WebAPI で推論を実行
  - 左メニューから [エンドポイント] に移動、
  - エンドポイント名をクリックし [使用] タブに移動、
  - ココから Python のコードをコピペする。
  - [Notebooks の Hello world](#hello-world)の要領で実行する。

> **移行メモ（誤字）**: 「欠損値の**保管**」→「欠損値の**補完**」を修正した。

> **補足（推論先に ACI が選ばれている）**: 「推論クラスタ（AKS）は高価そうなので\
> インスタンスを選択」とあるが、ここで選ばれているのは\
> コンピューティング インスタンスではなく\
> **[ACI](MS_AzureContainerInstances)（Azure Container Instances）**である。\
> AzML のデプロイ先としては、\
> ACI が検証用、AKS が本番用という使い分けになる\
> （「[Azure Machine Learningのモデルのデプロイ](MS_AzureMachineLearningDeploy)」を参照）。

#### 定期預金申込予測

- https://learn.microsoft.com/ja-jp/azure/machine-learning/tutorial-first-experiment-automated-ml
- https://automlsamplenotebookdata.blob.core.windows.net/automl-sample-notebook-data/bankmarketing_train.csv

#### 自転車シェアリング需要予測

- https://learn.microsoft.com/ja-jp/azure/machine-learning/tutorial-automated-ml-forecast
- https://github.com/Azure/azureml-examples/blob/main/python-sdk/tutorials/automl-with-azureml/forecasting-bike-share/bike-no.csv

#### 糖尿病データセット

糖尿病データセット（`DNET_DataMiningDataSet.md`）

https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?plugin=attach&pcmd=open&file=diabetes.csv&refer=FrontPage

### Designer（GUI機械学習）で、

（[Azure Machine Learning](MS_AzureMachineLearning)の Designer）

#### 自動車価格の予測

Automobile price prediction サンプルを選択

- プロジェクト・テンプレートの選択

  - 作成開始の方法\
    左メニューから [デザイナー] に移動し [サンプルの表示数を増やす] を押下。

  - Regression - Automobile Price Prediction (Basic) を選択\
    （コレは Azure ML のプロジェクト・テンプレートのようなモノか？）

    > グラフ概要：https://github.com/Azure/MachineLearningDesigner/blob/master/articles/samples/regression-automobile-price-prediction-basic.md

- データセット

  - パイプラインの編集
    - 学習データを [視覚化（データを表示する）] から確認
    - 必要なら、データセットの差し替えが可能。\
      （[登録済み Datasets](#タイタニック生存者予測)から追加＆差替）

- 学習と推論

  - パイプラインの編集
    - パイプラインを確認（特徴量選択 -> 欠損値の補完 -> データ分割）
    - 学習のアルゴリズムを確認（線形回帰のアルゴリズム）

  - コンピューティング環境の設定\
    ・「⚙」メニューからコンピューティング環境の設定が可能。\
    ・既定のコンピューティング先\
    　・コンピューティングの種類を選択：コンピューティング クラスタ\
    　・Azure ML コンピューティング XXX を選択する：[myazmlclst](#クラスタ)

  - [送信] ボタンを押下\
    ・実験名 -> 新規作成 -> 新しい実験名：`APP-Designer`\
    ・[送信] ボタンを押下\
    ・グラフが順次実行されて行く。

- 評価とデプロイ
  - 左メニューから [実験] に移動し、
  - 実験名 -> 実験 ID から実験を表示する。

  - 評価
    - [グラフ] タブ
    - [手順] タブ
    - [出力とログ] タブ
    - [メトリック] タブ
    - [画像] タブ
    - [スナップショット] タブ
    - [説明] タブ
    - [公平性] タブ

  - デプロイ
    - [公開] ボタンを押下

> **移行メモ（誤字）**: 「[出力とロ**ク**] タブ」→「[出力とロ**グ**] タブ」を修正した。

### Notebooks（コーディング環境）で、

（[Azure Machine Learning](MS_AzureMachineLearning)の Notebooks）

- プロジェクト・テンプレートの準備

  - 作成開始の方法\
    左メニューから [Notebooks] に移動、

  - [ファイル] タブから [Samples] フォルダを作成
  - [サンプル] タブからサンプルをクローン
    - [Python](MS_VisualStudioCode)のバージョン毎にフォルダが在る。
    - src にルート（x.xx.x）フォルダを選択してクローンする。
    - dst に作成した [Samples] フォルダを選択する。

#### Hello world

- [ファイル] タブのフォルダから [新しいファイルの作成] を選択
  - ファイル名：`helloworld.ipynb`
  - ファイルの種類：ノートブック (*.ipynb)
  - [作成] ボタンを押下

- 実装

  - Jupyter Notebook ライクな IDE I/F が開く。\
    （[AzureのNotebook](MS_AzureNotebook)を参照）

  - メニューのエディターから他の IDE I/F を選択可能。

    - Jupyter Notebook

    - JupyterLab（`DNET_JupyterLab.md`）

    - [VS Code](#vs-code)

  - 以下の実装を行う。

    ```python
    print('Hello World')
    ```

- 実行
  - コンピューティング：[myazmlcomp](#インスタンス)
  - セルの左の [実行] ボタンを押下して実行する。

#### VS Code

- [Python for Visual Studio Code](MS_PythonForVSCode)にあるように設定する。
- Azure ML から VS Code を起動すると Azure ML と接続した VS Code のウィンドウが起動
- クローンなどの操作は、ターミナルのウィンドウから行う事もできる。

#### Python、scikit-learn

プロジェクト・テンプレートの選択

- Jupyter から Terminal を開き、以下をクローンし、

  > https://github.com/yomaki/azure-ml-python-handson

- module2 に移動して、順次、進めて行く。
  - データセット
  - 学習

- module3 に移動して、順次、進めて行く。
  - デプロイ
  - 推論

## 構築系

### 権限

[カスタム ロール](MS_RBAC)を割り当てる。

> **移行メモ（未記述）**: 元ページは本節の本文が\
> 見出し（「...」）のみで書かれていなかった。\
> 参考のリンク先を参照のこと。\
> 著者による本文が加筆された場合は置き換えること。

#### 権限の参考

- ワークスペースでロールを管理する\
  https://docs.microsoft.com/ja-jp/azure/machine-learning/how-to-assign-roles

### VNET

- VNET テクノロジーでセキュリティ保護することができる。
- 複数のサービスが関連しているため、その構成は少し複雑。

> **移行メモ（未記述）**: 本節も本文が「...」のみだった。\
> 「複数のサービスが関連している」というのは、AzML の\
> ワークスペースがストレージ アカウント・キー コンテナー・\
> コンテナー レジストリ・Application Insights に依存しており、\
> **それらすべてを VNET 側に閉じる必要がある**ことを指す。\
> 参考のリンク先が詳しい。

#### VNETの参考

- Azure Machine LearningのVNETデプロイと\
  MLFlowによるDatabricksのトラッキング\
  https://qiita.com/whata/items/f2483e4759e077848de4

- Azure Machine Learning の Private Link 対応\
  https://zenn.dev/keonabut/articles/ad61e4d1da7ceb90862a

- 仮想ネットワーク (Vnet) 上で Azure Machine Learning を\
  使用する方法について | Japan Machine Learning Support Blog\
  https://jpmlblog.github.io/blog/2020/10/28/AML-use-behind-vnet/

- machine-learning-best-practices/architecture.md\
  at main · Azure/machine-learning-best-practices · GitHub\
  https://github.com/Azure/machine-learning-best-practices/blob/main/technical/architecture.md

## 参考

### Qiita

- 機械学習(AI)初学者のファーストステップ\
  https://qiita.com/tetsu831018/items/433a3b62d81a89580eaa

- Azure Machine Learningのいろは\
  https://qiita.com/gnbrganchan/items/43e6c44754cb83220db5

#### AutoML の参考

- Azure Machine Learning で AutoML 使って\
  モデル構築 → デプロイまでのハンズオン\
  https://qiita.com/Catetin0310/items/e8e86997bd96e0144ced

#### Designer の参考

...

#### Notebooks の参考

- Azure ML Python SDK を使う
  - １：データセットをインプットとして使う - その１\
    https://qiita.com/notanaha/items/89fd11fff8eb3fead176
  - ２：データセットをインプットとして使う - その２\
    https://qiita.com/notanaha/items/30d57590c92b03bc953c
  - ３：アウトプットを Blob ストレージに書きだす - その１\
    https://qiita.com/notanaha/items/d22ba02b9cc903d281b6
  - ４：アウトプットを Blob ストレージに書きだす - その２\
    https://qiita.com/notanaha/items/655290670a83f2a00fdc
  - ５：パイプラインの基本\
    https://qiita.com/notanaha/items/6d86631a5dd9956ed011

#### デプロイの参考

- Azure Machine Learningからの機械学習モデルのデプロイ(Local/ACI/AKS)\
  https://qiita.com/ryokita/items/a65063482cf6367071c4

- Azure Machine Learning で自作モデルをデプロイする\
  https://qiita.com/ko10/items/2e702e6b1a1f1e60cc05

- AzureMLで機械学習/推論を実行する\
  （データ登録、コンピューティングクラスタでの学習、AKSへのデプロイ）\
  https://qiita.com/eisai-bs/items/b68526a8a9e0d05ad702

### YouTube

#### Tech Briefing: Azure Machine Learning

（[Azure Machine Learning](MS_AzureMachineLearning)を参照）

（AutoML & Designer 概要）

#### Azure Machine Learning ハンズオンシリーズ

https://www.youtube.com/playlist?list=PLzmfTuDFwtKEH_W9--AtsD4kwNSPEChPO

- 基礎編\
  https://www.youtube.com/watch?v=phbcUrWNJy8

  - Module
    - #1  環境構築
    - #2  studio での基本機能の確認

  - Resources\
    https://speakerdeck.com/konabuta/azure-machine-learning-hanzuonsirizu-ji-chu-bian-zi-liao

- Python による機械学習入門\
  https://www.youtube.com/watch?v=VVu7lnE057E

  - Module
    - #1 Visual Studio Code 入門
    - #2 Python と scikit-learn でのモデル学習とチューニング
    - #3 様々な環境へのデプロイ

  - Resources
    - DOC\
      https://speakerdeck.com/yomaki/azure-machine-learning-hanzuon-python-niyoruji-jie-xue-xi-ru-men
    - Git\
      https://github.com/yomaki/azure-ml-python-handson

- テキスト分類\
  https://www.youtube.com/watch?v=aJhFJ3tRz5Y

  - Module
    - #1 テキスト分類に用いるデータの準備
    - #2 テキスト分類の考え方とテキスト分類モデル
    - #3 モデルトレーニングと推論

  - Resources\
    スライドなし

- 画像分類\
  動画なし（https://dllab.connpass.com/event/217506/）

  - Module
    - #1 画像分類の考え方
    - #2 PyTorch による画像の取扱い
    - #3 Azure ML によるモデルトレーニングとデプロイ

  - Resources\
    スライドなし

- モデル解釈\
  （[Azure Machine Learningのアルゴリズム・モデル](MS_AzureMachineLearningAlgorithms)を参照）

### Microsoft Docs

- Azure Machine Learning CLI のインストールと使用\
  https://docs.microsoft.com/ja-jp/azure/machine-learning/reference-azure-machine-learning-cli

- 仮想ネットワークの分離とプライバシーの概要\
  https://docs.microsoft.com/ja-jp/azure/machine-learning/how-to-network-security-overview

- Azure Machine Learning 内に Azure Databricks\
  と AutoML を含む開発環境をセットアップする\
  https://docs.microsoft.com/ja-jp/azure/machine-learning/how-to-configure-databricks-automl-environment

#### クイックスタート

- ワークスペース リソースを作成する\
  https://docs.microsoft.com/ja-jp/azure/machine-learning/quickstart-create-resources

#### ワークスペースの作成と管理

- ポータルまたは Python SDK を\
  使用してワークスペースを管理する\
  https://docs.microsoft.com/ja-jp/azure/machine-learning/how-to-manage-workspace
- Azure CLI を使用したワークスペースの作成\
  https://docs.microsoft.com/ja-jp/azure/machine-learning/how-to-manage-workspace-cli

#### チュートリアルのドキュメント

- AutoML
  - 分類モデル\
    https://docs.microsoft.com/ja-jp/azure/machine-learning/tutorial-first-experiment-automated-ml
  - 時系列予測モデル（需要予測）\
    https://docs.microsoft.com/ja-jp/azure/machine-learning/tutorial-automated-ml-forecast

- デザイナー

  - 回帰モデル\
    https://docs.microsoft.com/ja-jp/azure/machine-learning/tutorial-designer-automobile-price-train-score

  - 機械学習モデルをデプロイする\
    https://docs.microsoft.com/ja-jp/azure/machine-learning/tutorial-designer-automobile-price-deploy

- Azure Architecture Center

  - Azure 上でリアルタイム レコメンデーション API を構築する\
    https://docs.microsoft.com/ja-jp/azure/architecture/reference-architectures/ai/real-time-recommendation
  - コンテンツ ベースのレコメンデーション システムを構築する\
    https://docs.microsoft.com/ja-jp/azure/architecture/example-scenario/ai/scalable-personalization-with-content-based-recommendation-system
  - 映画のレコメンデーション システムを構築する\
    https://docs.microsoft.com/ja-jp/azure/architecture/example-scenario/ai/movie-recommendations-with-machine-learning

#### デプロイのドキュメント

- スタジオ UI を使用して自動 ML を設定する\
  https://docs.microsoft.com/ja-jp/azure/machine-learning/how-to-use-automated-ml-for-ml-models

- スタジオを使用して、デザイナーでトレーニングされたモデルをデプロイする\
  https://docs.microsoft.com/ja-jp/azure/machine-learning/how-to-deploy-model-designer

### GitHub

#### ハンズオン

- https://github.com/yomaki/azure-ml-python-handson\
  （以下の[dp100](#mslearn-dp100)の一部を翻訳したもの）

#### mslearn-dp100

- https://microsoftlearning.github.io/mslearn-dp100/

#### リポジトリ

- https://github.com/Azure/MachineLearningDesigner
- https://github.com/Azure/MachineLearningNotebooks

### 本 Wiki 内

- [Azure Machine Learning](MS_AzureMachineLearning)
- [Azure Machine Learningのアルゴリズム・モデル](MS_AzureMachineLearningAlgorithms)
- [Azure Machine Learningのモデルのデプロイ](MS_AzureMachineLearningDeploy)
- [AzureのNotebook](MS_AzureNotebook)
- [Azure Databricksチュートリアル](MS_AzureDatabricksTutorial)

---

Tags: クラウド, BI/AI, Azure
