# 動的パラメタライズド・クエリ分析ツール

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > 動的パラメタライズド・クエリ分析ツール

## 概要

動的パラメタライズド・クエリ分析ツール（`DPQuery_Tool`）は、SQL 定義ファイル（`.sql` / `.xml`）を、プログラムを書かずにテスト実行するツール。

- [静的パラメタライズド・クエリ](OTR_StaticParameterizedQuery)・[動的パラメタライズド・クエリ](OTR_DynamicParameterizedQuery)の両方を扱う。
- 定義ファイル中のテスト値（`PARAM` タグ）を使って実行する。実際のプログラムからは、API でパラメタを設定する。

## 詳細

### 機能

![動的パラメタライズド・クエリ分析ツール](OTR_DPQueryTool_1.png)

| 機能 | 内容 |
| --- | --- |
| パラメタ設定 | 定義ファイルの `PARAM` タグ（静的は `/*PARAM* … *PARAM*/`）に書いたテスト値を使う |
| クエリ実行 | 定義ファイルをテスト実行する |
| 実行クエリ確認 | 動的 SQL を組み立てた結果の SQL を確認する（どのタグが有効になったか） |
| クエリ性能測定 | 実行したクエリの性能を確認する |

- 動的クエリとして解釈されたか、静的 SQL として実行されたかを確認できる（書式が不正な `.xml` は静的 SQL として実行される）。

### テスト値の書き方

```xml
<!-- 動的（.xml） -->
<PARAM>
  ShipperID, Int32, 1<DIV/>
  CompanyName, String, Speedy Express
</PARAM>
```

```sql
-- 静的（.sql）
/*PARAM* FN, String, Nancy *PARAM*/
/*PARAM* COLUMN, EmployeeID *PARAM*/
```

### 使いどころ

- 動的クエリのタグの組み合わせ（パラメタの有無、`null`）ごとに、組み立て結果を確認する。
- 性能の問題があるクエリを、アプリケーションから切り離して測る。
- ツールは OpenTouryo リポジトリの `root/programs/CS/Frameworks/Tools/DPQuery_Tool` にある。

### コーディング・エージェントに任せる場合

- エージェントには、定義ファイルに `PARAM` タグ（テスト値）も書かせる。人がツールで組み立て結果を確認できる。
- 定義ファイルの書き方はスキル `opentouryo-query-definition` を使わせる。

## 参考

- [動的パラメタライズド・クエリ](OTR_DynamicParameterizedQuery)
- [静的パラメタライズド・クエリ](OTR_StaticParameterizedQuery)
- [Tutorial_DPQ_analytical_tool.ja - OpenTouryo Wiki](https://github.com/OpenTouryoProject/OpenTouryo/wiki/Tutorial_DPQ_analytical_tool.ja)
- [Demo: dynamic parametrized query analysis tool of Open棟梁 - YouTube](https://www.youtube.com/watch?v=6_8baBTVcRM)
- クエリビルダ、SQLビルダ、クエリデザイナ、SQLデザイナ等のツール - OSSコンソーシアム（`https://www.osscons.jp/jotqgw9za-537/`）

---

Tags: 再構築
