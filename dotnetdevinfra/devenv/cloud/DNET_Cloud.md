# クラウド

- 戻る（[SaaS設計のポイント](DNET_SaaSDesignPoints)）
  - クラウド

## 概要

クラウドのいろいろ。

## 詳細

### メガクラ

- [Microsoft Azure](MS_Azure)
- [Amazon Web Services](DNET_AWS)
- [Google Cloud Platform](DNET_GCP)

### PaaS

#### メガクラのPaaS

最近影が薄くなってきた

（[Open PaaS](DNET_OpenPaaS)や CaaS に押され）。

...が、多分、結構、使われているし\
コンテナ対応もされてきている。

#### その他のPaaS

- [LINEのPaaS](DNET_LINEPaaS)
- [Firebase](DNET_Firebase)

#### [Open PaaS](DNET_OpenPaaS)

#### CaaS

[Open PaaS](DNET_OpenPaaS) を参照。

#### [FaaS](DNET_FaaS)

### SaaS

- DBaaS
- IDMaaS
- , etc.

> **移行メモ**: 元ページでは「SaaS」配下の各項が見出しのみで本文が無い（書きかけ）。

### 比較

#### サービス

- AWSとAzureのサービス名対比表 | Ryuzee.com\
  https://www.ryuzee.com/contents/blog/7106
- AWS/Azure/GCPサービス比較 2020.08 - Qiita\
  https://qiita.com/hayao_k/items/906ac1fba9e239e08ae8
- AWS サービスと Azure サービスの比較 - Azure Architecture Center | Microsoft Docs\
  https://docs.microsoft.com/ja-jp/azure/architecture/aws-professional/services

#### コントロール

| # | AWS | Azure | GCP |
| --- | --- | --- | --- |
| 1 | Config | [Azure Resource Manager (ARM)](MS_AzureResourceManager) | ？ |
| 2 | Cognito Role Based Access Control | [Role Based Access Control (RBAC)](MS_RBAC) | ？ |
| 3 | Security Groups + Network-ACL | [Network Security Groups (NSG)](MS_AzureNSG) | ？ |

## 参考

### [クラウド](MS_Cloud) - マイクロソフト系技術情報 Wiki

---

Tags: 移行, クラウド, 開発環境, 開発基盤
