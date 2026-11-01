# System Center

- [TOP](MS_FrontPage) > [仮想化アーキテクチャ](MS_VirtualizationArchitecture)
  - System Center
  - [SCVMM 機能一覧](MS_SCVMMFeatures)

## 概要

Microsoft のオンプレミス向け統合管理製品スイート。\
サーバ、仮想化基盤、クライアントの構成・監視・バックアップ・運用自動化を担当する。

> **補足（現在の位置づけ）**: System Center は現在も提供されており、\
> **System Center 2025** がリリースされている。ただし、
>
> - **Configuration Manager（SCCM）** は **Microsoft Configuration Manager** に改称され、\
>   クラウド側の **Microsoft Intune** と連携する構成（共同管理）が標準になっている。
> - **Operations Manager（SCOM）** の監視は、\
>   クラウド側では **Azure Monitor** が担当する。
> - **Virtual Machine Manager（SCVMM）** が管理する Hyper-V 基盤は、\
>   **Azure Local**（旧 Azure Stack HCI）や **Azure Arc** 経由の管理へ広がっている。
>
> つまり、本ページが列挙する各製品は\
> **「オンプレミス側の担当」として残りつつ、対応するクラウド側サービスと対になっている**\
> と理解しておくとよい。

## 製品

### Configuration Manager

- System Center Configuration Manager (SCCM)
- クライアント、サーバーの構成マネージャ

- 機能
  - リモート制御
  - 修正プログラム管理
  - ソフトウェア配布
  - オペレーティング システム展開
  - ネットワーク アクセス保護
  - ハードウェア / ソフトウェア インベントリ

> **補足**: 上記の「修正プログラム管理」は [WSUS](MS_WSUS) を内部で利用する。\
> SCCM を導入している環境では、WSUS 単体で運用するのではなく\
> **SCCM がソフトウェア更新ポイントとして WSUS を制御する**構成になる。\
> なお、「ネットワーク アクセス保護（NAP）」は\
> **Windows Server 2012 R2 で非推奨、2016 で削除**されている。

### Data Protection Manager

- System Center Data Protection Manager (SCDPM)
- バックアップなどを行う（ファイル・サーバー向け）。

> **移行メモ（正誤）**: 元ページの「バックアップなどのを行う」は\
> 「バックアップなどを行う」の誤記と判断し、修正した。

> **補足**: SCDPM はファイル サーバに限らず、\
> Hyper-V 仮想マシン、SQL Server、Exchange、SharePoint のバックアップも扱う。\
> クラウドへの退避は **Azure Backup** と組み合わせて行う。

### Operations Manager

- System Center Operations Manager (SCOM)
- コンピューターのサービス、デバイス、運用状況を監視

> **補足**: 監視対象ごとの知識は\
> **管理パック（Management Pack）** という単位で追加する。\
> 製品ベンダから提供される管理パックを導入することで、\
> 対象製品の推奨監視項目がそのまま適用できる点が SCOM の特徴である。\
> [SCVMM 機能一覧](MS_SCVMMFeatures)の「自動ワークロード分散（PRO 機能）」は、\
> この SCOM の監視結果を SCVMM に渡すことで成立している。

### Service Manager

- System Center Service Manager (SCSM)
- IT サービス管理のベスト プラクティスを\
  自動化および適合するための統合プラットフォーム

> **補足**: ここで言う「ベスト プラクティス」は **ITIL / MOF** を指し、\
> インシデント管理・問題管理・変更管理といったプロセスを実装する。\
> SCCM や SCOM から構成情報・障害情報を取り込み、\
> CMDB（構成管理データベース）として一元化する役割を持つ。

### Virtual Machine Manager

- [SCVMM 機能一覧](MS_SCVMMFeatures)
- System Center Virtual Machine Manager (SCVMM)
- VM を管理する機能（Azure の管理ポータル的な）

### Orchestrator

データ センターのためのワークフロー管理ソリューション。

> **補足**: GUI でアクティビティを繋いで運用手順を自動化する製品で、\
> 上記の各製品や外部システムを「統合パック」経由で呼び出せる。\
> 現在、同種の用途では **Azure Automation** や **Power Automate** が使われることが多い。

## 参考

- 本 Wiki 内
  - [仮想化アーキテクチャ](MS_VirtualizationArchitecture)
  - [SCVMM 機能一覧](MS_SCVMMFeatures)
  - [Hyper-V](MS_HyperV)
  - [WSUS](MS_WSUS)

---

Tags: インフラストラクチャ, Windows, 仮想化
