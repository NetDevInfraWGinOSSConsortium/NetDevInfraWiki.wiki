# Visual Studio

- 戻る（[開発ツール](MS_DevelopmentTools)）
  - Visual Studio
  - [VS系コンテンツ](MS_VisualStudioContents)
  - [ツール類（インデックス）](MS_ToolsIndex)

## 概要

マイクロソフトのソフトウェア開発製品群およびそれらを管理する統合開発環境（IDE）。

※ 以下、主に、ダウンロード先をまとめた。

## 詳細

### Version

| 項番 | 製品名 | 内部バージョン |
| --- | --- | --- |
| 1 | Visual Studio 6.0 | 6.0 |
| 2 | Visual Studio .NET 2002 | 7.0 |
| 3 | Visual Studio .NET 2003 | 7.1 |
| 4 | Visual Studio 2005 | 8 |
| 5 | Visual Studio 2008 | 9 |
| 6 | Visual Studio 2010 | 10 |
| 7 | Visual Studio 2012 | 11 |
| 8 | Visual Studio 2013 | 12 |
| 9 | Visual Studio 2015 | 14 |
| 10 | Visual Studio 2017 | 15 |
| 11 | Visual Studio 2019 | 16 |
| 12 | Visual Studio 2022 | 17 |

- Microsoft Visual Studio - Wikipedia > バージョン\
  https://ja.wikipedia.org/wiki/Microsoft_Visual_Studio

v13 は西洋では「忌み数」とされるので飛ばされている。

> **補足**: 内部バージョンは**ツールセット／MSBuild のバージョン**とも対応し、\
> `.sln` ファイルのヘッダや `%VSINSTALLDIR%` のパスに現れる。\
> ビルド サーバーの構成やビルド エラーの調査で参照することになる。
>
> なお **Visual Studio 2022 は初の 64 bit 版**である\
> （それ以前は 32 bit で、大規模ソリューションでメモリ不足になりやすかった）。

### Edition

- 2010 全ての Edition\
  https://www.microsoft.com/ja-JP/download/details.aspx?id=23691
- Professional Edition — 2012 / 2013 Update 5
- Update 単体 — 2010 SP1 / 2012 Update 4 / 2013 Update 5

## 無償版ダウンロード

### Visual Studio Express

Visual Studio 製品群のうち、無償で提供されているエディション。

- https://ja.wikipedia.org/wiki/Microsoft_Visual_Studio_Express

| 版 | 内容 |
| --- | --- |
| 2012 | Web / Windows Desktop / Windows 8 |
| 2013 | Web Update 5 / Windows Desktop Update 5 / Windows Update 5 |
| 2015 | for Web / for Desktop / for Windows / Team Foundation Server 2015 |
| 2017 | for Desktop / Team Foundation Server 2017 |
| **2019 以降** | **なし。** |

### Visual Studio Community

- 個人開発者やオープンソース開発者向け。
- ダウンロード
  - 旧バージョン（2013 -）https://visualstudio.microsoft.com/ja/vs/older-downloads/
  - 最新バージョン https://visualstudio.microsoft.com/ja/downloads/

- 参考
  - 「Pro相当機能が無料！」と話題になった「Visual Studio Community」の光と“影” - Build Insider\
    http://www.buildinsider.net/hub/insidersbreak/2014112101

> **補足（Community 版のライセンス条件）**: 「無料」だが**誰でも使えるわけではない**。\
> 企業での利用には人数・規模の制限がある。
>
> | 利用者 | 可否 |
> | --- | --- |
> | 個人開発者・学習・OSS への貢献 | **可** |
> | **エンタープライズ組織**（PC 250 台超 **または** 年間売上 100 万 US ドル超） | **不可**（有償版が必要） |
> | 上記以外の組織 | **同時に 5 ユーザーまで**可 |
>
> 業務で使う場合は、この条件の確認が必須である\
> （最新の条件はライセンス条項を参照）。

## その他のラインナップ、ツール

| 分類 | ツール |
| --- | --- |
| CaaS | Visual Studio Tools for Docker（`MS_VSToolsForDocker.md`）/ Visual Studio Kubernetes Tools（`MS_VSKubernetesTools.md`） |
| モバイル | Visual Studio for Mac（`MS_VisualStudioForMac.md`）/ Visual Studio App Center（`MS_VisualStudioAppCenter.md`） |
| ハイブリッド・モバイル | Visual Studio＋Apache Cordova（`MS_VSApacheCordova.md`）/ Visual Studio＋Monaca（`MS_VSMonaca.md`） |
| SPA | ASP.NET Core SPAテンプレート（`MS_ASPNETCoreSPATemplate.md`）（[ASP.NET SPA](MS_ASPNETSPA)） |
| AI コーディング | GitHub Copilot（`MS_GitHubCopilot.md`）/ [Claude Code 拡張](https://github.com/dliedke/ClaudeCodeExtension) |

> **補足（最新化：終了したもの）**:
>
> | ツール | 状況 |
> | --- | --- |
> | **Visual Studio for Mac** | **2024 年 8 月 31 日にサポート終了**。Mac では VS Code + C# Dev Kit か Rider を使う |
> | **Visual Studio App Center** | **2025 年 3 月 31 日で提供終了** |
> | Visual Studio Tools for Apache Cordova | 廃止（Cordova 自体が衰退） |
>
> AI コーディング支援は現在この一覧で最も動きが速い領域で、\
> [Copilot](MS_Copilot) も参照。

## 参考

- Microsoft Visual Studio - Wikipedia\
  https://ja.wikipedia.org/wiki/Microsoft_Visual_Studio
- https://visualstudio.microsoft.com/

### Visual Studio Code（`MS_VisualStudioCode.md`）

エディタであって従来の IDE の Visual Studio とは別物。

> **補足**: 「別物」という区別は今も正しいが、\
> **C# Dev Kit 拡張**（2023 年〜）により、\
> ソリューション エクスプローラ・テスト エクスプローラ・\
> デバッガが VS Code 側にも揃い、**.NET 開発の実用に耐えるようになった**。\
> クロスプラットフォーム（Mac / Linux）での .NET 開発では\
> 事実上の標準になっている。

### visualstudio.microsoft.com

- Visual Studio のダウンロード\
  https://visualstudio.microsoft.com/ja/downloads/
- Visual Studio の以前のダウンロード - 2019、2017、2015 および以前のバージョン\
  https://visualstudio.microsoft.com/ja/vs/older-downloads/

---

Tags: 移行, .NET開発, ツール類
