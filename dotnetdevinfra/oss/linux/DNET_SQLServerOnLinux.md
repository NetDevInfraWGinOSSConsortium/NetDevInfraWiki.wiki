# SQL Server on Linux

- 戻る
  - [Linuxの各種 手順](DNET_LinuxProcedures)
  - [Drawbridge](DNET_Drawbridge)

## 概要

Linuxで動く[SQL Server](MS_SQLServer)。

## 詳細

### 仕組

[Drawbridge](DNET_Drawbridge)を参照。

### 手順

- ネットを検索すれば出てきます。
- ほぼ、コンテナから使うと思われ。

## 参考

- [SQL Server on Linux についての個人的な所感 at SE の雑記](https://blog.engineer-memo.com/2017/11/20/sql-server-on-linux-%E3%81%AB%E3%81%A4%E3%81%84%E3%81%A6%E3%81%AE%E5%80%8B%E4%BA%BA%E7%9A%84%E3%81%AA%E6%89%80%E6%84%9F/)

- SQL Server on Linux を試してみた ｜ Developers.IO\
  https://dev.classmethod.jp/server-side/db/get-started-sql-server-on-linux/

- こわくない！SQL Server 2017 Linux版を理解しよう\
  https://www.slideshare.net/mihochannel1/sql-server-2017-linux

### Microsoft

- Linux および Windows 用 SQL Server 2017\
  https://www.microsoft.com/ja-jp/sql-server/sql-server-2017

#### Docs

- SQL Server
  - SQL Server on Linux の概要\
    https://docs.microsoft.com/ja-jp/sql/linux/sql-server-linux-overview
  - SQL Server 2017 の各エディションとサポートされる機能\
    https://docs.microsoft.com/ja-jp/sql/linux/sql-server-linux-editions-and-components-2017
  - SQL Server on Linux のインストール ガイド\
    https://docs.microsoft.com/ja-jp/sql/linux/sql-server-linux-setup?view=sql-server-ver15

> **補足**：SQL Server 2019 以降、Linux 版のプロセス分離は
> Drawbridge ベースの SQLPAL から、より Linux ネイティブ寄りの実装へ
> 段階的に置き換えられている。本文の「仕組」は 2017 年前後の説明として読むとよい。

> **移行メモ**
>
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [SQL Server](MS_SQLServer) に張り替えた。

---

Tags: 移行, SQL Server, Linux, Drawbridge, SQLPAL, コンテナ, RDBMS
