# Kubernetesの監視

- 戻る（[Kubernetes](DNET_Kubernetes)）
  - [Kubernetesの構築](DNET_KubernetesSetup)
  - [Kubernetesの運用](DNET_KubernetesOperation)
  - Kubernetesの監視

## 概要

Kubernetesの監視の[ツール](#ツール)と[ポイント](#ポイント)。

## 詳細

### ツール

- TOPコマンドでnodeとpodを監視できる。\
  （Heapsterやmetrics-serverのインストールが必要になる）

- 現在の公式のKubernetesダッシュボードでは、\
  メト​​リックを表示するためにHeapsterが使用されている。

> ※ Heapster は Kubernetes 1.13 で非推奨・廃止され、\
>   現在は metrics-server（および Prometheus 等）が使われる。

### ポイント

- ホストOS上の、\
  ゲストOS上の、\
  コンテナ上の、\
  アプリケーション上の、\
  処理を監視...と言う事で、監視は複雑になる。

- ざっくり言って、nodeとpod、アプリを、\
  メトリック以外のイベントなど含めて監視して、\
  早期に問題を切り分けるみたいなことが出来るようになると良さそう。

## 参考

### ツール（参考リンク）

- 【Kubernetes】Heapsterでkubectl top pods/nodeを利用する - (O+P)ut\
  https://www.mtioutput.com/entry/kube-heapster-topcmd

- Kubernetesで実際のメモリを超える\
  コンテナアプリを動かすと、どうなるか？ - あさのひとりごと\
  https://dr-asa.hatenablog.com/entry/2018/04/10/171807

#### Qiita

- Kubernetesのリソース確認\
  https://qiita.com/dingtianhongjie/items/2708a00c88e7713a8051
- k8sメトリックスのモニタリングとログ分析について調べたメモ\
  https://qiita.com/MahoTakara/items/21090863674368e6aae3

### ポイント（参考リンク）

- Kubernetesで監視を行う際の注意点 - Qiita\
  https://qiita.com/FY0323/items/82eeca93d00cbb4682e7

- 本番環境でのKubernetesの監視 | Sysdig Monitor | Sysdigブログ\
  コンテナ・Kubernetes環境向けセキュリティ・モニタリング プラットフォーム\
  https://www.scsk.jp/sp/sysdig/blog/sysdig_monitor/kubernetes_120.html

> **移行メモ**
>
> - Heapster は Kubernetes 1.13 で廃止されているため、その旨を補足した。
> - 「詳細」と「参考」で「ツール」「ポイント」という同名の見出しが重複し、
>   GitHub Wiki ではアンカが衝突するため、参考側に「（参考リンク）」を補った。

---

Tags: 移行, Kubernetes, 監視, モニタリング, Heapster, metrics-server, kubectl top
