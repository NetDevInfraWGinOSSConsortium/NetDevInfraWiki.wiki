# FAQ - D層フレームワーク

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > [FAQ](OTR_FAQ) > D層フレームワーク
  - [P層フレームワーク](OTR_FAQPLayer)
  - [B層フレームワーク](OTR_FAQBLayer)
  - D層フレームワーク
  - [その他](OTR_FAQOther)
  - [大規模案件導入](OTR_FAQLargeScale)
  - [コーディング・エージェント](OTR_FAQCodingAgent)

## 概要

D 層フレームワーク（パラメタライズド・クエリ、Dao、性能）に関する FAQ。\
実装は[D層（データアクセス層）の実装](OTR_DataAccessLayer)・[動的パラメタライズド・クエリ](OTR_DynamicParameterizedQuery)を参照。

## 詳細

### パラメタライズド・クエリ

#### Q. Like 検索はできるか？

できる。パラメタにワイルドカードを含めればよい。文字列連結や `SetUserParameter` は不要。

#### Q. パラメタに null を渡したい。

`DBNull.Value` を使う。動的パラメタライズド・クエリでは、`null` は制御用（`ELSE` の有効化）に使われる。

#### Q. バインドの方法は？

**名前バインドのみ**に対応する（順番バインドは不可）。ODP.NET は名前バインド固定。\
OLE DB・ODBC・HiRDB は `?` の順番バインドのみのため、フレームワーク内部で名前バインドに変換している（コメント中にパラメタ名と同じ文字列があると正しく動かない）。

#### Q. パラメタの属性（型、サイズ、方向）を指定したい。

`SetParameter()` のオーバーロードで指定できる。後工程でプログラムを直しにくい場合は、SQL 定義ファイル中で型をキャストする。自動生成 Dao でも指定できる。

#### Q. ストアド・プロシージャや無名 PL/SQL ブロックを実行し、戻り値を取得できるか？

できる。動的パラメタライズド・クエリも使える。

- `CommandType` に `StoredProcedure` を設定する。
- 戻り値は `ParameterDirection.ReturnValue`、出力パラメタは `ParameterDirection.Output` を指定する。
- 実行には `ExecSelect_DR()` を使う。結果セットが複数あれば、`DataTable.Load()` か `DataReader.NextResult()` で次へ進む。

#### Q. `SetUserParameter()` の利用ポリシーはどう考えるべきか？

SQL インジェクションの可能性はあるが、DB 部品の制約を解決する API でもある。利用を禁止するより、\
親クラス2 の SQL トレースをカスタマイズして、インジェクションの可能性がある SQL をチェックしワーニングを出す方が、開発はスムーズに進む。\
**ユーザ入力を渡さない**ことは必須（[脆弱性対策のポイント](OTR_VulnerabilityCountermeasurePoints)）。

### 例外とリトライ

#### Q. デッドロック、ロックタイムアウト、キー重複などの例外をリトライさせたい。

親クラス2 の例外処理（`UOC_ABEND`）をカスタマイズして、リトライ対象の例外を**業務例外に振り替える**。\
P 層に正常系の戻り値（`ErrorFlag = true`）が戻るので、元の画面に戻るなどしてリトライできる（[例外処理方式](OTR_ExceptionHandling)）。

### Dao

#### Q. D 層自動生成ツールで楽観排他をどう実装するか？

Dao の生成時にタイムスタンプ列名を設定し、タイムスタンプ必須のオプションを ON にして生成する。\
自動生成 Dao を使わない場合は別途排他の実装が要るので、**更新系は自動生成 Dao を必ず使う**運用を勧める。

#### Q. Dao はどう使い分けるか？

| 処理 | Dao |
| --- | --- |
| 更新系 | 自動生成 Dao |
| 単一テーブルからの SELECT | 自動生成 Dao |
| 複数テーブルなど複雑な SELECT | 共通 Dao（`CmnDao`） |

詳しくは[D層（データアクセス層）の実装](OTR_DataAccessLayer)。

#### Q. Oracle の CLOB を ODP.NET でどう扱うか？

ADO.NET（ODP.NET）の LOB の扱い方に従って実装する。自動生成 Dao でうまくいかない場合は、共通 Dao を使う。

#### Q. LINQ や Entity Framework をサポートしているか？

利用を制限してはいない（固有の機能提供は無い）。D 層フレームワーク（静的・動的パラメタライズド・クエリ、D 層自動生成ツール）の使用を推奨する（[データアクセス設計](OTR_DataAccessDesign)）。

