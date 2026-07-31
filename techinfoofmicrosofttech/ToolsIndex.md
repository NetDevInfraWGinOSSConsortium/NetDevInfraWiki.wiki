# ツール類（インデックス）

- [TOP](MS_FrontPage)
  - ツール類（インデックス）
  - [End User Computing (EUC)](EndUserComputing)
  - [ビジネス・アプリケーション](BusinessApplications)

## 概要

本 Wiki で扱っているツール類への横断インデックス。

## 詳細

### 開発ツール

（`DevelopmentTools.md`）

- 開発支援ツール（`DevelopmentSupportTools.md`）
- 構成管理ツール（`ConfigurationManagementTools.md`）
- [ドキュメンテーション・ツール](DocumentationTools)

#### [End User Computing (EUC)](EndUserComputing)

- Visual Basic for Applications (VBA)（`VBA.md`）
  - [Access、Access VBA](AccessAndAccessVBA)
  - [Excel、Excel VBA](ExcelAndExcelVBA)
  - VBAは何故、最強EUCツールなのか？（`WhyVBAIsTheBestEUCTool.md`）
- Microsoft Power Platform（`PowerPlatform.md`）
  - Power Apps（`PowerApps.md`）
  - Power BI（`PowerBI.md`）
- RPA (Robotic Process Automation)（`RPA.md`）

### [障害対応に使用するツールの一覧](TroubleshootingToolsList)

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

#### [障害対応に使用するツールの一覧](TroubleshootingToolsList) の各節

- システム情報収集（障害時）
- 監視系
- デバッグ ツールセット
- プロファイラ
- メモリ・リーク

### 便利ツール

（`UtilityTools.md`）

- PowerToys（`PowerToys.md`）

> **移行メモ**: 元 Wiki の「概要」は空だったため、ページの内容に沿った一文を補った。
> また Tags は `.NET開発, セキュリティ, 暗号化` となっていたが、
> ページ内容（ツール類の横断インデックス）と対応しないため `ツール類` に差し替えた
> （セキュリティ・暗号化に該当する記述は本ページに無い）。

---

Tags: .NET開発, ツール類
