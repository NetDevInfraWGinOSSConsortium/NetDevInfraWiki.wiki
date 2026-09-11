# Rancher Charts

- 戻る（[Kubernetes](DNET_Kubernetes)）\
  [Kubernetes](DNET_Kubernetes) > [Kubernetesの構築](DNET_KubernetesSetup)
  - [Dockerコンポーズ](DNET_DockerCompose)
  - [Compose on Kubernetes](DNET_ComposeOnKubernetes)
  - [Kompose](DNET_Kompose)
  - [Helm Charts](DNET_HelmCharts)
  - Rancher Charts

## 概要

[Helm Charts](DNET_HelmCharts)に Rancher 固有のメタデータを付加したもの。

- Web GUI から Chart を管理できるようにするには、Rancher Charts形式で Rancher に登録する必要があった。
- 最新バージョンの v2.5 では、素の [Helm Charts](DNET_HelmCharts) でも、Web GUI から管理できるようになっている。

## 詳細

### Rancher

- Rancher Labsが開発主体のコンテナ管理のためのOSS
- Rancher 1.xまでは様々なコンテナオーケストレーションツールにも対応
- Rancher 2.0からはKubernetesに一本化された。
- コンテナオーケストレーションツールとしてのデファクトスタンダードの地位を確立

#### 機能

- Kubernetesクラスタへのアクセス管理
- カタログ（[Helm](DNET_HelmCharts)）による環境全体に渡った環境構成のコード化
- ビルド / デプロイ・フローの定型化など

### Charts

[Helm Charts](DNET_HelmCharts)の Chart に、Rancher 固有のメタデータ（`questions.yaml` 等）を加えた形式。

## 参考

- Rancher Labs - Wikipedia\
  https://en.wikipedia.org/wiki/Rancher_Labs

- Rancherってどんなもの？ | Think IT（シンクイット）\
  https://thinkit.co.jp/article/15816

- 【図解】Rancher（ランチャー）とは？をわかりやすく解説 | カゴヤのサーバー研究室\
  https://www.kagoya.jp/howto/rentalserver/rancher/

- Rancher〜Kubernetesの管理ソフトウェア〜 | OSSでのシステム構築・デージーネット\
  https://www.designet.co.jp/ossinfo/kubernetes/rancher/

- RancherでKubernetes (ACK) を管理しよう - 検証編 -\
  ｜Engineers' Blog｜SBクラウド株式会社 - SBクラウド株式会社\
  https://www.sbcloud.co.jp/entry/2019/06/06/rancher

### IT Search+

- [11]k8s構築ツールの選択肢「Rancher」\
  https://news.mynavi.jp/itsearch/article/devsoft/4782

> **移行メモ**
>
> - 「Charts」の節は見出しだけで本文が無かったため、
>   概要の記述（Helm Charts にメタデータを付加したもの）を一文で補った。
> - 「コンテナオーケストレーションツールとしてのデファクトスタンダード」は、
>   Rancher ではなく Kubernetes を指す文脈であることに留意（原文どおり）。

---

Tags: 移行, Rancher, Rancher Charts, Kubernetes, Helm, コンテナ管理
