# Kubernetes

- 戻る（[Open PaaS](DNET_OpenPaaS)）
  - [OpenShift](DNET_OpenShift)
  - [Cloud Foundry](DNET_CloudFoundry)
  - Kubernetes

## 概要

- ネットワークインフラなどの自動展開やスケーリングといったコンテナの運用を自動化するための、\
  フリーソフトウェアによって構成されるコンテナ・オーケストレーション・プラットフォーム。

- [Open PaaS](DNET_OpenPaaS)と比較されることが多いが、\
  ジャンルとしては、PaaSではなく、CaaS（新設）らしい。

### 呼称

- クバネティス / クバネテス / クーべネティス
- ギリシャ語で航海長またはパイロットを意味する。
- K8sと略記される。

### 経緯

- 当初、Googleが開発していた。\
  Google の Borg という 15 年にわたるプロジェクトに基づいている。

- オープンソースソフトウェアとして公開したことで、\
  MicrosoftやRed Hatといった多くのIT企業が開発に参加表明。

#### 2014年

Google、Kubernetes発表（6月）

#### 2015年

- 2月\
  OpenShift V3、[Docker](#docker)とKubernetesをコアとすると発表。

- 7月

  - バージョン1.0に達する
  - CNCFが設立され開発主体がこの団体へ移動。

#### 2016年

Swarm（[Docker](DNET_Docker)の該当節を参照） 対 Kubernetesの状態

- 10月\
  Kubernetesが独自コンテナランタイム（[cri-o](#cri-o)）開発を表明

#### 2017年

コンテナ・オーケストレーションのデファクトになった。

- 初頭に、Kubernetesをサポートする\
  Public Cloud は Google Cloud Platformのみだった。

- 2月\
  Microsoft AzureがKubernetesの公式サポートを表明、\
  クラウド業界は次第にKubernetesにシフトするようになった。

  - オラクルやVMwareといった企業もCNCFに参加を表明
  - GoogleやMicrosoftとは競合関係にあるAWSも参加

- 10月に、[Docker](#docker)がKubernetesサポートすることを発表。

#### 2018年

- 1月時点でLinux Foundationの傘下にある\
  CNCFが管理するオープンソースプロジェクトになった。

#### 標準化の動向（概要）

[標準化の動向](#標準化の動向)を参照。

## アーキテクチャ

- ネットワークで接続された複数のLinux上にクラスタを構築することで動作する。
- クラスタは主に複数の[マスター](#マスター) (master) と[ノード](#ノード) (node) から構成される。

  - [マスター](#マスター)がクラスターの管理を行い、
  - 各[ノード](#ノード)上にコンテナがデプロイされる。

- [マスター](#マスター)や[ノード](#ノード)を構成するコンポーネントは下記のようになっている。
- マスターとノードのコンポーネントは同一のマシン上に存在してもよく、\
  最小の構成では1台からなるKubernetesクラスタが構築出来る。

### マスター

制御プレーンとも。

#### kube-apiserver

Kubernetes APIを外部に公開するためのコンポーネント。

#### etcd

Kubernetesクラスタの情報を保存する分散キーバリューストア。

#### kube-scheduler

[ポッド](#ポッド)をどの[ノード](#ノード)に対してデプロイするかを選択するコンポーネント。

#### kube-controller-manager

Kubernetesクラスタの各種[コントローラ](#コントローラ)を実行するコンポーネント。

#### cloud-controller-manager

- Kubernetesとプラットフォームとなっている\
  クラウドプロバイダとの相互作用を担うコンポーネント。
- 各クラウドプロバイダに特化した機能を提供し、パフォーマンスを向上する。

#### その他アドオン

[アドオン](#アドオン)を参照。

### ノード

実行ノードとも。

#### kubelet

- ノード上に常駐し、ノードの生存をクラスタに対して通知する。

- 自身に対する[ポッド](#ポッド)の割り当てが行われたかどうかを監視して

  - ボリュームのマウント、
  - コンテナのダウンロード/デプロイ、
  - ポッドの生存確認

> などを行い、クラスタに通知する機能も担う。

#### kube-proxy

外部やapiserverからのアクセスを、\
ノード上の各[ポッド](#ポッド)に対して転送し、\
ポッドへのアクセスを抽象化するコンポーネント。

### コンテナ・ランタイム

- 実際にコンテナを動作させるバックエンドに利用される。
- 全て [Kubernetes CRI (Container Runtime Interface)](#criacontainer-runtime-interface) 実装

#### Docker

[Docker](DNET_Docker)

#### containerd

[containerd](#containerd-1)

#### CRI-O

[cri-o](#cri-o)

### アドオン

#### DNS

- 環境内の他のDNSサーバ

- 以下のDNSレコードを提供するDNSサーバ

  - 環境内の他のDNSサーバ
  - Kubernetesサービスの

#### ダッシュボード

#### コンテナリソース監視

- supervisord

- kubeletと[Docker](#docker)が正しく動作\
  し続けるように監視及び管理するコンポーネント。

#### クラスターレベルログ

- fluentd
- クラスタレベルでのロギングを補助する。

### コントローラ

[マスター](#マスター)上の[kube-controller-manager](#kube-controller-manager)上で実行される。

#### Deployments

下位要素は、[ReplicaSet](#replicaset)

- CLIを使用したり、yaml や JSON で定義をコントローラに渡したりして展開できる。
- [ポッド](#ポッド)だけでなく[サービス](#サービス)の定義や、各種要素の詳細な設定を定義して一括で適用できる。

#### ReplicaSet

下位要素は、[ポッド](#ポッド)

- 負荷分散や、SLAの維持のためレプリカ数のポッドが利用可能であることを保証する。
- ポッドがどの[ノード](#ノード)で動くかは、[kube-scheduler](#kube-scheduler)によって決定される。

#### DaemonSet

下位要素は、[ポッド](#ポッド)

- [ノード](#ノード)が単一のポッドのコピーを稼働させることを保証する。

- 全ノードや特定のノード群に対してある機能を実行しておきたい場合に使う。

- 具体的な利用シーンとしては、ログ収集のエージェントなどがある。

#### StatefulSet

下位要素は、[ポッド](#ポッド)

- データベースなどステートフルなポッドが必要な場合はStatefulSetを使って展開。

- [Deployment](#deployments)では、全てのポッドで1個のPVをマウントするが、\
  StatefulSetで作成されたポッドは、それぞれ単一のPVをマウントする。

- StatefulSetを使うとストレージやネットワーク名などが保持される。

- データベースなど、データの永続化の用途で利用される。

### ポッド

#### 概要（ポッド）

- いくつかのコンテナをグループ化したもの。
- ポッド単位で作成、開始、停止、削除といった操作を行う。
- １つのコンテナを作成したいときも「コンテナが１つ含まれるポッド」を作成する。

#### 特徴

以下の特徴がある。

- ポッド内のコンテナは、同一ホスト上に配備される。
- ポッド内のコンテナは、仮想NICやプロセステーブルを共有する。\
  → つまり、同じIPを使えたり、互いのプロセスが見えたりする。

  - 各ポッドには固有のIPアドレスがあり、ポートスペース全体を所有している。
  - ポッド内のコンテナはストレージを共有できる。

- ポッドには、ポッドをグループするための1つ以上のラベルを指定できる。

- 一般的には、サーバと、そのサーバと共に実行する補助サービスを含める。

  - Webサーバ
  - APサーバ
  - DBサーバ
  - KVSサーバ

### ボリューム

- 抽象化された[ポッド](#ポッド)と疎結合なリソースで、ポッドに紐づく。
- ポッド内のコンテナがデータを読み書きできるディスク領域。
- 様々な種類が提供されている。

#### 種類や用途

ボリュームには様々な種類や用途がある。

- 一時領域

  - CONFIG

- データ共有

  - 永続領域
  - 高可用性

    - DBの高可用性オプションによるもの
    - [ReplicaSet](#replicaset)によるもの

#### ボリューム・タイプ

- emptyDir

  - [ポッド](#ポッド)用の一時的なディスク領域
  - ポッドが terminate されると削除される。

- hostPath\
  [ノード](#ノード)(ホスト）の任意の領域をマウントできる。

- [PersistentVolume(PV)](#volume)\
  永続化領域として確保されるボリューム。

### サービス

ネットワーク機能を提供するコンポーネント

#### 用途

- [ポッド](#ポッド)に対して通信をルーティングする。
- ポッドに対する通信を維持する（SLA、負荷分散）

#### サービス・タイプ

以下の種類がある。

- Node Port
- Cluster IP
- Load Balancer
- , etc.

※ 詳しくは[Service](#service)。

## リソースで分類

以下に分類される。リソースを定義するYAMLの記述方法の詳細はAPIドキュメントを参照ください。

### Workloads

Kubernetesを構成する基本的なリソース

#### Deployment

[Deployments](#deployments)

#### ReplicaSet（リソース）

[ReplicaSet](#replicaset)

#### Pod

[ポッド](#ポッド)

#### DaemonSet（リソース）

[DaemonSet](#daemonset)

#### StatefulSet（リソース）

[StatefulSet](#statefulset)

#### Job/CronJob

- Job\
  バッチ処理が終わったらPodが(正常)終了。
- CronJob\
  Jobをスケジュール実行する。

### Discovery & LB

基本的なリソースに対して、外部から参照する口を提供するもの

#### Service

- L4のロードバランシングを実現する。
- Serviceは、既定で利用可能。

- 種別\
  以下のような種別がある。

  - Node Port

    - `<Node IP>:<Node Port>` にアクセスを提供する。
    - `<Node IP>` は、マスタのIPで、サービスの全Nodeを公開

  - Cluster IP\
    サービスの特定のNodeを公開（内部通信用）

  - External IP\
    サービスの特定のNodeを公開（外部通信用）

  - Headless\
    DNS ラウンドロビンによる転送先PodのIPアドレス取得

  - Endpoint(selector 指定無し)

#### 負荷分散

- Load balancer

  - L4ロード・バランシングを実現する。
  - Cluster IPに負荷分散機能を加えている。

- Ingress

  - L7ロード・バランシングを実現する。
  - IngressリソースにはIngressコントローラーが必要。

#### Outbound

- External Name

  - 外部のドメイン宛のCNAMEを返す機能を提供する。
  - 例えば、Podから外部のexample.comへアクセスする場合。

- None-Selector\
  外部のサービスに対してロード・バランシング

### Config & Storage

#### Config Map

Key-Valueで構成され、アプリケーションの設定値を管理するリソース。

#### Secret

パスワードなどの機密情報を管理するリソース。

#### Volume

Podのデータを永続化するための仕組み。

- PersistentVolumeClaim (PVC)\
  PodにVolumeや[PersistentVolume (PV)](#cluster)を間接的に指定。

  - PV の要求を行うリソース。
  - PVC は要求された内容(容量、ラベル)から\
    適切な PV を探し、ボリュームを割り当てる。
  - プロビジョニングの方法として以下の2つの方法がある。

    - Static : 予め PV を作成
    - Dynamic : PVC が作成した際に動的に PV を作成

#### Cluster

- [Node](#ノード)

- Namespace\
  分離 / 独立した環境を準備する。

- PersistentVolume (PV)

  - [PersistentVolumeClaim(PVC)](#volume)経由で利用する。
  - accessModes, capacity, storageClassName, volumeMode, etc.を定義

- RBAC (Role Based Access Control)

  - Role
  - ClusterRole
  - RoleBinding
  - ClusterRoleBinding

#### Metadata

- Resource Quota

  - resource.request\
    NamespaceおよびPodに割り当てるリソース量を定義
  - resource.limit\
    NamespaceおよびPodに割り当てるリソースの上限を定義

  - LimitRange\
    最小 / 最大・デフォルト値を定義

    - リソースタイプ\
      Pod / Container / PersistentVolumeClaim
    - マシンリソース\
      CPU / メモリ
    - 設定値\
      最大値 / 最小値 / デフォルト / resource.limitとresource.requestの比率

- QoS Classes\
  マシンリソースを超えたリソースの割当を行う場合、\
  どのPodに優先 / 削除する必要があるかを決定する。

  - Guaranteed\
    CPU/メモリ共にresource.limit/requestが設定＆limit=request
  - Burstable\
    CPU/メモリのいずれかがresource.limit/requestが設定
  - BestEffort\
    上記条件に当てはまらない

- HorizontalPodAutoscaler(HPA)

  - Pod数を増減
  - 動的な水平スケーリングを実現
  - Webサーバなど永続化データを持たないサーバが対象

- VerticalPodAutoscaler(VPA)

  - Podに割り当てるCPU / メモリ量を増減
  - 動的な垂直スケーリングを実現
  - DBサーバなど永続化データを持つサーバが対象

## エコシステム

### kubectl

[kubectl](DNET_Kubectl)

#### kubectlコマンド

[kubectl](DNET_Kubectl)の該当節を参照。

#### kube configファイル

[kubectl](DNET_Kubectl)の該当節を参照。

### サブシステム

#### Compose on Kubernetes

[Compose on Kubernetes](DNET_ComposeOnKubernetes)

[Kompose](#kompose)と同じだが、開発元が別の会社。

#### Kompose

[Kompose](DNET_Kompose)

Docker Compose ファイルを Kubernetes オブジェクトに変換できる。

#### Helm Charts

[Helm Charts](DNET_HelmCharts)

Kubernetes の charts を利用するための簡単なツール

#### Rancher Charts

[Rancher Charts](DNET_RancherCharts)

[Helm](#helm-charts)のウワモノ。

### ツール類

#### 構築ツール類

[Kubernetesの構築](DNET_KubernetesSetup)

#### 運用ツール類

[Kubernetesの運用](DNET_KubernetesOperation)

#### 監視ツール類

[Kubernetesの監視](DNET_KubernetesMonitoring)

## トレンド

### コンテナの標準仕様

[コンテナの標準仕様](DNET_ContainerStandards)

#### CRI（Container Runtime Interface）

[コンテナの標準仕様](DNET_ContainerStandards)の該当節を参照。

→ [コンテナ・ランタイム](#コンテナランタイム)

#### OCI（Open Container Initiative）

[コンテナの標準仕様](DNET_ContainerStandards)の該当節を参照。

#### CSI（Container Storage Interface）

[コンテナの標準仕様](DNET_ContainerStandards)の該当節を参照。

#### CNI（Container Network Interface）

[コンテナの標準仕様](DNET_ContainerStandards)の該当節を参照。

### 標準化の動向

#### 2015年（標準化）

OCI（Open Container Initiative）

- コンテナ・ランタイムとコンテナ・イメージの標準
- 6月にDocker社などの複数の企業によりイニシアチブ（組織）が設立された。

#### 2016年（標準化）

CRI（Container Runtime Interface）

- [Docker](DNET_Docker)以外のコンテナ・ランタイムを組み込み易くするI/F標準。
- 12月にkubeletとコンテナランタイムの通信規格として規定された

#### 2017年（標準化）

- OCI（Open Container Initiative）\
  7月に「OCI v1.0」が策定、以下がリリースされている。

  - コンテナランタイムの標準仕様である「Runtime Specification」
  - コンテナイメージの標準仕様である「Image Format Specification」

- CRI（Container Runtime Interface）

  - 「[cri-o](#cri-o)」も1.0に到達
  - kubeletとコンテナランタイム間のAPIのI/Fも「CRI」準拠のものとなった。

#### 2018年（標準化）

- OCI（Open Container Initiative）\
  4月にはコンテナイメージ配布の標準仕様を策定する、\
  「Distribution Specification」プロジェクトへの着手が発表。

- CSI（Container Storage Interface）\
  11月にコンテナ・オーケストレーション・ツールと\
  ストレージ間のI/Fの標準仕様として、v1.0に到達した。

### Dockerとの関係

昨今、開発寄りなのかも知れない。

- アプリケーションの開発フェーズにおいて[Docker](DNET_Docker)が使われる。
- 今後は、コンテナ・ランタイムの多様化が起きると言われている。

#### containerd

デファクト・スタンダードのコンテナ・ランタイム

- 2016年

  - 6-8月\
    Swarm（[Docker](DNET_Docker)の該当節を参照） と\
    Kubernetesのコンテナ・オーケストレーション・ツールの主導権争い。

  - 10月\
    Kubernetesが独自コンテナランタイム（[cri-o](#cri-o)）開発を表明

  - 12月\
    中立的なコンテナ・ランタイムのため、[Docker](DNET_Docker)からcontainerdが分離された。

#### cri-o

[Docker](DNET_Docker)に依存しない軽量コンテナ・ランタイム

- 2017年

  - 1.0が2017/10/17にリリースされた。
  - ランタイムのみなので、Dockerコマンドのような機能は備えていない。

## 参考

- Kubernetes\
  https://ja.wikipedia.org/wiki/Kubernetes

- GKEを用いたレガシーシステムからのリプレース事例\
  https://lp.google-mkto.com/rs/248-TPC-286/images/Google_Cloud_Kubernetes_Day_Session02.pdf

- Kubernetesのしくみ やさしく学ぶ 内部構造とアーキテクチャー\
  https://www.slideshare.net/ToruMakabe/kubernetes-120907020

### Qiita

- 今さら人に聞けない Kubernetes とは？\
  https://qiita.com/MahoTakara/items/85096f8b2632c802ab22

- 構築関連は [Kubernetesの構築](DNET_KubernetesSetup)の該当節に移動しました。

### Publickey

- Dockerを管理するKubernetesの基本的な動作や仕組みとは？\
  Kubernetesを触ってみた。第20回 PaaS勉強会\
  https://www.publickey1.jp/blog/14/dockerkubernetes_kubernetes20_paas_1.html

- Dockerコンテナ時代の第一章の終わり、そして第二章の展望など\
  https://www.publickey1.jp/blog/17/post_265.html

#### CRI

- Kubernetes、独自のコンテナランタイム「cri-o」開発中。\
  コンテナランタイムのインターフェイスを標準化し、\
  Dockerだけでなくどんなコンテナランタイムでも対応可能に\
  https://www.publickey1.jp/blog/16/kubernetescri-odocker.html

- 「Kubernetesはオープンソースの\
  コンテナオーケストレーションのデファクトになった」と、\
  CoreOSがfleetの開発を終了、代わりにKubernetes採用を発表\
  https://www.publickey1.jp/blog/17/kubernetescoreosfleetkubernetes.html

#### OCI

- Dockerエンジンのコアランタイムが\
  「containerd」として分離、独立したオープンソースプロジェクトに。\
  Docker、AWS、Google、IBM、マイクロソフトらが協力して開発推進へ\
  https://www.publickey1.jp/blog/16/dockercontainerddockerawsgoogleibm.html

- Open Container Initiativeによる\
  コンテナランタイムとコンテナイメージの\
  最初の標準化作業が完了、「OCI v1.0」発表\
  https://www.publickey1.jp/blog/17/open_container_initiativeoci_v10.html

- Kubernetes、Dockerに依存しないKubernetes用の\
  軽量コンテナランタイム「cri-o」正式版1.0リリース\
  https://www.publickey1.jp/blog/17/kubernetesdockerkubernetescri-o10.html

- 事実上の標準コンテナランタイム\
  「containerd」がバージョン1.0に到達\
  https://www.publickey1.jp/blog/17/containerd10.html

- Kubernetes対応コンテナランタイム「containerd 1.1」正式リリース。\
  CRIにネイティブ対応し、Dockerより軽量で高速な動作を実現\
  https://www.publickey1.jp/blog/18/kubernetescontainerd_11cridocker.html

### IT Search+

【連載】Kubernetes入門

- [1]Kubernetesとは\
  https://news.mynavi.jp/itsearch/article/devsoft/4097

- [2]Dockerを触ってみる\
  https://news.mynavi.jp/itsearch/article/devsoft/4208

- [3]Kubernetesを試す（[Kubernetesの構築](DNET_KubernetesSetup)の該当節を参照）

- [4]Kubernetesの4つのリソース - Pod/ReplicaSet/Deployment/Service\
  https://news.mynavi.jp/itsearch/article/devsoft/4358

- Kubernetesのリソースタイプを体系的に学ぶ

  - [5] Workloads\
    https://news.mynavi.jp/itsearch/article/devsoft/4413
  - [6] Discovery & LB\
    https://news.mynavi.jp/itsearch/article/devsoft/4459
  - [7] Config & Storage\
    https://news.mynavi.jp/itsearch/article/devsoft/4516
  - [8] Cluster\
    https://news.mynavi.jp/itsearch/article/devsoft/4611
  - [9] Metadata\
    https://news.mynavi.jp/itsearch/article/devsoft/4665

- [10]Kubernetesのアーキテクチャ\
  https://news.mynavi.jp/itsearch/article/devsoft/4729

- [11]-[13]k8s構築ツールの選択肢（[Kubernetesの構築](DNET_KubernetesSetup)の該当節を参照）

- [14]その他の学習用サービス（[Kubernetesの構築](DNET_KubernetesSetup)の該当節を参照）

- [15]CI/CDにおける潮流 - CIOpsからGitOpsへ\
  https://news.mynavi.jp/itsearch/article/devsoft/5025

- DevOps

  - [16]Jenkins Xを使ってKubernetesでDevOps\
    https://news.mynavi.jp/itsearch/article/devsoft/5079

  - [17]「ArgoCD」を使ってKubernetesでDevOps\
    https://news.mynavi.jp/itsearch/article/devsoft/5154

  - [18]Tektonを使ってKubernetesでDevOps\
    https://news.mynavi.jp/itsearch/article/devsoft/5218

  - [19]Spinnakerを使ってKubernetesでDevOps\
    https://news.mynavi.jp/itsearch/article/devsoft/5311

### Kubernetes

- Kubernetes Documentation\
  https://kubernetes.io/docs/home/

#### Concepts

https://kubernetes.io/docs/concepts/

- Overview
- Cluster Architecture
- Workloads
- Services, Load Balancing, and Networking
- Storage
- Configuration
- Security
- Policies
- Scheduling
- Cluster Administration
- Extending Kubernetes

#### Kubectl

- kubectl CLI\
  https://kubernetes.io/docs/reference/kubectl/

- Kubectl Reference Docs\
  https://kubernetes.io/docs/reference/generated/kubectl/kubectl-commands

#### github.com

- kubernetes/kubernetes:\
  Production-Grade Container Scheduling and Management\
  https://github.com/kubernetes/kubernetes

### マイクロソフト系技術情報 Wiki

#### Docker Desktop for Windows

[Docker Desktop for Windows](MS_DockerDesktopForWindows)

#### Azure Kubernetes Service (AKS)

[Azure Kubernetes Service (AKS)](MS_AKS)

> 移行メモ
>
> - 「リソースで分類」の冒頭「に分類されます。」は主語が欠けていたため
>   「以下に分類される。」と補った。
> - 「マシンリソースを超えたリソースを割当を行う場合」は
>   「マシンリソースを超えたリソースの割当を行う場合」に、
>   「[Kompose]と同じだが、開発元が社」は「開発元が別の会社。」に正した。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   リンクは、移行済みの `MS_DockerDesktopForWindows` / `MS_AKS` に張り替えた。

---

Tags: 移行, Kubernetes, K8s, コンテナ, オーケストレーション, Docker, CRI, OCI
