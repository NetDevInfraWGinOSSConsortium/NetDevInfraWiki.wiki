# データプロバイダ

- 戻る（[データアクセスのいろいろ](MS_DataAccessTopics)）
  - データプロバイダ
  - [ADO.NET](MS_ADONET)

## 概要

- データプロバイダについて。

- 接続形態には、
  - 専用 API を用いるものと、
  - 汎用のインターフェイス（ドライバ）を用いるものがある。

> **補足（専用API型と汎用ドライバ型）**: この 2 分類が\
> 性能とトラブルシュートの両面で効いてくる。
>
> | 型 | 例 | 特徴 |
> |---|---|---|
> | 専用 API 型 | `Microsoft.Data.SqlClient`、ODP.NET、Npgsql | DBMS のネイティブ プロトコルを直接話す。層が薄く高速。固有機能（配列バインド、Always Encrypted 等）を使える |
> | 汎用ドライバ型 | `System.Data.OleDb`、`System.Data.Odbc`、JDBC-ODBC 等 | 下位ドライバを差し替えられる。層が 1 つ増えるぶん遅く、挙動が下位ドライバに依存する |
>
> 汎用ドライバ型は「どの DBMS でも同じコードで動く」ように見えるが、\
> 実際には SQL 方言・型変換・エラー コードが下位ドライバ次第で変わるため、\
> **接続先が決まっているなら専用 API 型を選ぶ**のが原則である。

### ADO.NETデータプロバイダ

[ADO.NETデータプロバイダ](MS_ADONETDataProvider)

基本的に、専用 API 型のデータプロバイダとなっている。

### ADO.NET以外のデータプロバイダ

[ADO.NET以外のデータプロバイダ](MS_NonADONETDataProvider)

汎用インターフェイス（ドライバ）型のデータプロバイダが多い。

> **補足（最新化：MDAC / Windows DAC）**: 参考に挙げられている MDAC\
> （Microsoft Data Access Components）は、Windows XP 以降\
> **Windows DAC** として OS の一部に統合され、単体では再頒布されない。\
> また、その中に含まれていた\
> **SQL Server Native Client（SQLNCLI / SQLNCLI11）は非推奨**であり、\
> 現在は用途別に以下を個別導入する。
>
> - .NET から SQL Server → `Microsoft.Data.SqlClient`（NuGet）
> - ネイティブ / SSIS / リンク サーバ → `Microsoft OLE DB Driver for SQL Server`
> - ODBC 経由 → `Microsoft ODBC Driver for SQL Server`

## 参考

### Wikipedia

- [データベース接続クライアント](https://ja.wikipedia.org/wiki/%E3%83%87%E3%83%BC%E3%82%BF%E3%83%99%E3%83%BC%E3%82%B9%E6%8E%A5%E7%B6%9A%E3%82%AF%E3%83%A9%E3%82%A4%E3%82%A2%E3%83%B3%E3%83%88)

- Microsoft Data Access Components - Wikipedia, the free encyclopedia\
  https://en.wikipedia.org/wiki/Microsoft_Data_Access_Components

- MDAC/Windows DAC を使用するアプリケーションの開発/動作環境\
  https://learn.microsoft.com/ja-jp/sql/connect/oledb/applications-using-older-mdac-versions

---

Tags: 移行, データアクセス
