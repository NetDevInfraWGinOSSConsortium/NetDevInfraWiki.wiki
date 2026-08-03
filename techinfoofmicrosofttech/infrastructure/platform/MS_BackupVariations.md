# バックアップのいろいろ

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure)
  - バックアップのいろいろ
  - [ウィルススキャン](MS_VirusScanning)

## 概要

いろいろなもののバックアップをまとめた。

## 詳細

### バックアップの基礎知識

[バックアップの基礎知識](MS_BackupBasics)にまとめました。

### 対象毎のバックアップ

#### ファイルのバックアップ

- robocopy（`MS_Robocopy.md`）\
  フォルダーの同期機能を始め、さまざまなオプションを指定してのコピーができる。
- DFS（`MS_DFS.md`）\
  フォルダーの同期機能がある。robocopy より高級。

#### 各プロダクトのバックアップ

- Windows Server のバックアップ（`MS_WindowsServerBackup.md`）
- Hyper-V バックアップ（`MS_HyperVBackup.md`）
- Active Directory（バックアップ）（`MS_ActiveDirectoryBackup.md`）
- SQL Server のバックアップ（`MS_SQLServerBackup.md`）
- SharePoint のバックアップ（`MS_SharePointBackup.md`）
- Dynamics CRM のバックアップ（CRMの展開の管理とトラブルシューティング: `MS_CRMDeploymentManagement.md`）

### 高度なトピック

#### [Volume Shadow Copy Service (VSS)](MS_VolumeShadowCopyService)

#### Storage Area Network (SAN)

- LANフリーバックアップ\
  LAN側ではない、管理用ネットワークからバックアップ
- サーバ・フリーバックアップ
  - 同様にLAN側ではない、管理用ネットワークからバックアップ
  - その際、サーバを経由しない（ディスク装置 → バックアップ・デバイス）

#### Azureの障害復旧

（`MS_AzureDisasterRecovery.md`）

### ソリューション

以下で[単語検索](https://techinfoofmicrosofttech.osscons.jp/index.php?cmd=search)してください。

- Arcserve
- Acronis

### クローン

#### デュプリケーター

HDD/SSDデュプリケーターと言うハード的なもの

#### クローンソフト

Acronis True Image（老舗）やEaseUS Disk Copy（PR中）、Clonezilla（OSS）などのソフトがある。

#### MS純正ツール

- MSが純正のWindowsインストール・メディア作成ツールを出している。
  - Windows 7 → 10、10 → 11更新ツールの中に、イメージでシステムを回復するオプションが含まれる。
  - コレには、アップグレードに失敗した時用の回復ツールの意味合いがある。
  - 10以降、開発停止＆非推奨になっているが、サードパーティへの忖度かどうかは不明。
- 参考
  - [怪しいツール（偏見）に頼らずにWindows標準機能だけでSSDをクローンして換装した - Qiita](https://qiita.com/mogumogu_nyannyan/items/3ed07a426e25efd2870f)
  - [Windows 10 のダウンロード](https://www.microsoft.com/ja-jp/software-download/windows10)

    > このツールを使用して、別の PC に Windows 10 をインストールするためにインストール メディア (USB フラッシュ ドライブ、DVD、または ISO ファイル) を作成する
  - [Windows 11 のダウンロード](https://www.microsoft.com/ja-jp/software-download/windows11)

    > 新規または使用済みの PC で Windows 11 の再インストールまたはクリーン インストールを実行するには、このオプションを使用してメディア作成ツールをダウンロードし、ブート可能な USB または DVD を作成します。

> **補足（最新化）**: 「イメージでシステムを回復する」の実体である
> `sdclt.exe`（バックアップと復元 (Windows 7)）は非推奨のまま Windows 11 にも残っている。
> なお Windows 10 は 2025年10月14日にサポート終了済み。

## 参考

- [Windows Server Backup Feature Overview](https://learn.microsoft.com/ja-jp/previous-versions/windows/it-pro/windows-server-2012-r2-and-2012/jj614621(v=ws.11))
- [Protect Data on Remote SMB File Shares using VSS](https://learn.microsoft.com/ja-jp/previous-versions/windows/it-pro/windows-server-2012-r2-and-2012/jj612865(v=ws.11))

### ITmedia

- [「業務で使えるバックアップの基礎知識」最新記事一覧 - ITmedia Keywords](http://www.atmarkit.co.jp/ait/kw/ait_backup_newbasic.html)
  - [（3）規模と用途で考える仮想環境バックアップの勘所](http://www.atmarkit.co.jp/ait/articles/1308/22/news003.html)
  - [（2）これで差がつく、知っておくべきバックアップの技術と戦略](http://www.atmarkit.co.jp/ait/articles/1307/05/news002.html)
  - [（1）あらためて知っておくべき、バックアップ最新基礎知識](http://www.atmarkit.co.jp/ait/articles/1306/03/news010.html)
- 特別企画 あらためて学ぶITキーワード：ディザスタリカバリの基礎知識 - ITmedia エンタープライズ
  - http://www.itmedia.co.jp/im/articles/0908/04/news096.html

### [高信頼性設計のポイント](MS_HighReliabilityDesignPoints)

---

Tags: インフラストラクチャ, バックアップ, 障害対応
