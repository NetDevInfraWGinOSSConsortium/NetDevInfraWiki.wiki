# リッチクライアントの非同期呼び出し

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > リッチクライアントの非同期呼び出し

## 概要

デスクトップ（Windows Forms / WPF）で、UI を固めずに B 層を呼ぶ（非同期呼出フレームワーク）。

- `MyBaseAsyncFunc` を使う。2 層 C/S の B 層には `DoBusinessLogicAsync` が無いので、これがリッチクライアントの非同期の手段になる。
- WPF でも使える（WPF は P 層フレームワークを持たないが、非同期呼び出しは別の仕組み）。

## 詳細

### 副スレッドと主スレッドの分担（最重要）

```
af.AsyncFunc … 副スレッドで走る。画面のメンバに触らない。B 層を呼ぶのはここ
af.SetResult … 主スレッドで走る。UI を更新できる。結果の表示はここ
```

取り違えると、UI の更新が反映されない、またはクロススレッド例外になる。

### 実装

```csharp
using Touryo.Infrastructure.Business.RichClient.Asynchronous;

protected void UOC_btnSearch_Click(RcFxEventArgs rcFxEventArgs)
{
    MyBaseAsyncFunc af = new MyBaseAsyncFunc(this);
    af.Parameter = this.txtKey.Text;   // UI の値は主スレッドで退避して渡す

    af.AsyncFunc = delegate(object param)
    {
        // 副スレッド：画面のメンバに触らない
        TestParameterValue pv = /* param から引数クラスを組み立てる */ null;
        LayerB layerB = new LayerB();
        return layerB.DoBusinessLogic(pv, DbEnum.IsolationLevelEnum.ReadCommitted);
    };

    af.SetResult = delegate(object retVal)
    {
        // 主スレッド：UI を更新する
        if (retVal is Exception) { /* エラー表示 */ return; }
        TestReturnValue rv = (TestReturnValue)retVal;
        if (rv.ErrorFlag) { /* 業務例外の表示 */ } else { /* 結果の表示 */ }
    };

    af.Start();   // 実行中なら false
}
```

| `retVal` | 意味 |
| --- | --- |
| 戻り値クラス（`ErrorFlag = false`） | 正常 |
| 戻り値クラス（`ErrorFlag = true`） | 業務例外 |
| `Exception` | システム例外・その他の例外 |

- 3 層（Web サービス越し）の呼び出し（`CallController.Invoke`）は net48 専用。net10.0 のデスクトップでは、中身をローカルの `DoBusinessLogic` にする。

### 「非同期」の 3 つを混同しない

| 正式名 | 用途 |
| --- | --- |
| 非同期呼出フレームワーク | **本ページ**。リッチクライアントから B 層を非同期に呼ぶ |
| 非同期イベント・フレームワーク | 組込系。デバイス通信、プロセス間通信 |
| 非同期処理サービス | 多重度・リトライ・結果通知を持つ、RDB をキューにした Windows サービス（[AsynchronousProcessingService](https://github.com/OpenTouryoProject/AsynchronousProcessingService)） |

### コーディング・エージェントに任せる場合

- スキル `opentouryo-richclient-async` を使わせる。
- `AsyncFunc` の中で UI に触っていないかを、レビューで必ず確認する。

## 参考

- [P層（Windows Forms）の実装](OTR_PLayerWinForms)
- [B層（業務ロジック層）の実装](OTR_BusinessLogicLayer)

---

Tags: 再構築
