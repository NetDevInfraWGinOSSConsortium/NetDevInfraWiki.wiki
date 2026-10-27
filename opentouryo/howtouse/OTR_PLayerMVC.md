# P層（ASP.NET MVC）の実装

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > P層（ASP.NET MVC）の実装
  - [P層（ASP.NET Web Forms）](OTR_PLayerWebForms)
  - P層（ASP.NET MVC）
  - [P層（Windows Forms）](OTR_PLayerWinForms)

## 概要

ASP.NET MVC（net48）と ASP.NET Core MVC（net10.0）のコントローラの実装。

- **MVC に UOC メソッドは無い。** 普通のアクション・メソッドを書く。フレームワークは MVC のフィルタで介入する。
- `UOC_` が出てくるのは B 層だけである。

## 詳細

### 実装場所

| 階層 | net48 | net10.0 | 修正 |
| --- | --- | --- | --- |
| 画面コード親クラス1 | `BaseMVController` | `BaseMVControllerCore` | 不可 |
| 画面コード親クラス2 | `MyBaseMVController` | `MyBaseMVControllerCore` ＋ `MyMVCCoreFilterAttribute` | 不可 |
| コントローラ | 上記の派生 | 同左 | 可 |

### コントローラ

```csharp
public class Crud1Controller : MyBaseMVControllerCore   // net48 は MyBaseMVController
{
    [HttpPost]
    public async Task<IActionResult> SelectCount(CrudViewModel model)
    {
        TestParameterValue pv = new TestParameterValue(
            this.ControllerName,   // screenId
            "-",                   // controlId（MVC にコントロールの概念は無い）
            this.ActionName,       // methodName → B層の UOC_SelectCount
            "SQL",                 // actionType
            this.UserInfo);

        LayerB layerB = new LayerB();
        TestReturnValue rv = (TestReturnValue)await layerB.DoBusinessLogicAsync(
            pv, DbEnum.IsolationLevelEnum.User);

        if (rv.ErrorFlag)
        {
            model.Message = rv.ErrorMessageID + " / " + rv.ErrorMessage;
        }
        else
        {
            model.Result = rv.Obj?.ToString();
        }
        return View(model);
    }
}
```

| プロパティ | 中身 |
| --- | --- |
| `this.ControllerName` / `this.ActionName` | ルートから自動設定 |
| `this.UserInfo` | ユーザ情報。null にならない（未認証時は `UserName` が `"未認証"`） |

### net48 と net10.0 の違い

| | net48 | net10.0 |
| --- | --- | --- |
| 例外・ログ | 基底クラスが処理 | フィルタ（`MyMVCCoreFilterAttribute`）が処理 |
| 認証 | Forms 認証 | Cookie 認証（`Startup` で構成） |

### Web Forms との違い

- 画面遷移制御・不正操作防止（Request Ticket）・二重送信防止・ブラウザ／ウィンドウ別 Session 領域は**無い**（Web Forms 専用）。
- CSRF は ASP.NET 標準の Anti-Forgery トークン、二重送信・リロードは PRG（Post-Redirect-Get）や冪等化トークンで対策する\
  （[不正操作防止](OTR_IllegalOperationPrevention)）。
- キャッシュ制御（`FxCacheControl`）は MVC でも効く。

### コーディング・エージェントに任せる場合

- スキル `opentouryo-layer-p-mvc` と `opentouryo-p-call-business`、CRUD 画面の一式は `opentouryo-mvc-crud-screens` を使わせる。
- エージェントが Web Forms の UOC の書き方を MVC に持ち込んでいないかを確認する。

## 参考

- [B層（業務ロジック層）の実装](OTR_BusinessLogicLayer)
- [OAuth2 / OIDC クライアント](OTR_OAuth2Client)
- [ASP.NET MVC](MS_ASPNETMVC)

---

Tags: 再構築
