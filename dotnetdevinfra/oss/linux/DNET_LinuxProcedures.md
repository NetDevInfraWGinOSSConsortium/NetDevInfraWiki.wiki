# Linuxの各種 手順

- 戻る（[Linux OSの基礎的トピック](DNET_LinuxBasicTopics)、[Linuxを触ってみる。](DNET_TryLinux)）
  - [Linuxの各種 基礎](DNET_LinuxBasics)
  - Linuxの各種 手順

## 概要

触ってみるということで、各種 手順。

## 詳細

### インストール

- [CentOSのインストール](DNET_CentOSInstall)
- [Ubuntuのインストール](DNET_UbuntuInstall)

### 基本的な設定

- デスクトップ環境の設定方法（[Linuxのデスクトップ環境](DNET_LinuxDesktopEnv)）
- [プロキシの設定方法](DNET_ProxySettings)
- 証明書の設定方法（[プロキシの設定方法](DNET_ProxySettings)の該当節を参照）
- 自動更新の設定方法 → [UnattendedUpgrades](DNET_UnattendedUpgrades)
- ウィルススキャンの設定方法 → [AntiVirus](DNET_AntiVirus) > [ClamAV](DNET_ClamAV)
- [ファイアウォールの設定方法](DNET_FirewallSettings)
- [環境変数の設定方法](DNET_EnvVarSettings)

### その他の設定

#### SELinuxの無効化

- [SELinuxの無効化](DNET_SELinuxDisable)

#### Ubuntuのアップグレード

Ubuntu 2004 → 2204 → 2404とアップグレード\
（以下「sudo do-release-upgrade」を２回実行）。

- Byobu がインストールされているか確認

  ```sh
  which byobu
  ```

- インストールされていない場合はインストール

  ```sh
  sudo apt update
  sudo apt install byobu
  ```

- Byobu セッションを名前付きで作成

  ```sh
  byobu new -s upgrade
  ```

- 保留中のアップデートを完了させる\
  （do-release-upgradeでエラーになるので）

  ```sh
  sudo apt update
  sudo apt upgrade
  sudo apt dist-upgrade
  ```

- 不要なパッケージをクリーンアップ

  ```sh
  sudo apt autoremove
  sudo apt clean
  ```

- do-release-upgradeを実行

  ```sh
  sudo do-release-upgrade
  ```

- 選択項目

  - Firefox / Thunderbird を閉じることを推奨。

    ```text
    <Ok>
    ```

  - Snap ストアに接続しようとしたが失敗

    ```text
    Skip
    ```

  - chrony.conf の設定ファイル

    ```text
    install the package maintainer's version
    ```

  - /etc/default/useradd の設定ファイル

    ```text
    Y
    ```

  - /etc/fwupd/fwupd.conf の設定ファイル

    ```text
    Y
    ```

- アップグレード進行（接続が切れても以下で戻れる）

  ```sh
  byobu attach -t upgrade
  ```

- 必要に応じて、現在のUbuntuバージョンを確認

  ```sh
  lsb_release -a
  ```

## サーバ

### Webサーバ

- [Apache](DNET_Apache)
- [nginx](DNET_nginx)（インストール手順あり）
- 比較（[Apache vs nginx](DNET_ApacheVsNginx)）

### DBサーバ

- [SQL Server on Linux](DNET_SQLServerOnLinux)

### [.NET Core on Linux](DNET_DotNetCoreOnLinuxOverview)

- [VM起動後の開発環境のセットアップ（Linux）](DNET_DevEnvSetupLinux)
- [.NET Core on Linuxのポイント](DNET_DotNetCoreOnLinux)
- [.NET Coreのインストールとデプロイ](DNET_DotNetCoreInstallDeploy)
- [ASP.NET Coreのインストールとデプロイ](DNET_ASPNETCoreInstallDeploy)

## その他

- [クライアント証明書の認証を中間層にオフロードする。](DNET_ClientCertOffload)

---

Tags: 移行, Linux, OSS, 開発基盤
