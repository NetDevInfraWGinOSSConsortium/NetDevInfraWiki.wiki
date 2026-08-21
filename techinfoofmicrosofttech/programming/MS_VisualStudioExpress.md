# Express関連

- 戻る（[開発ツール](MS_DevelopmentTools)）

## 概要

マイクロソフト系の Express (Edition) 系、\
「開発用」みたいなニュアンスがある。

※ ただし、Outlook Express を除いて。

## 詳細

### [Visual Studio](MS_VisualStudio)

#### Visual Studio Express

#### [Visual Studio Code](MS_VisualStudioCode)

#### Visual Studio Community

#### [Visual Studio for Mac](MS_VisualStudioForMac)

> **移行メモ（リンク）**: 移行元では Visual Studio Express /\
> Visual Studio Community / Visual Studio for Mac が\
> 「Visual Studio」ページ内の**アンカー**へのリンクとなっていた。\
> GitHub Wiki では見出しアンカーの解決が不安定なため、\
> [Visual Studio](MS_VisualStudio) ページ内の該当節を参照されたい\
> （Visual Studio for Mac は独立ページがあるためそちらへリンクした）。

### [IIS](MS_IIS) (Internet Information Services)

#### 開発用Webサーバー

昔はこれだったが、昨今は、[IIS Express](MS_IISExpress) に移行されている。

#### [IIS Express](MS_IISExpress)

### [SQL Server](MS_SQLServer)

#### [SQL Server Express](MS_SQLServerExpress)

#### SQL Server Embedded Edition（[SQL Server のエディション](MS_SQLServerEditions) を参照）

#### SQL Server LocalDB（[SQL Server のエディション](MS_SQLServerEditions) を参照）

### [Oracle Express Edition (XE)](MS_Oracle11gXEODPNET)

> **補足（Express 系の現在の位置付け）**: 一覧に挙がった製品の\
> **現在の状況**を整理しておく。
>
> | 製品 | 現在の状況 |
> | --- | --- |
> | **Visual Studio Express** | **2017 版を最後に廃止** ★（Community に統合） |
> | **Visual Studio Community** | **現行**。個人・小規模組織・OSS・教育は無償 |
> | **Visual Studio Code** | **現行**。Express の系譜ではなく別物 |
> | **Visual Studio for Mac** | **2024年8月31日にサポート終了** ★ |
> | **IIS Express** | **現行**だが、.NET Core 以降は **Kestrel** が既定 |
> | **SQL Server Express** | **現行**（2022 版あり）。10GB / DB の上限は据え置き |
> | **SQL Server LocalDB** | **現行**。Express の一形態（開発専用の軽量モード） |
> | **SQL Server Compact (SQL CE)** | **廃止済み**（後継は SQLite） |
> | **Oracle Database XE** | **現行**（21c XE）。無償枠は 12GB / 2CPU |
>
> ```
> 【「Express」の意味の変遷】★
>    ・当初（2005年頃）
>        「機能限定の無償版」＝ 試用・学習・小規模用
>        Visual Studio Express は言語ごとに分かれていた
>        （VC# Express / VB Express / VWD Express …）
>    ・2014年 【Visual Studio Community が無償化】
>        → 拡張機能が使え、全言語対応で、
>          Express より【上位互換】だった
>        → Express の存在意義が消滅
>    ・2017年を最後に Visual Studio Express は【提供終了】
>
>    → 現在「Express」の名が実質的に残るのは
>      【SQL Server Express】【IIS Express】【Oracle XE】程度 ★
> ```
>
> ```
> 【SQL Server Express の制限（2022 時点）】★
>    ・1 データベースあたり【10 GB】
>    ・使用メモリ【1410 MB】（バッファ プール）
>    ・使用 CPU【1 ソケット または 4 コアの少ない方】
>    ・【SQL Server エージェントがない】★
>        → 定期ジョブはタスク スケジューラ等で代替する
>    ・レプリケーションはサブスクライバのみ
>
>    詳細は【SQL Server のエディション】を参照。
> ```
>
> ```
> 【IIS Express の現在】
>    ・.NET Framework の ASP.NET 開発では【今も現役】
>    ・ASP.NET Core では
>      既定が【Kestrel】（自己ホスト）に変わった ★
>      → launchSettings.json で
>        "IIS Express" か "プロジェクト名"（Kestrel）を選ぶ
>      → 本番で IIS を使う場合も
>        IIS は【リバース プロキシ】として前段に立つ構成
>        （ASP.NET Core モジュール）
> ```

## 参考

- Visual Studio 2005(v8)、2008(v9)、2010(v10)のビルド環境構築\
  家電、ジャンク品、故障品、オーディオ、ハードオフ買取品修理の修業中ブログ\
  https://konogan.com/visual-studio-2005_to_2010_buildtool_set-1769

---

Tags: 移行, .NET開発, ツール類
