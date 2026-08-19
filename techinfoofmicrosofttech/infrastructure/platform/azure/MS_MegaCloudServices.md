# メガクラウドサービス

- 戻る（[クラウド](MS_Cloud)）
  - メガクラウドサービス
  - [クラウド利用時の注意事項](MS_CloudUsageConsiderations)

## 概要

いい感じの比較資料があったので項を追加。

## 詳細

### [Azure](MS_Azure)

### AWS

- [Amazon Web Services（.NET開発基盤部会 Wiki）](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Amazon%20Web%20Services)

### GCP

- [Google Cloud Platform（.NET開発基盤部会 Wiki）](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Google%20Cloud%20Platform)

> **補足（3 クラウドの主要サービスの対応表）**: 名称が違うだけで\
> 役割は概ね対応する。移行や比較検討の際の見取り図として挙げておく。
>
> | 分野 | **Azure** | **AWS** | **GCP** |
> |---|---|---|---|
> | 仮想マシン | [Azureの仮想マシン](MS_AzureVirtualMachine) | EC2 | Compute Engine |
> | オブジェクト ストレージ | [Blob Storage](MS_AzureStorage) | **S3** | Cloud Storage |
> | ブロック ストレージ | マネージド ディスク | **EBS** | Persistent Disk |
> | 仮想ネットワーク | [VNET](MS_AzureVirtualNetwork) | **VPC** | VPC |
> | 負荷分散 | [Load Balancer / App Gateway](MS_AzureGatewayAndLB) | ELB（ALB/NLB） | Cloud Load Balancing |
> | **RDBMS（PaaS）** | [Azure SQL Database](MS_AzureSQLDatabase) | **RDS / Aurora** | Cloud SQL |
> | NoSQL | Cosmos DB | DynamoDB | Firestore / Bigtable |
> | **FaaS** | [Azure Functions](MS_AzureFunctions) | **Lambda** | Cloud Functions |
> | **Kubernetes** | [AKS](MS_AKS) | EKS | **GKE** |
> | ID 基盤 | [Microsoft Entra ID](MS_AzureActiveDirectory) | IAM | Cloud IAM |
> | 監視 | [Azure Monitor](MS_AzureMonitoring) | CloudWatch | Cloud Monitoring |
> | 専用線 | [ExpressRoute](MS_AzureExpressRoute) | Direct Connect | Cloud Interconnect |
>
> ただし、**「対応する」＝「同じように使える」ではない**。\
> 後掲の「つまずきポイント」が示すとおり、\
> **細部の仕様の違いが設計判断を変える**。\
> 特に[Azureの仮想マシン](MS_AzureVirtualMachine)で述べた\
> **「AZ をミニリージョンとして使用しない」**（AWS ではサブネットが\
> AZ に固定されるが Azure では固定されない）は、\
> **同じ設計を持ち込むと破綻する**典型例である。

## 参考

### Qiita

- AWS/Azure/GCP サービス比較 2020.08\
  https://qiita.com/hayao_k/items/906ac1fba9e239e08ae8

### 知って安心！AWS・Azureのつまずきポイント

http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/

- なんとなく、
  - NW 系
  - 課金系
    - 従量課金の基礎知識
    - 価格やライセンス規約の改定

  が多い気がする。

- あとは、
  - [仮想化](MS_VirtualizationArchitecture)系技術の一般的な話。
  - その他のソフトウェア個別の仕様の話。

> **補足（この分類が本ページで最も有用）**: 「NW 系と課金系が多い」という\
> 観察は的確で、**クラウド特有のつまずきの構造**を言い当てている。
>
> なぜこの 2 つに偏るのか。
>
> | 分野 | 偏る理由 |
> |---|---|
> | **NW 系** | **オンプレの常識が通用しない**。SDN であり、ブロードキャストが通らない、IP は基盤が管理する、経路が暗黙に存在する |
> | **課金系** | **「作ったら課金される」という感覚が無い**。止めても課金される、規約が改定される |
> | 仮想化系 | オンプレの仮想化と同じ問題（一時ディスク、スナップショット） |
>
> つまり、**技術的に難しいから躓くのではなく、\
> 「前提が違うことに気付かない」から躓く**。
>
> 以下に挙げられている個別事例も、ほぼすべてが\
> **「オンプレならこうだったのに」**という形をしている。\
> 逆に言えば、**前提の違いを事前に把握しておけば防げる**ものが多い。
>
> なお、この連載は 2016〜2017 年のものであり、\
> **既に解消された事例も含まれる**（後述の各項で補足する）。

