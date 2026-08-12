# Azure Kubernetes Service (AKS)

- 戻る（AzureのPaaS（`MS_AzurePaaS.md`）（CaaS））
  - Azure Kubernetes Service (AKS)
  - Azure Container Instances (ACI)（`MS_AzureContainerInstances.md`）
  - Azure Web App for Containers（`MS_AzureWebAppForContainers.md`）
  - Azure Functions（`MS_AzureFunctions.md`） on Docker
  - Tools: Visual Studio Kubernetes Tools（`MS_VSKubernetesTools.md`）
  - Container Registry: Azure Container Registry（`MS_AzureContainerRegistry.md`） / Microsoft Container Registry（`MS_MicrosoftContainerRegistry.md`）

## 概要

Azure の マネージド Kubernetes(k8s)。

- Azure Kubernetes Service (AKS) は **k8s のノードの利用に対してだけ課金**を行う、\
  Azure のサービス。
- **マスターノードや k8s のバージョン管理、必要なツール類の提供**は\
  全て Azure の機能と統合され Microsoft が管理する。

> **補足（マネージド k8s の価値）**: k8s は「**コントロール プレーンの運用が\
> 最も面倒**」という性質がある。AKS はここを Microsoft が持つ。
>
> | 構成要素 | 自前 k8s | **AKS** |
> | --- | --- | --- |
> | API Server / etcd / スケジューラ | **自分で冗長化・バックアップ・更新** | **Microsoft が管理**（無償） |
> | ワーカー ノード（VM） | 自分 | **自分**（VM 分の課金） |
> | k8s のバージョン アップ | 自分で手順を組む | `az aks upgrade` |
>
> 「無償なのはコントロール プレーンだけ」という点が費用設計の要点になる\
> （SLA を付ける場合は Standard 以上の有償ティアが要る）。

## 詳細

以下、**太字**の見出しはリスタート（再実行）が必要な手順を示す\
（元ページでは朱書きで表現されていた）。

### K8s 基本のアーキテクチャ

Kubernetes（`DNET_Kubernetes.md`：開発基盤部会 Wiki）を参照。

### AKS 追加のアーキテクチャ

Kubernetes のアーキテクチャに追加されたアーキテクチャ。

#### ノードプール

- Azure Virtual Machine Scale Sets (VMSS)
- AKS 基盤の**制御プレーン**側にある\
  （AKSをセキュアに利用するためのテクニカルリファレンス：`MS_AKSSecureReference.md`）。
- **実行ノード**側に払い出すノードのプール。
- ノードプール内のノードは
  - ノードプールに所属する。
  - **異なる VM で構成できる**。

> **補足（ノードプールを分ける理由）**: 1 クラスタに複数のノードプールを\
> 持てることが AKS の実務上の強みになる。
>
> | 分ける観点 | 例 |
> | --- | --- |
> | **OS** | Linux プール + [Windows Server コンテナ](MS_WindowsServerContainer)プール |
> | **スペック** | 通常ワークロード用 + **GPU / メモリ最適化**プール |
> | **役割** | **システム ノードプール**（CoreDNS 等）と ユーザー ノードプール |
> | **課金** | 通常 + **スポット VM**（中断可のバッチ用） |
>
> ノードの割り当ては `nodeSelector` / `taint` と `toleration` で制御する。\
> 本ページの ASP.NET Core の例に出てくる\
> `nodeSelector: "beta.kubernetes.io/os": linux` がその最小形である。

#### コンテナ・レジストリ

AKS のコンテナ・レジストリ（Visual Studio Tools for Docker：`MS_VSToolsForDocker.md`）は、\
**Azure Container Registry (ACR)**（`MS_AzureContainerRegistry.md`）と言う。

### ネットワーク関連の情報

- Azureネットワークの基礎的な情報 → [Azure](MS_Azure) /\
  [Azureの仮想ネットワーク](MS_AzureVirtualNetwork)
- テクニカルリファレンス（ネットワーク構成）（`MS_AKSSecureReference.md`）
- ACR（コンテナ・レジストリ）をプライベート化する。（`MS_AKSPrivateACR.md`）
- Azure SQL Databaseをプライベート化する。（`MS_AzureSQLDatabasePrivate.md`）
- AKSのアウトバウンドをAzure Firewallで制限する。（`MS_AKSOutboundFirewall.md`）
- プライベートAKSクラスタを作成する。（`MS_PrivateAKSCluster.md`）
- ※ OA-LANとAzureのVNETの分離（`MS_OALANAndAzureVNet.md`）

### 認証・認可関連の情報

- テクニカルリファレンス（認証・認可）（`MS_AKSSecureReference.md`）
- [サービス プリンシパル](MS_AzureServicePrincipal)と\
  [Managed ID](MS_AzureManagedIdentity)
- AKSクラスタ作成・操作に必要な権限（`MS_AKSClusterPermissions.md`）
- AzADによる条件付きアクセス機能を構成する。（`MS_AzADConditionalAccess.md`）
- AKS Master APIにAzAD認証を統合する。（`MS_AKSMasterAPIAzAD.md`）
- AKSユーザ・アプリからのリソース・アクセス（`MS_AKSResourceAccess.md`）

> **移行メモ（最新化：サービス プリンシパルより Managed ID）**: 本ページの\
> チュートリアルは `--service-principal` / `--client-secret` で\
> クラスタを作成しているが、**現在の既定は\
> [マネージド ID](MS_AzureManagedIdentity)** である\
> （`az aks create` は指定しなければマネージド ID を使う）。
>
> | | サービス プリンシパル | **マネージド ID** |
> | --- | --- | --- |
> | シークレット | **自分で管理・失効対応が必要** | **不要**（Azure が管理） |
> | 期限切れ | **1 年で切れて事故になる**（既定） | 無し |
> | ACR（`MS_AzureContainerRegistry.md`） 連携 | `role assignment` を自分で | `--attach-acr` で自動 |
>
> 本ページで「パスワードをメモしておかないと再利用が不可能」と\
> 書かれている手間そのものが、マネージド ID では発生しない。\
> 新規に組むなら**マネージド ID 一択**である\
> （[Azureのストレージ](MS_AzureStorage)や[Key Vault](MS_AzureKeyVault)と同じ判断）。

### その他の情報

#### 基盤保守

- テクニカルリファレンス（基盤保守）（`MS_AKSSecureReference.md`）
- AKSのバージョン、サポート、基盤保守について。（`MS_AKSVersionSupport.md`）

#### 開発～デプロイ

