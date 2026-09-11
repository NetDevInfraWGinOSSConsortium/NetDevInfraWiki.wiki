# Open PaaS

- 戻る（[Linux](DNET_Linux)、[Docker](DNET_Docker)、[クラウド](DNET_Cloud)）
  - Open PaaS

## 概要

- オープンソースのPaaS（ないしはCaaS、FaaS）で、\
  ロックインされないためエコシステムが育ち易いので流行っている。

- 2026AI調査：
  - [OpenShift](DNET_OpenShift)はエンプラ向けで残留も「重くて高い」という批判が強まっており、\
    [Cloud Foundry](DNET_CloudFoundry)は事実上の衰退局面に入っている。
  - 一時期はブルーオーシャン的なテクノロジーに見えたが、最終的にはK8sを取り込んだメガクラに侵食された。
  - また、コンテナ代替の [WebAssembly](DNET_WebAssembly)の登場により、\
    今後、更なる競争に晒されて行くものと思われる。

## 詳細

### プロダクト

#### [OpenShift](DNET_OpenShift)

#### [Cloud Foundry](DNET_CloudFoundry)

#### [Kubernetes](DNET_Kubernetes)

#### その他

- PaaS系
  - Heroku
  - 各メガクラウドのPaaS、FaaS

- CaaS系
  - Docker Swarm（[Docker](DNET_Docker)の該当節を参照）
  - Apache Mesos
  - Nomad
  - Rancher
  - 各メガクラウドのCaaS（K8sベースのモノとそうでないモノがある。）

- FaaS系
  - KubernetesもしくはDocker Swarmクラスタ上で利用できる（らしい）。
  - DockerやKubernetesを使ってFaaS環境を構築できる「OpenFaaS」 | さくらのナレッジ\
    https://knowledge.sakura.ad.jp/15941/

### Twelve-Factor App

Open PaaS の目指すトコロかもしれない。

- The Twelve-Factor App （日本語訳）\
  https://12factor.net/ja/

## 参考

- OpenShift vs. Managed Kubernetes Services — stacklogic.io\
  https://stacklogic.io/blog/2018/2/21/openshift-vs-managed-kubernetes-services

### SlideShare

- ひしめき合うOpen PaaSを徹底解剖！ PaaSの今と未来\
  https://www.slideshare.net/jacopen/openpaas-paas

- 『コンテナ疲れ』と戦う、k8s・PaaS・Serverlessの活用法\
  https://www.slideshare.net/jacopen/k8spaasserverless

### Publickey

- クラウドの開発環境と実行環境をオープンにするOpen PaaSの登場\
  https://www.publickey1.jp/blog/12/open_paas.html

- 「DockerはいずれCloud Foundryと競合するだろう」Mirantisが予想するPaaSの激突\
  https://www.publickey1.jp/blog/15/dockercloud_foundrymirantispaas.html

- DockerとKubernatesを核にしたPaaS基盤へと変わるOpenShift V3\
  https://www.publickey1.jp/blog/15/dockerkubernatespaasopenshift_v3.html

### TechTargetジャパン クラウド

- 【徹底比較】2大Open Paas、Cloud FoundryとOpenShiftの強み／弱み\
  http://techtarget.itmedia.co.jp/tt/news/1206/18/news02.html

- オープンソースのPaaSはなぜ注目されるのか　～Open PaaSの魅力と課題\
  http://techtarget.itmedia.co.jp/tt/news/1203/02/news01.html

- 注目のPaaSを一挙に紹介！　～Cloud Foundry、OpenShift、Herokuなど\
  http://techtarget.itmedia.co.jp/tt/news/1203/21/news02.html

---

Tags: 移行, Linux, コンテナ, PaaS, OSS, 開発基盤
