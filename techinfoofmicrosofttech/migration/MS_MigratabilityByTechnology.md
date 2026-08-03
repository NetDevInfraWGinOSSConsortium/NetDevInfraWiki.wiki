# 各種、技術毎の移行性

- [TOP](MS_FrontPage) > [移行・マイグレーション](MS_Migration)
  - [移行・コンバージョン方式](MS_MigrationAndConversionMethods)
  - 各種、技術毎の移行性
  - [移行見積もりの概要](MS_MigrationEstimationOverview)

## 概要

本ページでは、主にプログラム / ソース コードの移行・コンバージョンの作業範囲を扱います。

## 詳細

### アプリケーションの移行

#### ネイティブ・アプリケーション

- VC++バージョンアップ（`MS_VCPlusPlusUpgrade.md`）

#### [Visual Basicアプリケーション](#visual-basic関連)

#### [.NETアプリケーション](#net-framework関連)

### データプロバイダ

（`MS_DataProvider.md`）

- 移行に関連のある、データプロバイダ。
- 使用しているデータプロバイダとサポート状況を確認してください。

#### ADO.NETデータプロバイダ

- ADO.NETデータプロバイダ（`MS_ADONETDataProvider.md`）
- クロスDB対応（`MS_CrossDBSupport.md`）

#### ADO.NET以外のデータプロバイダ

（`MS_NonADONETDataProvider.md`）

### プラットフォーム・サーバ

#### プラットフォーム

- Windows, IE移行（`MS_WindowsAndIEMigration.md`）
- IEバージョンアップ情報（`MS_IEUpgradeInfo.md`）

#### シェル（スクリプト）

（シェル（スクリプト）の移行: `MS_ShellScriptMigration.md`）

#### サーバ

- サーバ更改（バージョン・アップ移行）（`MS_ServerReplacement.md`）
- Active Directory（移行）（`MS_ActiveDirectoryMigration.md`）
- SQL Server のアップグレードと移行（`MS_SQLServerUpgradeAndMigration.md`）

### Visual Basic関連

（[Visual Basic](MS_VisualBasic)）

- VB6の保守（`MS_VB6Maintenance.md`）
- IISバージョンアップ(ASP移行)（`MS_IISUpgradeASPMigration.md`）
- [VB6.0からVB（.NET）へのコンバージョン](#net-framework関連)
- Office VBAアプリケーション移行（VBA移行: `MS_VBAMigration.md`）
  - Excelバージョンアップ
  - Accessバージョンアップ（`MS_AccessUpgrade.md`）

### .NET Framework関連

（[.NET開発](MS_DotNetDevelopment)）

- VB6.0からVB（.NET）へのコンバージョン（`MS_VB6ToVBNETConversion.md`）
- .NETバージョンアップ（`MS_DotNetVersionUpgrade.md`）
- ASP.NET の Modernization（`MS_ASPNETModernization.md`）
  - ASP.NET MVC の Modernization（`MS_ASPNETMVCModernization.md`）
  - ASP.NET Web Forms の Modernization（`MS_ASPNETWebFormsModernization.md`）
- [データプロバイダ](#adonetデータプロバイダ)

### .NET Core関連

（.NET Core: `MS_DotNetCore.md`）

- .NETのクロスプラットフォーム対応（`MS_DotNetCrossPlatform.md`）
  - .NET Standardへの移行（`MS_MigrationToDotNetStandard.md`）
  - .NET Coreへの移行（`MS_MigrationToDotNetCore.md`）
  - ASP.NET Coreへの移行（`MS_MigrationToASPNETCore.md`）
  - .NET 5への移行（`MS_MigrationToDotNet5.md`）
- .NET Coreバージョンアップ（`MS_DotNetCoreUpgrade.md`）

> **補足（最新化）**: .NET 5 以降は毎年 11 月にメジャー リリースされ、
> 偶数バージョンが LTS（3年サポート）、奇数バージョンが STS（18か月）という
> リリース サイクルになっている。「.NET 5 への移行」は当時の記述であり、
> 現行では最新の LTS を移行先に据えて計画するのが一般的。

## その他

### 移行のトピック

#### 仮想化

- P2V（`MS_P2V.md`）
- ターミナルサービス系への移行（`MS_MigrationToTerminalServices.md`）

#### 64bit対応

（`MS_Support64bit.md`）

#### OSバージョンアップ

（OSバージョンアップ時のプロダクトの対応: `MS_OSUpgradeProductSupport.md`）

### 保守、延命のトピック

- VB6の保守（`MS_VB6Maintenance.md`）
- サポート切れOSの延命処置（`MS_EOLOSWorkaround.md`）

## 参考

- [Windows Server 2003のサポート切れにどう対応すべきか（前編）：WS2003移行で泣かないための基礎知識と仮想化、パッケージ購入、スクラッチ開発のメリット／デメリット - ＠IT](http://www.atmarkit.co.jp/ait/articles/1508/11/news012.html)

---

Tags: 移行
