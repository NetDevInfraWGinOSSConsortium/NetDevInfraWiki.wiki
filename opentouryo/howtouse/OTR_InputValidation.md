# 入力値のチェック

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > 入力値のチェック

## 概要

入力値チェックの処理方式。

- **サーバ側の検証は必須**である。リクエストは直接送れるので、クライアント側のチェックだけでは守れない。
- 近年は、P・B 層（サーバ）に検証を集約する傾向がある。クライアント側のチェックは UX の補助と位置付ける。
- 入力チェックのエラーは**業務例外**で返す（やり直せるので、システム例外にしない）。

## 詳細

### チェックの種類

| 種類 | 内容 | どこで |
| --- | --- | --- |
| 単項目チェック | 必須、型（数値・日付）、桁数・範囲、文字種、正規表現、禁則文字 | P 層（画面）、サーバ側でも |
| 関連チェック | 項目間の相関、DB の状態を使うチェック | B 層 |
| 業務チェック | 業務ルール（在庫、限度額 など） | B 層 |

### 実装箇所

| UI | クライアント側 | サーバ側 |
| --- | --- | --- |
| Web | ASP.NET の Validator コントロール（制約が多く、使用を絞る傾向） | 単項目・関連チェックを集約 |
| Windows Forms | `Control.Validating` イベントで単項目チェック（フォーカス移動の制御はしない方が無難） | 関連チェック |
| WPF | データ・バインディングとバリデーションの仕組み | 関連チェック |

### 部品

| 部品 | 用途 |
| --- | --- |
| `StringChecker` | `IsNumeric` / `IsNumbers` / `IsHankaku` / `IsZenkaku` / `IsHiragana` / `IsKatakana` / `IsKanji` / `IsShift_Jis` など |
| `FormatChecker` | 日本向けの書式（`IsJpZipCode`、`IsJpTelephoneNumber`、`IsJpCellularPhoneNumber` など） |
| `DateTime.TryParse` / `decimal.TryParse` | 日付、数値 |
| バリデーション機能付きカスタム・コントロール | `WebCustomTextBox` / `WinCustomTextBox`（`CheckType` で必須・数値・禁則文字などを宣言的に指定） |

詳しくは[共通部品](OTR_CommonParts)を参照。

### 単項目チェックの標準化

- カスタム・コントロールにチェック種別を宣言し、サブミット系のイベント処理で Control ツリーを再帰的に走査して、一括でチェックする。
- 実装するのは画面コードクラス（開発者）である。

### エラーの返し方

```csharp
// B 層での関連チェック
if (!StringChecker.IsNumeric(pv.Quantity))
{
    throw new BusinessApplicationException("E0101", "数量", "数値ではありません");
}
```

- 業務例外は `ErrorFlag` で P 層に戻り、元の画面で続行できる（[例外処理方式](OTR_ExceptionHandling)）。
- メッセージは ID で管理する（[メッセージ定義](OTR_MessageDefinition)）。
- 入力値を `SetUserParameter` に渡さない（[脆弱性対策のポイント](OTR_VulnerabilityCountermeasurePoints)）。

### コーディング・エージェントに任せる場合

- スキル `opentouryo-app-design`（`references/input-validation.md`）と `opentouryo-common-parts` を使わせる。
- エージェントは正規表現を自作しがちなので、既存の部品を使っているかを確認する。

## 参考

- [共通部品](OTR_CommonParts)
- [例外処理方式](OTR_ExceptionHandling)

---

Tags: 再構築