- テクニカルリファレンス（開発～デプロイ）（`MS_AKSSecureReference.md`）
- ACR（コンテナ・レジストリ）をプライベート化する。（`MS_AKSPrivateACR.md`）
- [CI/CD](MS_CICD)
  - [コンテナのチェーン](MS_ContainerChain)
  - [CI/CD パイプライン](MS_CICDPipeline)

### 参考情報

- K8sのポイント / AKSのポイント\
  （AKSをセキュアに利用するためのテクニカルリファレンス：`MS_AKSSecureReference.md`）

## チュートリアル

### 前提

- [Docker for Windows](MS_DockerForWindows)を使えるようにしておく。
- Azure
  - サブスクリプションを利用可能にしておく。
  - [Azure CLI](MS_AzureCLI)（インストール → 確認 → ログイン）
- Kubernetes CLI のインストール

```bat
az aks install-cli
```

- **環境変数の登録**

```bat
set PATH=%PATH%;C:\Users\nishi\.azure-kubectl
```

- Kubernetes CLI の確認

```bat
kubectl version
Client Version: version.Info{Major:"1", Minor:"14", GitVersion:"v1.14.8", ...
```

### voting-appのエビデンス

#### (1) アプリケーションを準備

- git clone でソースコードを取得。

```bat
git clone https://github.com/Azure-Samples/azure-voting-app-redis.git
cd azure-voting-app-redis
```

- docker-compose でイメージを実行。

```bat
docker-compose up -d
```

- ブラウザでアクセスし投票アプリを動作確認。\
  http://localhost:8080

- 動作確認が完了したらコンテナを終了。

```bat
docker-compose down
```

#### (2) コンテナ・レジストリを作成

コンテナ・レジストリ ≒ Azure Container Registry (ACR)（`MS_AzureContainerRegistry.md`）

- **ログイン**

```bat
az login
You have logged in. Now let us find all the subscriptions to which you have access...
```

- サブスクリプションを確認して選択

```bat
az account list                  # 一覧
az account set -s <subscription id>   # 選択
az account show                  # 確認
```

- **リソース・グループの作成**

```bat
az group create --name daisukenishino --location japaneast
```

- **コンテナ・レジストリ（ACR）の作成**

```bat
az acr create --resource-group daisukenishino --name daisukenishinoacr --sku basic
```

- **コンテナ・レジストリ（ACR）へログイン**

```bat
az acr login -n daisukenishinoacr
Login Succeeded
```

- **コンテナ・レジストリ（ACR）のログイン・サーバ名を取得**

```bat
az acr list --resource-group daisukenishino --query "[].{acrLoginServer:loginServer}" --output table
AcrLoginServer
----------------------------
daisukenishinoacr.azurecr.io
```

- コンテナ・イメージの確認 → タグを更新 → プッシュ

```bat
docker images
REPOSITORY        TAG     IMAGE ID      CREATED     SIZE
azure-vote-front  latest  63465cde7b05  7 days ago  965MB

docker tag azure-vote-front daisukenishinoacr.azurecr.io/azure-vote-front:v1
docker push daisukenishinoacr.azurecr.io/azure-vote-front:v1
```

- プッシュしたイメージを確認

```bat
az acr repository list --name daisukenishinoacr --output table
Result
----------------
azure-vote-front

az acr repository show-tags --name daisukenishinoacr --repository azure-vote-front --output table
Result
--------
v1
```

#### (3) Kubernetesクラスタを作成

- [サービス・プリンシパル](MS_AzureServicePrincipal)の作成

```bat
az ad sp create-for-rbac --skip-assignment
{
  "appId": "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
  "displayName": "azure-cli-2019-12-12-08-08-32",
  "name": "http://azure-cli-2019-12-12-08-08-32",
  "password": "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
  "tenant": "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
}
```

ポイント

- 上記の値は以下のコマンドから確認できる\
  （出力ファイルを `displayName` の "azure-cli-" を頼りに検索）。

```bat
az ad sp list > sp_list.txt
```

- 一度作成したら、ResourceGroup を削除しても残っているので**再利用可能**。
- ただし、前述の**パスワード（シークレット）をメモしておかないと再利用が不可能**。
- その場合、以下のコマンドを使用して一度削除し再作成する。

```bat
az ad sp delete --id xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
Removing role assignments
```

> **移行メモ（コマンドの変更）**: `az ad sp create-for-rbac` の\
> **`--skip-assignment` は非推奨**となり、現在は\
> `--role` / `--scopes` を指定しなければロールが割り当てられない\
> （＝既定が「割り当てなし」になった）。\
> また出力の `name` プロパティは廃止され、`appId` を使う。

- ACR に権限を付与する。

```bat
rem ACR のリソース名（リソース ID）を取得
az acr show --resource-group daisukenishino --name daisukenishinoacr --query "id" --output tsv
/subscriptions/xxxx.../resourceGroups/daisukenishino/providers/Microsoft.ContainerRegistry/registries/daisukenishinoacr

rem サービス・プリンシパルに ACR の acrpull 権限を付与
az role assignment create --assignee "<appId>" --scope "<acrId>" --role acrpull
```

- **クラスタの作成**\
  作成時、SSH キーがユーザーディレクトリの `.ssh` に作成される。

```bat
az aks create --resource-group daisukenishino --name daisukenishinoaks --node-count 2 ^
  --service-principal "<appId>" --client-secret "<password>" --generate-ssh-keys
SSH key files 'C:\Users\nishi\.ssh\id_rsa' and 'C:\Users\nishi\.ssh\id_rsa.pub' have been generated ...
```

- **クラスタへの接続**（前提: Kubernetes CLI がインストールされていること）

```bat
az aks get-credentials --resource-group daisukenishino --name daisukenishinoaks
Merged "daisukenishinoaks" as current context in C:\Users\nishi\.kube\config
```

- 接続確認（**ノードを取得**）

```bat
kubectl get nodes
NAME                                STATUS   ROLES   AGE   VERSION
aks-nodepool1-nnnnnnnn-vmss000000   Ready    agent   21m   v1.13.12
aks-nodepool1-nnnnnnnn-vmss000001   Ready    agent   21m   v1.13.12

kubectl get nodes -o wide        # 付加情報
kubectl describe node <NodeName> # ノード情報
```

- バージョンの確認（Server も表示されるようになる）

```bat
kubectl version
Client Version: version.Info{Major:"1", Minor:"14", ...}
Server Version: version.Info{Major:"1", Minor:"13", ...}
```

- クラスタ・名前空間・サービスの確認

```bat
kubectl cluster-info
kubectl config get-contexts   # クラスタの一覧（複数クラスタある場合）
kubectl get namespaces
kubectl get services -o wide
```

- K8s ダッシュボードから確認

