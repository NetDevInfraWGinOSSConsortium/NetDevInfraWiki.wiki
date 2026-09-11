# Packer

- [戻る](DNET_CloudAutomationTools)

## 概要

- オープンソースのOSイメージ作成ツール

  - HashiCorp（[クラウド・インフラ自動化ツール](DNET_CloudAutomationTools)の該当節を参照）社が開発・提供。
  - ライセンスは、Mozilla Public License 2.0。

  - 様々なプラットフォームに対応している
    - AWS、GC、Azure
    - Docker、OpenStack
    - VirtualBox、VMware

- [Ansible](DNET_Ansible)や[Terraform](DNET_Terraform)と組み合わせて利用可能なので、\
  [シェア](DNET_Share)というより、トレンドに乗っている技術と言った印象。

## 詳細

...。

## 参考

- PackerとTerraformで始めるミニマムなAWS構成管理 - sometimes I laugh\
  https://sil.hatenablog.com/entry/aws-minimum-configuration-management-by-packer-and-terraform

### Qiita

- packer と terraform と ansible でインフラを作る\
  https://qiita.com/kanagi/items/6af87a3a59e70e7e06db
- [初心者歓迎] Packer + Ansible + TerraformでWordPressを構築\
  https://qiita.com/jkkitakita/items/805bc6dcfebcdbd47c00
- 闇の深い AMI を Packer で Infra as Code する\
  https://qiita.com/sasasin/items/83d91b635e04dd206b5a

### ユーザ企業の情報

- リリース/構成管理: Ansible/Packer編\
  「若手エンジニアのためのDevOps入門」(8) | さくらのナレッジ\
  https://knowledge.sakura.ad.jp/14404/

- Packer+AnsibleによるAMIの作成 ｜ Developers.IO\
  https://dev.classmethod.jp/server-side/ansible/build_ami_with_packer_using_ansible/

### その他サイト

- マシン・イメージを自動構築し、作業効率を高める\
  Packer入門 | Think IT（シンクイット）\
  https://thinkit.co.jp/story/2015/04/13/5875

> **補足**：本文の「ライセンスは、Mozilla Public License 2.0」は当時の記述。
> HashiCorp は 2023 年 8 月に Packer を含む製品群のライセンスを
> BUSL（Business Source License）1.1 へ変更している。

> **移行メモ**
>
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, Packer, HashiCorp, マシンイメージ, AMI, IaC, インフラ自動化, Ansible, Terraform
