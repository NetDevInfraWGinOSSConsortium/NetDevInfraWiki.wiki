# ReportViewer

- 戻る（[SSRS](MS_SSRS)）
  - ReportViewer

## 概要

- Microsoft のサイト
  - [ReportViewer コントロール (Visual Studio)](https://msdn.microsoft.com/ja-jp/library/ms251671(v=vs.110).aspx)

> **移行メモ（リンクのみのページ）**: 元ページの本文は\
> 上記のリンク 1 件のみ（589 バイト）である。原文のまま残す。

> **補足（ReportViewer とは）**: [SSRS](MS_SSRS)（SQL Server Reporting Services）の\
> レポート（`.rdlc` / `.rdl`）を**アプリケーションに埋め込んで表示する**ための\
> コントロールである。
>
> | モード | 説明 |
> | --- | --- |
> | **ローカル モード** | `.rdlc` をアプリ側で処理する。**SSRS サーバー不要**。データはアプリが渡す |
> | **リモート モード** | SSRS サーバー上の `.rdl` を呼び出して表示する |
>
> 「SSRS を立てずに帳票を出したい」という要件でローカル モードが\
> 使われることが多かった。

> **補足（現状と代替）**: 上記リンクは Visual Studio 2012（v110）向けで、\
> ReportViewer は現在
>
> - **NuGet パッケージ**（`Microsoft.ReportingServices.ReportViewerControl.WinForms` /\
>   `...WebForms`）として提供され、
> - 対象は **.NET Framework の Windows Forms / ASP.NET Web Forms のみ**、
>
> という状態である。\
> **.NET Core / .NET 5 以降、WPF、ASP.NET Core には移植されていない**ため、\
> 移行時には代替が必要になる。
>
> | 用途 | 代替 |
> | --- | --- |
> | 帳票（PDF 出力） | QuestPDF、iText、Microsoft の `Reporting.NETCore`（コミュニティ移植） |
> | 画面上の集計・可視化 | [Power BI](MS_PowerBI) の埋め込み |
> | サーバー側レポート | [SSRS](MS_SSRS) / Power BI Report Server をそのまま利用 |

## 参考

- 本 Wiki 内
  - [SSRS](MS_SSRS)
  - [SQL Server](MS_SQLServer)
  - [Power BI](MS_PowerBI)

---

Tags: データアクセス, SQL Server
