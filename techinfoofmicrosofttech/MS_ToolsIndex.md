# ツール類（インデックス）

- [TOP](MS_FrontPage)
  - ツール類（インデックス）
  - [End User Computing (EUC)](MS_EndUserComputing)
  - [ビジネス・アプリケーション](MS_BusinessApplications)

## 概要

本 Wiki で扱っているツール類への横断インデックス。

## 詳細

### 開発ツール

（[開発ツール](MS_DevelopmentTools)）

- [開発支援ツール](MS_DevelopmentSupportTools)
- [構成管理ツール](MS_ConfigurationManagementTools)
- [ドキュメンテーション・ツール](MS_DocumentationTools)

#### [End User Computing (EUC)](MS_EndUserComputing)

- [Visual Basic for Applications (VBA)](MS_VBA)
  - [Access、Access VBA](MS_AccessAndAccessVBA)
  - [Excel、Excel VBA](MS_ExcelAndExcelVBA)
  - [VBAは何故、最強EUCツールなのか？](MS_WhyVBAIsTheBestEUCTool)
- [Microsoft Power Platform](MS_PowerPlatform)
  - [Power Apps](MS_PowerApps)
  - [Power BI](MS_PowerBI)
- [RPA (Robotic Process Automation)](MS_RPA)

### [障害対応に使用するツールの一覧](MS_TroubleshootingToolsList)

#### システム情報収集

- WMIC (Windows Management Instrumentation Command-line)
- CUI
  - `systeminfo`
  - `driverquery`
  - `hostname`、`ver`、`set`
  - `sc query type=all state=all`
  - `tasklist`
  - `fsutil fsinfo`
  - `netsh`、`ipconfig`、`netstat`、`ping`、`tracert`、`getmac`、`arp`
  - `Get-ComputerInfo`
  - `Get-WmiObject`
- GUI起動
  - `msinfo32`
  - `winver`
  - `taskmgr`

※ `wmic` および `Get-WmiObject` はいずれも非推奨。
現行は CIM コマンドレット（`Get-CimInstance` 等）を使う。
`wmic` は Windows 11 24H2 以降、既定で無効。

#### [障害対応に使用するツールの一覧](MS_TroubleshootingToolsList) の各節

- システム情報収集（障害時）
- 監視系
- デバッグ ツールセット
- プロファイラ
- メモリ・リーク

### 便利ツール

> **移行メモ（元 Wiki 側のリンク切れ）**: 元ページは「便利ツール」への\
> リンクを張っていたが、**3 サイトのダンプいずれにも実体が無い**\
> （元 Wiki 側でリンクのみ存在していた）ため、注記に変更した。\
> 本節の内容は以下のとおり。

- PowerToys（`MS_PowerToys.md`）

> **移行メモ**: 元 Wiki の「概要」は空だったため、ページの内容に沿った一文を補った。
> また Tags は `.NET開発, セキュリティ, 暗号化` となっていたが、
> ページ内容（ツール類の横断インデックス）と対応しないため `ツール類` に差し替えた
> （セキュリティ・暗号化に該当する記述は本ページに無い）。

---

Tags: .NET開発, ツール類
