# Azure DSVM / DLVM

- 戻る（[AzureのAI系サービス](MS_AzureAIServices)）
  - Azure DSVM / DLVM
  - [Azure Machine Learning](MS_AzureMachineLearning)
  - [Azure AI インフラストラクチャ](MS_AzureAIInfrastructure)

## 概要

オンプレ環境に精通しているデータサイエンティストが、\
機械学習環境をクラウドに移行するケースなどで有用なサービス。

## 詳細

### DSVM

- Data Science Virtual Machine(DSVM)
- データ・サイエンスに必要なツールが事前にインストール、構成された VM イメージ

### DLVM

- Deep Learning Virtual Machine(DLVM)
- [DSVM](#dsvm)を特別構成し、GPU 搭載した VM イメージ
- ディープラーニング・モデルの学習をより簡単にする。

> **補足（何が入っているか）**: DSVM には、\
> Python（Anaconda）・R・[Jupyter Notebook](MS_AzureNotebook)・\
> PyTorch / TensorFlow・scikit-learn・Visual Studio Code・\
> SQL Server Developer Edition などが**構成済みで入っている**。\
> 「使い慣れたツール一式が入った VM を、必要なときだけ借りる」という位置づけで、\
> 環境構築の手間を省くことが目的である。\
> Windows 版と Ubuntu 版がある。

> **補足（DLVM は DSVM に統合された）**: DLVM は独立したイメージとしては\
> 提供が終了し、**GPU 付き VM サイズで DSVM を起動する**形に一本化された\
> （DSVM のイメージに GPU ドライバと CUDA が含まれる）。\
> また、常時起動の VM ではなく必要時だけ起動したい場合は、\
> [Azure Machine Learning](MS_AzureMachineLearning)の\
> **コンピューティング インスタンス／クラスター**のほうが\
> 現在は一般的な選択肢である。

## 参考

### microsoft.com

#### Microsoft Azure

- Data Science Virtual Machines\
  https://azure.microsoft.com/ja-jp/services/virtual-machines/data-science-virtual-machines/

#### Microsoft Docs

- Data Science Virtual Machine documentation - Azure\
  https://docs.microsoft.com/en-us/azure/machine-learning/data-science-virtual-machine/

> **移行メモ（見出しの重複）**: 元ページでは参考の 2 つの見出しが\
> どちらも「Microsoft Azure」になっていたが、\
> リンク先から後者は「Microsoft Docs」と判断して改めた。

### 本 Wiki 内

- [AzureのAI系サービス](MS_AzureAIServices)
- [Azure Machine Learning](MS_AzureMachineLearning)
- [Azure AI インフラストラクチャ](MS_AzureAIInfrastructure)
- [AzureのNotebook](MS_AzureNotebook)

---

Tags: クラウド, BI/AI, Azure
