# FAQ - B層フレームワーク

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > [FAQ](OTR_FAQ) > B層フレームワーク
  - [P層フレームワーク](OTR_FAQPLayer)
  - B層フレームワーク
  - [D層フレームワーク](OTR_FAQDLayer)
  - [その他](OTR_FAQOther)
  - [大規模案件導入](OTR_FAQLargeScale)
  - [コーディング・エージェント](OTR_FAQCodingAgent)

## 概要

B 層フレームワークに関する FAQ。主に、コネクション管理とトランザクション管理の範囲。\
実装は[B層（業務ロジック層）の実装](OTR_BusinessLogicLayer)・[トランザクション制御](OTR_TransactionControl)を参照。

## 詳細

### コネクション管理

#### Q. コネクション管理はどのような実装か？

- 親クラス2 の `UOC_ConnectionOpen` で DB 接続を開き、B 層の処理の完了時にフレームワークが自動で閉じる。
- 複数の DB 接続の開閉もサポートしている（[トランザクション制御](OTR_TransactionControl)のトランザクション・グループ）。

### トランザクション管理

#### Q. トランザクション管理はどのような実装か？

- 親クラス2 の `UOC_ConnectionOpen` でトランザクションを開始し、B 層の処理の完了時にフレームワークが自動でコミットまたはロールバックする。
- **ロールバックされるのは、例外が発生した場合だけ**である。
- 2 層 C/S では、トランザクションの開始だけが自動で、コミット・ロールバックは手動（`CommitAndClose` / `RollbackAndClose`）。例外発生時は自動でロールバックする。
- 親クラス2 の `UOC_ConnectionOpen` を作り込めば、クラス属性・メソッド属性による属性ベースのトランザクション制御も実現できる。

#### Q. 手動でトランザクションを管理できるか？

Dam（データアクセス制御クラス）を直接生成してデータアクセスすれば、手動で管理できる。2 層 C/S では 2 本目の接続も持てる。\
ただし、標準化の観点から、その例外を認めるかどうかはプロジェクトで個別に検討する。

#### Q. 分割コミットはできるか？

B 層から次の API を呼べば、B 層内でトランザクションを分割してコミットできる。

```csharp
this.GetDam().CommitTransaction();
this.GetDam().BeginTransaction();
```

大量データのバッチでは、コミット・インターバルとして使う（[バッチ処理方式](OTR_BatchProcessing)）。

#### Q. SAVEPOINT を使えるか？

Dam からプロバイダ固有のトランザクションを取り出せば使える（Oracle の例）。

```csharp
OracleTransaction tx = ((DamManagedOdp)this.GetDam()).DamOracleTransaction;
tx.Save("MySavePoint");
// ...
tx.Rollback("MySavePoint");
```

#### Q. 2 フェーズ・コミットをサポートしているか？

現状はサポートしていない。`TransactionScope` に対応した B 層の親クラス1 を開発すれば実現できるが、需要が少なく開発を見送っている。

### 層の構成

#### Q. 小規模なツールで、B 層・D 層を設けるのが面倒なことがある。

- P 層で Dam を直接生成してデータアクセスすることもできる（P 層のみ、または P・D 層の構成）。
- D 層に共通 Dao や自動生成 Dao を使えば、自作 Dao の開発を省ける（P・B 層の構成）。自作 Dao は特別な場合にだけ作る、などのルールをプロジェクトで決める。
- ただし、標準化の観点から、その例外を認めるかどうかは個別に検討する。**コーディング・エージェントに書かせる場合は、例外を認めない方がよい**（方式がブレる）。

## 参考

- [B層（業務ロジック層）の実装](OTR_BusinessLogicLayer)
- [トランザクション制御](OTR_TransactionControl)
- 利用ガイド（ベターユース、FAQ 編）3 章・7.2 節

---

Tags: 再構築
