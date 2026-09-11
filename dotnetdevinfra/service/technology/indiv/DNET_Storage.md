# ストレージ

- [戻る](DNET_BigData)

## 概要

ストレージ...。

## 詳細

### 種類

#### ブロック

（元 Wiki では見出しのみで本文が無い。）

#### ファイル

（元 Wiki では見出しのみで本文が無い。）

#### オブジェクト

（元 Wiki では見出しのみで本文が無い。）

### プロトコル

#### FC-SCSI, iSCSI , FCoE, ATAoE

各種、[ブロック・ストレージ](#ブロック)接続のプロトコル。

- iSCSI\
  SCSIプロトコルを[Ethernet](#ethernet)上で使用する規格

- FC-SCSI\
  SCSIプロトコルを[Fibre Channel](#fibre-channel)上で使用する規格

- FCoE
  - SCSI -> [Fibre Channel](#fibre-channel) -> [Ethernet](#ethernet)経由でアクセス
  - SANとLANを[Ethernet](#ethernet)で統合できる。

- ATAoE
  - ATA -> [Ethernet](#ethernet)経由でアクセス
  - SANを低価格の標準技術を使って構築できる。

#### CIFS / NFS

[ファイル・ストレージ](#ファイル)のファイル共有向け。

#### REST（HTTP）

[オブジェクト・ストレージ](#オブジェクト)向け。

### 物理インターフェース

#### Host Bus Adapter (HBA)

コンピュータ本体に直接接続

#### Ethernet

イントラネット上でのTCP/IP通信。

#### Fibre Channel

- ギガビット級ネットワーク技術の一種
- 主に[SAN](#san)の構成要素としてデータセンタで使用されている。

### 接続方式（物理インターフェース + プロトコル）

#### DAS

DAS: Direct-Attached Storage (ダイレクト アタッチト ストレージ)

- 物理インターフェースは、[Host Bus Adapter (HBA)](#host-bus-adapter-hba)
- プロトコルには、ATA, SATA, SCSI, SAS, [Fibre Channel](#fibre-channel)など

#### NAS

NAS: Network-Attached Storage (ネットワーク アタッチト ストレージ)

- 物理インターフェースには、[Ethernet](#ethernet)
- プロトコルには、NFS, SMB, CIFS, AFP, WebDAV, iSCSIなど

#### DAFS

DAFS: Direct Access FileSystem (ダイレクトアクセス ファイルシステム)

- DCやクラスタ環境に最適化したNFSv4ベースのファイル共用プロトコル
  - 高速、低遅延なファイル・アクセス
  - ローカル・ファイル・システムと同様のセマンティクス（使用感）

- 通信層としてVIアーキテクチャを使用する
  - アプリケーション間でOSを介さずに通信が行える
  - RDMA転送と呼ばれる、ほかのノードのメモリを直接アクセスできる機能をサポート

※ Microsoft系ではSMB3.0の共有ボリューム (CSV) が該当しそう。

#### SAN

SAN: Storage Area Network (ストレージ エリア ネットワーク)

- 物理インターフェースには、[Fibre Channel](#fibre-channel)
- プロトコルには、[SCSI](#fc-scsi-iscsi--fcoe-ataoe)など

## 参考

https://twitter.com/tenn_25/status/1106211910087634944

- ストレージ技術用語解説 > オブジェクトストレージとは - Fujitsu Japan\
  http://www.fujitsu.com/jp/products/computing/storage/lib-f/tech/beginner/object-storage/

### ＠IT

- 【トレンド解説】ネットワークとの融合が進むストレージ\
  https://www.atmarkit.co.jp/fnetwork/trend/20020723/ipstorage.html
  - 特別企画：「DAFS」技術解説\
    https://www.atmarkit.co.jp/fnetwork/tanpatsu/07dafs/dafs01.html

> **移行メモ**
>
> - 本文の無い見出し（「種類」配下）は、その旨を明示した。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替えた。

---

Tags: 移行, ストレージ, DAS, NAS, SAN, DAFS, iSCSI, Fibre Channel, オブジェクトストレージ