```bat
kubectl create clusterrolebinding kubernetes-dashboard ^
  --clusterrole=cluster-admin --serviceaccount=kube-system:kubernetes-dashboard

az aks browse --resource-group daisukenishino --name daisukenishinoaks
Proxy running on http://127.0.0.1:8001/
```

> **移行メモ（最新化：ダッシュボードは廃止）**: **`az aks browse` と\
> Kubernetes ダッシュボード アドオンは AKS から削除**されている\
> （k8s 1.19 以降のクラスタでは利用不可）。\
> 現在の代替は次のとおり。
>
> | 用途 | 代替 |
> | --- | --- |
> | クラスタの参照・操作 | **Azure ポータルの「Kubernetes リソース」ビュー** |
> | メトリック・ログ | **Container Insights**（Azure Monitor） |
> | ローカル GUI | Lens / k9s 等 |
>
> なお、本ページのように `cluster-admin` を\
> ダッシュボードのサービス アカウントへ付与する手順は、\
> **本番では絶対に行ってはならない**（ダッシュボード経由で\
> クラスタ全権が取られる典型的な事故パターンである）。

- Azure ポータルから確認\
  ここまでやったら、Azure ポータルから resource、resource-group を\
  確認してみてもイイ。

#### (4) アプリケーションを実行

- デプロイ・マニフェストを更新（`azure-vote-all-in-one-redis.yaml` の編集）\
  イメージの出所を ACR のログイン・サーバ名に変更する。

```yaml
# 変更前
containers:
- name: azure-vote-front
  image: microsoft/azure-vote-front:v1

# 変更後
containers:
- name: azure-vote-front
  image: daisukenishinoacr.azurecr.io/azure-vote-front:v1
```

- マニフェストの適用

```bat
kubectl apply -f azure-vote-all-in-one-redis.yaml
deployment.apps/azure-vote-back created
service/azure-vote-back created
deployment.apps/azure-vote-front created
service/azure-vote-front created
```

デプロイ・マニフェストは以下の 4 セクションで構成されている。

1. バックエンド（Redis）のデプロイメントの作成
2. バックエンド（Redis）に対するサービスの作成
3. フロントエンド・アプリのデプロイメントの作成
4. フロントエンド・アプリに対するサービスの作成

- アプリケーションをテストする（進行状況を監視）

```bat
kubectl get service azure-vote-front --watch
NAME              TYPE          CLUSTER-IP    EXTERNAL-IP  PORT(S)       AGE
azure-vote-front  LoadBalancer  10.0.121.183  <pending>    80:31338/TCP  50s
```

`EXTERNAL-IP` が割り当てられたらブラウザからアクセスする。

- k8s での動作を確認する

```bat
kubectl get deployments -o wide
kubectl describe deployment azure-vote-front
kubectl describe replicaset azure-vote-front-xnnnnnnx
kubectl get pods -o wide
kubectl describe pods <PodName>
kubectl get services -o wide
kubectl describe service azure-vote-front
```

#### (5-1) アプリケーションをスケール（pod）

- ポッドを**手動スケーリング**（デプロイ・マニフェストに対してポッド数を明示的に指定）

```bat
kubectl scale --replicas=5 deployment/azure-vote-front
deployment.extensions/azure-vote-front scaled

kubectl get deployments -l app=azure-vote-front
kubectl get replicasets -l app=azure-vote-front
kubectl get pods -l app=azure-vote-front -o wide
```

元に戻す場合は `--replicas=1` に変更する。

- ポッドを**自動スケーリング**（閾値を用いて、自動でのスケールアウト）

```bat
rem CPU の使用率を閾値に指定
kubectl autoscale deployment azure-vote-front --cpu-percent=50 --min=3 --max=10
horizontalpodautoscaler.autoscaling/azure-vote-front autoscaled

rem 設定の確認（hpa は horizontal pod autoscalers の略）
kubectl get hpa --watch
NAME              REFERENCE                    TARGETS  MINPODS  MAXPODS  REPLICAS  AGE
azure-vote-front  Deployment/azure-vote-front  0%/50%   3        10       3         5m29s
```

`azure-vote-front` の pod が増えている筈\
（必要に応じて後述の負荷テストを実施）。

> **補足（HPA には `resources.requests` が要る）**: `--cpu-percent` は\
> **`requests.cpu` に対する割合**である。したがって、\
> **Pod に `resources.requests` を設定していないと HPA は動かない**\
> （メトリックが `<unknown>` のままになる）。\
> 本ページ後半の ASP.NET Core のマニフェストでは\
> `requests: cpu: "250m"` を指定しており、この形が正しい。

#### (5-2) アプリケーションをスケール（node）

ポッドが増えた場合、ノードが不足するので、ノードを追加する必要がある。

- ノードの手動スケール

```bat
az aks scale --resource-group daisukenishino --name daisukenishinoaks --node-count 3
kubectl get nodes
```

- ノードの自動スケール\
  プレビューとしてノードの自動スケールもサポート。

> **移行メモ（最新化）**: **クラスター オートスケーラーは GA 済み**である\
> （`az aks update --enable-cluster-autoscaler --min-count --max-count`）。\
> さらに現在は、ノードプールの管理自体を Azure に任せる\
> **ノードの自動プロビジョニング（NAP / Karpenter ベース）** も提供される。
>
> なお、Pod（HPA）とノード（Cluster Autoscaler）の**2 段階**である点は\
> 本ページの構成のとおりで、現在も変わらない。

#### (5-3) ユーティリティによる負荷テスト

- スケーリング状況を監視

```bat
kubectl get pods -o wide --watch
```

- 負荷テスト（別窓から）

```bat
kubectl run -i --tty load-generator --image=busybox /bin/sh
/ # while true; do wget -q -O- http://xxx.xxx.xxx.xxx/; done
rem 終了するには ctrl+c を押下する。
/ # exit
```

- 破棄

```bat
kubectl delete deployments load-generator
deployment.extensions "load-generator" deleted
```

#### (6) アプリケーションを更新

- ローカルでの更新作業\
  `azure-vote` 内の `config_file.cfg` のタイトル部分を変更 →\
  `docker-compose up --build -d` → `docker-compose up -d` →\
  http://localhost:8080 で確認。

- ACR に登録

```bat
docker tag azure-vote-front daisukenishinoacr.azurecr.io/azure-vote-front:v2
az acr login -n daisukenishinoacr
docker push daisukenishinoacr.azurecr.io/azure-vote-front:v2

az acr repository show-tags --name daisukenishinoacr --repository azure-vote-front --output table
Result
--------
v1
v2
```

- K8s で実行（v1 ポッドが停止され v2 ポッドが起動する）

