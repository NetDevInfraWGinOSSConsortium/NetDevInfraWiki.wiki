# クラウド

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure)
  - クラウド

## 概要

クラウド系のトピック纏め。

## 詳細

### 構成

簡単に言うと、各種[仮想化技術](MS_VirtualizationArchitecture)に、\
セルフサービス・ポータルを付けたサービスみたいな感じ。

### 提供形態

#### IaaS

- セルフサービスポータルによるVM貸し。的な。
- 加えて、様々なネットワーク・サービスがある。

#### PaaS

- セルフ・サービス・ポータルによる、\
  アプリケーション実行環境となるコンテナ貸し。的な。
- 初期の [Azure](MS_Azure)は [.NET](MS_DotNetLanguages)の PaaS しかなかったりした。
- OSSのPaaSとして、[Open PaaS](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Open%20PaaS)というジャンルがある。

#### CaaS

- [PaaS](#paas)より、分離独立した新ジャンル。
  - CF の BuildPack を Dockerで代替したような感じ。
  - [PaaS](#paas)より下位レイヤ（[IaaS](#iaas)側）に位置付けられる。
- プロダクト
  - [OpenShift](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Open%20PaaS#l45b0b87)
  - [Kubernetes](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Kubernetes)
  - [Azure Container Instances (ACI)](MS_AzureContainerInstances)
  - Elastic Container Service (ECS)

#### FaaS

[FaaS - 開発基盤部会 Wiki](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?FaaS)

#### SaaS

サービス（Webサービス）としてのソフトウエア提供。

#### XaaS

- DaaS\
  VDI（Virtual Desktop Infrastructure：仮想デスクトップ基盤）サービス
- DBaaS\
  RDBMSやNoSQLなど、データベースのマネージドサービス
- IDMaaS
  - [認証基盤](MS_AuthenticationInfrastructure)（IdP＋STS）のマネージドサービス
  - [ディレクトリ サービス](MS_DirectoryService)と、[SAML](MS_SAML)、[OpenID / OAuth / OpenID Connect](MS_OpenIDOAuth)。
- [mBaaS](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?mBaaS)
  - 上記 IDMaaS ＋ Resource Server 的な。
  - モバイル・アプリケーションのバックエンドのマネージドサービス

#### 管理比較

| 管理の主体と内容 | SaaS | PaaS | IaaS | オンプレ |
| --- | --- | --- | --- | --- |
| HW, NW | ベンダ | ベンダ | ベンダ | 自社 |
| OS, ミドル | ベンダ | ベンダ | 自社 | 自社 |
| アプリ | ベンダ | 自社 | 自社 | 自社 |
| 迷惑メール対策、ウィルス対策などの運用 | ベンダ or 自社 | ベンダ or 自社 | 自社 | 自社 |
| 構築・運用、管理工数 | 小 | 中 | 大 | 大大 |

### メガクラウドサービス

（[メガクラウドサービス](MS_MegaCloudServices)）

- Azure（[メガクラウドサービス](MS_MegaCloudServices)）
- AWS（[メガクラウドサービス](MS_MegaCloudServices)）
- GCP（[メガクラウドサービス](MS_MegaCloudServices)）

### クラウド系開発

（[クラウド系開発](MS_CloudDevelopment)）

- コンテナ技術（クラウド系開発: [クラウド系開発](MS_CloudDevelopment)）
- クラウド設計パターン（クラウド系開発: [クラウド系開発](MS_CloudDevelopment)）
- クラウド・インフラ自動化ツール（クラウド系開発: [クラウド系開発](MS_CloudDevelopment)）

### クラウド利用時の注意事項

（[クラウド利用時の注意事項](MS_CloudUsageConsiderations)）

---

Tags: インフラストラクチャ, クラウド
