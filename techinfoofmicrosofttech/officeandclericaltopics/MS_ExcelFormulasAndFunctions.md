# Excel数式と関数

- 戻る（[Excel、Excel VBA](MS_ExcelAndExcelVBA)）
  - Excel数式と関数
  - [Excel ピボット・テーブル、ピボット・グラフ](MS_ExcelPivotTable)

## 概要

セルの中で使う。

## 詳細

### 数式

#### 概要

- 数式を作成できる。
- 他のセルの値を参照する数式を作成できる。
- 組み込み関数（下記「関数」）を含む数式を入力できる。

#### 演算子

| # | 演算子 | 演算名 | 演算例 | 表示 |
| --- | --- | --- | --- | --- |
| 1 | `+` | 足し算 | `=1+2` | 3 |
| 2 | `-` | 引き算 | `=2-1` | 1 |
| 3 | `*` | 掛け算 | `=2*3` | 6 |
| 4 | `/` | 割り算 | `=7/2` | 3.5 |
| 5 | `^` | べき乗 | `=2^3` | 8 |
| 6 | `&` | 文字結合 | `="AAA"&"BBB"` | AAABBB |

> **補足（比較演算子と参照演算子）**: 上記は算術・文字列演算子で、\
> 実務では次の 2 種もよく使う。
>
> | 種別 | 演算子 |
> | --- | --- |
> | **比較** | `=`、`<>`、`>`、`<`、`>=`、`<=`（結果は TRUE / FALSE） |
> | **参照** | `:`（範囲 `A1:B10`）、`,`（複数選択）、半角空白（共通部分） |
>
> 比較演算子は下記 `IF` / `COUNTIF` / `SUMIF` の条件で使う。

### 関数

以下のような関数が代表的なもの。\
（一部だけ、カテゴリももっと多い）

#### 集計

- COUNT

  - COUNT 関数\
    数値が入力されているセルの数を数える

  - COUNTA 関数\
    空白でないセルの数を数える

  - COUNTIF 関数\
    条件に当てはまるセルの数を数える

- SUM

  - SUM 関数\
    数値の合計を出す

  - SUMIF 関数\
    条件に当てはまる数値の合計を出す

- その他

  - MAX、MIN 関数\
    最大値 / 最小値を出す

  - AVERAGE 関数\
    平均値を出す

  - SUBTOTAL 関数\
    任意の集計結果を出す

> **補足（`SUBTOTAL` が「任意の集計」である理由）**: `SUBTOTAL` は\
> **第 1 引数で集計方法を番号で指定する**関数である\
> （1=AVERAGE、2=COUNT、3=COUNTA、4=MAX、5=MIN、9=SUM …）。\
> さらに、
>
> - **オートフィルタで隠れた行を除いて集計する**
> - **入れ子の `SUBTOTAL` を二重計上しない**
>
> という性質があり、フィルタを掛けた表の集計行で使うのが定石である\
> （`SUM` だと非表示行も足してしまう）。

#### SQL 的な

- VLOOKUP 関数\
  SELECT の選択＆射影のような。

> **補足（`VLOOKUP` は `XLOOKUP` に置き換わりつつある）**: `VLOOKUP` は\
>
> - 検索列が**必ず左端**でなければならない
> - 列番号を数値で指定するため、**列を挿入すると壊れる**
> - 既定が近似一致（第 4 引数の省略）で**事故が起きやすい**
>
> という弱点がある。\
> Microsoft 365 / Excel 2021 以降では **`XLOOKUP`** が使え、\
> 左方向の検索・完全一致既定・見つからない場合の値の指定が\
> すべて解決している。\
> 互換性が必要な場合は `INDEX` ＋ `MATCH` の組み合わせを使う。

#### その他

- IF 関数\
  条件によって表示を変える。

- CONCATENATE 関数\
  文字列連結を行う。