```bat
rem pods を確認しつつ
kubectl get pods -o wide --watch

rem デプロイメントのイメージを更新（別窓から）
kubectl set image deployment azure-vote-front azure-vote-front=daisukenishinoacr.azurecr.io/azure-vote-front:v2
rem （kubectl apply を使用する方法でも可）
```

- v1, v2 のレプリカを確認できる。

```bat
kubectl get replicasets -o wide -l app=azure-vote-front
NAME                         DESIRED  CURRENT  READY  AGE    IMAGES
azure-vote-front-xxxxxxxxxx  0        0        0      4h17m  .../azure-vote-front:v1
azure-vote-front-yyyyyyyyyy  3        3        3      23m    .../azure-vote-front:v2
```

- **1 つずつ処理される理由**\
  ローリングアップデートの定義が以下のようになっているため。

```bat
kubectl describe deploy
...
RollingUpdateStrategy:  1 max unavailable, 1 max surge
...
```

#### (7) クラスタのアップグレードと削除

- アップグレード可能バージョンの確認

```bat
az aks get-upgrades --resource-group daisukenishino --name daisukenishinoaks
{
  "controlPlaneProfile": {
    "kubernetesVersion": "1.13.12",
    "upgrades": [ { "kubernetesVersion": "1.14.7" }, { "kubernetesVersion": "1.14.8" } ]
  },
  ...
}
```

- アップグレードの実行

```bat
az aks upgrade --resource-group daisukenishino --name daisukenishinoaks --kubernetes-version 1.14.7
Kubernetes may be unavailable during cluster upgrades.
Are you sure you want to perform this operation? (y/n): y
Since control-plane-only argument is not specified, this will upgrade the
control plane AND all nodepools to version 1.14.7. Continue? (y/N): y
```

- アップグレードの検証（再度 `az aks get-upgrades`）→\
  `EXTERNAL-IP` を確認 → ブラウザでテスト。

> **補足（アップグレードはマイナー 1 つずつ）**: k8s の\
> **マイナー バージョンは飛ばせない**（1.13 → 1.15 は不可、\
> 1.13 → 1.14 → 1.15 と上げる）。本ページで 1.13.12 から\
> 1.14.7 へ上げているのはそのためである。
>
> また AKS のサポート ポリシーは **N-2**（最新から 2 マイナー前まで）で、\
> **おおむね年 3 回のマイナー リリース**がある。つまり\
> **クラスタは放置できず、定期的なアップグレード運用が前提**になる。\
> ノード側は `--control-plane-only` で分離して段階実施できる。

- クラスタの削除

```bat
az group delete --name daisukenishino --yes --no-wait
```

Azure ポータルからも確認すると良い。

- `MC_` から始まる ResourceGroup が作成されている\
  （`MC_ResourceGroupName_AKSName_AzureLocationName`）。
- ここには、nodes をホストする VM が含まれるらしい。
- 依存関係があるらしく、`az group delete` すると一緒に消える。

### SQL Serverのエビデンス

#### (0) 前提

- Azure Data Studio をインストールしておく。\
  https://learn.microsoft.com/sql/azure-data-studio/download-azure-data-studio
- 「(3) Kubernetesクラスタを作成」までを行い、\
  コンテナ・レジストリと Kubernetes クラスタを作成しておく。

> **移行メモ（最新化）**: **Azure Data Studio は 2026年2月に廃止**され、\
> 後継は **Visual Studio Code の MSSQL 拡張機能**である\
> （[Visual Studio Code](MS_VisualStudioCode)）。

#### (1) ストレージの準備

先ずは、ストレージとして、**永続ボリューム**を作成する\
（非永続ボリュームの確認は、後述の Qiita の記事の手順を確認するだけに留める）。

以下の様に、`mssql-storage.yaml` を作成する。

```yaml
kind: StorageClass
apiVersion: storage.k8s.io/v1beta1
metadata:
     name: azure-disk
provisioner: kubernetes.io/azure-disk
parameters:
  storageaccounttype: Premium_LRS
  kind: Managed
---
kind: PersistentVolumeClaim
apiVersion: v1
metadata:
  name: mssql-data
  annotations:
    volume.beta.kubernetes.io/storage-class: azure-disk
spec:
  accessModes:
  - ReadWriteOnce
  resources:
    requests:
      storage: 8Gi
```

- `kind: StorageClass`（前半はストレージ・クラス用）
  - `metadata.name: azure-disk`: 名前は `azure-disk`
  - `provisioner: kubernetes.io/azure-disk`:\
    ストレージ実行サービスとして Azureのディスク ストレージ（`MS_AzureDiskStorage.md`）を指定
    - **Azure Disk**: **1 つのポッドのみ**がアクセスする場合
    - **Azure Files**: **複数のポッド**からアクセスする場合
  - `parameters`: 渡すパラメタを指定
    - `kind: Managed`: 管理ディスク
    - `storageaccounttype: Premium_LRS`: ストレージの sku
  - その他: `ReclaimPolicy` の設定がないため、**既定の `Delete` が適用**

- `kind: PersistentVolumeClaim`（後半は永続ボリューム要求用）
  - `metadata.name: mssql-data` / `annotations` でストレージ・クラスを指定
  - `spec.accessModes: ReadWriteOnce`:\
    ボリュームに対するアクセス（1 つのポッドのみがアクセス）
  - `spec.resources.requests.storage: 8Gi`: 容量を指定

> **移行メモ（最新化：API とプロビジョナー）**: 本マニフェストは\
> 執筆当時のもので、現在は次のように書き換わっている。
>
> | 項目 | 当時 | **現在** |
> | --- | --- | --- |
> | API | `storage.k8s.io/v1beta1` | **`storage.k8s.io/v1`** |
> | プロビジョナー | `kubernetes.io/azure-disk`（in-tree） | **`disk.csi.azure.com`**（CSI ドライバ） |
> | クラス指定 | `annotations` の `storage-class` | **`spec.storageClassName`** |
>
> in-tree のボリューム プラグインは k8s 本体から削除されており、\
> AKS では **CSI ドライバが既定**である\
> （`managed-csi` / `managed-csi-premium` 等の組込み StorageClass がある）。\
> 考え方（StorageClass → PVC → Pod）は当時と変わらない。

- 適用と確認

```bat
kubectl apply -f mssql-storage.yaml
storageclass.storage.k8s.io/azure-disk created
persistentvolumeclaim/mssql-data created

kubectl get pv                    # 永続ボリューム
kubectl get sc -o wide            # ストレージ・クラス
kubectl get pvc                   # 永続ボリューム要求
kubectl describe pvc mssql-data
```

Azure ポータルからは、`MC_` から始まる ResourceGroup の中に、\
「kubernetes-dynamic-pvc-...」のディスクを確認できる。

