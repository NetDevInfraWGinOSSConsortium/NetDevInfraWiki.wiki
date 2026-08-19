# AKSをセキュアに利用するためのテクニカルリファレンス

- 戻る
  - [Azure Kubernetes Service (AKS)](MS_AKS)
  - [Azure Subscriptionの管理@エンプラ](MS_AzureSubscriptionMgmt)
    - [FgCF (Financial-grade Cloud Fundamentals)](MS_FgCF)\
      ・[AppService閉域構成テクニカルリファレンス](MS_AppServiceClosedNetwork)\
      ・AKSをセキュアに利用するためのテクニカルリファレンス

## 概要

- [なんか、公開されていた](#参考)ので聞いてみることにした。

- [クラウド](MS_Cloud)（[Azure](MS_Azure)）の利用、[コンテナ技術](MS_ContainerTechnology)（Docker）を用いた開発、\
  [Open PaaS](MS_AzurePaaS) についての知識が必要になってくるので、内容は、難しいです。

### K8s のポイント

#### 採用

- K8s は難しい。

- 以下の目的にて合致しているか？

  - 可搬性
    - K8s 採用の目的は主に可搬性
    - ただ、可搬性の大部分はコンテナで担保

  - マイクロサービス
    - アーキテクチャを構成し易い。
    - Ingress - Service - Pod 構成

> **補足（この「採用」節の重要性）**: 「K8s 採用の目的は主に可搬性、\
> ただし可搬性の大部分はコンテナで担保」という指摘は鋭い。\
> つまり **「可搬性が欲しい」だけなら K8s は要らない**（コンテナで足りる）。
>
> K8s が本当に必要になるのは、
>
> - **多数のサービスを宣言的に運用したい**（自己修復、ローリング更新）、
> - **サービス間の通信・スケールを細かく制御したい**、
>
> という場合である。それ以外では、\
> [Azure Container Apps](MS_AzureContainerInstances) や\
> [App Service](MS_AzureAppService) の方が運用コストが低い。\
> 本ページ全体が「AKS は難しい」という前提で書かれている点に留意。

#### 基本構成

- 制御プレーン
  - Master API を持っている
  - Kubernetes CLI（kubectl）から操作する。
  - AKS での変更点は[コチラ](#制御プレーン-1)

- 実行ノード
  - VMSS : VM Scale Set
  - Ingress - Service - Pod 構成\
    ※ Ingress - Service の詳細は[コチラ](MS_AzureGatewayAndLB)。

    - Pod\
      ・Docker コンテナ\
      ・1 pod に複数コンテナを配置可能

    - Service\
      ・L4 ロードバランサ\
      ・サービス・メッシュを構成

    - Ingress\
      ・L7 ロードバランサ\
      ・必須ではない（オプショナル）

  - AKS での変更点は[コチラ](#実行ノード-1)

> **補足（最新化）**: **Docker（dockershim）は Kubernetes 1.24 で削除**され、\
> 現在の AKS のコンテナ ランタイムは **containerd** である。\
> ただし、**イメージの形式（OCI）は互換**なので、\
> `docker build` したイメージはそのまま動作する。\
> 「Pod ＝ Docker コンテナ」は\
> 「Pod ＝ OCI コンテナ」と読み替えるとよい。

#### デプロイ方式

- Deployment でラッピングされている。

- Pod を物理ノードに配置する方式

  - ReplicaSet 方式（`DNET_Kubernetes.md`）\
    通常は、空いている物理ノードに均等に割り当てる。

  - DaemonSet 方式（`DNET_Kubernetes.md`）\
    すべての、または特定の物理ノードに 1 つだけ配置する

> **移行メモ（誤字）**: 原文の「DemonSet」は\
> **DaemonSet**（デーモンセット）の誤記と判断し修正した。

#### 名前空間

- `*.yaml` で名前空間を定義すると、
- Kubernetes CLI（kubectl）から指定が必要になる。
- 下位には、[Service](#基本構成)と [Deployment](#デプロイ方式)がある。

#### kube config ファイル

- これは、Master API にアクセスするためのクレデンシャル情報。

- AKS では「[az aks get-credentials](MS_AKS)」によって取得する。\
  「`--admin`」オプションを付与
  - した場合、AKS クラスタ 管理者権限のクレデンシャルを取得
  - しない場合、AKS クラスタ ユーザ権限のクレデンシャルを取得

> ※ K8s の権限については、Kubernetes（`DNET_Kubernetes.md`）を参照。\
> ※ 「`--admin`」オプションを付与するには、Azure RBAC ロールの要件がある。

- 以下の手順でも登場している。
  - [ダッシュボードによる状態確認](#ダッシュボードによる状態確認)
  - [Azure Kubernetes Service (AKS)](MS_AKS)
  - [Docker Desktop for Windows](MS_DockerDesktopForWindows)

- kube config ファイルの一般的な話は Kubernetes（`DNET_Kubernetes.md`）。

> **補足（`--admin` が閉域化の抜け穴になる）**: `--admin` で取得できる\
> クレデンシャルは、**Azure AD の認証を経ずに Master API を操作できる**\
> 「ローカル アカウント」の証明書である。\
> つまり、条件付きアクセスや [PIM](MS_AzureADPIM) を構成しても、\
> これが取得できれば迂回されてしまう。
>
> 現在は **`--disable-local-accounts`** オプションで\
> このローカル アカウント自体を無効化できる。\
> Azure AD 統合（[AKS Master APIにAzAD認証を統合する。](MS_AKSMasterAPIAzAD)）と\
> 併用するのが、閉域構成での定石である。

#### ダッシュボード

ダッシュボードを追加して利用可能

> **補足（最新化）**: **Kubernetes ダッシュボード アドオンは AKS で廃止**された\
> （Kubernetes 1.19+ では非対応）。\
> 現在は次のいずれかを使う。
>
> - **Azure ポータルの「Kubernetes リソース」ビュー**（推奨。RBAC が効く）
> - `kubectl` ＋ [Container Insights](MS_AzureMonitor)
> - 自前でダッシュボードを導入する（ただしトークン管理のリスクを負う）
>
> 以下の「ダッシュボードによる状態確認」は当時の手順の記録である。

### AKS のポイント

AKS : Azure Kubernetes Service

#### 制御プレーン

- 構築不要 ≒ マネージド
- az コマンドで構築可能
- １つのリソース・グループとしてまとめて作成される。
- [ノードプール](MS_AKS)の機能が拡張されている。

#### 実行ノード

- 構築不要 ≒ マネージド
- az コマンドで構築可能
- １つのリソース・グループとしてまとめて作成される。
- [ノードプール](MS_AKS)から実行ノードが割り当てられる。

#### [ACR](MS_AzureContainerRegistry)

#### [MCR](MS_MicrosoftContainerRegistry)

## 詳細

### AKS 概要

#### 内容

- [前述のポイント部分](#概要)の説明

- 基本的に
  - [Azure Cloud Shell](MS_AzureCloudShell) を使用
  - [名前空間](#名前空間)を利用

- [チュートリアル](MS_AKS)の voting-app のエビデンスとほぼ同レベル。

#### kubectl による状態確認

- 一覧取得

```bash
kubectl get <リソース種別> --namespace <名前空間>
```

- 詳細取得

```bash
kubectl describe <リソース種別> <ID> --namespace <名前空間>
```

- 対象削除

```bash
kubectl delete <リソース種別> <ID> --namespace <名前空間>
```

#### ダッシュボードによる状態確認

- 以下のコマンドを使用する。

  - cluster-admin ロールに対して k8s ダッシュボードへのアクセス権限を

    - 付与

```bash
kubectl create clusterrolebinding kubernetes-dashboard -n kube-system --clusterrole=cluster-admin --serviceaccount=kube-system:kubernetes-dashboard
```

    - （削除）

```bash
kubectl delete clusterrolebinding kubernetes-dashboard -n kube-system
```

  - ダッシュボードを開く。

```bash
az aks browse --name $AKS_CLUSTER_NAME --resource-group $RG_AKS
```

- ダッシュボードが起動したら [kube config ファイル](#kube-config-ファイル)のトークンを入力する。

- [プロキシを上げっぱなしにする必要がある](MS_DockerDesktopForWindows)ので、
  - [Azure Cloud Shell](MS_AzureCloudShell) を使用するとブラウザ・ウィンドウを専有する。
  - CTRL+C を実行して停止しないと、再度ダッシュボードを起動できなくなるとか...。

- ココのチュートリアルでは、[名前空間](#名前空間)を使用しているので、\
  ダッシュボード左のペインから[名前空間](#名前空間)を選択して利用する。

- プロキシを停止するときは以下を行う。
  - シェルを使用している場合、CTRL+C を実行して停止する。
  - [Azure Cloud Shell](MS_AzureCloudShell) のウィンドウを閉じてしまった場合など、

```bash
ps -efl | grep 8001
kill <pid>
```

- 参考
  - Web ダッシュボードで AKS クラスターを管理する\
    https://learn.microsoft.com/ja-jp/azure/aks/kubernetes-dashboard

> **補足（セキュリティ上の注意）**: 上記の\
> `clusterrolebinding ... --clusterrole=cluster-admin` は、\
> **ダッシュボードのサービス アカウントにクラスタ全権を与える**設定である。\
> 検証用途に限るべきで、本番クラスタで実施してはならない。\
> 前述のとおり、現在は Azure ポータルの Kubernetes リソース ビューを使う。

#### 基本的トラブルシュート

- Service が起動しない
  - External IP (Public IP) が適切に付与できているかを確認

```bash
kubectl get services --namespace <名前空間>
```

  - サービスの作成が正しく行えたかどうかのログを確認

```bash
kubectl describe services <サービス名> --namespace <名前空間>
```

- Pod が正しく動作しているかを確認したい

  - Pod のログを確認

```bash
kubectl logs <Pod名> --namespace nmssample
```

  - Pod 上でコマンドを実行

```bash
kubectl exec <Pod名> --namespace nmssample ls
```

  - ポート・フォワードして Pod 内部動作を確認\
    例) localhost:8000 → コンテナ上の ポート 80

```bash
kubectl port-forward <Pod名> --namespace nmssample 8000:80
```

- Pod が正しく動作しているのに Service の L4LB 経由でアプリが呼び出せない
  - YAML ファイルの `selector` の記述が正しいかを確認\
    ※ `selector` は記述が間違っていてもエラーを出さない

> **補足（`selector` の落とし穴）**: この指摘は極めて実践的である。\
> Kubernetes の Service は、`selector` のラベルに一致する Pod を探すだけで、\
> **一致する Pod が 0 個でもエラーにならない**（正常に作成される）。\
> 結果として「Service はあるのに応答が返らない」状態になる。
>
> 確認方法は `kubectl get endpoints <サービス名>`。\
> **Endpoints が空なら selector が合っていない**。

#### ツールやライブラリ

- Helm（`DNET_HelmCharts.md`）パッケージマネージャ
  - Pod, Service, Ingress などの構成を一括で行うことができるパッケージマネージャ
  - K8s リソースのインストール / アンインストールを容易化できるのがメリット

- nginx（`DNET_nginx.md`）
  - OSS の軽量 Web サーバで、リバースプロキシとしてよく利用される
  - K8s では、簡易な Ingress として利用されることが多い

- Istio サービス・メッシュ
  - マイクロサービスの共通処理を担うサービス・メッシュの定番
  - 業務用のコンテナ + Istio のコンテナで各 Pod を構成して展開する形で利用

- Prometheus
  - K8s 監視ツールの定番
  - 他の監視ツール（クラスタ基盤の監視ツール）と\
    組み合わせて利用されることが多い

- Grafana
  - グラフィカルなダッシュボードの表示ツールの定番
  - Prometheus などと組み合わせて利用される

- その他
  - Useful Tool for k8s managing and monitoring\
    https://github.com/yoshioterada/k8s-Azure-Container-Service-AKS--on-Azure/blob/master/Kubernetes-Workshop8.md

> **補足（最新化）**: 現在は、これらの多くが **AKS のマネージド アドオン**として\
> 提供されており、自前で構築する必要が薄れている。
>
> | OSS | AKS のマネージド版 |
> | --- | --- |
> | nginx Ingress | **アプリケーション ルーティング アドオン**、Application Gateway Ingress Controller |
> | Istio | **Istio ベースのサービス メッシュ アドオン** |
> | Prometheus | **Azure Monitor マネージド Prometheus** |
> | Grafana | **Azure Managed Grafana** |
>
> マネージド版はバージョン追随とサポートが得られるため、\
> 「セキュアに利用する」という本ページの趣旨からは、\
> **可能な限りマネージド版を選ぶ**のが現在の推奨である。

### 構成のポイント

≒プライベート化のポイント

（動画も 3 時間半と長く、内容も濃いので、\
[Azure](MS_Azure) 側も理解しながらだと、一気通貫に 1 週間位かかる）

#### 物理インフラ構成

- 実際の物理インフラは、

  - K8s\
    [K8s のポイント](#k8s-のポイント)

  - Azure\
    [AKS のポイント](#aks-のポイント)

  > に分かれる。

- フルコンテナ化\
  現時点では難しい。

  - 特に、DB サーバが難しい
  - 監視サーバは基盤外が良いケースが多い。

- Kubernetes CLI（kubectl）か、[Azure CLI](MS_AzureCLI) か。

  - Kubernetes CLI（kubectl）
    - Ingress - Service - Pod 構成
    - ダッシュボード

  - [Azure CLI](MS_AzureCLI)
    - コンテナ・レジストリ
    - マネージド・サービス（PaaS）版の DB
    - その他\
      ・監視サーバ\
      ・機密情報保管庫（Key Vault）

> **補足（この境界が運用設計の分かれ目）**: 「kubectl の世界」と\
> 「Azure CLI の世界」が分かれる、という整理は重要である。
>
> ```
> 【Azure の世界】RBAC / Policy / 診断設定 で統制
>   ├ AKS クラスタそのもの、ノードプール
>   ├ ACR、Key Vault、SQL Database
>   └ VNET、Firewall、Private Endpoint
>          ↕  境界（ここで権限体系が切り替わる）
> 【K8s の世界】K8s RBAC / NetworkPolicy で統制
>   ├ Namespace、Deployment、Service、Ingress
>   └ Secret、ConfigMap
> ```
>
> **2 つの権限体系が並存する**のが AKS の難しさで、\
> [AKS Master APIにAzAD認証を統合する。](MS_AKSMasterAPIAzAD) は\
> この 2 つを橋渡しする話にあたる。

#### ネットワーク構成

- ネットワーク分離

  - CNI 方式（`DNET_ContainerStandards.md`）\
    ≒Pod の IP アドレスの付与の方式

    - kubenet 方式\
      仮想 IP を使用して、NAT 変換する。

    - Azure CNI 方式（**推奨**）\
      Pod の IP に [VNET](MS_AzureVirtualNetwork) の IP が使用されるが、\
      Azure の仮想ノードやサービスを利用可能。

  - 内部設置

    - [VDC](MS_AzureVDC) 内部に配置\
      大量のプライベート IP アドレスを使用してしまう。

    - [VNET](MS_AzureVirtualNetwork) 分離（**推奨**）\
      [Azure Private Link](MS_AzurePrivateLink) でオンプレ接続する。\
      ・すると、プライベート IP アドレスを消費しない。\
      ・また、テスト面の構築などの場合にも便利。\
      ・[VNET](MS_AzureVirtualNetwork) からオンプレに入れないのでセキュア

> **補足（最新化 / CNI の選択肢）**: **kubenet は非推奨**となり、\
> 現在は次の 3 つから選ぶ。
>
> | 方式 | Pod の IP | 特徴 |
> | --- | --- | --- |
> | Azure CNI（従来） | VNET の IP | **ノード数 × 最大 Pod 数**の IP を事前確保。枯渇しやすい |
> | **Azure CNI Overlay**（現在の既定・推奨） | **VNET とは別の CIDR** | VNET の IP を消費しない。大規模でもスケールする |
> | Azure CNI（動的 IP 割り当て） | VNET の IP（別サブネット） | Pod 用サブネットを分けて必要分だけ確保 |
>
> 原文が指摘する「大量のプライベート IP を消費する」問題は、\
> **Azure CNI Overlay** によって解消されている。\
> 新規構築では Overlay を選ぶのが標準。

- [制御プレーン](#基本構成)のプライベート化

  - Master API のプライベート化

    - [プライベート AKS クラスタ](MS_PrivateAKSCluster)という機能を使用して、\
      　Master API を [VNET](MS_AzureVirtualNetwork) に引き込み、\
      　[VNET](MS_AzureVirtualNetwork) からしかアクセスできなくできる。

    - しかし、\
      ・[ノードプール](MS_AKS)を [VNET](MS_AzureVirtualNetwork) 内に配置するという話ではない。\
      　（ただし、デモ（`MS_AKSSecureDemo.md`）では既存の [VNET](MS_AzureVirtualNetwork) に配置している）\
      ・また、ARM API がパブリックなので、\
      　Master API だけプライベートではアンバランス。

  - 既存のアクセス制限機能を使用（**推奨**）

    - ARM API：\
      [AzADによる条件付きアクセス機能を構成する。](MS_AzADConditionalAccess)

    - Master API：\
      [IP アドレスによるアクセス制限機能](MS_PrivateAKSCluster)

> **補足（「Master API だけプライベートではアンバランス」）**: この指摘は本質的である。\
> AKS クラスタは **ARM API 経由でも操作できる**（ノードプールの削除、\
> クレデンシャルの取得など）ため、\
> Master API だけ閉域化しても ARM API が開いていれば意味が薄い。
>
> ```
> ① ARM API（管理操作）        ← 条件付きアクセスで守る
>       │
>       ▼
>    AKS クラスタ
>       ▲
> ② Master API（kubectl 操作）  ← プライベート化 or 承認済み IP で守る
> ```
>
> **両方を塞いで初めて閉域**になる、というのが原文の主張であり、\
> だからこそ「既存のアクセス制限機能（条件付きアクセス）」が推奨されている。

- [ノードプール](MS_AKS)の経路制限

  - 入力経路の制限（Ingress Lockdown）\
    ・[制御プレーン](#基本構成)からノードプール\
    　不要（出力方向で通信するため）\
    ・保守端末からノードプール\
    　・インターネット：[Azure Bastion](MS_AzureBastion)\
    　・オンプレ：[Azure Private Link](MS_AzurePrivateLink)\
    ・エンドユーザーからアプリケーション\
    　コチラは長くなるので、[コチラ](MS_AzureGatewayAndLB)を参照。

  - 出力経路の制限（Egress Lockdown）\
    ・[プロキシ的なモノ](MS_AzureProxy)で制限。\
    　・[基本的に、Azure Firewall を利用する。](MS_AKSOutboundFirewall)\
    　・以下のコマンドでデフォゲ（ELB）を作成しない。

```bash
az aks create ... --outbound-type userDefinedRouting
```

    ・必要な通信は以下。\
    　・Master API\
    　・セキュリティ更新\
    　・[MCR](MS_MicrosoftContainerRegistry)：サービス全体が基本的に安全\
    　・[ACR：ユーザ・テナント毎の制限が必要。](MS_AKSPrivateACR)\
    　・各種サービス（[Azure SQL Database の制限](MS_AzureSQLDatabasePrivate)など）

> **移行メモ（誤記）**: 原文のコマンドは `--outbound-type userDefinedRoutiong` と\
> なっていたが、正しくは **`userDefinedRouting`** であるため修正した。

- 参考
  - [オンプレ延伸](MS_FgCF)環境
  - [OA-LANとAzureのVNETの分離](MS_OALANAndAzureVNet)。

  - Service CIDR、Docker Bridge CIDR
    - Service CIDR
    - Docker Bridge CIDR

  - Docker と Kubernetes の Pod のネットワーキングについてまとめました - baron tech blog\
    https://foobaron.hatenablog.com/entry/k8s-pod-networking

  - Microsoft Learn\
    Azure Kubernetes Service (AKS) のドキュメント
    - 概念 - Azure Kubernetes サービス (AKS) におけるネットワーク\
      https://learn.microsoft.com/ja-jp/azure/aks/concepts-network
    - 操作方法ガイド > ネットワークを構成する\
      https://learn.microsoft.com/ja-jp/azure/aks/

#### 認証・認可

- インフラ
  - Azure ポータル, Azure CLI (ARM API) の認証・認可
    - 既定で、[Azure Active Directory](MS_AzureActiveDirectory) の認証を要する。
    - 追加で、[前述](#ネットワーク構成)の、\
      ・[Azure Active Directory](MS_AzureActiveDirectory) による条件付きアクセス機能を構成する。\
      ・若しくは、IP アドレス制限 / プライベート化を構成する。

  - [制御プレーン](#基本構成)の実行アカウント
    - [SPN 方式](MS_AKSClusterPermissions)
    - [Managed ID 方式](MS_AKSClusterPermissions)

  - コンテナ・レジストリからのイメージ取得権限
    - [ACR](MS_AzureContainerRegistry) 統合 → [コチラ](MS_AKSClusterPermissions)
    - 3RD パーティのコンテナ・レジストリ\
      https://kubernetes.io/docs/tasks/configure-pod-container/pull-image-private-registry/

- 中間（境界線が引き難い）
  - K8s ダッシュボード, Kubernetes CLI（kubectl）
    - 「[az aks get-credentials](MS_AKS)」で [kube config ファイル](#kube-config-ファイル)を取得
    - 必要に応じて、以下の持ち出し対策を行う。\
      ・[Azure Active Directory](MS_AzureActiveDirectory) 認証と統合する。→ [コチラ](MS_AKSMasterAPIAzAD)\
      ・[前述](#ネットワーク構成)の Master API の IP アドレス制限 / プライベート化\
      ※ IP アドレス制限 / プライベート化で十分という説もある。

- アプリ
  - [AKSユーザ・アプリからのリソース・アクセス](MS_AKSResourceAccess)
    - Secret 管理
    - [Managed ID](MS_AzureManagedID)

#### 基盤保守

- AKS の更新
  - AKS 基盤は自動\
    （マネージド・サービス）
    - [制御プレーン](#基本構成)
    - [ノードプール（VMSS）](#基本構成)

  - K8s のバージョンアップは手動\
    （AKS と K8s のバージョンの関係が重要）

- ノードの更新
  - [実行ノード](#基本構成)（Linux ノード、Windows ノード）に対して行う。
  - OS のセキュリティ・アップデート（Ubuntu）は日次で自動更新される。
  - Kured と言う OSS を K8s にインストールすると、再起動をしてくれる。
  - [ノードプール（VMSS）](#基本構成)のローリング・アップデート機能は AKS では非サポート。

- Pod の更新
  - コンテナ・レジストリ内のイメージ
  - イメージ内のアプリ
    - アプリ自体
    - ライブラリ

> ※ 詳細は[コチラ](MS_AKSVersionSupport)

> **補足（最新化）**: 現在は **自動アップグレード チャネル**\
> （`--auto-upgrade-channel`）で K8s 本体のバージョンアップも自動化でき、\
> **計画メンテナンス期間**（Planned Maintenance）で\
> 適用する時間帯を指定できる。\
> ノードの再起動については、\
> Kured の代わりに **ノード OS 自動アップグレード チャネル**\
> （`--node-os-upgrade-channel NodeImage` など）が利用できる。

#### 開発〜デプロイ

- 一般的な DevOps ワークフロー
- 金融系等では「PoC → 開発 → 本番」環境分離（セキュリティ境界）を考慮

> ※ 詳細は[コチラ](MS_AKS)

### 構築デモ（`MS_AKSSecureDemo.md`）

- [構成のポイント](#構成のポイント)を再咀嚼しつつ、デモの内容を理解する感じ。
- [構成のポイント](#構成のポイント)の理解が薄いと、何してるのか解らなくなるｗ。

## 参考

### Microsoft Learn

- 概念 - Azure Kubernetes Service (AKS) におけるセキュリティ\
  https://learn.microsoft.com/ja-jp/azure/aks/concepts-security

#### ベスト プラクティス

- Azure Kubernetes Service (AKS) に関するベスト プラクティス\
  https://learn.microsoft.com/ja-jp/azure/aks/best-practices

  - ネットワークとストレージ
    - ネットワーク リソースのベスト プラクティス\
      https://learn.microsoft.com/ja-jp/azure/aks/operator-best-practices-network
    - ストレージとバックアップに関するベスト プラクティス\
      https://learn.microsoft.com/ja-jp/azure/aks/operator-best-practices-storage

  - マルチテナント
    - クラスター分離に関するベスト プラクティス\
      https://learn.microsoft.com/ja-jp/azure/aks/operator-best-practices-cluster-isolation
    - ID 管理のベスト プラクティス\
      https://learn.microsoft.com/ja-jp/azure/aks/operator-best-practices-identity

  - セキュリティ
    - クラスター セキュリティに関するベスト プラクティス\
      https://learn.microsoft.com/ja-jp/azure/aks/operator-best-practices-cluster-security
    - コンテナー イメージ管理のベスト プラクティス\
      https://learn.microsoft.com/ja-jp/azure/aks/operator-best-practices-container-image-management

  - BCP、BCM
    - AKS での事業継続とディザスター リカバリーに関するベスト プラクティス\
      https://learn.microsoft.com/ja-jp/azure/aks/operator-best-practices-multi-region

  - 開発者向け
    - リソース管理のベストプラクティス\
      https://learn.microsoft.com/ja-jp/azure/aks/developer-best-practices-resource-management
    - ポッド セキュリティのベスト プラクティス\
      https://learn.microsoft.com/ja-jp/azure/aks/developer-best-practices-pod-security

### nakama

- https://twitter.com/nakama00/status/1256070593025196032
  - https://www.facebook.com/nobuyuki.akama.5/posts/2947887578638196

> ※ YouTube で限定公開とあるケド、Facebook で公開なのって、実質「公開」って事で良いんだよね？

#### 技術概要

- YouTube\
  https://www.youtube.com/watch?v=PrE3c1ZvL4s
- video\
  https://nakama.blob.core.windows.net/mskk/2020_04_25_AKS_TechnicalReference_v0.14(video1).zip
- ppt\
  https://nakama.blob.core.windows.net/mskk/2020_04_25_AKS_TechnicalReference_v0.14(ppt).zip

#### 構築の要点

- YouTube\
  https://www.youtube.com/watch?v=PL5MtSVzdI4
- video\
  https://nakama.blob.core.windows.net/mskk/2020_04_25_AKS_TechnicalReference_v0.14(video2).zip

#### リファレンスアーキテクチャ

- YouTube\
  https://www.youtube.com/watch?v=-Mawv15LhQc
- video\
  https://nakama.blob.core.windows.net/mskk/2020_04_25_AKS_TechnicalReference_v0.14(video3).zip

---

Tags: 移行, クラウド, コンテナ, Azure, AKS, IaC, セキュリティ, 通信技術, 認証基盤
