# データアクセス設計

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > データアクセス設計

## 概要

データアクセスの設計で決めることの地図。実装は[D層（データアクセス層）の実装](OTR_DataAccessLayer)などを参照。

## 詳細

### データアクセス方式の選択

Open 棟梁は ADO.NET 系（柔軟性重視）で、Dam / Dao と[動的パラメタライズド・クエリ](OTR_DynamicParameterizedQuery)（DPQ）を基本とする。

| 方式 | 動的 SQL の柔軟性 | 生産性 | SQL の可視性 | 向く先 |
| --- | --- | --- | --- | --- |
| ADO.NET / Open 棟梁の DPQ | 高（完全に制御できる） | 低〜中（自動生成 Dao と DPQ で上がる） | 高 | 基幹系、複雑な集計、チューニングが要る処理 |
| Entity Framework（ORM） | 中（LINQ で条件は足せるが、SQL の制御は困難。N+1 に注意） | 高 | 低（実行時に生成） | 単純な CRUD、ドメイン操作 |
| Dapper（マイクロ ORM） | 中（SQL の組み立ては自前） | 中 | 高 | 高いレスポンスが要る参照処理 |

- 基幹系で EF が避けられがちなのは、SQL を制御・チューニングできないためである。
- Open 棟梁と ORM は共存できる。単純な CRUD の部分に Dapper / EF を併用する設計もありうる（選択は業務要件で決める）。

### コネクション・トランザクション

- コネクションは B 層が持つ。B 層のフレームワークが接続・トランザクション開始・コミット／ロールバック・切断を行う（[トランザクション制御](OTR_TransactionControl)）。

### 排他制御

| 方式 | 内容 |
| --- | --- |
| 楽観排他（既定・推奨） | タイムスタンプ列か全列の変更前の値を WHERE に入れ、更新件数 0 で検知する（自動生成 Dao に組み込まれる） |
| 悲観排他（短時間） | トランザクション内でロック・ヒント（SQL Server の `UPDLOCK`、Oracle の `SELECT … FOR UPDATE`）か、高い分離レベル |
| 悲観排他（ユーザの思考時間をまたぐ） | ロック管理テーブル（DB のトランザクションはユーザ操作をまたげないため）。ロングロックに注意 |

タイムスタンプによる楽観排他の流れは、次のとおりである。後から更新した処理 A は、更新件数が 0 件になって検知される。

![タイムスタンプによる楽観排他](OTR_DataAccessDesign_1.png)

### 分離レベルと同時実行制御

| 分離レベル | ダーティ・リード | 反復不可能読み取り | ファントム |
| --- | --- | --- | --- |
| Read Uncommitted | 起きる | 起きる | 起きる |
| Read Committed（既定） | 防ぐ | 起きる | 起きる |
| Repeatable Read | 防ぐ | 防ぐ | 起きる |
| Serializable | 防ぐ | 防ぐ | 防ぐ |

- 同時実行制御は DBMS で違う。Oracle・PostgreSQL・MySQL（InnoDB）は MVCC（読み手はロックを取らない）、SQL Server（既定）はロック法（更新中は読み手が待つ）。\
  SQL Server でも `READ_COMMITTED_SNAPSHOT` やスナップショット分離で MVCC 的に動かせる。

### デッドロック（特に SQL Server）

- 原因はロックのたすき掛け。
- 対策：アクセスの順序を統一する、トランザクションを短くする（トランザクション内でユーザとの対話を挟まない）、低い分離レベルを使う。
- 検出されると犠牲者がロールバックされる（`Error 1205`）。Open 棟梁では業務例外（`ErrorFlag`）で受けてリトライさせる（[例外処理方式](OTR_ExceptionHandling)）。

### コーディング・エージェントに任せる場合

- スキル `opentouryo-app-design`（`references/data-access-design.md`）を使わせる。
- データアクセス方式と排他の方式は、プロジェクトとして決めて `AGENTS.md` か仕様に書いておく（[仕様駆動の開発](OTR_SpecDrivenDevelopment)）。

## 参考

- [D層（データアクセス層）の実装](OTR_DataAccessLayer)
- [トランザクション制御](OTR_TransactionControl)
- [ADO.NET vs ORM (Entity Framework, Dapper)](MS_ADONETVsORM)

---

Tags: 再構築