- 削除（**永続ボリューム要求を削除すると、永続ボリュームも削除される**）

```bat
kubectl delete pvc mssql-data
persistentvolumeclaim "mssql-data" deleted

kubectl get pv
No resources found.
```

> **補足（`Delete` の怖さ）**: 上記のとおり `ReclaimPolicy` が既定の\
> `Delete` だと、**PVC を消した瞬間に Azure のディスクごと消える**。\
> 検証では便利だが、**本番では `Retain` を指定**して\
> 「PVC を消してもデータは残る」状態にするのが定石である\
> （[SQL Serverのバックアップ](MS_SQLServerBackup)と併せて設計する）。

#### (2-1) SQL のインストール

シークレットの作成や SQL Server 2017 の配置。

- シークレットの作成

```bat
kubectl create secret generic mssql --from-literal=SA_PASSWORD="xxxxx"
secret/mssql created

rem 確認（値は Base64 エンコードされている）
kubectl get secret mssql -o yaml
```

> **補足（Secret は暗号化ではない）**: `kubectl get secret -o yaml` で\
> **Base64 を戻せば平文が読める**。Secret は「**符号化**」であって\
> 「暗号化」ではない。実運用では次のいずれかを使う。
>
> | 手段 | 内容 |
> | --- | --- |
> | **Key Vault プロバイダー（CSI）** | [Key Vault](MS_AzureKeyVault)の値を Pod にマウント |
> | etcd 暗号化 | AKS では既定で保存時暗号化される |
> | **RBAC** | Secret の `get` 権限を絞る（**これが最重要**） |
>
> 特に、後述の ASP.NET Core の例のように\
> **Base64 値を YAML に直書きしてリポジトリに入れる**のは避けたい。

- SQL Server 2017 の配置（`sqldeployment.yaml`）

```yaml
apiVersion: apps/v1beta1
kind: Deployment
metadata:
  name: mssql-deployment
spec:
  replicas: 1
  template:
    metadata:
      labels:
        app: mssql
    spec:
      terminationGracePeriodSeconds: 10
      containers:
      - name: mssql
        image: mcr.microsoft.com/mssql/server:2017-latest
        ports:
        - containerPort: 1433
        env:
        - name: MSSQL_PID
          value: "Developer"
        - name: ACCEPT_EULA
          value: "Y"
        - name: MSSQL_SA_PASSWORD
          valueFrom:
            secretKeyRef:
              name: mssql
              key: SA_PASSWORD
        volumeMounts:
        - name: mssqldb
          mountPath: /var/opt/mssql
      volumes:
      - name: mssqldb
        persistentVolumeClaim:
          claimName: mssql-data
---
apiVersion: v1
kind: Service
metadata:
  name: mssql-deployment
spec:
  selector:
    app: mssql
  ports:
    - protocol: TCP
      port: 1433
      targetPort: 1433
  type: LoadBalancer
```

- `containers.env`: コンテナに渡す各種引数を指定
  - `MSSQL_PID` = `"Developer"`（SQL Server Developer Edition）
  - `ACCEPT_EULA` = `"Y"`
  - `MSSQL_SA_PASSWORD`: 作成したシークレットは `valueFrom.secretKeyRef` で取得
- `containers.volumeMounts`: ボリュームを `/var/opt/mssql` にマウント
- `spec.volumes`: 前項で作成した永続ボリューム要求を指定

- 適用と確認

```bat
kubectl apply -f sqldeployment.yaml
deployment.apps/mssql-deployment created
service/mssql-deployment created

kubectl get services
kubectl get pods --watch
```

> **移行メモ（`apps/v1beta1` は廃止）**: `apps/v1beta1` は\
> k8s 1.16 で削除されており、現在は **`apps/v1`** を使用し、\
> **`spec.selector.matchLabels` が必須**である\
> （本ページ後半の ASP.NET Core のマニフェストが `apps/v1` の正しい形）。

#### (2-2) SQL の障害復旧の検証

- mssql にアクセスしてみる。
  - Azure Data Studio で接続＆ログインする。
    - Connection Type: Microsoft SQL Server
    - Server: `<External IP Address>`
    - Authentication: SQL Login
    - Account: UID = `SA` / PWD = `xxxxxxx`
  - sqlcmd ユーティリティ で接続＆ログインする。

```bat
sqlcmd -S <External IP Address> -U SA -P "xxxxxxx"
```

  - DDL、DML（INSERT）実行\
    得意の「instnwnd.sql」を使用して `SELECT * FROM SHIPPERS` でも実行する\
    （`exec sp_dboption` の部分は旧 ver 向け statement なので\
    コメントアウトするか削除する）。\
    https://github.com/OpenTouryoProject/OpenTouryo/tree/develop/root/files/resource/Sql/sqlserver

- **ポッド再配置**を行う（これは、アプリではなく **DB インスタンスの再起動**になる）。

```bat
kubectl get pods
kubectl delete pod mssql-deployment-xxxxxxxxxx-xxxxx
kubectl get pods --watch
```

再配置後、mssql にアクセスできる（接続＆ログインし、SELECT を実行）ことを確認する。

- ポッドの再配置（**異なるノードへ再配置**）

```bat
rem ノードの一時停止
kubectl drain aks-nodepool1-nnnnnnnn-vmss000001 --ignore-daemonsets --delete-local-data
node/aks-nodepool1-nnnnnnnn-vmss000001 cordoned

rem 確認（Status に SchedulingDisabled という文字を確認できる）
kubectl get nodes
NAME                               STATUS                    ROLES  AGE  VERSION
aks-nodepool1-nnnnnnnn-vmss000000  Ready                     agent  91m  v1.14.8
aks-nodepool1-nnnnnnnn-vmss000001  Ready,SchedulingDisabled  agent  91m  v1.14.8

rem ポッドを削除してレプリカセットによって再配置
kubectl delete pod mssql-deployment-yyyyyyyyyy-yyyyy
kubectl get pods -o wide --watch
```

再配置後、mssql にアクセスできることを確認する。\
Azure ポータルからは、**ディスクが新しいノードにアタッチされている**ことを\
確認できる（「所有者 VM」の欄に、変更後の NODE の ID が表示される）。

- ノードの一時停止を解除（再び再配置してもイイ）

```bat
kubectl uncordon aks-nodepool1-nnnnnnnn-vmss000001
node/aks-nodepool1-nnnnnnnn-vmss000001 uncordoned
```

- [Azure CLI](MS_AzureCLI) からクラスタの削除を実行

```bat
az group delete --name daisukenishino --yes --no-wait
```

