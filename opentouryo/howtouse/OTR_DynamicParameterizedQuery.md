# 動的パラメタライズド・クエリ

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > 動的パラメタライズド・クエリ

## 概要

- パラメタライズド・クエリに、動的 SQL の編集機能を追加したもの（DPQ）。
- SQL の「動的にしたい部位」を XML のタグで修飾するだけで、文字列連結を書かずに動的 SQL を組み立てられる。
- パラメタを設定するかどうかで、WHERE 句・JOIN 句・条件式の有効／無効が決まる。

![動的パラメタライズド・クエリ](OTR_DynamicParameterizedQuery_1.png)

## 詳細

### 何が嬉しいか

| AS-IS（手書きの動的 SQL） | TO-BE（動的パラメタライズド・クエリ） |
| --- | --- |
| WHERE・JOIN 句の付与／削除、AND・OR の付与／削除、IN 句のパラメタ数の調整などを文字列連結で制御する | パラメタの設定だけで組み立てを制御する |
| 実装が難しく、読みにくく、SQL インジェクションを作り込みやすい | 読みやすく、値はすべてパラメタで渡るので脆弱性を作り込みにくい |

- 定義は普通の SQL にタグを付けるだけなので、習得しやすい。
- 動的パラメタライズド・クエリ分析ツール（`DPQuery_Tool`）で、`PARAM` タグに書いたテスト値を使ってテスト実行できる。

### 静的と動的

| 拡張子 | 種類 | 中身 |
| --- | --- | --- |
| `.sql` | 静的パラメタライズド・クエリ | SQL をそのまま書く |
| `.xml` | 動的パラメタライズド・クエリ | タグで修飾した SQL |

- 拡張子で自動的に切り替わる。
- **SQL の構造そのものが実行時に変わるときだけ動的にする。** 値が変わるだけなら静的で足りる。

### 定義の例

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<ROOT>
  SELECT
    ShipperID, CompanyName, Phone
  FROM
    Shippers
  <WHERE>
    WHERE
      <IF>AND [ShipperID] = @ShipperID</IF>
      <LIST>AND [ShipperID] IN (@IDs)</LIST>
      <IF>AND [Phone] = @Phone<ELSE>AND [Phone] IS NULL</ELSE></IF>
  </WHERE>
  ORDER BY <VAL name="COLUMN"/>
  <PARAM>
    ShipperID, Int32, 1<DIV/>
    Phone, String, 03-1234-5678
  </PARAM>
</ROOT>
```

- 各条件の先頭に `AND` を付けて書く。`<WHERE>` が余分な `AND` / `OR` を除去し、条件が全部無効なら WHERE 句ごと消える。
- `<PARAM>` は `DPQuery_Tool` 用のテスト値で、実行時には削除される。
- タグ名は大文字で書く（大文字・小文字を区別する）。

### 主なタグ

| タグ | 役割 |
| --- | --- |
| `<ROOT>` | ルート要素（必須） |
| `<IF>` / `<ELSE>` | 中のパラメタが設定されていれば有効。`null` を設定すると `ELSE` が有効 |
| `<WHERE>` | WHERE 句。中が空なら WHERE ごと消える |
| `<LIST>` | IN 句。1 つのパラメタ名に複数の値を展開する |
| `<DELCMA>` / `<INSCOL>` | カンマ区切りのリスト（INSERT の列、UPDATE の SET 句）で、余分なカンマを除去する |
| `<SELECT>` / `<CASE>` / `<DEFAULT>` | パラメタの値による分岐 |
| `<JOIN>` / `<SUB>` | Boolean パラメタで JOIN 句・サブクエリを有効／無効にする |
| `<VAL>` | ユーザ・パラメタ（文字列置換） |
| `<PARAM>` / `<DIV/>` | `DPQuery_Tool` 用のテスト値 |

#### 「未設定」と「null を設定」は違う

| `@Phone` の状態 | 結果 |
| --- | --- |
| 値を設定 | `AND [Phone] = @Phone` |
| `null` を設定 | `AND [Phone] IS NULL`（`ELSE` が有効） |
| 未設定（`SetParameter` を呼ばない） | `<IF>` ブロックごと消える |

**ある条件を外したいなら、そのパラメタを設定しない。**

### API（B 層から実行する）

```csharp
// B層の UOC_ メソッド内
CmnDao dao = new CmnDao(this.GetDam());
dao.SQLFileName = "SelectShippers.xml";        // .xml なので動的として扱われる

dao.SetParameter("ShipperID", shipperId);      // 条件を有効にする
// dao.SetParameter("Phone", null);            // IS NULL にしたいとき
// Phone を設定しなければ、Phone の条件は消える

ArrayList ids = new ArrayList { 1, 2, 3 };
dao.SetParameter("IDs", ids);                  // LIST：要素数だけパラメタが展開される

dao.SetUserParameter("COLUMN", " CompanyName "); // VAL：文字列置換

DataTable dt = new DataTable();
dao.ExecSelectFill_DT(dt);
```

- `SetParameter` のパラメタ名は接頭辞なし（`@` / `:` はフレームワークが DBMS に合わせて付ける）。
- **`SetUserParameter`（`VAL`）は文字列置換なので、ユーザ入力を渡してはならない**（SQL インジェクション）。\
  列名やソート順は、コード側で許可リストから選んだ値を渡す。
- 個別 Dao（`MyBaseDao` の派生）からも、同じ定義ファイルを同じ API で使える。

### 注意点

- タグの総数が 200 を超えると、XML の解析と組み立ての負荷が高くなる。
- `string` で渡したパラメタは `nvarchar` になるので、`varchar` の列と比較するとインデックスが効かないことがある（SQL Server）。\
  SQL 側で `CAST(@P1 AS varchar(10))` のように列の型に合わせる。`LIST` はこのキャストが効かないので、API 側で型を指定する。
- 定義ファイルは DBMS ごとに用意する（パラメタの接頭辞や構文が違う）。

### コーディング・エージェントに任せる場合

- 定義ファイルはスキル `opentouryo-query-definition`、Dao 側は `opentouryo-dao-common` / `opentouryo-dao-custom` / `opentouryo-dao-generated` を使わせる。
- 「未設定と null の違い」「VAL にユーザ入力を渡していないか」は、レビューで必ず確認する。

## 参考

- [脆弱性対策のポイント](OTR_VulnerabilityCountermeasurePoints)
- [ADO.NET vs ORM (Entity Framework, Dapper)](MS_ADONETVsORM)
- [クロスDB対応](MS_CrossDBSupport)
- [改めて、【Open棟梁 動的パラメタライズド・クエリ】のご紹介。 - OSSコンソーシアム](https://www.osscons.jp/jo5uigfjn-537/)
- [Open棟梁の動的パラメタライズド・クエリ分析ツールのチュートリアル - YouTube](https://www.youtube.com/watch?v=6_8baBTVcRM)

---

Tags: 再構築
