# CRMの高可用性オプション

- [TOP](MS_FrontPage) > [Dynamics CRM](MS_DynamicsCRM) > [CRMのインストールと構成](MS_CRMInstallation)
  - [CRMレポート拡張機能のインストール](MS_CRMReportingExtensions)
  - CRMの高可用性オプション

## 概要

- [役割グループ](MS_CRMServerRoles)に分割してインストールできる。
- それぞれのコンポーネントに高可用性ソリューションを適用できる。

> **補足（本ページの構成）**: 「役割ごとに分割できるから、\
> 役割ごとに別々の高可用性の手段を当てる」というのが本ページの骨子である。\
> [冗長化アーキテクチャ](MS_RedundancyArchitecture)で言えば、
>
> | 対象 | 手段 | 性格 |
> | --- | --- | --- |
> | フロントエンド | [NLB](MS_NLB) | ステートレスな負荷分散 |
> | [SQL Server](MS_SQLServer) | [WSFC](MS_MSCSWSFC) / [AlwaysOn](MS_SQLServerReplication) | ステートフルなフェイル・オーバ |
> | ドメイン コントローラ | 複数台 | もともと分散システム |
> | [E-mail Router](MS_CRMEmailRouter) | [クラスタリング](MS_MSCSWSFC) | フェイル・オーバ |
>
> という当て方になる。\
> **状態を持つか持たないかで手段が変わる**という原則が、\
> そのまま現れている構成である。

## 高可用性オプション（概要）

- Microsoft Dynamics CRM Server マルチプルサーバー トポロジのサポート\
  https://technet.microsoft.com/ja-jp/library/hh699756.aspx

### 同一LANへの配置を推奨

- CRM Server
- [SQL Server](MS_SQLServer)
- AD DC

### ハードウェアの検討事項

- 冗長電源
- RAID
- メモリ（ホットスワップ）
- [NIC チーミング](MS_NICTeaming)

## ネットワーク負荷分散（NLB）

### 前提

- [SQL Server](MS_SQLServer) は単一のコンピュータに分離されていること。
- 少なくとも以下の 2 つの役割のインストールが必要
  - Web アプリケーションサーバー
  - 組織 Web サービス

- 従って、以下の[役割グループ](MS_CRMServerRoles)が\
  ネットワーク負荷分散可能と言える。
  - フルサーバー
  - フロントエンドサーバー

### 手順

- Microsoft Dynamics CRM Server を複数のコンピュータにインストールする\
  https://technet.microsoft.com/ja-jp/library/Hh699803.aspx

#### NLBの構成

- プロトコル：（[TCP, UDP](MS_TCPUDP) の）"両方"
- 分散方法：ユニキャストモード
- アフィニティ：単一モード