> **補足（`CONCATENATE` は非推奨）**: `CONCATENATE` は互換のために\
> 残されているだけで、現在は **`CONCAT`**（範囲指定が可能）や\
> **`TEXTJOIN`**（区切り文字と空セルの扱いを指定できる）が推奨される。\
> 単純な連結なら上記の `&` 演算子で十分である。

## 参考

- 数式と関数 - Excel\
  https://support.office.com/ja-jp/article/Formulas-and-functions-294d9486-b332-48ed-b489-abe7d0f9eda9

- エクセル計算の基本！掛け算・割り算・引き算・足し算\
  https://www.becoolusers.com/excel/input-arithmetic.html

### 数式

- エクセル 数式・計算式の入力方法\
  https://www.tipsfound.com/excel/02001

#### office.com

- 数式と関数 - Excel > 数式\
  https://support.office.com/ja-jp/article/Formulas-and-functions-294d9486-b332-48ed-b489-abe7d0f9eda9#ID0EAABAAA=Formulas

- [Excel の数式の概要 - Excel](https://support.office.com/ja-jp/article/excel-%E3%81%AE%E6%95%B0%E5%BC%8F%E3%81%AE%E6%A6%82%E8%A6%81-ecfdc708-9162-49e8-b993-c311f47ca173)

- [Excel で単純な数式を作成します。 - Office サポート](https://support.office.com/ja-jp/article/excel-%E3%81%A7%E5%8D%98%E7%B4%94%E3%81%AA%E6%95%B0%E5%BC%8F%E3%82%92%E4%BD%9C%E6%88%90%E3%81%97%E3%81%BE%E3%81%99%E3%80%82-11a5f0e5-38a3-4115-85bc-f4a465f64a8a)

### 関数

- エクセル 関数一覧の紹介\
  https://www.tipsfound.com/excel/04001

- エクセル関数と計算の使い方［この図解なら初心者さんでも大丈夫］\
  https://www.becoolusers.com/excel/excel-function.html

- 今さら聞けない！Excel の知らなきゃ恥ずかしい基本の関数 8 種類｜ferret\
  https://ferret-plus.com/7248

- 【作業効率 UP】よく使う Excel(エクセル) 関数 10 選 | TechAcademy マガジン\
  https://techacademy.jp/magazine/9872

- Excel 関数一覧表 (種類別, アルファベット順, 機能別)：Excel(エクセル) 基本講座\
  http://www.eurus.dti.ne.jp/~yoneyama/Excel/kansu/itiran.html

- Excel 関数一覧 機能別 - 仕事で使えるエクセルの全 476 関数を網羅！ | できるネット\
  https://dekiru.net/article/4429/

- 全 487 種の Excel 関数一覧表！検索/並び替え/絞り込み機能付 | Office Hack\
  https://office-hack.com/excel/function-list/

#### office.com

- 数式と関数 - Excel > 関数\
  https://support.office.com/ja-jp/article/Formulas-and-functions-294d9486-b332-48ed-b489-abe7d0f9eda9#ID0EAABAAA=Functions

- Excel 関数 - Office サポート
  - [機能別](https://support.office.com/ja-jp/article/excel-%E9%96%A2%E6%95%B0-%E6%A9%9F%E8%83%BD%E5%88%A5-5f91f4e9-7b42-46d2-9bd1-63f26a86c0eb)
  - [アルファベット順](https://support.office.com/ja-jp/article/excel-%E9%96%A2%E6%95%B0-%E3%82%A2%E3%83%AB%E3%83%95%E3%82%A1%E3%83%99%E3%83%83%E3%83%88%E9%A0%86-b3944572-255d-4efb-bb96-c6d90033e188)

> **移行メモ（リンク切れ）**: `support.office.com` は\
> `support.microsoft.com` へ移行しており、上記 URL は\
> リダイレクトされないものがある。当時の記録としてそのまま残す。

### 本 Wiki 内

- [Excel、Excel VBA](MS_ExcelAndExcelVBA)
- [Excel ピボット・テーブル、ピボット・グラフ](MS_ExcelPivotTable)

---

Tags: Microsoft Office, Excel