#### AWS

- ［AWS 失敗と対策］
  - 誤って仮想マシンを完全消去してしまう\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/041400001/
  - 仮想マシンの IP アドレスが勝手に変更される\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/041400002/
  - AMI を作成すると仮想マシンが再起動する\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/041400003/
    - AMI とは、OS イメージの AMI（Amazon Machine Image）の事らしい。
    - [VSS](MS_VolumeShadowCopyService)的な仕組みを使用しているので「no reboot」指定が可能らしい。
  - 仮想マシンの停止/起動でデータが消える\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/041400004/
    - インスタンス ストア、ローカル ストレージ（Azure の場合）の事らしい。
    - エフェメラル ディスク（揮発性ディスク）とも呼ばれる。
  - 複数の仮想マシンでストレージを共有できない\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/041400005/
    - Amazon Elastic Block Store (Amazon EBS) では共有ディスクを作成できない。
    - Azure File Storage は、SMB を使った共有などはできるもよう。SMB3.0 は共有ディスクに対応している。
  - S3 のリージョン選択ミスで遅延\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/042800010/

    > リージョン（データセンター）をまたがると、遅延だけでなく課金も。

  - 誰でも S3 へアクセス可能に\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/042800011/

    > バケット単位の公開／非公開を設定可能なバケットポリシーの設定ミス。

  - 動的コンテンツが実行されない\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/042800012/

    > Web サーバとしては機能するけど、CGI 系を動かす機能はない（あたりまえ）。

  - バケット名に「.」を使うとエラーに\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/042800013/
    - ワイルドカード証明書の問題らしい。
    - そもそも「.」は、[JWT](MS_JWT)のように URL 中で使用できるが、\
      FQDN 名中で使用すると、それはドメインの区切りになるから使わないのが筋。
  - ファイルにログを追記できない\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/042800014/

    > 「S3 へアップロードしたファイルには、テキストであろうと追記ができない。」らしい。

- ［AWS コストの落とし穴］
  - S3 の割安オプションは逆に高い\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/022200021/

    > 価格改定で S3 スタンダードクラスだけが値下げされたためらしい。

  - Oracle の必要ライセンスが 2 倍に\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/022200022/

    > ライセンス規約を改定したためらしい。

  - VM 停止させると固定 IP に課金\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/022200023/

- ［Aurora の落とし穴］
  - フェイルオーバー時に接続先が切り替わらない\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/042600029/
  - 読み込みエンドポイントで分散されない\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/042600030/

> **補足（AWS の事例のうち、Azure でも同じもの）**: 列挙された事例の多くは\
> **AWS 固有ではなく、クラウド共通の性質**である。
>
> | AWS の事例 | Azure での対応する話 |
> |---|---|
> | **停止/起動でデータが消える**（インスタンス ストア） | **一時ディスク（D:）**（[Azureの仮想マシン](MS_AzureVirtualMachine)） |
> | **IP アドレスが勝手に変わる** | **動的 IP**（[Azureの仮想マシン](MS_AzureVirtualMachine)の「IP 固定」） |
> | **VM 停止で固定 IP に課金** | **静的パブリック IP の保持課金**（[Azureの課金](MS_AzureBilling)） |
> | **誰でも S3 へアクセス可能に** | **ストレージのパブリック アクセス**（[AzureのPoC環境を契約する](MS_AzurePoCContract)） |
> | リージョン跨ぎで遅延・課金 | **下り転送（egress）課金**（[Azureの課金](MS_AzureBilling)） |
> | 共有ディスクを作れない | Azure 共有ディスク／Azure Files（[Azureの高可用性設計](MS_AzureHighAvailability)） |
>
> **本文が既に「Azure の場合」と併記している**箇所が複数あるとおり、\
> 著者もこの共通性を意識している。\
> **1 つのクラウドで学んだ失敗は、他でも役に立つ**ということでもある。
>
> なお、最新化として、
>
> | 事例 | 現在 |
> |---|---|
> | 誰でも S3 へアクセス可能に | **2023 年以降、新規バケットは既定でパブリック アクセス ブロック** |
> | EBS で共有ディスクを作れない | **EBS マルチアタッチ**が提供された（io1/io2） |
> | AMI 作成で再起動する | **既定で再起動なし**に変更済み |
>
> といった改善がある。

