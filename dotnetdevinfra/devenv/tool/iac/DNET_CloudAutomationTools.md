# クラウド・インフラ自動化ツール

- 戻る（[構築](DNET_ServiceConstruction)）
  - クラウド・インフラ自動化ツール

## 概要

- 昨今、熱くなってきた。
- [クラウド・インフラ自動化](MS_CloudInfraAutomation)も参考にして下さい。

## 詳細

- メーカとしては[HashiCorp](#hashicorp)社が有名。

- ツールとしては、シェア（[シェア](DNET_Share)の該当節を参照）を分析すると、\
  Ansible、Terraform の二強と思われる。

### 区分

#### VM構成

VMの外を弄るので、

- 主にクラウドのAPI側を操作する。

#### VMカスタマイズ

VM外と内を弄るので、

- クラウドのAPIを操作しつつ
- OS内部を構成する。

#### インフラストラクチャ管理

- カスタム VM イメージ作成の自動化
- インフラストラクチャ構築プロセス自動化
- クラウド＆オンプレミスのアクション

#### デプロイと配信

[CI/CD](MS_CICD)系のツール

### ツール

- [VM構成](#vm構成)
  - [Ansible](DNET_Ansible)
  - [Chef](DNET_Chef)
  - [Puppet](DNET_Puppet)

- [VMカスタマイズ](#vmカスタマイズ)
  - [cloud-init](DNET_CloudInit)

- [インフラストラクチャ管理](#インフラストラクチャ管理)
  - [Packer](DNET_Packer)
  - [Terraform](DNET_Terraform)

- [デプロイと配信](#デプロイと配信)
  - [Jenkins](MS_Jenkins)

### AWS系

- [AWS CloudFormation](DNET_AWSCloudFormation)

### Azure系

[クラウド・インフラ自動化](MS_CloudInfraAutomation)の該当節を参照。

## 参考

### Qiita

- IaCの運用が辛い原因は考え方じゃなくてツールだと言いたい\
  https://qiita.com/billthelizard/items/f71592e5cfd044075259

### HashiCorp

- HashiCorp - Wikipedia\
  https://en.wikipedia.org/wiki/HashiCorp

- HashiCorp: Infrastructure enables innovation\
  https://www.hashicorp.com/

- HashiCorpの成功は、\
  コミュニティのおかげでエンタープライズ市場へ浸透できているからだ。\
  HashiCorp CEOデイブ・マクジャネット氏インタビュー － Publickey\
  https://www.publickey1.jp/blog/18/hashicorp_ceo_davemcjanet.html

#### 販社

- HashiCorp ソフトウェアでデータセンターを\
  構築・管理・運用するツール群 - CREATIONLINE, INC.\
  https://www.creationline.com/hashicorp

- 地球上でもっとも洗練された開発環境を目指す。\
  HashiCorp社の主催する開発者の祭典\
  HashiConf'19に参加 | セキュリティ対策のラック\
  https://www.lac.co.jp/lacwatch/people/20191023_001946.html

#### Qiita

- DevOpsを支える今話題のHashiCorpツール群について メモ\
  https://qiita.com/SatoshiShinohara/items/8129ae983efad6e6ac93

---

Tags: 移行, 開発環境, クラウド, 自動化, 開発基盤
