# DataAdapter

- 戻る（[ADO.NET](MS_ADONET)）
  - DataAdapter
  - [TableAdapter](MS_TableAdapter)

## 概要

- ＠IT：基礎解説：ADO.NET 基礎講座\
  http://www.atmarkit.co.jp/fdotnet/basics/adonet_index/index.html

  - 画面に `DataAdapter` を D&D し、
  - データ・アダプタ構成ウィザードを起動、
  - クエリビルダを使用して `SELECT` クエリを作成し、
  - そこから Insert、Update、Delete の各種 `SqlCommand` を自動生成できる（修正も可能）。

  - 内部的には `CommandBuilder` を使用しておりプログラム中からも処理できる。

    - CommandBuilder でのコマンドの生成\
      https://learn.microsoft.com/ja-jp/dotnet/framework/data/adonet/generating-commands-with-commandbuilders

  - テーブルやビューを `DataSet`（XSD）上に D&D し、XSD 経由で型付き `DataSet` を生成する。

  - 型付き `DataSet` に上記 `DataAdapter` を使用し（`SELECT` クエリを実行し）情報を Fill する。

  - 情報を Fill した型付き `DataSet` は、`DataGrid` の `DataSource` プロパティでバインドできる。

  - `DataGrid` 経由で更新した `DataSet` は、`Update` メソッドから\
    `InsertCommand`、`UpdateCommand`、`DeleteCommand` 経由でデータベースを更新できる。

> **移行メモ（元ページの状態）**: 元ページは概要のみで、\
> 「参考」節や Tags 行が無い状態だった。\
> 体裁を `_Template.md` に合わせ、以下に補記を追加した。

## 詳細

### 位置付け

`DataAdapter`（`SqlDataAdapter` 等）は、\
**`DataSet` とデータ ソースの間を仲介するブリッジ**である。

| メソッド | 方向 | 内容 |
|---|---|---|
| `Fill` | DB → `DataSet` | `SelectCommand` を実行して結果を `DataTable` に格納 |
| `Update` | `DataSet` → DB | 各行の `RowState` に応じて Insert/Update/Delete の各 Command を実行 |

つまり、[ADO.NET](MS_ADONET)の**非接続型データアクセス**を成立させるための部品である。

> **補足（`RowState` が更新の駆動源）**: `Update` が何を発行するかは、\
> `DataRow.RowState` で決まる。
>
> | RowState | 実行される Command |
> |---|---|
> | `Added` | `InsertCommand` |
> | `Modified` | `UpdateCommand` |
> | `Deleted` | `DeleteCommand` |
> | `Unchanged` | 何も実行されない |
>
> `Update` の成功後に `AcceptChanges` が呼ばれ、`RowState` は `Unchanged` に戻る。\
> [Entity Framework](MS_EntityFramework)の Entity States（Added / Modified /\
> Deleted / Unchanged / Detached）と発想が同じで、\
> EF はこの仕組みをオブジェクト単位に発展させたものと理解すると分かりやすい。

> **補足（`CommandBuilder` の制約）**: `SqlCommandBuilder` による\
> 更新系コマンドの自動生成は手軽だが、以下の制約がある。
>
> - 対象は**単一テーブル**の単純な `SELECT` に限られる\
>   （JOIN や集計を含むと生成できない）
> - **主キーまたは一意制約が必要**
> - 実行時にスキーマを取得するため、**往復が 1 回増える**
> - 生成される `WHERE` 句は全列比較（楽観同時実行制御）になり、\
>   列数が多いと重い
>
> 実務では、性能とコントロールのために\
> `InsertCommand` / `UpdateCommand` / `DeleteCommand` を\
> 手で書くほうが確実である。

> **補足（最新化）**: 本ページが前提としている\
> **データ・アダプタ構成ウィザード**や `DataGrid` への D&D は、\
> Visual Studio 2003 世代の Windows フォーム開発のスタイルである。\
> 現在は、
>
> - `DataSet` / `DataTable` ではなく **POCO クラス**にマッピングする
> - マッピングは ORM（[Entity Framework](MS_EntityFramework) /\
>   [Dapper](MS_Dapper)）か `DbDataReader` から手で詰める
> - I/O は**非同期 API**（`FillAsync` は無いため、\
>   `DbDataReader` 側の `ReadAsync` を使う）
>
> が標準。`DataAdapter` 自体は .NET でも利用可能だが、\
> **既存資産の保守用**と考えるのが妥当である。\
> 選定の考え方は\
> [ADO.NET vs ORM (Entity Framework, Dapper)](MS_ADONETVsORM)を参照。

## 参考

- DataAdapter と DataReader | Microsoft Learn\
  https://learn.microsoft.com/ja-jp/dotnet/framework/data/adonet/dataadapters-and-datareaders
- DataAdapter を使用したデータ ソースの更新\
  https://learn.microsoft.com/ja-jp/dotnet/framework/data/adonet/updating-data-sources-with-dataadapters
- CommandBuilder でのコマンドの生成\
  https://learn.microsoft.com/ja-jp/dotnet/framework/data/adonet/generating-commands-with-commandbuilders

### 関連

- [ADO.NET](MS_ADONET)
- [TableAdapter](MS_TableAdapter)
- [ADO.NET vs ORM (Entity Framework, Dapper)](MS_ADONETVsORM)

---

Tags: 移行, データアクセス, .NET開発, ADO.NET
