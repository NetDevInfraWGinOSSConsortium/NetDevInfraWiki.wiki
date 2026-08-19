# AzureのPoC環境を構築する

- 戻る（[Azure](MS_Azure)、[Microsoft Azure Active Directory](MS_AzureActiveDirectory)）
  - [Azureの評価環境を入手する](MS_AzureTrialEnvironment)
  - [AzureのPoC環境を契約する](MS_AzurePoCContract)
  - AzureのPoC環境を構築する
  - [Azure上に素早く環境を構築する](MS_AzureQuickSetup)
  - [AzADのテナント作成方法](MS_AzureADTenantCreation)
  - [Azure Subscriptionの管理@エンプラ](MS_AzureSubscriptionMgmt)\
    ＞ [Azure Subscriptionの管理手順@エンプラ](MS_AzureSubscriptionMgmtSteps)
    - [Azureによる基盤開発法](MS_AzureInfraDevelopment)
    - [Azureの高可用性設計](MS_AzureHighAvailability)
    - [Azureの監視と管理](MS_AzureMonitoring)
    - [Azureのアクセス制御と権限](MS_AzureAccessControl)

## 概要

主にアカウント権限、バックアップ、スナップショットなど（その他は[参考](#参考)を参照）。

## 詳細

### 権限

#### テナント構築管理アカウントの例

[AzADのテナント作成方法](MS_AzureADTenantCreation)を参照。

#### 作業者用カスタム・ロールの例

[Role Based Access Control (RBAC)](MS_RBAC)を参照。

> **補足（PoC でも権限は分けておく）**: PoC だからと\
> 全員に**所有者（Owner）**を渡すと、次の問題が起きる。
>
> | 問題 | 内容 |
> |---|---|
> | **誤削除** | リソース グループごと消える。PoC でも作り直しの手戻りは大きい |
> | **権限の付与** | Owner は**他人に権限を配れる**ため、統制が効かなくなる |
> | 課金 | 誰でも高価な SKU を作れる |
>
> 最低限、次のように分けるだけで事故は大きく減る。
>
> | 役割 | 組み込みロール |
> |---|---|
> | 管理者（1〜2 名） | **所有者** |
> | 作業者 | **共同作成者**（権限付与だけができない） |
> | 閲覧のみ | **閲覧者** |
>
> さらに、**リソース ロック**（`CanNotDelete`）を\
> Bastion や VNET など「壊されると復旧が面倒なもの」に掛けておくと\
> 効果が高い。\
> 詳細は[Azureのアクセス制御と権限](MS_AzureAccessControl)を参照。

### 構築

#### [Azure Bastion](MS_AzureBastion)

#### VM起動後の開発環境のセットアップ

- [VM起動後の開発環境のセットアップ（.NET開発基盤部会 Wiki）](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?VM%E8%B5%B7%E5%8B%95%E5%BE%8C%E3%81%AE%E9%96%8B%E7%99%BA%E7%92%B0%E5%A2%83%E3%81%AE%E3%82%BB%E3%83%83%E3%83%88%E3%82%A2%E3%83%83%E3%83%97)
  - VM 起動後の開発環境のセットアップ（Windows）
  - VM 起動後の開発環境のセットアップ（Linux）

### 運用

|比較項目|スナップショット|[Azure Backup](MS_AzureBackup)|
|---|---|---|
|目的|一時的な状態の保存（短期的な保護）|災害復旧や長期的なデータ保護|
|保存場所|同一ストレージアカウント、またはマネージドディスク上|Azure Recovery Services コンテナー|
|管理・自動化|手動作成が基本、自動化にはスクリプトなどが必要|バックアップポリシーで自動実行・保持管理が可能|
|復元粒度|通常はディスク単位の復元|ファイル単位やディスク単位、VM 全体など多様|
|保持期間|保持期間は設計次第（長期保存には非推奨）|短期・長期（数日〜数年）を柔軟に設定可能|
|コスト|フルコピー扱いで容量課金（コスト高）|Backup Vault に保存、圧縮・重複排除ありでコスト効率よし|
|整合性|クラッシュ整合性が基本（整合性保証は弱い）|アプリ整合性（VSS など）対応|

※ [VM復元ポイント](MS_VMRestorePoint)は VSS を使うので上記の表中では Azure Backup 寄り。\
※ 機能的には VM復元ポイントで事足りるが、Azure Backup がワンストップで楽そう。

> **補足（この表の要点は「整合性」の行）**: 一覧の中で\
> 実務上の判断を決めるのは**整合性**である。
>
> | 整合性のレベル | 意味 | 復元後どうなるか |
> |---|---|---|
> | **クラッシュ整合性** | ある瞬間のディスクをそのまま写した状態 | **電源を引き抜いた直後**と同じ。OS は起動するが、DB はロールバックが要る |
> | **ファイル システム整合性** | ファイル システムのメタデータは整合 | OS レベルは無事。アプリのデータは保証されない |
> | **アプリケーション整合性** | **VSS で各アプリに書き込みを止めさせてから取得** | **DB を含めてそのまま使える** |
>
> したがって、
>
> - **アプリを止めずに DB ごと確実に戻したい** → **Azure Backup**（アプリ整合）
> - **作業前に「一応取っておく」** → スナップショット（クラッシュ整合で十分）
>
> という使い分けになる。\
> VSS の仕組みそのものは\
> [Volume Shadow Copy Service (VSS)](MS_VolumeShadowCopyService)、\
> オンプレミスでの同じ議論は[Hyper-V バックアップ](MS_HyperVBackup)を参照。
>
> なお、**マルチディスク構成では単純なスナップショットが危険**である。\
> ディスクごとに取得時刻がずれるため、\
> **ディスク間で整合が取れない**（ストライプや DB のデータ／ログ分離で問題になる）。\
> 本文が「マルチディスクの場合：VM復元ポイント」としているのは\
> **複数ディスクを同一時点で取得できる**ためであり、正しい使い分けである。

#### スナップショット

- 通常は、VHD のスナップショット：[手順](MS_AzureQuickSetup)
- マルチディスクの場合：[VM復元ポイント](MS_VMRestorePoint)

#### バックアップ

- [Azure Backup](MS_AzureBackup)\
  バックアップ・ソリューション
- [Azure Site Recovery](MS_AzureSiteRecovery)\
  サイト・レベルの DR ソリューション

> **補足**: この 2 つの使い分け（データ復元 ⇔ サービス継続）は\
> [Azureの障害復旧](MS_AzureDisasterRecovery)で表にまとめてある。

## 参考

### Azure Backupとスナップショット

- Azure Backup とスナップショットの違いをわかりやすく解説 | AI総合研究所\
  https://www.ai-souken.com/article/azure-backup-snapshot-differences

#### バックアップ・リストア

- Azure VM バックアップの概要\
  https://learn.microsoft.com/ja-jp/azure/backup/backup-azure-vms-introduction
- クイックスタート: Azure で仮想マシンをバックアップする\
  https://learn.microsoft.com/ja-jp/azure/backup/quick-backup-vm-portal

#### スナップショット

- 仮想ハード ディスクの Azure スナップショットを作成する\
  https://learn.microsoft.com/ja-jp/azure/virtual-machines/snapshot-copy-managed-disk

---

Tags: 移行, インフラストラクチャ, クラウド, Azure
