# CRMの展開の管理とトラブルシューティング

- [TOP](MS_FrontPage) > [ビジネス・アプリケーション](MS_BusinessApplications) > [Dynamics](MS_Dynamics) > [Dynamics CRM](MS_DynamicsCRM)
  - [CRMの展開マネージャを使用した管理](MS_CRMDeploymentManager)
  - CRMの展開の管理とトラブルシューティング

## 概要

- パフォーマンスの管理
- トラブルシューティング
- 更新

## サービス アカウント

### インストールされるサービス（Windowsサービス）

[こちら](MS_CRMServerRoles)と違うのが気になるが、\
こちらは [SCM](MS_SCM) に管理される [Windows サービス](MS_WindowsService)である模様。

| サービス | 説明 |
| --- | --- |
| 非同期処理サービス | 電子メール広告、ワークフロー |
| 非同期処理サービス（メンテナンス） | 認証用の暗号化キー生成、データベース削除のクリーンナップ |
| 解凍サービス | データインポート用の ZIP を解凍する。Web アプリケーション役割の一部。 |
| サンドボックス処理サービス | カスタムコードを実行できるサンドボックスを提供 |
| 監視サービス | ローカルのサーバー役割の監視 |
| [VSS](MS_VolumeShadowCopyService) ライターサービス | アプリケーション側が提供する [VSS](MS_VolumeShadowCopyService) 基盤を使用したバックアップ・復元機能 |

> **補足（著者が「気になる」とした差異について）**: [CRMのサーバ機能](MS_CRMServerRoles)の\
> 一覧と本節の一覧が食い違うのは、**粒度が違う**ためである。
>
> - [CRMのサーバ機能](MS_CRMServerRoles) — **インストール時に選ぶ「役割」**の単位\
>   （Web アプリケーション サーバー、組織 Web サービス…）
> - 本節 — **実際に登録される [Windows サービス](MS_WindowsService)**の単位
>
> たとえば「Web アプリケーション サーバー」という役割は\
> Windows サービスとしては登録されず、\
> [IIS](MS_IIS) のアプリケーションプール（`MS_ApplicationPool.md`）\
> （[CRMAppPool](MS_CRMAppPool)）として動く。\
> 次節の対応表がまさにその橋渡しになっている。

### セットアップで表示されるサービスとの対応

セットアップで表示されるサービスと、\
インストールされるサービス（[Windows サービス](MS_WindowsService)）のプロセスとの対応表

| セットアップ中に表示されるサービス | 使用される場所 |
| --- | --- |
| アプリケーションサービス | [IIS](MS_IIS) のアプリケーションプール（`MS_ApplicationPool.md`）<br>・ [CRMAppPool](MS_CRMAppPool)<br>・ CRM 解凍サービス |
| 展開 Web サービス | [IIS](MS_IIS) のアプリケーションプール（`MS_ApplicationPool.md`）<br>・ `CRMDeploymentServiceAppPool` |
| サンドボックス処理サービス | CRM サンドボックス処理サービス |
| VSS ライターサービス | CRM VSS ライターサービス |
| 非同期処理サービス | ・ CRM 非同期処理サービス<br>・ CRM 非同期処理サービス（メンテナンス） |
| 監視サービス | CRM 監視サービス |

> **移行メモ**: 元ページの `CRMDeploymentServiceAppPool` へのリンクは、\
> **3 サイトのダンプいずれにも実体が無い**（元 Wiki 側でリンクのみ存在）ため、\
> 注記に変更した。[CRMAppPool](MS_CRMAppPool) と同様に、\
> [IIS](MS_IIS) のアプリケーションプール（`MS_ApplicationPool.md`）の名前である。

### サービス アカウントの指定

- [サービスの実行アカウントの指定](MS_CRMInstallation)

#### 参考

- CRMAppPool を Microsoft Dynamics CRM のユーザーとして実行されているアカウントを追加すると、システムがクラッシュします。\
  https://support.microsoft.com/ja-jp/kb/2500917