> **補足（この検証が示していること）**: ここで確認しているのは\
> 「**Azure Disk が別ノードに付け替わって、データが残ったまま\
> Pod が復帰する**」という点である。
>
> | 事象 | 復旧 | 停止時間 |
> | --- | --- | --- |
> | Pod の異常終了 | ReplicaSet が同ノードで再作成 | 短い |
> | **ノード障害** | **別ノードで再作成 + ディスク付け替え** | **数分**（デタッチ／アタッチ） |
>
> ただし Azure Disk は **`ReadWriteOnce`（1 ノードのみ）** なので、\
> **これは冗長化ではなくフェールオーバー**である\
> （[冗長化アーキテクチャ](MS_RedundancyArchitecture)の分類でいう\
> Active/Standby に相当し、その間 DB は停止する）。\
> 無停止が要件なら **Azure SQL Database の PaaS** や\
> SQL Server の可用性グループを検討することになる。\
> なお `--delete-local-data` は現在 **`--delete-emptydir-data`** に改称されている。

### ASP.NET Coreのエビデンス

#### (0) 前提

- Visual Studio 2019 または dotnet core 3.0 が利用できる環境
- 「(3) Kubernetesクラスタを作成」までを行い、\
  コンテナ・レジストリと Kubernetes クラスタを作成しておく。

#### (1) 事前準備

DB を作成するが、内容は「SQL Serverのエビデンス」と同じ。\
以下の様に、`sql2017.yaml` を作成する。

差異

- 2 つのデプロイ・マニフェスト（Storage と RDBMS）が結合され、
- DB のシークレット作成処理が含まれる\
  （`"MyC0m9l&xP@ssw0rd"` を Base64 化した値を指定している）。

```yaml
# （StorageClass / PersistentVolumeClaim は前述と同じ。以下が追加分）
apiVersion: v1
kind: Secret
metadata:
  name: mssql
type: Opaque
data:
  SA_PASSWORD: "TXlDMG05bCZ4UEBzc3cwcmQ="
---
# （Deployment / Service も前述と同じ）
```

- 適用と確認

```bat
kubectl apply -f sql2017.yaml

rem mssql-deployment の EXTERNAL-IP の確認
kubectl get service --watch
NAME              TYPE          CLUSTER-IP    EXTERNAL-IP    PORT(S)         AGE
mssql-deployment  LoadBalancer  10.0.100.250  52.156.45.201  1433:30117/TCP  4h19m
```

- Azure Data Studio でデータを追加（前述）
  - IP アドレス: SQL Server のサービス名（`mssql-deployment`）に変更
  - パスワード: 作成したシークレット（`MyC0m9l&xP@ssw0rd`）に変更

- 最後の `type: LoadBalancer` を削除して再適用\
  （＝ **DB をクラスタ外に公開しない**ようにする）
  - ローカルでは `10.0.75.1` でブリッジ\
    → Docker for Windowsのネットワーク設定（`MS_DockerForWindowsNetwork.md`）のとおり、\
    **Docker Desktop 2.2.0 から `10.0.75.1` は使用できなくなっている**。
  - Docker Compose では **links 名**を使用する\
    （links は古いので **networks** を使用する）。
  - AKS では **Service 名**を使用する。

```bat
kubectl apply -f sql2017.yaml --force

rem EXTERNAL-IP が <none> に変更されたことを確認
kubectl get service --watch
NAME              TYPE       CLUSTER-IP    EXTERNAL-IP  PORT(S)   AGE
mssql-deployment  ClusterIP  10.0.254.191  <none>       1433/TCP  6s
```

> **補足（名前解決の作法が 3 通りある）**: 本ページが押さえているのは、\
> **「同じアプリを 3 つの実行環境で動かすときに、\
> 接続先の書き方だけが変わる」** という点である。
>
> | 実行環境 | DB の指定 |
> | --- | --- |
> | ローカル（[Docker for Windows](MS_DockerForWindows)） | ブリッジの IP |
> | Docker Compose | **サービス名**（`links` → **`networks`**） |
> | **AKS / k8s** | **Service 名**（`mssql-deployment`） |
>
> いずれも「**IP を直書きしない**」ことが要点で、\
> 構成ファイル（[.NET config](MS_DotNetConfig)）で切り替えられるように\
> しておけば、コードを変えずに移送できる。

#### (2) アプリを開発

- チュートリアルのサンプルが微妙なので\
  Visual Studio Kubernetes Tools（`MS_VSKubernetesTools.md`）のものを使用する。
- ポイント
  - voting-app と同様に **Redis を使用**する\
    （チュートリアルでは、Redis を使用していない）。
  - DBMS は、SQL Server を使用する\
    （チュートリアルでは、K8s 上の DB を直参照するが、前述の 3 通りの\
    名前解決を使い分ける）。
- ローカル、Docker Compose でテストしてから、AKS へデプロイする。

#### (3-1) アプリをデプロイ（ACR へ）

- 以下の接続文字列を変更する。
  - SQL Server
    - IP アドレス: SQL Server のサービス名（`mssql-deployment`）に変更
    - パスワード: 作成したシークレット（`MyC0m9l&xP@ssw0rd`）に変更
  - Redis
    - IP アドレス: Redis のサービス名（`webapplication1-back`）に変更
    - パスワード: なし

```csharp
services.AddDistributedRedisCache(option =>
{
    option.Configuration = "webapplication1-back";
    option.InstanceName = "redis";
});
```

- コンテナ・レジストリへアップロード
  - dotnet core のみ、コンテナ・レジストリへアップロード
  - Visual Studio の発行でも出来るようなのでこちらを使用。

- Visual Studio で発行（コンテナ・レジストリへアップロード）手順
  - プロジェクトを右クリックし発行を選択する。
  - 「既存の ACR」を選択して、以下のダイアログから発行をする。

![コンテナ・イメージの発行](MS_AKS_1.png)

  - **エラーが起きるので、以下の開発用の設定をして再実行。**\
    開発用の設定: レジストリの**管理者ユーザの有効化**

```bat
az acr update -n daisukenishinoacr --admin-enabled true
```

> **補足（管理者ユーザは開発用に留める）**: 本ページも「**開発用の設定**」と\
> 明記しているとおり、ACR の**管理者ユーザーは本番で有効化してはならない**\
> （レジストリ全体に対する単一のユーザー名／パスワードであり、\
> 誰が使ったか追跡できない）。
>
> | 用途 | 推奨 |
> | --- | --- |
> | AKS からの pull | **`az aks update --attach-acr`**（マネージド ID） |
> | CI/CD からの push | **サービス プリンシパル + `AcrPush` ロール** |
> | 開発者の手元 | **`az acr login`**（Entra ID のトークン） |

