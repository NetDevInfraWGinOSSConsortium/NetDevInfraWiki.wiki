# Helm Charts

- 戻る\
  [Kubernetes](DNET_Kubernetes) > [Kubernetesの構築](DNET_KubernetesSetup)
  - [Dockerコンポーズ](DNET_DockerCompose)
  - [Compose on Kubernetes](DNET_ComposeOnKubernetes)
  - [Kompose](DNET_Kompose)
  - Helm Charts
  - [Rancher Charts](DNET_RancherCharts)

## 概要

- [Helm](#helm)では、[Chart](#charts)という単位でパッケージを管理する。
- 複雑な設定の複数のアプリケーションをワンステップでデプロイする。

## 詳細

### Helm

- [K8s](DNET_Kubernetes)は、Helmというパッケージ・マネージャを使用する。
- [Chart](#charts)をデプロイするには、`helm install` コマンドを使用する。

※ Helmにおけるパッケージとは、ライブラリではなく、\
　 K8s構築に必要なリソース（[Kubernetes](DNET_Kubernetes)の該当節を参照）群をひとまとめにしたもの。

### Charts

#### 概要（Charts）

Chartとは、

- [K8s](DNET_Kubernetes)のマニフェストファイル群(RC, Service, Pod)をパッケージ化したもの。
- 分散アプリケーションを構成する[K8s](DNET_Kubernetes)リソース マニフェストのアーカイブ

#### 構成

- Chart.yaml\
  名前、バージョン、キーワードなどの\
  chart についてのメタデータを含む。

- values.yaml
  - クラスタでリリースを生成するために必要なキーや値を含む。
  - これらの値は、リソースマニフェストで置き換えられる。

- templates ディレクトリ\
  アプリケーションを構成するリソースマニフェストを含むテンプレート
  - Go テンプレート シンタックスを利用したリソース マニフェスト
  - 例えば、パスワードなど、実際の値は、values.yamlから読み込む。

#### Tiller

Chart によってObject をデプロイする Agent。

> ※ Tiller はクラスタ内で高い権限を持つことが問題視され、\
>   Helm 3 では廃止された（クライアントのみの構成になった）。

## 参考

- Helm ChartsをGitHub Pagesで公開する - @int128\
  https://int128.hatenablog.com/entry/2018/03/05/152413
- Kubernetes: パッケージマネージャHelm\
  https://qiita.com/tkusumi/items/12857780d8c8463f9b9c

### Qiita

- helmを使ってKubernetesを楽にする\
  https://qiita.com/Hiroyuki_OSAKI/items/8965ceb6c90bae3bea76

- Helmの概要とChart(チャート)の作り方\
  https://qiita.com/thinksphere/items/5f3e918015cf4e63a0bc

- Helmを触ってみようと思ったらそこまでたどり着かなかった\
  https://qiita.com/s-shirayama/items/1d1e1ef639f129162ba3

### さくらのナレッジ

- 事実上の標準ツールとなっている\
  Kubernetes向けデプロイツール「Helm」入門\
  https://knowledge.sakura.ad.jp/23603/

### IT Search+

- [12]k8s構築ツールの選択肢「Helm」\
  https://news.mynavi.jp/itsearch/article/devsoft/4845

> **移行メモ**
>
> - 「リソース群ひとまとめにしたもの」→「リソース群をひとまとめにしたもの」、
>   「リソースマニフェストで置き換えらる」→「置き換えられる」に修正した。
> - Tiller は Helm 3 で廃止されているため、その旨を補足した。

---

Tags: 移行, Helm, Helm Charts, Kubernetes, パッケージ・マネージャ, Chart, Tiller