> **補足**: [CRMのインストールと構成](MS_CRMInstallation)の\
> 「CRM のサービスの実行アカウントとして使用したアカウントは、\
> CRM のユーザとしては追加できない」に対応する KB である。\
> **サービス アカウントを人間のユーザとしても登録してはいけない**、\
> という制約は運用で破られやすいので注意したい。

### サービス アカウントの変更

「プログラムと機能」から「アンインストールと変更」を選択し、\
「セットアップ」の「修復」の「サービスアカウントの指定ページ」からサービス アカウントを変更する。

＃ [services.msc](MS_SCM) の画面や IIS Manager から直接変更しない。

> **補足（なぜ直接変更してはいけないのか）**: [CRMAppPool](MS_CRMAppPool) で述べたとおり、\
> サービス アカウントは
>
> - AD のセキュリティ グループ（`PrivUserGroup` / `SQLAccessGroup`）
> - [SPN](MS_SPN) の登録
> - [SQL Server](MS_SQLServer) 側のログイン
>
> と連動している。\
> [SCM](MS_SCM) や IIS Manager から ID だけ差し替えると、\
> **これらの付随設定が置き去りになる**ため、\
> 起動はするが DB に繋がらない・認証だけ失敗する、といった\
> 切り分けの難しい状態になる。\
> セットアップの「修復」を通せば、付随設定もまとめて更新される。

## システム ジョブの管理

- データのインポート
- ワークフロー
- 一括削除
- DB メンテナンス

等のシステム ジョブが正常に完了したか確認する。

### システム ジョブを実行するサービス

- 非同期処理サービス\
  電子メール広告、ワークフロー

- 非同期処理サービス（メンテナンス）\
  認証用の暗号化キー生成、データベース削除のクリーンナップ

### システム ジョブの種類

- 非同期処理 (システム ジョブ) エンティティのメタデータ\
  https://msdn.microsoft.com/ja-jp/library/gg328364.aspx
- 非同期処理 (システム ジョブ) エンティティのオプション セット属性メタデータ\
  https://msdn.microsoft.com/ja-jp/library/gg309649.aspx

### システム ジョブの確認

- 「設定」→「システム ジョブ」で完了したシステム ジョブを確認できる。\
  既定のビューは、完了したシステム ジョブが表示される。

- 高度な検索を使用してシステム ジョブを検索できる。

  - 失敗したシステム ジョブを検索する（ステータス？ビュー？）。

  - 失敗したシステム ジョブの詳細
    - エラー コード
    - フレンドリ メッセージ
    - メッセージ
    - メッセージ名

> **補足（運用上の要点）**: 既定のビューが**完了したジョブ**であるため、\
> **失敗を能動的に探しにいかないと気づけない**という構造になっている。\
> ワークフローや一括処理が静かに失敗し続けている、\
> というのは CRM 運用の定番の事故である。\
> 実務では、失敗ジョブを抽出するビューを作って\
> **定期的に確認する運用**を組み込んでおく必要がある。

### システム ジョブの削除

#### 完了したシステム ジョブを手動削除

- 「設定」→「システム ジョブ」
- 「ビュー」→「完了したシステム ジョブ」
- 「選択」し「削除アイコン」をクリックする。

#### 完了したシステム ジョブを一括削除

一括削除ウィザードで条件検索結果セットを一括削除。

- 「設定」→「システム ジョブ」
- 「その他の操作」→「一括削除」

#### 一括削除システム ジョブ

一ヶ月以上前の正常終了したシステム ジョブを一括削除するシステムジョブ

> **補足**: これは [WSUS](MS_WSUS) の\
> 「WID の肥大化とクリーンアップ運用」と同じ話で、\
> **履歴テーブルが放置されると肥大化して性能を落とす**という\
> 業務システム共通の課題である。\
> 既定で自動削除ジョブが用意されている点は良心的だが、\
> **失敗したジョブは削除対象外**であるため、\
> 前節の確認運用と組み合わせる必要がある。

