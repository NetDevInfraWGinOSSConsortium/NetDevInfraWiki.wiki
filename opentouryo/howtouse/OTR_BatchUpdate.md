# DataTable によるバッチ更新

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > DataTable によるバッチ更新

## 概要

グリッド系の UI（Web Forms の `GridView`、Windows Forms の `DataGridView` など）に `DataTable` をバインドして明細を編集し、まとめて更新する方式。

- 編集の内容は `DataRow` の `RowState` が覚えているので、それで INSERT / UPDATE / DELETE を振り分ける。
- .NET の `CommandBuilder` / `DataAdapter` による自動更新は使わない（タイムスタンプのアンマッチを拾えない、IDENTITY 列を INSERT に含める、全列比較の楽観排他で遅い、など）。

## 詳細

### UI の操作と RowState

| UI の操作 | DataTable での操作 | `RowState` |
| --- | --- | --- |
| グリッド外の［追加］で空行 | `dt.Rows.Add(dt.NewRow())` | `Added` |
| セルの編集 | 値を書き換える | `Modified` |
| グリッド内の［削除］ | **`dr.Delete()`**（`dt.Rows.Remove(dr)` ではない） | `Deleted` |
| 変更なし | — | `Unchanged`（対象外） |

`Rows.Remove()` だと行が切り離されて `Deleted` にならず、DELETE を出せない。

### B 層での一括処理

```csharp
DaoProducts dao = new DaoProducts(this.GetDam());
int count = 0;

foreach (DataRow dr in dt.Rows)
{
    dao.ClearParametersFromHt();   // 行ごとにパラメタをクリア

    switch (dr.RowState)
    {
        case DataRowState.Added:
            // 列を設定（IDENTITY 列は設定しない）
            count = dao.D1_Insert();
            break;
        case DataRowState.Modified:
            dao.PK_ProductID = dr["ProductID", DataRowVersion.Original];
            // Set_列名_forUPD に現在値、WHERE 用の列に元の値（楽観排他）
            count = dao.S3_Update();
            break;
        case DataRowState.Deleted:
            dao.PK_ProductID = dr["ProductID", DataRowVersion.Original];   // Deleted 行は Original しか読めない
            count = dao.S4_Delete();
            break;
    }
    // 更新件数 0 なら楽観排他の失敗。業務例外にしてロールバックする
}
```

- 全列を INSERT するなら `S1_Insert()`、設定した列だけなら `D1_Insert()`。**IDENTITY 列があるテーブルは `D1_Insert()`** を使う。
- 変更前の値は `dr["列名", DataRowVersion.Original]` で取れる。UPDATE / DELETE の WHERE に元の値（またはタイムスタンプ）を入れると、\
  他者が先に更新していれば更新件数が 0 になる。
- IDENTITY の採番値は `DataTable` に戻らないので、反映後は一覧を再取得して返す。

### コーディング・エージェントに任せる場合

- スキル `opentouryo-batch-update` と `opentouryo-dao-generated` を使わせる。
- `Rows.Remove()` を使っていないか、更新件数 0 を捨てていないかをレビューで見る。

## 参考

- [D層自動生成ツール](OTR_DaoGenerator)
- [D層（データアクセス層）の実装](OTR_DataAccessLayer)
- [P層（Windows Forms）の実装](OTR_PLayerWinForms)

---

Tags: 再構築
