# クラウド

- [TOP](DNET_FrontPage) > [SaaS設計のポイント](DNET_SaaSDesignPoints)
- 戻る（[SaaS設計のポイント](DNET_SaaSDesignPoints)）

## 概要

クラウドのいろいろ。

## 詳細

### メガクラ（メガクラウド）

#### [Microsoft Azure](MS_Azure)

- Microsoftが提供するクラウドプラットフォーム
- エンタープライズ向けに強い
- Windowsとの親和性が高い
- ハイブリッドクラウド対応

#### [Amazon Web Services](DNET_AmazonWebServices)

- 最大シェアのクラウドプラットフォーム
- 豊富なサービスラインナップ
- 先行者優位

#### [Google Cloud Platform](DNET_GoogleCloudPlatform)

- Googleが提供するクラウドプラットフォーム
- BigQueryなどデータ分析に強い
- Kubernetesの本家

### PaaS

#### メガクラのPaaS

最近影が薄くなってきた（[Open PaaS](#open-paas)や[CaaS](#caas)に押され）。

...が、多分、結構、使われているしコンテナ対応もされてきている。

- Azure App Service
- AWS Elastic Beanstalk
- Google App Engine

#### その他のPaaS

- [LINEのPaaS](DNET_LINEPaaS)
- [Firebase](DNET_Firebase)

#### [Open PaaS](DNET_OpenPaaS)

オープンソースのPaaS実装

- Cloud Foundry
- OpenShift
- Heroku

#### [CaaS](DNET_OpenPaaS)

Container as a Service

- [Kubernetes](DNET_Kubernetes)
- Amazon ECS
- Azure Container Instances
- Google Kubernetes Engine (GKE)

#### [FaaS](DNET_FaaS)

Function as a Service（サーバーレス）

- AWS Lambda
- Azure Functions
- Google Cloud Functions

### SaaS

#### DBaaS

Database as a Service

- Azure SQL Database
- Amazon RDS
- Google Cloud SQL
- MongoDB Atlas

#### IDMaaS

Identity Management as a Service

- [Azure AD](MS_AzureAD)
- Auth0
- Okta

#### , etc.

その他の様々なSaaS

- ストレージ：Dropbox, Google Drive, OneDrive
- コミュニケーション：Slack, Microsoft Teams
- CRM：Salesforce, Dynamics 365
- メール：Office 365, Gmail

## 比較

### サービス

クラウドプロバイダー間のサービス対応表

**参考：**
- [AWSとAzureのサービス名対比表 | Ryuzee.com](https://www.ryuzee.com/contents/blog/7106)
- [AWS/Azure/GCPサービス比較 2020.08 - Qiita](https://qiita.com/hayao_k/items/906ac1fba9e239e08ae8)
- [AWS サービスと Azure サービスの比較 - Azure Architecture Center](https://docs.microsoft.com/ja-jp/azure/architecture/aws-professional/services)

### コントロール

管理・セキュリティ機能の比較

| # | AWS | Azure | GCP |
| --- | --- | --- | --- |
| 1 | Config | [Azure Resource Manager (ARM)](MS_AzureResourceManager) | ？ |
| 2 | Cognito Role Based Access Control | [Role Based Access Control (RBAC)](MS_RoleBasedAccessControl) | ？ |
| 3 | Security Groups + Network-ACL | [Network Security Groups (NSG)](MS_NetworkSecurityGroup) | ？ |

## クラウドの選択

### 選択基準

- **既存技術スタック**：使用している言語やフレームワークとの親和性
- **企業規模**：スタートアップ vs エンタープライズ
- **地理的要件**：データセンターの場所、法規制
- **コスト**：従量課金モデルの比較
- **サポート**：日本語サポート、SLA

### ハイブリッド・マルチクラウド

- **ハイブリッドクラウド**：オンプレミスとクラウドの併用
- **マルチクラウド**：複数のクラウドプロバイダーの併用
- **ベンダーロックイン回避**
- **災害対策**

## 参考

- [クラウド - マイクロソフト系技術情報 Wiki](MS_Cloud)
- [Azure](MS_Azure)
- [AWS](DNET_AmazonWebServices)
- [GCP](DNET_GoogleCloudPlatform)

---

Tags: 移行, クラウド, Azure, AWS, GCP