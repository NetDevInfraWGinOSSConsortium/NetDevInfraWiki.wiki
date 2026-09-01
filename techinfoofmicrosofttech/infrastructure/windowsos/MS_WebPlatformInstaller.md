# Microsoft Web Platform Installer

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows) > [Windows OSの機能と役割](MS_WindowsOSFeaturesAndRoles)
  - Microsoft Web Platform Installer

## 概要

Microsoft Web Platform Installer（Web PI）は、

- Microsoft Web Platform
  - [IIS](MS_IIS)
  - [SQL Server](MS_SQLServer) Express
  - .NET Framework
  - [Visual Web Developer](MS_VisualStudio)
  - Web 配置ツール

- サードパーティーソフトウェア\
  「Windows Web Application Gallery」を使用する。
  - WordPress
  - Drupal
  - Umbraco
  - Joomla!
  - Orchard

などの最新コンポーネントを簡単に入手できるツール。

> **補足（Web PI は提供終了）**: Web Platform Installer は\
> **2022 年 7 月にサービスが終了**し、\
> 現在はカタログの取得ができないため新規のインストールには使えない。\
> 同等の用途は次のように置き換わっている。
>
> | 用途 | 現在の手段 |
> | --- | --- |
> | IIS などの Windows 機能の有効化 | [サーバー マネージャー](MS_WindowsOSFeaturesAndRoles) / `Enable-WindowsOptionalFeature` |
> | .NET / SQL Server Express などの導入 | 各製品の個別インストーラー、`winget` |
> | Web アプリの配置 | `Web Deploy` の個別インストーラー、CI/CD からの配置 |
>
> 依存関係を解決しながらまとめて導入する、という Web PI の役割は\
> 現在では **winget**（Windows パッケージ マネージャー）が担っている。

## 参考

- Download the Microsoft Web Platform\
  https://www.microsoft.com/web/downloads/platform.aspx
- Microsoft Web Platform Installer - Wikipedia\
  https://ja.wikipedia.org/wiki/Microsoft_Web_Platform_Installer

- 本 Wiki 内
  - [Windows OSの機能と役割](MS_WindowsOSFeaturesAndRoles)
  - [IIS](MS_IIS)
  - [SQL Server](MS_SQLServer)

---

Tags: Windows
