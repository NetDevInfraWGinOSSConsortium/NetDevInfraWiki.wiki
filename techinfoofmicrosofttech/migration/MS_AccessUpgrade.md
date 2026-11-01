# Accessバージョンアップ

- 戻る（[VBA移行](MS_VBAMigration)、[Access、Access VBA](MS_AccessAndAccessVBA)）
  - Accessバージョンアップ

## 概要

- [Access 継続利用は要検討](MS_AccessAndAccessVBA)

- Access2013 からは、
  - [Access データ プロジェクト（以下、ADP と略す）](MS_AccessAndAccessVBA)の機能がなくなった。
  - [SQL Server 側の OLE DB 廃止決定](MS_NonADONETDataProvider)に伴い、一足先に ADP が廃止された。

- ここでは、
  - この、マイグレーション・パスを調査する。
  - Access2013 以後の変更は、個別にお願いします。\
    （EUC 系は、どうも開発元もサポートできないっぽいので）

> **補足（OLE DB は「廃止決定」から方針転換された）**: 本ページが前提にしている\
> 「SQL Server 側の OLE DB 廃止決定」は 2011 年の発表だが、\
> その後 **2017 年に方針が撤回**され、\
> **Microsoft OLE DB Driver for SQL Server（MSOLEDBSQL）** として\
> 再び提供・保守されるようになっている。\
> ただし、**ADP（Access データ プロジェクト）の廃止は撤回されていない**ため、\
> 以下のマイグレーション・パスの検討は現在も必要である。

## 詳細

以下のマイグレーション・パスが考えられる。

### Microsoft

`*.accdb` ファイル形式のデスクトップ データベースの作成が引き続きサポートされる。

#### Access アプリへの変換

- SQL Server テーブルを Access にインポートすると、アプリケーション用のフォームが自動的に作成される。

- フォームの機能を拡張し、ユーザーが Web 上でそのアプリケーションを使用できるようにすることができる。\
  （Access Services は、SharePoint の次のリリースから削除されるので、新規は NG とのこと → Power Apps）

- ADP で使用している一部の機能は利用できなくなる。

> **移行メモ（このパスは現在は選べない）**: Access Services / Access Web アプリは\
> **2018 年に SharePoint Online で提供終了**しており、\
> このパス（Access アプリへの変換）は**現在は選択できない**。\
> 元ページが「新規は NG」として示していた方向は正しく、\
> Web 化が要件なら [Power Apps](MS_PowerApps)、\
> Web 化が不要なら次の[リンクテーブルにて移行](#リンクテーブルにて移行)が実際の選択肢になる。

#### リンクテーブルにて移行

調べたが、詳細不明（どうも、一度、スタンドアロンに戻してリスタートするっぽい）。

- ADP（`*.adp` ファイル）から Access のスタンドアロン（`*.accdb` 形式）への変換手順\
  （テーブル、クエリ、フォーム、レポート、マクロ、モジュールをインポート）

  - [データベース オブジェクトを現在の Access データベースにインポートする - Access](https://support.office.com/ja-jp/article/23AEA08B-7487-499D-BDCE-0C76BEDACFDD)

- 廃止・変更された機能がある場合、フォーム、レポートやマクロ等の修正が必要となる。

  - [Access 2013 で廃止、変更された機能 - Access](https://support.office.com/ja-jp/article/bc006fc3-5b48-499e-8c7d-9a2dfef68e2f)

- ADP の機能より必要に応じて追加の手順を実行する。

  - ADP をリンクされた Access デスクトップ データベースに変換する方法\
    [テーブルを作成する - Access](https://support.office.com/ja-jp/article/8fdc65f9-8d40-4ff5-9212-80e6545e8d87) > インポートまたはリンクによりテーブルを作成する

  - ADP を完全な SQL 対応ソリューションに変換する方法\
    [既定のファイル形式を変更する - Access](https://support.office.com/ja-jp/article/fbb8d68b-d117-4753-b17d-ca756e5fe7ba) > データベースの形式の変換

> **補足（このパスの実務上の勘所）**: ADP はフォーム・レポートが\
> **SQL Server を直接見ている**のに対し、`*.accdb` + リンクテーブルは\
> **ODBC 経由で見に行く**。この差から、移行後に次の点が問題になりやすい。
>
> - **ストアド プロシージャ / ビューの扱い**\
>   ADP ではフォームのレコードソースに直接指定できたが、\
>   リンクテーブル方式ではパススルー クエリに置き換える必要がある。
> - **サーバ フィルタ・サーバ側の並べ替え**\
>   ADP 固有のプロパティは移行先に存在しない。
> - **性能**\
>   リンクテーブルは条件によっては全件取得になるため、\
>   ADP 時代より遅くなることがある。\
>   大きなテーブルはパススルー クエリで絞り込むのが定石。
>
> つまり、本ページの言う「詳細不明」の部分は、\
> **単純なインポートでは済まず、データ アクセス方式の作り直しになる**\
> と理解しておくとよい。

#### .NET Framework へのアップグレード

.NET Framework で再構築（ADP の SQL Server テーブルを使用）。

> **補足**: [移行・コンバージョン方式](MS_MigrationAndConversionMethods)で言う\
> **再構築**に相当する。移行元の資産は仕様の参照元としてのみ使い、\
> 作り直す方式であるため、コストは最も大きいが\
> ADP 固有の制約からは完全に解放される。

### 3rd party

#### dbSheetClient

処理方式がよく解らないが、DB Access 部分を WebAPI ？に変更しているもよう。

- dbSheetClientのトップページ\
  https://www.newcom07.jp/dbsheetclient/

#### ソリューション

[前述の「リンクされたデスクトップ データベースへの変換」](#リンクテーブルにて移行)を行うソリューション。

- MicrosoftAccessのバージョンアップなら専門会社システムキューブへ\
  http://www.ms-access.jp/adp/

## 参考

- Access2010でのODBCDirectの代替案 | 愚者の経験\
  https://foolexp.wordpress.com/2012/11/28/p2wpsu-5a/

- Access ADPのプログラムをどうするか～マイクロソフトアクセス(Access)活用法（メルマガ）\
  https://www.sk-access.com/mailmaga/vol287.html

### support.office.com

#### 新機能

- [Access 2016 の新機能 - Access](https://support.office.com/ja-jp/article/76454345-f85d-47af-ace1-98a456cb3496)
- [Access for Office 365 の新機能 - Access](https://support.office.com/ja-jp/article/76454345-f85d-47af-ace1-98a456cb3496)

#### 廃止、変更された機能

- [Access 2010 で廃止、変更される機能 - Access](https://support.office.com/ja-jp/article/9714e5e4-4bbc-490f-97b6-29a7730381cb)
- [Access 2013 で廃止、変更された機能 - Access](https://support.office.com/ja-jp/article/bc006fc3-5b48-499e-8c7d-9a2dfef68e2f)

### ﾌﾟﾗﾌﾟﾗ式技術系 Access流!

- 【Access】Access2013ではadp(AccessProject)が使えない。。。\
  http://plus-sys.jugem.jp/?eid=251
- 【Access】そろそろADPの代替を考えてみる。その1。\
  http://plus-sys.jugem.jp/?eid=434

### 本 Wiki 内

- [Access、Access VBA](MS_AccessAndAccessVBA)
- [VBA移行](MS_VBAMigration)
- [各種、技術毎の移行性](MS_MigratabilityByTechnology)
- [ADO.NET以外のデータプロバイダ](MS_NonADONETDataProvider)

---

Tags: Microsoft Office, Access, Visual Basic, 移行
