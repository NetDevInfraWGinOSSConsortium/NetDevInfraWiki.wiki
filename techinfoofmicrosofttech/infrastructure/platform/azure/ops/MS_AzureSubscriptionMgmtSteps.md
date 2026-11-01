# Azure Subscriptionの管理手順@エンプラ

- 戻る（[Azure](MS_Azure)、[Azure Active Directory](MS_AzureActiveDirectory)）
  - [Azureの評価環境を入手する](MS_AzureTrialEnvironment)
  - [AzureのPoC環境を契約する](MS_AzurePoCContract)
  - [AzureのPoC環境を構築する](MS_AzurePoCSetup)
  - [Azure上に素早く環境を構築する](MS_AzureQuickSetup)
  - [AzADのテナント作成方法](MS_AzureADTenantCreation)
  - [Azure Subscriptionの管理@エンプラ](MS_AzureSubscriptionMgmt)\
    ＞ Azure Subscriptionの管理手順@エンプラ
    - [Azureによる基盤開発法](MS_AzureInfraDevelopment)
    - [Azureの高可用性設計](MS_AzureHighAvailability)
    - [Azureの監視と管理](MS_AzureMonitoring)
    - [Azureのアクセス制御と権限](MS_AzureAccessControl)

## 前提条件

キッティングしてもらった初期状態の例

- [Azure](MS_Azure) Subscription（EA）名の設定

- [Azure AD](MS_AzureActiveDirectory) の
  - 作成
  - 既定のディレクトリ名、ドメイン名の割当
  - サービス管理者になる Microsoft アカウントを追加

- [Azure AD](MS_AzureActiveDirectory) に追加した Microsoft アカウントを、
  - [Azure AD](MS_AzureActiveDirectory) の全体管理者の役割（ロール）に追加
  - [Azure](MS_Azure) Subscription のサービス管理者の役割（ロール）に追加

※ 2018/1 月時点:

> クラシックポータルが廃止され、\
> [Azure AD](MS_AzureActiveDirectory) ドメインと同じドメインの Microsoft アカウントを\
> [Azure AD](MS_AzureActiveDirectory) に追加できなくなった。\
> （ドメイン名によって、個人アカウントではなく、組織アカウントと認識されるため）

> **補足（最新化）**: 「サービス管理者」はクラシック デプロイ モデルの概念で、\
> **2024 年 8 月末に提供終了**している。\
> 現在のキッティングでは、対象ユーザに\
> **サブスクリプション スコープの `所有者` ロール（RBAC）** を割り当てる形になる。\
> 手順の骨格（ベース作成 → ユーザ追加 → 権限付与）は変わらない。\
> 詳細は [Azure Subscriptionの管理@エンプラ](MS_AzureSubscriptionMgmt) を参照。

## ベースの作成

### リソース・グループ

リソース・グループを作成する。

### ネットワーク

#### 仮想ネットワーク

リソース・グループに[仮想ネットワーク](MS_AzureVirtualNetwork)を作成する。

#### サブネット

[仮想ネットワークにサブネットを作成する。](MS_AzureSubnetting)

### 仮想マシン

リソース・グループに仮想マシンを作成する。

- 配置する仮想ネットワーク.サブネットを選択する。
- 以下の、関連するリソースも作成される。

#### NIC

- パブリック IP アドレス
  - FQDN 名（DNS）を設定するか、
  - パブリック IP アドレスを固定する。

> **補足（最新化）**: 現在、VM 作成時のパブリック IP は\
> **Standard SKU・静的割り当てが既定**である\
> （Basic SKU は 2025 年 9 月末で提供終了）。\
> また、Standard SKU のパブリック IP は\
> **既定で受信がクローズ**されるため、\
> [NSG](MS_AzureNSG) での明示的な許可が必要になる。\
> 詳細は [Azure Load Balancer](MS_AzureLoadBalancer) を参照。

#### [ディスク](MS_AzureDiskStorage)

- [非管理ディスク](MS_AzureDiskStorage)（[ストレージ・アカウント](MS_AzureStorage)）
- [管理ディスク](MS_AzureDiskStorage)（HDD or SSD）

※ 基本的に、管理ディスクの方が高額になる。

> **移行メモ（最新化）**: **非管理ディスク（アンマネージド ディスク）は\
> 2025 年 9 月末で提供終了**しており、現在は管理ディスク一択である。\
> したがって「非管理ディスクの方が安い」という選択はもう存在しない。\
> 現在のコスト最適化は、
>
> - ディスクの**種類**（Standard HDD / Standard SSD / Premium SSD / Premium SSD v2 / Ultra）
> - **サイズと IOPS のバランス**（v2 は容量と性能を独立に指定できる）
>
> で行う。詳細は [Azureのディスク ストレージ](MS_AzureDiskStorage) を参照。

#### 自動シャットダウン

- ポータルから簡単に設定可能。
- 課金を軽減するため、必要に応じて設定を行う。

