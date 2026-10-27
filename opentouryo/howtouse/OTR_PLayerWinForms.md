# P層（Windows Forms）の実装

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > P層（Windows Forms）の実装
  - [P層（ASP.NET Web Forms）](OTR_PLayerWebForms)
  - [P層（ASP.NET MVC）](OTR_PLayerMVC)
  - P層（Windows Forms）

## 概要

リッチクライアント（Windows Forms、2 層 C/S）の画面コードクラスの実装。

- 画面コードクラスは `MyBaseControllerWin`（親クラス2）を継承した `Form`。
- Web Forms と同じく、コントロール名の接頭辞でイベントが自動結線され、`UOC_` メソッドを書く。
- **WPF は P 層フレームワークを持たない。** 画面は素の WPF で実装し、B 層・D 層だけを使う。

## 詳細

### 実装場所

| 階層 | クラス | 修正 |
| --- | --- | --- |
| 画面コード親クラス1 | `BaseControllerWin`（`Form` を継承） | 不可 |
| 画面コード親クラス2 | `MyBaseControllerWin` | 不可 |
| 画面コードクラス | `MyBaseControllerWin` の派生 | 可 |

- 複数の画面で共通のレイアウト（フッタのボタンなど）を共有するなら、中間の BaseForm（`MyBaseControllerWin` の派生）を 1 枚作り、各画面はそれを継承する。\
  Web Forms のマスタページに相当する。

### イベント処理

有効な接頭辞は 6 種類だけである（Web Forms より少ない）。

| 設定キー（サンプルの値） | コントロール | イベント名 |
| --- | --- | --- |
| `FxPrefixOfButton`（`btn`） | ボタン | `Click` |
| `FxPrefixOfComboBox`（`cbb`） | コンボボックス | `SelectedIndexChanged` |
| `FxPrefixOfListBox`（`lbx`） | リストボックス | `SelectedIndexChanged` |
| `FxPrefixOfRadioButton`（`rbn`） | ラジオボタン | `CheckedChanged` |
| `FxPrefixOfPictureBox`（`pbx`） | ピクチャボックス | `Click` |
| `FxPrefixOfCheckBox`（`cbx`） | チェックボックス | `CheckedChanged` |

```csharp
protected void UOC_btnSearch_Click(RcFxEventArgs rcFxEventArgs)
{
    // B 層を呼ぶ
}
```

- データアクセスを伴わない細かなイベント（単項目チェックなど）は、.NET 標準のイベントで処理してよい。
- 対応外のイベントをフレームワークに載せたいときは、隠しボタン（`HiddenButton.DoClick()`）を経由する方法がある。
- `UserInfo` は static で、画面間で共有される。

### トランザクションは手動

2 層 C/S の B 層（`MyFcBaseLogic2CS`）は、コミットも切断も自動では行わない。

```csharp
LayerB myBusiness = new LayerB();   // : MyFcBaseLogic2CS
TestReturnValue rv = (TestReturnValue)myBusiness.DoBusinessLogic(
    (BaseParameterValue)pv, DbEnum.IsolationLevelEnum.ReadCommitted);

BaseLogic2CS.CommitAndClose();      // コミット＋切断
// BaseLogic2CS.RollbackAndClose(); // ロールバック＋切断
```

- 業務例外でロールバックしない（そのまま継続する）。
- 2 層 C/S に `DoBusinessLogicAsync` は無い。UI を固めたくない処理は[リッチクライアントの非同期呼び出し](OTR_RichClientAsync)を使う。

### 明細の一括更新

`DataGridView` に `DataTable` をバインドして編集し、まとめて更新する構成では、[DataTable によるバッチ更新](OTR_BatchUpdate)を使う。

### コーディング・エージェントに任せる場合

- スキル `opentouryo-layer-p-winforms-screen` / `opentouryo-layer-p-winforms-event` / `opentouryo-p-call-business` を使わせる。
- Web 系のスキルの記述（自動コミット、`DoBusinessLogicAsync`、14 種の接頭辞）を持ち込んでいないかを確認する。

## 参考

- [トランザクション制御](OTR_TransactionControl)
- [リッチクライアントの非同期呼び出し](OTR_RichClientAsync)
- [Windows Forms](MS_WindowsForms)

---

Tags: 再構築
