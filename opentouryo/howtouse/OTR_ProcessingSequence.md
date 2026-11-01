# 処理シーケンス

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > 処理シーケンス

## 概要

フレームワークが UOC（User Own Coding）メソッドをどの順で呼ぶかの地図。

- UOC は「フレームワークが決まった順で呼ぶ空のフック」である。親クラス1 が固定の順序で処理を回し、要所で `UOC_*` を呼ぶ。
- 開発者（画面コード・業務ロジック）と纏め者（親クラス2）は、この UOC を override して実装する。

## 詳細

### ① Web Forms：ページ・ロード

`Page_Load`（親クラス1）が、次の順で実行する。

1. セッション・スコープのロック
2. マスタページ・ユーザ コントロールの初期化
3. Ajax の状態確認
4. エラー画面へのパスのチェック
5. セッション・タイムアウトの検出
6. 二重送信の防止（リクエスト・チケット）
7. 隠しフィールドの取得（ウィンドウ GUID、画面 GUID）
8. ボタン履歴のメンテナンス
9. コントロールの取得とイベント・ハンドラの設定（接頭辞による自動結線）
10. **`UOC_CMNFormInit` / `UOC_CMNFormInit_PostBack`**（親クラス2・全画面共通。纏め者）
11. **`UOC_FormInit` / `UOC_FormInit_PostBack`**（画面コードクラス。開発者）
12. ダイアログの表示処理
13. **`UOC_Finally`**

### ② Web Forms：ポストバックのコントロール・イベント

1. 共通のイベント・ハンドラ（`UOC_<コントロール名>_<イベント名>` のメソッド名を生成）
2. **`UOC_PreAction`**（P 層。親クラス2）
3. **`UOC_<コントロール名>_<イベント名>`**（画面コードクラス。開発者）
4. **`UOC_AfterAction`**（P 層。親クラス2）
5. **`UOC_Screen_Transition`**（画面遷移）
6. **`UOC_Finally`**

### ③ B 層：DoBusinessLogic

1. **`UOC_ConnectionOpen`**（接続・トランザクション開始。親クラス2）
2. **`UOC_PreAction`**（B 層。親クラス2）
3. **`UOC_DoAction`** → `UOC_（メソッド名）`（業務ロジック。開発者）
4. **`UOC_AfterAction`**（B 層。親クラス2）
5. 正常時はコミット
6. **`UOC_AfterTransaction`**（コミット後。親クラス2）
7. 例外時は **`UOC_ABEND`** ＋ロールバック（親クラス2）

**P 層と B 層の `UOC_PreAction` / `UOC_AfterAction` は別物**である（引数の型も、置かれている親クラスも違う）。

### 図：オンライン処理の全体の流れ

Web（Web Forms）の処理シーケンスである。太枠の親クラス1 が処理を回し、親クラス2 と画面コード・業務コードのクラスを呼ぶ。

![Web のオンライン処理シーケンス](OTR_ProcessingSequence_1.png)

リッチクライアント（Windows Forms の 2 層 C/S）の処理シーケンスである。太い吹き出しが Web との違いで、\
コネクションとトランザクションを任意のタイミングで終了でき、継続すれば次の B 層の呼び出しでも同じものを使う。

![リッチクライアントのオンライン処理シーケンス](OTR_ProcessingSequence_2.png)

### 誰が書くか

| 担当 | 書く UOC |
| --- | --- |
| 開発者 | `UOC_FormInit`、`UOC_<コントロール名>_<イベント名>`、B 層の `UOC_（メソッド名）` |
| 纏め者 | `UOC_CMNFormInit`、`UOC_PreAction` / `UOC_AfterAction`（P 層・B 層）、`UOC_ConnectionOpen`、`UOC_ABEND` など |

- MVC は UOC を持たず、MVC のフィルタで同じ役割を果たす（[P層（ASP.NET MVC）の実装](OTR_PLayerMVC)）。

### コーディング・エージェントに任せる場合

- スキル `opentouryo-app-design`（`references/processing-sequence.md`）を使わせる。
- 「どこに書けばよいか」で迷ったときの地図として使わせる。開発者の担当外の UOC（親クラス2）を書き換えさせない。

## 参考

- [P層（ASP.NET Web Forms）の実装](OTR_PLayerWebForms)
- [B層（業務ロジック層）の実装](OTR_BusinessLogicLayer)
- [親クラス2 のカスタマイズ](OTR_Base2Customize)

---

Tags: 再構築