### システム ジョブの同時実行数の制限

[PowerShell](MS_PowerShell) を使用して制限

- dynamics crm 2011 - How to limit number of maximum parallel executing workflows in CRM? - Stack Overflow\
  http://stackoverflow.com/questions/22353796/how-to-limit-number-of-maximum-parallel-executing-workflows-in-crm

```powershell
add-pssnapin Microsoft.Crm.Powershell
$itemSetting = new-object 'System.Collections.Generic.KeyValuePair[String,Object]'("AsyncSelectMaxItems",100)
$configEntity = New-Object "Microsoft.Xrm.Sdk.Deployment.ConfigurationEntity"
$configEntity.LogicalName="Deployment"
$configEntity.Attributes = New-Object "Microsoft.Xrm.Sdk.Deployment.AttributeCollection"
$configEntity.Attributes.Add($itemSetting)
Set-CrmAdvancedSetting -Entity $configEntity
```

## レコードの暗号化

システムエンティティのパスワードフィールドに\
[SQL Server 標準のセル・レベルの透過的データ暗号化](https://msdn.microsoft.com/ja-jp/library/Bb934049%28v=SQL.120%29.aspx)を適用することができる。

### 特権の管理

次の特権がある。

- データ暗号化キーの管理
  - 変更
  - アクティブ化
  - 読み取り

- マッピングに対して特権を与えるセキュリティ ロール UI\
  https://msdn.microsoft.com/ja-jp/library/Hh547441.aspx#core_records

### データ暗号化の状態

| 組織の作成方法 | データ暗号化のステータス | 暗号化キー |
| --- | --- | --- |
| 新規インストールまたはアップグレード | アクティブ | ランダム |
| 展開マネージャへのインポート<br>暗号化されたフィールドのレコードがない。 | 非アクティブ | なし（新しいキーを生成） |
| 展開マネージャへのインポート<br>暗号化されたフィールドのレコードがある。 | 非アクティブ | 元のキーが必要 |

> **補足（この表が最も重要な箇所）**: **暗号化キーを控えていないと、\
> インポートしても暗号化フィールドを復号できない**という点が要点である。\
> [CRMの展開マネージャを使用した管理](MS_CRMDeploymentManager)の\
> 再展開・移行手順を実行する前に、\
> **必ず暗号化キーを退避しておく**必要がある。\
> バックアップは DB だけでは不十分、という典型例で、\
> 障害回復計画のチェックリストに入れておくべき項目である。

#### データ暗号化キーの変更

「設定」→「データ管理」→「データ暗号化」

- データ暗号化のアクティブ化
- データ暗号化キーの変更（HTTPS が必要）

ができる。

ただし、アクティブ化した後で非アクティブ化することはできない。

#### 暗号化されたデータベースのインポート

「設定」→「データ管理」→「データ暗号化」

- 「データ暗号化のアクティブ化」で、\
  元の暗号化キーを入力し、アクティブ化をクリック

## レコードの削除

適切な特権を持つユーザは 1 ～複数のレコードを削除できる。

### 1ページ削除

通常は条件検索後の 1 ページが MAX（各ページのレコードオプションに依存）。

### 一括削除

それ以上のレコードを削除する場合は、一括削除を使用する。

- レコードの種類（エンティティ）に移動
- コマンドバーの「削除」の右側の矢印をクリックし「一括削除」
- 「検索条件の指定」ページで検索条件を入力するか、ビューを選択する。
- 「レコードのプレビュー」で削除されるレコードを確認。
- 「オプションの選択」ページでジョブとして登録できる。
  - 一括削除ジョブ名
  - 開始日時
  - 実行間隔
  - メール通知

## 障害回復

色々なコンポーネントから成り立っているので様々な障害回復計画が必要になる。

最小で以下のバックアップ。

- [SQL Server](MS_SQLServer)
  - `MSCRM_CONFIG` データベース
  - 全ての組織データベース

### コンポーネントとバックアップ対象

- ドメイン・コントローラー
  - [Active Directory（バックアップ）](MS_ActiveDirectoryBackup)
  - ドメインに追加してレプリケーションする場合はバックアップ不要。

- [SQL Server](MS_SQLServer)\
  [バックアップ](MS_SQLServerBackup)するデータベース名
  - `MSCRM_CONFIG` データベース
  - 全ての組織データベース
  - `ReportServer` データベース
  - `ReportServertempDB` データベース
  - その他、システムデータベース（`master`、`msdb`）

- [SharePoint](MS_SharePoint) Server\
  SharePoint データベース

- [Exchange](MS_Exchange) Server\
  Exchange にはデータを保存しないのでバックアップ不要

- [CRM E-mail Router](MS_CRMEmailRouter)
  - CRM E-mail Router プログラム ファイルの service フォルダの\
    `SystemDrive:\Program Files\Microsoft CRM Email\Service`
  - ルートにある XML 構成ファイル\
    `Microsoft.Crm.Tools.EmailAgent.xml`

- サードパーティーのアプリケーション・ソリューション\
  必要に応じて。

### CRM ServerとSQL Server

- Microsoft Dynamics CRM の障害回復\
  https://technet.microsoft.com/ja-jp/library/hh699663.aspx

＃ ディスクのリストア、ベアメタルリカバリなども併用可能。

#### CRM Server

Microsoft Dynamics CRM Server の障害\
https://technet.microsoft.com/ja-jp/library/hh699839.aspx

- OS クリーンインストール
- ドメインに追加
- サーバ役割をインストール
- CRM をセットアップ（既存の展開に接続し、必要な場合はアップグレードする）
- すべてのカスタマイズを公開
- その他のコンポーネントをインストール

> **補足（CRM Server は「捨てて作り直す」）**: 復旧手順が\
> **バックアップからの復元ではなく、クリーンインストールからの再構築**に\
> なっている点が重要である。\
> 状態を `MSCRM_CONFIG` と組織データベースに寄せているため、\
> **アプリケーション サーバ側はステートレスとして扱える**。\
> これは現在のクラウド ネイティブな設計（Cattle, not Pets）と同じ発想で、\
> [CRMの高可用性オプション](MS_CRMHighAvailability)で\
> フロントエンドを [NLB](MS_NLB) で並べられるのも同じ理由による。

#### SQL Server

SQL Server の障害\
https://technet.microsoft.com/ja-jp/library/hh699759.aspx

- OS クリーンインストール
- ドメインに追加
- サーバ役割（[SQL Server](MS_SQLServer), [SSRS](MS_SSRS)）をインストール

- データベースをリストア
  - その他、システムデータベース（`master`、`msdb`）
  - `MSCRM_CONFIG` データベース
  - 全ての組織データベース
  - `ReportServer` データベース
  - `ReportServertempDB` データベース

- `MSCRM_CONFIG` データベース

  - `MSCRM_CONFIG` データベースをリストアした時\
    CRM をセットアップ（「展開オプションの指定」ページで「既存のデータベースに接続」）

  - `MSCRM_CONFIG` データベースをリストアしなかった時（既存の `MSCRM_CONFIG` を使用する場合）
    - 「[展開マネージャ](MS_CRMDeploymentManager)」で「組織」を「無効」
    - 「通知」ウィンドウで「はい」
    - 「組織」を「組織の編集」
    - 「SQL Server」でサーバー名を入力

- 必要に応じて、[CRM レポート拡張機能](MS_CRMReportingExtensions)をインストール

### その他

#### ドメイン・コントローラー

通常失われない想定だが、失われた場合は、

- [バックアップからドメイン・コントローラーを復元](MS_ActiveDirectoryBackup)
- バックアップが無い場合、
  - CRM の再インストールでセキュリティ・グループを復元する。
  - [展開マネージャ](MS_CRMDeploymentManager)を使用して、組織データベースをインポートする。

#### Exchange Server

- 次の処理で [Exchange](MS_Exchange) Server を使用する。
  - [CRM E-mail Router](MS_CRMEmailRouter) または[サーバ側同期](MS_CRMServerSideSync)の転送用メールボックスを管理
  - 個々のメールボックス監視
  - 送信メールを送信

> **移行メモ（正誤）**: 元ページの「転送用メールボックスを関し」は\
> 「管理」の誤変換と判断し、修正した。

- Exchange Server を復旧した場合の回復手順

  - Exchange Server を復旧
  - Exchange Server に [CRM E-mail Router](MS_CRMEmailRouter) をインストール

  - [CRM E-mail Router](MS_CRMEmailRouter) 構成マネージャを実行
    - 受信構成プロファイルと送信構成プロファイルおよび展開の設定を編集
    - 「アクセスのテスト」で受信構成プロファイルと送信構成プロファイルを検証。

  - [サーバ側同期](MS_CRMServerSideSync)を使用する場合、
    - 全ての電子メールサーバプロファイルの設定を確認。
    - 「メールボックスのテストと有効化」コマンドを実行

#### E-mail Router

- OS クリーンインストール
- ドメインに追加
- [CRM E-mail Router](MS_CRMEmailRouter) をインストール
- XML 構成ファイルを復元\
  `Microsoft.Crm.Tools.EmailAgent.xml`

### CRM用VSSライター サービス

System Center Data Protection Manager から利用される。

#### 前提

以下がセットで動作する。

- System Center Data Protection Manager (DPM)（→ [System Center](MS_SystemCenter)）
  - CRM 用 [VSS](MS_VolumeShadowCopyService) ライター サービス
  - SQL Server 用 [VSS](MS_VolumeShadowCopyService) ライター サービス

#### 機能

- 以下の完全バックアップと差分バックアップ
  - `MSCRM_CONFIG` データベース
  - 全ての組織データベース

- オンライン・バックアップが可能

- 全ての組織データベースをバックアップする際、\
  `MSCRM_CONFIG` データベース全体を復元しない場合に備え、\
  組織データベースに関連する `MSCRM_CONFIG` データベースの情報を XML ファイルに保存する。

## SQL Server の管理

- [SQL Server の管理](MS_SQLServerManagement)

## トラブルシューティング

### Windowsのイベント・ログ

- Event Viewer\
  https://msdn.microsoft.com/en-us/library/dd979064.aspx

ちと古い。

- [イベント・ログ](MS_EventLog)

### パフォーマンス カウンタ

- [パフォーマンス カウンタ](MS_PerformanceCounters)

### 診断ページ

- 帯域幅
- 待ち時間
- JavaScript のレンダリングのパフォーマンス

表示する Web ページ\
`http://<YourCRMServerURL>/tools/diagnostics/diag.aspx`

### トレース

トレースの有効・無効

- Microsoft Dynamics CRM の監視とトラブルシューティング\
  https://technet.microsoft.com/ja-jp/library/Hh699694.aspx

#### CRM Server

[レジストリ](MS_RegistrySettings)編集で設定する方法と、[PowerShell](MS_PowerShell) で設定する方法がある。

- Microsoft Dynamics CRM でトレース機能を有効にする方法\
  https://support.microsoft.com/ja-jp/kb/907490

#### Outlook 用 Microsoft Dynamics CRM

Microsoft Dynamics CRM 診断を使用する（[レジストリ](MS_RegistrySettings)が設定される）。

- [Outlook 用 Microsoft Dynamics CRM](MS_OutlookForDynamicsCRM) のトレースの有効化\
  https://technet.microsoft.com/ja-jp/library/Hh699694.aspx#BKMK_OC_client_tracing

## 更新プログラム

### ロールアップ

#### パッケージの内容

- テスト済みの累積的な
  - 修正プログラム
  - セキュリティ更新プログラム
- 重要な更新プログラム
- 更新プログラム

#### 修正プログラム

公開されない。MS 製品サポートから入手する。

### 対象のコンポーネント

- CRM Server
- [Outlook 用 CRM](MS_OutlookForDynamicsCRM)
- [CRM レポート拡張機能](MS_CRMReportingExtensions)
- [CRM E-Mail Router](MS_CRMEmailRouter)
- CRM Reporting Authoring 拡張
- 言語パック

### ロールアップの適用

#### 基本

- インストールを推奨。
- 回復手段を準備しておく。

#### Microsoft Update

- 手動 or 自動で更新プログラムをダウンロードしてインストール可能
- CRM 以外の Microsoft アプリケーションも自動更新される（CRM に限定不可）。

#### Microsoft Updateを使用しない場合

- 手動で更新
- [WSUS](MS_WSUS) を使用する。

#### 複数のコンピュータを更新する場合、

- [NLB](MS_NLB) などの負荷分散\
  [ローリングアップグレード](MS_RollingUpgrade)を適用（同じロールアップを使用）。

- [Outlook 用 CRM](MS_OutlookForDynamicsCRM) 等のクライアント
  - サーバのアップデート後にアップデート。
  - クライアント・サーバは同じロールアップである必要はない。
  - バージョンの差が 1 以下の場合、サーバより 1 つ後か前のロールアップを使用できる。

> **補足**: 「クライアントとサーバのバージョン差を 1 以内に収める」という制約は、\
> [ローリング・アップグレード](MS_RollingUpgrade)で述べた\
> **混在期間の互換性**そのものである。\
> 全端末を一斉に更新できない環境では、\
> **サーバを 2 世代進めない**という運用ルールが必要になる。

### ロールアップの確認と削除

#### バージョンを確認

- 「プログラムと機能」の「インストールされた更新プログラムを表示」から CRM のエントリからバージョンを確認。
- DLL（`SystemDrive:\Program Files\Microsoft Dynamics CRM\Server\bin\CrmVerserver.dll`）ファイルのプロパティからバージョンを確認。

#### アンインストール

- 「プログラムと機能」の「インストールされた更新プログラムを表示」から CRM のエントリをアンインストール。
- アンインストールできない更新プログラムは、一度 CRM をアンインストールしてから、ロールバックして、CRM を再インストール。

## マーケットプレイス

ソリューションをサードベンダから購入する。

### ソリューションをパッケージ化

ソリューションはカスタマイズをパッケージ化・管理するための方法

### ソリューションをインストール

（マーケットプレイスからダウンロードした）\
サードパーティ製のアプリケーションを追加できる。

- 「設定」→「ソリューション」
- 「インポート」→「ソリューションのインポート」
- 「参照」→「アップロードするファイルを選択」
- , etc.

> **補足**: ソリューションは [CRMのカスタマイズ](MS_CRMCustomization) の\
> 成果物を配布可能な単位にまとめたもので、\
> **開発環境で作って本番環境へインポートする**という\
> 移送の仕組みとしても使われる。

## ベスト プラクティス アナライザー（BPA）

CRM Server 役割の

- ベストプラクティス
- 推奨ソリューション

のレポートを作成する。

### 前提

- 1 つ以上の CRM Server
- Microsoft Baseline Configuration Analyzer 2.0

### インストール

- Administrators グループのメンバであること。
- `MicrosoftDynamicsCRMBPA.msi` を実行。

### スキャンの実行

- Microsoft Baseline Configuration Analyzer 2.0 を開始
- 製品の選択で「Dynamics CRM 2013 BPA」を選択。
  - スキャン結果の参照：「最新のレポートの表示」
  - 新しいスキャンの開始：「スキャンの開始」

## 参考

- 本 Wiki 内
  - [Dynamics CRM](MS_DynamicsCRM)
  - [CRMの展開マネージャを使用した管理](MS_CRMDeploymentManager)
  - [CRMのインストールと構成](MS_CRMInstallation)
  - [CRMのサーバ機能](MS_CRMServerRoles)
  - [CRMAppPool](MS_CRMAppPool)
  - [CRMの高可用性オプション](MS_CRMHighAvailability)

---

Tags: Dynamics CRM