#### Azure

- ［Azure 失敗と対策］
  - 仮想マシンが意図せず再起動される\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/041900006/

    > SLA は二台以上で保証。みたいな話。

  - ネットワークカードの情報が不要なのに蓄積される\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/041900007/

    > 今の所、簡易修正ツール＋再起動で対応らしい。時期に OS レベルで対応されるかも。

  - 仮想マシンのサイズを変更できないことがある\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/041900008/

    > A シリーズのみが動作する物理サーバークラスタにクラスタを作成すると、D、Dv2 シリーズに変更できない。\
    > みたいな物理サーバークラスタ依存の話があるもよう。

  - 仮想マシンの NIC の枚数に制限がある\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/041900009/
    - インスタンスサイズによって NIC の枚数も規定されている。
    - 複数の NIC を持つ VM は仮想ネットワーク上に構築しなくてはならない。
  - 仮想ネットワーク上の仮想マシン間でアクセスできない\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/051100015/
    - ルーティングを起動中のネットワークの設定で設定しているようなので、間隔を開けて起動する必要がある模様。
    - Azure は、サブネット < [VNET](MS_AzureVirtualNetwork) ⇔ オンプレ NW 間に既定のルーティングを提供しているため、ルートの構成と管理は必要無いらしい。
  - 強制トンネリングを行うと仮想マシンがアクセス不能に\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/051100016/
    - 強制トンネリングとは、Azure 上の仮想ネットワークの Default Gateway を、Azure 以外の場所（VPN 機器など）に向ける設定のことを言っているらしい。
    - 現象は、\
      (1) 強制トンネリングの先の VPN 機器などに Internet へのルーティングが設定されていないため。\
      (2) もう一つは、エンドポイントからの通信も強制トンネリングの先の VPN 機器に転送されるようになるため。
    - 対策は、VPN 機器の設定を、\
      (1) インターネットにルーティングし NAT をするように変更する。\
      (2) ・・・。
  - Site-to-Site VPN 接続時にファイルのコピーが遅くなる\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/051100017/

    > [イーサネットと VPN 間で MTU サイズが異なっているなど。](MS_NetworkMonitoringAndPacketAnalysis)

  - 再起動すると IP アドレスが変わる\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/051100018/

    > AWS と同じで IP を固定できる。FQDN 名を使用するなどの手段も検討。

  - 構築済みの仮想マシンを仮想ネットワークに移せない\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/051100019/

    > 移せないのは単純に仕様。VM 作成時にリージョンではなく仮想ネットワークを選択する。

- ［SQL DW の落とし穴］
  - 大きいリソースの割り当てで遅くなる\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/042000025/
  - 外部テーブルにデータ追加するたび手間発生\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/042100026/
  - 復元ポイントから作ったサーバーにログインできない\
    http://itpro.nikkeibp.co.jp/atcl/column/16/041400085/042400028/

> **補足（Azure の事例の最新化）**: 記事は 2016 年のもので、\
> **多くは既に解消または改善されている**。
>
> | 事例 | 現在 |
> |---|---|
> | **VM が意図せず再起動される** | 現在も**計画メンテナンスは発生**するが、**メモリ保持更新**で再起動を伴わないものが増えた（[Azureの高可用性設計](MS_AzureHighAvailability)） |
> | NIC の情報が蓄積される | 解消済み |
> | **VM サイズを変更できない** | **現在も存在する制約**。**割り当て解除すれば変更できる**（[Azureの評価環境を入手する](MS_AzureTrialEnvironment)） |
> | NIC の枚数制限 | **現在も存在**（VM サイズ依存） |
> | **VM を VNET に後から移せない** | **現在も仕様**。作成時に決める |
> | 強制トンネリング | **現在も同じ**（[Azureのアウトバウンド設計](MS_AzureOutboundDesign)） |
> | SQL DW | **Azure Synapse Analytics** に発展（さらに Microsoft Fabric へ） |
>
> つまり、**「解消されたもの」と「今も仕様として残るもの」が\
> 混在している**。
>
> 今も残るものは、いずれも\
> **「作成時に決めたら変えられない」**という性質のもので、\
> [Azureのサブネッティング](MS_AzureSubnetting)の\
> 「VNET のアドレス空間は後から縮小できない」と同じ構造である。\
> **設計の初期に決める項目**として意識しておく必要がある。

---

Tags: 移行, インフラストラクチャ, クラウド, Azure