> **補足（アフィニティ「単一」の意味）**: [NLB](MS_NLB) のアフィニティを\
> **単一**（Single）にすると、**同じクライアント IP からの要求が常に同じノードへ**\
> 振り分けられる（いわゆるスティッキー セッション）。\
> CRM の Web アプリケーションがセッション状態を持つため必要になる設定である。
>
> 反面、
>
> - **プロキシ経由**で多数のクライアントが同一 IP に見える環境では偏る
> - ノード障害時にセッションが失われる
>
> という弱点がある。後述の\
> 「[展開で NLB を使用する](#その他)」を有効にすると\
> WIF のセッション Cookie が暗号化・署名されるようになり、\
> ノード間でセッションを引き継げるようになる。

#### SPNの構成

- [SPN](MS_SPN)

#### CRM Serverのインストール

- 1 台目
  - ［展開オプションの指定］ページ → ［新しい展開の作成］
  - ［セキュリティ アカウントの指定］ページ → [SPN](MS_SPN) の構成で作成したアカウントを指定する。
- 2 台目
  - ［展開オプションの指定］ページ → ［既存の展開に接続し、必要な場合はアップグレードする］
  - ［セキュリティ アカウントの指定］ページ → [SPN](MS_SPN) の構成で作成したアカウントを指定する。

> **補足（両ノードで同じアカウントを使う理由）**: [SPN](MS_SPN) は\
> **サービス名とアカウントを 1 対 1 で結びつける**ため、\
> 仮想クラスター名に対する SPN は 1 つのアカウントにしか登録できない。\
> したがって、全ノードの [CRMAppPool](MS_CRMAppPool) を\
> **同一のドメイン アカウント**で動かす必要がある。\
> ここを揃えないと、一部のノードに当たったときだけ\
> Kerberos 認証が失敗する、という切り分けの難しい症状になる。

#### その他

- 展開マネージャーの［Dynamics CRM］の［プロパティ］の［Web アドレス］タブで、
  - 仮想クラスター名が表示されていることを確認する。
  - ［詳細設定］をクリックし、［展開で NLB を使用する］を選択する。\
    これにより、次のように、Windows Identity Framework (WIF) を構成する。
    - Microsoft Dynamics CRM セッション認証クッキーの暗号化、暗号化解除。
    - 署名に暗号証明書を使用する。

- Microsoft Dynamics CRM を IFD 用に構成\
  `Set-Crmsetting ifdSettings` [PowerShell](MS_PowerShell) コマンドを実行するか、\
  または[展開マネージャー](MS_CRMDeploymentManager)を起動し、\
  インターネットに接続する展開の構成ウィザードを実行してドメイン値を追加または修正する。
  - NLB 仮想クラスター ドメイン名を使用
    - ［Web アプリケーション サーバーのドメイン］
    - ［組織 Web サービスのドメイン］
    - ［検出 Web サービスのドメイン］

> **補足**: IFD 構成については\
> [CRMインターネット展開用の構成（IFD）](MS_CRMIFD)を参照。

## SQL Server

### クラスタリング

- [クラスタリング](MS_MSCSWSFC)

アクティブ / パッシブのみサポート

#### クラスタに新規インストール

- [SQL Server](MS_SQLServer) クラスタを構築
- [SQL Server](MS_SQLServer) クラスタの仮想サーバ名を使用して CRM サーバをインストール\
  （「SQL Server の選択」ページで SQL Server クラスタの仮想サーバ名を入力）

#### クラスタに移行

- 既存の [SQL Server](MS_SQLServer) をバックアップしてクラスタにリストアする。
- Web アプリケーションを実行しているコンピュータの[レジストリ](MS_RegistrySettings)を編集。

  - Changing a Microsoft Dynamics CRM 2013 SQL Server for a Deployment - Microsoft Dynamics CRM Community\
    https://community.dynamics.com/crm/b/tsgrdcrmblog/archive/2014/08/15/changing-a-microsoft-dynamics-crm-2013-sql-server-for-a-deployment

    - On the computers running Microsoft Dynamics CRM, modify the registry value:\
      `HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\MSCRM\configdb`
    - Old Value\
      `DataSource=SQLServer;InitialCatalog=MSCRM_CONFIG;Integrated Security=SSPI`
    - New Value\
      `DataSource=NewSQLServer;InitialCatalog=MSCRM_CONFIG;Integrated Security=SSPI`

- [IIS](MS_IIS) を再起動する。

#### 組織データベースだけ移行

- 組織データベースだけバックアップ・リストアで移行
- [展開マネージャ](MS_CRMDeploymentManager)で以下を実施

  - 組織を無効化
  - 組織を編集（SQL Server 名を SQL Server クラスタ名に変更）
  - 組織を有効化

- [IIS](MS_IIS) を再起動する。

> **補足（2 つの移行手順の違い）**: 構成データベース（`MSCRM_CONFIG`）の\
> 接続先は**レジストリ**に、組織データベースの接続先は\
> **構成データベースの中**に持たれている。\
> このため、
>
> - **全体を移す** → レジストリを直接書き換える（サポート外に近い手順）
> - **組織だけ移す** → [展開マネージャ](MS_CRMDeploymentManager)の GUI で完結する
>
> という違いになる。可能なら後者を選ぶ方が安全である。

### その他の高可用性ソリューション

#### ログ配布

利用可能

#### データベース ミラーリング

利用可能だが将来削除され、[AlwaysOn](#alwayson可用性グループ)に置き換わる。

#### AlwaysOn可用性グループ

- [AlwaysOn 可用性グループ](MS_SQLServerReplication)

利用可能

> **移行メモ**: 元ページの予想どおり、**データベース ミラーリングは\
> SQL Server 2012 で非推奨となり、現在は AlwaysOn 可用性グループが標準**である。

## その他

### ドメイン・コントローラー

そもそも分散システムなので 2 台以上あれば良い。

### E-mail Router

[クラスタリング](MS_MSCSWSFC)に対応しており、\
高可用性とフェイル・オーバー機能を提供。

### Exchange Server

オプションであり、アクセスを妨げないが、影響は考慮しておく。

## 参考

- 本 Wiki 内
  - [CRMのインストールと構成](MS_CRMInstallation)
  - [CRMのサーバ機能](MS_CRMServerRoles)
  - [冗長化アーキテクチャ](MS_RedundancyArchitecture)
  - [NLB](MS_NLB) / [MSCS/WSFC](MS_MSCSWSFC)
  - [SPN](MS_SPN)
  - [ローリング・アップグレード](MS_RollingUpgrade)

---

Tags: Dynamics CRM