> **補足**: 検証・開発環境では効果が大きい。\
> ただし**停止しても課金され続けるもの**（ディスク、パブリック IP、\
> Bastion、Firewall など）があるため、\
> 「VM を止めれば無料」ではない点に注意。\
> 詳細は [Azureの課金](MS_AzureBilling) を参照。

#### 参考

- [Azureのディスク ストレージ](MS_AzureDiskStorage)
- [Azure仮想マシン 環境構築 | kokoni](http://blog.kokoni.jp/%E7%92%B0%E5%A2%83%E6%A7%8B%E7%AF%89%E7%B7%A8/azure%E6%96%B0%E3%83%9D%E3%83%BC%E3%82%BF%E3%83%AB%E3%81%A7%E4%BB%AE%E6%83%B3%E3%83%9E%E3%82%B7%E3%83%B3%E3%81%AE%E4%BD%9C%E3%82%8A%E6%96%B9/)

### [Azure Bastion](MS_AzureBastion)

[Azure Bastion](MS_AzureBastion) を使用すると、直接インバウンドを開けずに作業可能。\
（AzureBastionSubnet にインバウンドを開け、Azure Bastion 経由にする）

#### 他との違い

管理端末、保守端末向き。\
（他の DaaS はリモワなどの業務用）

#### [設定方法](MS_AzureBastion)

### [NSG](MS_AzureNSG)

#### アウトバウンド

- 基本的に開放するが、必要に応じて絞る。
- [Azure Firewall](MS_AzureFirewall) を利用可能だが高額。

#### インバウンド

- 基本的に全閉するが、必要に応じて開ける。
- [Azure Bastion](MS_AzureBastion) を使用すれば、直接インバウンドを開けずに作業可能。

#### [設定方法](MS_AzureNSG)

## ユーザの追加

### 新しいユーザを追加する。

サービス管理者は、

- [Azure AD](MS_AzureActiveDirectory) のドメイン内に直接\
  「xxxxx@xxxx.onmicrosoft.com」\
  の組織アカウントを作成・登録できる。

- このままでは、（Office 365 でなければ）メールは受け取れない。
- 50000 ユーザまで無料だが、数が増えると破綻する。

### 新しいゲストユーザを招待する。

サービス管理者は、

> 「[Azure Active Directory B2B collaboration](MS_AzureADB2B)」

で マイクロソフト・アカウントのユーザを[招待](MS_AzureActiveDirectory)する。

### ユーザへ権限を付与する。

上記でアカウントを作成 or [招待](MS_AzureActiveDirectory)しても初期状態で、

- Azure Subscription の権限はまったくない。
- [Azure AD](MS_AzureActiveDirectory) の権限はゲスト権限しかない。

なので、必要に応じて追加の権限付与（ロールにユーザを追加する）が必要になる。

> **補足（この「初期状態は無権限」が RBAC の要）**: [RBAC](MS_RBAC) は\
> **既定が拒否**（明示的に許可）である。\
> ディレクトリに存在することと、リソースを操作できることは無関係。\
> 逆に言えば、**ロール割り当てを外せば即座に操作できなくなる**ため、\
> 退職・異動時の権限剥奪は RBAC 側で完結する。

## リソースへの権限付与

### ~~アカウント権限を使用する~~（[サブスクリプション管理者](MS_AzureSubscriptionMgmt)）

### [ロール・レベルで制御する](MS_RBAC)

#### スコープを選択

- サブスクリプション
- リソース・グループ
- リソース

> **補足（最新化）**: 現在はこれらの上位に\
> **管理グループ（Management Group）** スコープが加わっている。
>
> ```
> 管理グループ ＞ サブスクリプション ＞ リソース グループ ＞ リソース
> ```
>
> ロール割り当ては**下位に継承される**ため、
>
> - 「全社の監査担当は全サブスクリプションの `閲覧者`」→ 管理グループに割り当て、
> - 「このシステムの運用担当は当該 RG の `共同作成者`」→ リソース グループに割り当て、
>
> というように、**最小のスコープに割り当てる**のが原則。

#### 役割（ロール）にユーザを追加

- 上記のスコープを選択して、
- アクセス制御（IAM）を選択し、
- 追加ボタンを押下
  - 役割（ロール）を選択
  - 必要に応じて役割（ロール）にユーザを追加

> **補足（ユーザ個人ではなくグループに割り当てる）**: 実務では\
> **ロールの割り当て先はユーザ個人ではなく Azure AD グループにする**のが定石。\
> 人事異動のたびにロール割り当てを触る必要がなくなり、\
> 「誰が何を持っているか」の棚卸しもグループ単位で済む。
>
> また、恒久的に強い権限を配らず、\
> **PIM で必要なときだけ昇格させる**（[Azure AD Privileged Identity Management (PIM)](MS_AzureADPIM)）と、\
> [Azure Virtual Data Center](MS_AzureVDC) が指摘する\
> 「オペミス・オペレータ不正が最も多い事故」への備えになる。

#### カスタム・ロールの作成と利用

カスタム・ロールを作成してユーザを追加。

- [管理者の例](MS_RBAC)

- [作業者の例](MS_RBAC)

---

Tags: 移行, インフラストラクチャ, クラウド, Azure, セキュリティ