- イメージを確認する。

```bat
rem ローカル
docker images
REPOSITORY                                        TAG     IMAGE ID      CREATED         SIZE
daisukenishinoacr.azurecr.io:443/webapplication1  latest  f8253a6af02f  17 minutes ago  354MB
webapplication1                                   latest  f8253a6af02f  17 minutes ago  354MB

rem リモート
az acr repository list --name daisukenishinoacr --output table
az acr repository show-tags --name daisukenishinoacr --repository webapplication1 --output table
```

- タグを設定する。\
  直ぐに発行しないでプロファイル作成を選択すると、初回からこちらを選択可能。

![タグの設定](MS_AKS_2.png)

- 削除

```bat
rem ローカル
docker rmi <IMAGE ID> -f

rem リモート
az acr repository delete --name daisukenishinoacr --image webapplication1:latest
```

- 再発行してイメージを確認すると、タグが `latest` から\
  `yyyymmddhhmmss` になっていることを確認できる。

> **補足（`latest` タグを使わない）**: タグを `yyyymmddhhmmss` にする、\
> というこの手順は重要である。`latest` のままだと、
>
> - **どのイメージが動いているか特定できない**
> - `kubectl apply` してもマニフェストの内容が変わらないため\
>   **Pod が更新されない**（`imagePullPolicy: Always` に頼ることになる）
> - **ロールバック先が無い**
>
> という問題が起きる。**イミュータブルなタグ**（日時、\
> あるいは Git のコミット ハッシュ）を付けるのが定石である。

#### (3-2) アプリをデプロイ（K8s へ）

以下の様に、`webapplication1.yaml` を作成する。

- 追加分（`azure-vote-back` を流用した Redis）

```yaml
apiVersion: apps/v1beta1
kind: Deployment
metadata:
  name: webapplication1-back
spec:
  replicas: 1
  template:
    metadata:
      labels:
        app: webapplication1-back
    spec:
      nodeSelector:
        "beta.kubernetes.io/os": linux
      containers:
      - name: webapplication1-back
        image: redis
        ports:
        - containerPort: 6379
          name: redis
---
apiVersion: v1
kind: Service
metadata:
  name: webapplication1-back
spec:
  ports:
  - port: 6379
  selector:
    app: webapplication1-back
```

- オリジナル部分\
  `<Tag>` は前述で言う「yyyymmddhhmmss」相当で置き換える。

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: webapplication1
  namespace: default
  labels:
    app: webapplication1
spec:
  replicas: 1
  selector:
    matchLabels:
        app: webapplication1
  template:
    metadata:
      name: webapplication1
      labels:
        app: webapplication1
    spec:
      containers:
      - name: webapplication1
        image: daisukenishinoacr.azurecr.io/webapplication1:<Tag>
        resources:
          requests:
            cpu: "250m"
            memory: "512Mi"
          limits:
            cpu: "500m"
            memory: "1Gi"
        imagePullPolicy: Always
      restartPolicy: Always
      terminationGracePeriodSeconds: 30
---
apiVersion: v1
kind: Service
metadata:
  name: webapplication1
  labels:
    app: webapplication1
spec:
  type: LoadBalancer
  ports:
  - protocol: TCP
    port: 80
  selector:
    app: webapplication1
```

- 適用と確認

```bat
kubectl apply -f webapplication1.yaml
kubectl get service --watch
```

- 開発中にイメージを更新する場合、
  - 再発行（前述）→ タグを確認 → `webapplication1.yaml` の `<Tag>` を更新 →\
    `kubectl apply -f webapplication1.yaml --force` で再適用する。

> **補足（`nodeSelector` のラベルが古い）**: `beta.kubernetes.io/os` は\
> 非推奨で、現在は **`kubernetes.io/os`** を使用する\
> （`beta.` 付きは k8s 1.25 で削除済み）。

#### (4) アプリの構成

- **イングレス コントローラー（AKS 独自）の構成**\
  `EXTERNAL-IP` を FQDN に変更できる。

```bat
rem HTTP アプリケーションルーティング アドオンのインストール
rem （Azure ポータルから DNS ゾーンが追加されたことを確認できる）
az aks enable-addons --resource-group daisukenishino --name daisukenishinoacr --addons http_application_routing

rem 登録されている DNS ゾーン名を取得する
az aks show --resource-group daisukenishino --name daisukenishinoacr ^
  --query addonProfiles.httpApplicationRouting.config.HTTPApplicationRoutingZoneName -o table
Result
----------------------------------------
xxxxxxxxxxxxxxxxxxxx.japaneast.aksapp.io
```

- `webapplication1.yaml` の編集
  - サービスのタイプを変更（`LoadBalancer` を削除）し、
  - イングレス コントローラーを追加

```bat
kubectl apply -f webapplication1.yaml --force

kubectl get svc       # EXTERNAL-IP が <none> に変更されたことを確認
kubectl get ingress   # FQDN 名の確認
```

ブラウザから\
`http://webapplication1.xxxxxxxxxxxxxxxxxxxx.japaneast.aksapp.io`\
にアクセスする。Azure ポータルから DNS ゾーンに A レコードが\
追加されたことを確認できる。

> **移行メモ（最新化：HTTP アプリケーション ルーティングは廃止）**:\
> `http_application_routing` アドオンは**廃止（2025年3月にサポート終了）**\
> されている。**検証用**であり、本番では使用しないアドオンであった。
>
> | 用途 | 現在の選択肢 |
> | --- | --- |
> | 標準的な Ingress | **アプリケーション ルーティング アドオン**（managed NGINX） |
> | Azure と統合 | **AGIC**（Application Gateway Ingress Controller） |
> | 新しい API | **Gateway API** |
>
> DNS 名の自動登録が必要なら **ExternalDNS** を併用する。

- アプリケーションの複数台構成
  - View で `@Environment.MachineName` を使用して**実行中のポッド名を表示**
  - 再発行（前述）
  - `webapplication1.yaml` の編集（タグを更新、`replicas: 2` に変更）
  - `kubectl apply -f webapplication1.yaml --force`
  - ブラウザよりアプリにアクセスし、**F5 で更新してポッド名が変わる**ことを確認。

> **補足（ポッド名を表示させる意図）**: これは\
> 「**複数ポッドに分散していること**」の確認であると同時に、\
> **セッション（[ASP.NET Session](MS_ASPNETSession)）が\
> インプロセスでは成立しない**ことの確認でもある。\
> 本ページが Redis を使っている理由がここにある\
> （`AddDistributedRedisCache`）。\
> スケールアウトする構成では、**状態をプロセス外に出す**のが前提になる。

