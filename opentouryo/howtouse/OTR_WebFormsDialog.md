# ダイアログ表示機能（Web Forms）

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > ダイアログ表示機能（Web Forms）

## 概要

Web Forms で、メッセージ・ダイアログや子画面（モーダル／モードレス）を開く機能。**Web Forms 専用**（MVC・Windows Forms には無い）。

- 親クラス1（`BaseController`）が用意する API を、画面コードクラスのイベント処理から呼ぶ。
- IE 以外のブラウザでは擬似ダイアログを使う（OK・YES/NO は Floating div、業務モーダルは `window.open`）。

## 詳細

### 4 種類の子画面

| 種類 | 開くメソッド | 後処理 |
| --- | --- | --- |
| OK メッセージ・ダイアログ | `ShowOKMessageDialog` | 無い（通知のみ） |
| YES/NO 確認ダイアログ | `ShowYesNoMessageDialog` | `UOC_YesNoDialog_Yes_Click` / `_No_Click` / `_X_Click` |
| 業務モーダル・ダイアログ | `ShowModalScreen` / `GetScriptToShowModalScreen` | `UOC_ModalDialog_End` |
| 業務モードレス画面 | `ShowNormalScreen` / `GetScriptToShowNormalScreen` | 無い |

```csharp
protected string UOC_btnCount_Click(FxEventArgs fxEventArgs)
{
    // …件数を取得…
    this.ShowOKMessageDialog(
        "I0001",                         // メッセージ ID
        "件数は " + count + " 件です。",  // メッセージ
        FxEnum.IconType.Information,      // アイコン
        "件数確認");                      // ウィンドウ名
    return "";
}
```

業務モードレス画面の処理方式は、次のとおりである。`window.open` で開くので、親画面に制御は戻らない。

![業務モードレス画面の処理方式](OTR_WebFormsDialog_1.png)

### 前提

- マスタページに、フレームワークが使う隠しフィールド一式と、配布物の JavaScript・CSS が必要（[P層（ASP.NET Web Forms）の実装](OTR_PLayerWebForms)）。
- `CloseModalScreen_WithAllParent` はサポートされなくなった（メソッドは残っているが使わない）。
- 古い文書の「モダン・ブラウザで業務モーダルが表示できない」は、`showModalDialog` を使っていた旧版の話である。

### MVC の場合

JavaScript で実装する（確認は `window.confirm`、通知は `window.alert` など）。

### コーディング・エージェントに任せる場合

- スキル `opentouryo-webforms-dialog` を使わせる。
- 仕様に「OK メッセージ・ダイアログで表示」「YES/NO ダイアログで確認」と書けば、エージェントはこの API で実装する（[仕様駆動の開発](OTR_SpecDrivenDevelopment)）。

## 参考

- [P層（ASP.NET Web Forms）の実装](OTR_PLayerWebForms)
- [状態管理](OTR_StateManagement)

---

Tags: 再構築