#### Q. 任意の DLL から埋め込み SQL を読み込めるか？

できる。`MyBaseDao.UseEmbeddedResource = true;` で、エントリ・アセンブリの埋め込みリソースから読む（PaaS などではアセンブリを指定する設定がある）。\
任意の DLL から読むなら、親クラス2 の `SetSqlByFile2` をカスタマイズし、`EmbeddedResourceLoader.LoadAsString` で読み込んで `SetSqlByCommand` で設定する。\
埋め込まれているかは `Assembly.GetManifestResourceNames()` で確認できる。

### 性能

#### Q. コマンド・タイムアウト値を設定したい。

設定 `FxSqlCommandTimeout` で共通の値を設定できる（[タイムアウト値の設計](OTR_TimeoutValues)）。

#### Q. DataTable を使うと処理が遅い（大量データ）。

`DataTable` への格納は重い（10 万件の SELECT で、SQL 1 秒に対し格納 8 秒の例がある）。大量データには `ExecSelect_DR()`（`DataReader`）を使う。\
自動生成 Dao で使うなら、テンプレートを修正する。

#### Q. 配列バインドをサポートしているか？

ODP.NET・HiRDB の配列バインドをサポートしている。それ以外のプロバイダには、バッチクエリ作成支援機能がある。

```csharp
// ODP.NET（個別 Dao 内）
((DamManagedOdp)this.GetDam()).DamOracleCommand.ArrayBindCount = values1.Length;
this.SetParameter("P1", values1, OracleDbType.Varchar2);   // 型の指定が必要
```

#### Q. SQL で暗黙の型変換が起き、検索が大幅に遅くなる。

`SetParameter()` で型を指定するか、SQL 側で `CAST` / `CONVERT` して列の型に合わせる（[静的パラメタライズド・クエリ](OTR_StaticParameterizedQuery)）。

#### Q. 動的パラメタライズド・クエリの XML の大きさで性能が劣化しないか？

1 つの XML でタグが 200〜300 を超えると、オンライン処理でも劣化が始まる（ファイル・サイズは問題にならない）。不要なタグは書かない。\
`PARAM` / `DIV` タグは処理の再帰に影響しない。性能は[分析ツール](OTR_DPQueryTool)で測れる。

#### Q. 大量データ処理（バッチ更新）をサポートしているか？

動的 SQL のオーバーヘッドや、1 件ずつのラウンドトリップでは性能が出ない。配列バインド、バッチクエリ作成支援機能、\
動的パラメタライズド・クエリの連続実行などの技法を使う（[バッチ処理方式](OTR_BatchProcessing)）。

### エラー

#### Q. 動的パラメタライズド・クエリで `<` `>` などが含まれると正しく実行されない。

XML で使えない文字は、エスケープ（`&lt;` / `&gt;`）するか CDATA で囲む。

#### Q. 動的パラメタライズド・クエリが編集されず、そのまま実行される。

XML として不正な書式だと、静的パラメタライズド・クエリとして実行される。分析ツールか、Dam の `IsDPQ` プロパティで確認する。

#### Q. 自動生成 Dao の Update で「ORA-00972 識別子が長すぎます」が出る。

Update のパラメタ識別子に接頭辞・接尾辞が付き、30 文字を超えることがある。D 層自動生成ツールの設定で接頭辞・接尾辞を短くして再生成する。

#### Q. 検索条件の IN 句（副問合せ）を動的化するとエラーになる。

`IF` タグではなく、ネストできる `SUB` タグを使う。

### 制限事項

#### 動的パラメタライズド・クエリのタグ内パラメタの名前

タグの有効・無効を制御する**タグ内パラメタ**（`name` 属性）は、同じ値を使う場合でも、タグごとに一意の名前にする。\
タグを再帰的に検索してパラメタを消すアルゴリズムのため、同名だと消す・消さないの判断がつかない。テキスト内パラメタは同名でもよい。

## 参考

- [D層（データアクセス層）の実装](OTR_DataAccessLayer)
- [動的パラメタライズド・クエリ](OTR_DynamicParameterizedQuery)
- [D層自動生成ツール](OTR_DaoGenerator)
- 利用ガイド（ベターユース、FAQ 編）4 章・7.3 節
- [動的パラメタライズド・クエリの性能測定 - Gist](https://gist.github.com/daisukenishino2/c2da7b9fadf79c2ba7bcbfe01a73aea4)

---

Tags: 再構築
