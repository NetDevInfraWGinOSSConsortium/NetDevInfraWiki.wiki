# 事務作業系

- [TOP](MS_FrontPage) > [事務とかOfficeとかのトピック](MS_OfficeAndClericalTopics)
  - 事務作業系
  - [Microsoft Office](MS_MicrosoftOffice)

## 概要

事務作業系ネタ帳（働き方改革系ネタが中心？）

## 詳細

### アカウント系

#### アカウント追加

- 参考
  - PC設定のカルマ > Windows10
    - [アクティビティ履歴のクリア（削除）](https://pc-karuma.net/windows-10-clear-activity-history/)
    - [新規ローカルアカウントの作成](https://pc-karuma.net/windows10-create-local-account/)
    - [ローカルアカウントをMicrosoftアカウントに変更（切替）](https://pc-karuma.net/windows10-switch-microsoft-account-from-local-account/)

#### PIN設定関連

- 参考
  - PC設定のカルマ > Windows10 - PIN（暗証番号）
    - [でサインインする方法](https://pc-karuma.net/windows10-pin-signin/)
    - [を変更する方法](https://pc-karuma.net/windows-10-change-pin-code/)
    - [を削除する方法](https://pc-karuma.net/windows10-delete-pin/)

### リモート環境

- リモート・デスクトップ接続を許可する。（`MS_AllowRemoteDesktop.md`）
- リモート操作におけるキーストローク（`MS_RemoteKeystrokes.md`）

#### クイックアシストを活用する。

Windows 10 ではBBルータ間でも利用可能なクイックアシストが利用できるらしい。\
（今までのリモート・デスクトップ、リモート・アシスタンスではできなかった機能）

- [Windows 10のクイックアシストで、友人・家族のPCを遠隔からお助け | パソコン工房 NEXMAG](https://www.pc-koubou.jp/magazine/7390)

※ Windows 11 ではクイック アシストは Microsoft Store アプリとして提供される。
リモート アシスタンス（`msra.exe`）は非推奨。

### 追加環境

#### 仮想デスクトップ

- Windows 10 から仮想デスクトップ機能によりデスクトップ切替が可能になった。
  - ユースケース
    - PowerToysのワークスペース保存機能の代替
    - デスクトップ共有時に見せたくない情報の保護
    - 作業ごとにデスクトップを分け、マルチタスク化
    - 追加のディスプレイなしの仮想的マルチディスプレイ化
  - ショートカットは、
    - UI表示：Windowsキー＋Tab
    - 新規　：Ctrl＋Windowsキー＋D
    - 切替１：Ctrl＋Windowsキー＋⇔
    - 切替２：UI表示後、Tab → ⇔
  - 仮想デスクトップ間のウィンドウ移動
    - 上記のショートカットでUI表示する。
    - 下部の仮想デスクトップにフォーカスを当てる
    - 上部に仮想デスクトップ中にあるウィンドウが表示される。
    - このウィンドウをD&Dで下部の仮想デスクトップにドロップ。
- ちなみに...
  - ウィンドウ切替：Alt＋Tab
  - ブラウザ・タブ切替：Ctrl＋Tab
- [仮想デスクトップ - Wikipedia](https://ja.wikipedia.org/wiki/%E4%BB%AE%E6%83%B3%E3%83%87%E3%82%B9%E3%82%AF%E3%83%88%E3%83%83%E3%83%97)

> **移行メモ（誤記）**: 原文の「仮想デスクトップ**感**のウィンドウ移動」は
> 「仮想デスクトップ**間**の」、「D%D」は「D&D（ドラッグ＆ドロップ）」の誤記と解して整えた。

#### WSL、WSL2

Linux系のコマンド（シェル）を活用したいとき。（`MS_WSLAndWSL2.md`）

- Windows Subsystem for Linux（`MS_WSL.md`）
- WSL → WSL2（`MS_WSLToWSL2.md`）

### タスク設定

- タスクスケジューラで「shutdown」する。（`MS_TaskSchedulerShutdown.md`）

### オフィス事務サポート

#### 生成AI言語モデル

ChatGPT、Azure OpenAI Service（`MS_AzureOpenAIService.md`）など生成AI言語モデルがオフィス事務サポートにも活用できる。

#### ファイルの検索

- 更新日時での検索
  - 日付指定

    ```text
    更新日：2017/12/4
    ```
  - 指定日付より後

    ```text
    更新日：>2017/12/4
    ```
  - 指定日付より前

    ```text
    更新日：<2017/12/4
    ```
  - 日付範囲

    ```text
    更新日：2017/12/4..2017/12/8
    ```
  - 日時で指定する

    ```text
    更新日：2017/12/4 12:00
    ```
  - ファイルの種類も指定

    ```text
    更新日：2017/12/4..2017/12/8 *.xlsx
    ```
- 同様に「撮影日時」での検索も可能。

  ```text
  撮影日：...
  ```

#### スクショOCR

- ［Windows］＋［Shift］＋［S］キーで「Snipping Tool」の領域切り取りを起動
- クイック・マークアップを選択し、範囲選択する。
- 「Bingで画像検索」「Copilotに質問」などでOCR処理が可能。

> **移行メモ（正誤）**: 原文は「［Windows］＋［Ctrl］＋［S］」となっていたが、
> Snipping Tool の領域切り取りの既定のショートカットは **［Windows］＋［Shift］＋［S］**。
> なお Windows 11 の Snipping Tool には OCR（テキスト アクション）が内蔵されており、
> Bing 画像検索を経由せずに文字を抽出できる。

#### ライセンス棚卸

- OSライセンス認証情報
  - 全般

    ```text
    wmic path SoftwareLicensingService get
    ```
  - OA3xOriginalProductKey

    ```text
    wmic path SoftwareLicensingService get OA3xOriginalProductKey
    ```
- [プログラム一覧の取得](#プログラム一覧の取得)

※ `wmic` は非推奨で、Windows 11 24H2 以降は既定で無効。PowerShell を使う。

```powershell
Get-CimInstance -ClassName SoftwareLicensingService |
  Select-Object OA3xOriginalProductKey
```

#### ファイルのDiff系

- [WinMerge](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?%E8%A8%80%E8%AA%9E%E7%AD%89%E3%81%AB%E4%BE%9D%E5%AD%98%E3%81%97%E3%81%AA%E3%81%84%E6%B1%8E%E7%94%A8%E9%96%8B%E7%99%BA%E6%94%AF%E6%8F%B4%E3%83%84%E3%83%BC%E3%83%AB#ecaa5f82)
  - 基本的にはテキストファイルが対象
  - プラグインでOffice文書も可能
- Office文書のDiff
  - Word：[レビュー] タブ → [比較]
  - PowerPoint：[レビュー] タブ → [比較]
  - Excel：[検査] タブ → [ファイルの比較]（Inquireアドイン）
- PDFのDiff：[diff-pdf](https://github.com/vslavik/diff-pdf/releases)
  - 準備
    - 比較元.pdf 比較先.pdf を用意
    - 比較対象ページの位置を合わせる
  - コマンド
    - CLI

      ```text
      diff-pdf --output-diff=差分.pdf 比較元.pdf 比較先.pdf
      ```
    - GUI

      ```text
      diff-pdf --view 比較元.pdf 比較先.pdf
      ```

#### Excel から Table を生成

- [Excelから、HTML や Markdown の Table を生成するソフトウェアを調査。](https://gist.github.com/daisukenishino2/067a90429b72ea8689e5e87000bf4320)

### 環境の移行（Winの再インストール）

#### Winのインストール

- 新環境ではなく、既存環境への再インストールの場合、事前に、\
  システムドライブの内容をバックアップしておく必要がある。
- BitLockerが有効な場合、BitLockerを解除する必要がある。
  - コンパネ → システムとセキュリティ → BitLockerの管理
  - 解除の進捗状況は以下のコマンド（管理者実行）から確認できる。

    ```text
    manage-bde -status
    ```
- インストール時に、インストール・ボリュームが\
  不明になるので事前にパーティション構成を確認。
- メディア作成ツールでWindowsのUSBインストールメディアの作成
  - 再起動して、USBからブートを行う。
  - インストール・ボリュームに新規インストールを行う。
- 参考
  - [Windows 10のクリーンインストールをUSBメモリを使って行う｜Office Hack](https://office-hack.com/windows/windows10-cleaninstall-usb/)

#### プログラム一覧の取得

プログラム名が思い出せない場合などもあるので。

- PowerShellで\
  ただし、「プログラムと機能」の表示とカナリ異なる。
  - 以下をPowerShellで管理者実行

    ```powershell
    Get-ItemProperty HKLM:\Software\Wow6432Node\Microsoft\Windows\CurrentVersion\Uninstall\* |
      Select-Object DisplayName, DisplayVersion, Publisher, InstallDate |
      Format-Table -AutoSize > C:\InstalledPrograms.txt
    ```
  - 上記をCSVで出力する。最後の行を以下のように変更する。

    ```powershell
    Export-Csv -Path C:\InstalledPrograms.csv
    ```
- 専用プログラムで「プログラムと機能」の表示とほぼ同じ。
  - [「プログラムの追加と削除 一覧出力」 - 窓の杜](https://forest.watch.impress.co.jp/library/software/pglst/)
- 参考
  - [【PowerShell】プログラムと機能にあるアプリの一覧を表示する | SEブログ](https://soma-engineering.com/coding/powershell/list-applications-programs-and-features/2019/02/10/)

※ 上記のレジストリ パスは 32bit アプリのみ。64bit アプリを含めるには
`HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*` も併せて列挙する。

#### Thunderbirdの移行準備

対象のフォルダを保存しておけばOK。

- 参考
  - [別のPC(パソコン)に Thunderbird を引っ越しする方法](https://techsamurai.net/transfertb/)

#### ワーク・スペースはDドラ

その方が、再インストール時のデータ退避などが楽なため。

## 参考

### 開発基盤部会 Wiki

- [開発環境系はコチラ](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?VM%E8%B5%B7%E5%8B%95%E5%BE%8C%E3%81%AE%E9%96%8B%E7%99%BA%E7%92%B0%E5%A2%83%E3%81%AE%E3%82%BB%E3%83%83%E3%83%88%E3%82%A2%E3%83%83%E3%83%97)
- [リモワ環境系はコチラ](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?%E3%83%AA%E3%83%A2%E3%83%AF%E9%96%A2%E9%80%A3)

---

Tags: 事務作業系
