# 各種、技術毎の移行性

- [TOP](MS_FrontPage) > [移行・マイグレーション](Migration)
  - [移行・コンバージョン方式](MigrationAndConversionMethods)
  - 各種、技術毎の移行性
  - [移行見積もりの概要](MigrationEstimationOverview)

## 概要

本ページでは、主にプログラム / ソース コードの移行・コンバージョンの作業範囲を扱います。

## 詳細

### アプリケーションの移行

#### ネイティブ・アプリケーション

- VC++バージョンアップ（`VCPlusPlusUpgrade.md`）

#### [Visual Basicアプリケーション](#visual-basic関連)

#### [.NETアプリケーション](#net-framework関連)

### データプロバイダ

（`DataProvider.md`）

- 移行に関連のある、データプロバイダ。
- 使用しているデータプロバイダとサポート状況を確認してください。

#### ADO.NETデータプロバイダ

- ADO.NETデータプロバイダ（`ADONETDataProvider.md`）
- クロスDB対応（`CrossDBSupport.md`）

#### ADO.NET以外のデータプロバイダ

（`NonADONETDataProvider.md`）

### プラットフォーム・サーバ

#### プラットフォーム

- Windows, IE移行（`WindowsAndIEMigration.md`）
- IEバージョンアップ情報（`IEUpgradeInfo.md`）

#### シェル（スクリプト）

（シェル（スクリプト）の移行: `ShellScriptMigration.md`）

#### サーバ

- サーバ更改（バージョン・アップ移行）（`ServerReplacement.md`）
- Active Directory（移行）（`ActiveDirectoryMigration.md`）
- SQL Server のアップグレードと移行（`SQLServerUpgradeAndMigration.md`）

### Visual Basic関連

（[Visual Basic](VisualBasic)）

- VB6の保守（`VB6Maintenance.md`）
- IISバージョンアップ(ASP移行)（`IISUpgradeASPMigration.md`）
- [VB6.0からVB（.NET）へのコンバージョン](#net-framework関連)
- Office VBAアプリケーション移行（VBA移行: `VBAMigration.md`）
  - Excelバージョンアップ
  - Accessバージョンアップ（`AccessUpgrade.md`）

### .NET Framework関連

（[.NET開発](DotNetDevelopment)）

- VB6.0からVB（.NET）へのコンバージョン（`VB6ToVBNETConversion.md`）
- .NETバージョンアップ（`DotNetVersionUpgrade.md`）
- ASP.NET の Modernization（`ASPNETModernization.md`）
  - ASP.NET MVC の Modernization（`ASPNETMVCModernization.md`）
  - ASP.NET Web Forms の Modernization（`ASPNETWebFormsModernization.md`）
- [データプロバイダ](#adonetデータプロバイダ)

### .NET Core関連

（.NET Core: `DotNetCore.md`）

- .NETのクロスプラットフォーム対応（`DotNetCrossPlatform.md`）
  - .NET Standardへの移行（`MigrationToDotNetStandard.md`）
  - .NET Coreへの移行（`MigrationToDotNetCore.md`）
  - ASP.NET Coreへの移行（`MigrationToASPNETCore.md`）
  - .NET 5への移行（`MigrationToDotNet5.md`）
- .NET Coreバージョンアップ（`DotNetCoreUpgrade.md`）

> **補足（最新化）**: .NET 5 以降は毎年 11 月にメジャー リリースされ、
> 偶数バージョンが LTS（3年サポート）、奇数バージョンが STS（18か月）という
> リリース サイクルになっている。「.NET 5 への移行」は当時の記述であり、
> 現行では最新の LTS を移行先に据えて計画するのが一般的。

## その他

### 移行のトピック

#### 仮想化

- P2V（`P2V.md`）
- ターミナルサービス系への移行（`MigrationToTerminalServices.md`）

#### 64bit対応

（`Support64bit.md`）

#### OSバージョンアップ

（OSバージョンアップ時のプロダクトの対応: `OSUpgradeProductSupport.md`）

### 保守、延命のトピック

- VB6の保守（`VB6Maintenance.md`）
- サポート切れOSの延命処置（`EOLOSWorkaround.md`）

## 参考

- [Windows Server 2003のサポート切れにどう対応すべきか（前編）：WS2003移行で泣かないための基礎知識と仮想化、パッケージ購入、スクラッチ開発のメリット／デメリット - ＠IT](http://www.atmarkit.co.jp/ait/articles/1508/11/news012.html)

---

Tags: 移行