#### (5)～(9)

以下は元ページでは「おいおいヤる予（定）」として未着手であった。

- (5) 複数ノードプールの構成
- (6) ネットワークの構成
- (7) Gateway の構成
- (8) ラベル、セレクターと名前空間
- (9) 自動スケール

いずれも後述の Qiita の記事に手順がある。

## その他のコンテンツ

- Azure Kubernetes Service ワークショップ（`MS_AKSWorkshop.md`）
- AKSをセキュアに利用するためのテクニカルリファレンス（`MS_AKSSecureReference.md`）

## 参考

- Azure Kubernetes Service 2019 ふりかえり\
  https://www.slideshare.net/ToruMakabe/azure-kubernetes-service-2019

### Microsoft Learn

- Kubernetes on Azure のチュートリアル\
  https://learn.microsoft.com/azure/aks/tutorial-kubernetes-prepare-app

  1. AKS 用にアプリケーションを準備する
  2. コンテナー レジストリを作成する
  3. Kubernetes クラスターを作成する
  4. アプリケーションを実行する
  5. アプリケーションのスケールを変更する
  6. アプリケーションを更新する
  7. クラスターをアップグレードする

- Azure Kubernetes Services (AKS) を使用して Kubernetes に\
  SQL Server コンテナーを配置する\
  https://learn.microsoft.com/sql/linux/tutorial-sql-server-containers-kubernetes

- Azure Kubernetes Service (AKS) のサポート ポリシー\
  https://learn.microsoft.com/azure/aks/support-policies

- サポートされている Kubernetes バージョン\
  https://learn.microsoft.com/azure/aks/supported-kubernetes-versions

### Qiita（AKS を使いこなす）

- Azure Kubernetes Service (AKS) を使いこなす : 目次\
  https://qiita.com/kenakamu/items/e155740aa60c85a3d867

#### AKS チュートリアルの深堀

上記の Microsoft Docs のチュートリアルを深堀している Qiita 記事（MS 社員）。

- Kubernetes と AKS 概要\
  https://qiita.com/kenakamu/items/8f43163d1a42aca62fb7
- アプリケーションの準備\
  https://qiita.com/kenakamu/items/50193c1b642cb3339b46
- コンテナレジストリを作成する\
  https://qiita.com/kenakamu/items/bb876f17e4f6ecaf370b
- AKS クラスターのデプロイ\
  https://qiita.com/kenakamu/items/fb8adae1c5ddb906e0f2
- アプリケーションの実行\
  https://qiita.com/kenakamu/items/cac80a548b0b43a270fa
- アプリケーションのスケーリング\
  https://qiita.com/kenakamu/items/af537527d4d899a8f80e
- アプリケーションの更新\
  https://qiita.com/kenakamu/items/f6b2de045b76cc05b809

#### SQL Server 2017 を AKS で使う

- ストレージの準備\
  https://qiita.com/kenakamu/items/8d584e6da3e93929b1d9
- SQL のインストールと障害復旧の検証\
  https://qiita.com/kenakamu/items/a05843d8e5efd13eb009

#### AKS で asp.net core アプリケーション

- 事前準備\
  https://qiita.com/kenakamu/items/20194ace476d873b2949
- ローカルで開発する\
  https://qiita.com/kenakamu/items/f61ed635a77b673e8164
- アプリをデプロイ\
  https://qiita.com/kenakamu/items/c1ff282992bfc778000d
- イングレスとアプリ複数ポッド構成\
  https://qiita.com/kenakamu/items/19b5eb067c9d40e47b0b
- 複数ノードプールの構成\
  https://qiita.com/kenakamu/items/aee6748b6d15b8aab34f
- Azure CNI ネットワーク と Application Gateway\
  https://qiita.com/kenakamu/items/f4c0fabea8044a6b28cb
- Application Gateway と Application Gateway Ingress Controller\
  https://qiita.com/kenakamu/items/6997c894e6cce58f2ea2
- ラベル、セレクターと名前空間\
  https://qiita.com/kenakamu/items/7003b6013779f1a5bdb6
- 自動スケール
  - 概要とポッドの水平スケール\
    https://qiita.com/kenakamu/items/29acb5c79c6700eed814
  - クラスターのスケール\
    https://qiita.com/kenakamu/items/a4fe3769605795c23c24
  - Azure Container Instance との統合\
    https://qiita.com/kenakamu/items/6f3ed4be598d1c2ea8c2

### Azure | SIOS Tech. Lab

https://tech-lab.sios.jp/archives/category/azure/

- Azure Kubernetes Service で最速 k8s\
  https://tech-lab.sios.jp/archives/18536
- Azure Kubernetes Service + Selenium でお手軽負荷テスト環境\
  https://tech-lab.sios.jp/archives/18591
- Azure Kubernetes Service で実現する超低予算\
  ＆(ほぼ)フルマネージド＆本格的な WordPress 環境\
  https://tech-lab.sios.jp/archives/18794

#### NGINX

- Ingress による負荷分散\
  https://tech-lab.sios.jp/archives/18638
- Ingress の SSL 証明書更新\
  https://tech-lab.sios.jp/archives/18657

#### 共有ストレージ

- NFS Server on VM 編\
  https://tech-lab.sios.jp/archives/18739
- Azure Files 編\
  https://tech-lab.sios.jp/archives/18735
- Azure NetApp Files 編\
  https://tech-lab.sios.jp/archives/18741

#### kubectl

- Kubernetes で Deployment の Rollback\
  https://tech-lab.sios.jp/archives/18550
- Kubernetes で Deployment の色々なアップデート方法\
  https://tech-lab.sios.jp/archives/18553
- Kubernetes で RollingUpdate するための Pod の安全な終了\
  https://tech-lab.sios.jp/archives/18730

### OSSコンソーシアム

#### Blog

- Docker for Windows 上で Docker Compose でテストし、Open PaaS にデプロイできる
  - （1）https://www.osscons.jp/joweexgq6-537/
  - （2）https://www.osscons.jp/jo6610sfd-537/

#### Wiki

- マイクロソフト系技術情報 Wiki（当該 Wiki）
  - Visual Studio Tools for Docker（`MS_VSToolsForDocker.md`）
  - Visual Studio Kubernetes Tools（`MS_VSKubernetesTools.md`）

- .NET 開発基盤部会 Wiki
  - Kubernetes（`DNET_Kubernetes.md`）
    - Helm Charts（`DNET_HelmCharts.md`）
    - Kompose（`DNET_Kompose.md`）
    - Compose on Kubernetes（`DNET_ComposeOnKubernetes.md`）

---

Tags: 移行, クラウド, コンテナ, Azure, AKS, IaC
