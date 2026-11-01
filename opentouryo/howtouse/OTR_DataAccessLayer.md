# D層（データアクセス層）の実装

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > D層（データアクセス層）の実装

## 概要

Open 棟梁の D 層には、Dao（データアクセス・クラス）の系統が 3 つある。用途で使い分ける。

| 系統 | 実体 | 出所 |
| --- | --- | --- |
| 自動生成 Dao | `Dao（テーブル名）` | [D層自動生成ツール](OTR_DaoGenerator)が生成 |
| 共通 Dao | `CmnDao` | フレームワーク提供。そのまま使う |
| 個別 Dao | `MyBaseDao` の派生（機能ごと） | 手書き |

## 詳細

### どの系統を使うか

1. **テーブル単位の CRUD で足りるか** → 自動生成 Dao。タイムスタンプ列があれば楽観排他が組み込まれるので、更新系は特にこれを使う。
2. **単発の SQL を実行するだけか** → 共通 Dao。
3. **上記で表せないか**（複数のクエリ、業務ロジックを伴う） → 個別 Dao。

### モジュール構成のパターン

基本の構成は、次のとおりである。図の「汎用 Dao」は、本ページの共通 Dao（`CmnDao`）のことである。

![モジュール構成](OTR_DataAccessLayer_1.png)

B 層と D 層の組み合わせは、段階的に増やせる。

![最も簡単な例](OTR_DataAccessLayer_2.png)

![汎用 Dao・自動生成 Dao を利用した例](OTR_DataAccessLayer_3.png)

![B 層の共通部品を作成した例](OTR_DataAccessLayer_4.png)

![Dao 集約層を使用した例](OTR_DataAccessLayer_5.png)

### 実装場所

| 階層 | クラス | 修正 |
| --- | --- | --- |
| データアクセス親クラス1 | `BaseDao` | 不可（フレームワーク） |
| データアクセス親クラス2 | `MyBaseDao` | 不可（プロジェクトの基盤。性能測定・SQL トレース・例外の振替などの共通処理を持つ） |
| データアクセス・クラス | `MyBaseDao` の派生 | 可（ここに実装する） |

### 3 系統に共通する作法

- **B 層から `this.GetDam()` をコンストラクタに渡して生成する。** Dao 側で接続を張らない。
- **Dao の中でコミット・ロールバックしない。** B 層のフレームワークが行う。
- **更新件数を捨てない。** 0 件は楽観排他の失敗などを意味する。
- **ユーザ入力を `SetUserParameter` に渡さない**（文字列置換なので SQL インジェクションになる）。

```csharp
// B層の業務コードクラスから
LayerD myDao    = new LayerD(this.GetDam());       // 個別 Dao
CmnDao cmnDao   = new CmnDao(this.GetDam());       // 共通 Dao
DaoShippers gen = new DaoShippers(this.GetDam());  // 自動生成 Dao
```

### 共通 Dao

```csharp
CmnDao dao = new CmnDao(this.GetDam());
dao.SQLFileName = "SelectShippers.sql";   // または dao.SQLText = "SELECT ...";
dao.SetParameter("P1", shipperId);

DataTable dt = new DataTable();
dao.ExecSelectFill_DT(dt);
```

- SQL はプロパティ（`SQLFileName` / `SQLText`）で指定する。
- SQL 定義ファイルの書き方は[静的パラメタライズド・クエリ](OTR_StaticParameterizedQuery)・[動的パラメタライズド・クエリ](OTR_DynamicParameterizedQuery)。

### 個別 Dao

`BaseDao` の実行系メソッド（`ExecSelectFill_DT`、`ExecInsUpDel_NonQuery` など）は `protected` なので、\
`MyBaseDao` を継承し、業務的な名前の `public` メソッドとして公開する。

```csharp
public class LayerD : MyBaseDao
{
    public LayerD(BaseDam dam) : base(dam) { }

    public void SelectShipper(TestParameterValue pv, TestReturnValue rv)
    {
        this.SetSqlByFile2("SelectShipper.sql");
        this.SetParameter("P1", pv.Shipper.ShipperID);

        DataTable dt = new DataTable();
        this.ExecSelectFill_DT(dt);
        rv.Obj = dt;
    }
}
```

### 同じ Dao を繰り返し実行する場合

実行の間にパラメタをクリアする。方法は系統ごとに違う。

| 系統 | クリア方法 |
| --- | --- |
| 共通 Dao | `cmnDao.ClearParameters()` |
| 自動生成 Dao | `ClearParametersFromHt()` |
| 個別 Dao | `this.GetDam().DamIDbCommand.Parameters.Clear()` |

### 埋め込みリソースから SQL を読む

PaaS やコンテナ向けに、SQL 定義ファイルを DLL に埋め込んで配布できる。\
起動時に `MyBaseDao.UseEmbeddedResource = true;` を設定すると、ファイルの代わりに埋め込みリソースを読む。

### コーディング・エージェントに任せる場合

- スキル `opentouryo-layer-d`（系統の選び方）と、系統ごとの `opentouryo-dao-generated` / `opentouryo-dao-common` / `opentouryo-dao-custom` を使わせる。
- エージェントは ORM（Entity Framework など）を持ち込みがちなので、プロジェクトの方式（どの系統を使うか）を `AGENTS.md` に書いておく。

## 参考

- [B層（業務ロジック層）の実装](OTR_BusinessLogicLayer)
- [D層自動生成ツール](OTR_DaoGenerator)
- [ADO.NET vs ORM (Entity Framework, Dapper)](MS_ADONETVsORM)
- [クロスDB対応](MS_CrossDBSupport)

---

Tags: 再構築
