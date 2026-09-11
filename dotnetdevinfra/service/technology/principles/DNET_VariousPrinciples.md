# なんとか原則

- [戻る](DNET_Technology)

## 概要

- 色々あるケド、
  - 空気化したモン勝ちという気がする。
  - 空気化せずに、理屈だけこねてる系は消える。

  > 感ある。

- 例えば、
  - OOAはダメだったけど
  - OOP（デザイン・パターン）は空気化した

  > 感ある。

## 詳細

[技術的負債](DNET_TechnicalDebt)を取り除くための各種メソッドと言えるカモ。

### ミニマリズム系

#### YAGNI原則

[YAGNI(You ain't gonna need it)](DNET_YAGNI)

#### KISS原則

[KISS(Keep it simple stupid)](DNET_KISS)

### オブジェクト指向系

#### 依存性反転原則

[依存性反転原則](DNET_DependencyInversionPrinciple)

#### コンポーネントないしはパッケージの原則

[コンポーネントの原則](DNET_ComponentPrinciples)

#### Method Chain と Fluent Interface（原則ではないが）

[Method Chain と Fluent Interface](DNET_MethodChainFluentInterface)

#### SOLID原則

[SOLID(SRP, OCP, LSP, ISP, DIP)](DNET_SOLID)

#### GRASP原則

[GRASP(General Responsibility Assignment Software Pattern)](DNET_GRASP)

#### 参考（オブジェクト指向系）

- [デザイン・パターン - マイクロソフト系技術情報 Wiki](MS_DesignPatterns)

- オブジェクト指向の原則集 - 徳田新之助のプログラム備忘録\
  http://tshix.hatenablog.com/entry/2016/03/29/020945

### その他

#### Dry原則

[Dry(Don't repeat yourself)](DNET_DRY)

なんか、一番、誤用されている気がするのがDry原則。

#### OAOO原則

[OAOO(Once And Only Once)](DNET_OAOO)

> **移行メモ**
>
> - 元 Wiki では見出しそのものが他ページへのリンクになっていたが、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - 元 Wiki には同一のアンカ ID（`#oc052883`）が「YAGNI原則」と「Dry原則」の
>   2 箇所に重複して振られていたが、GitHub Wiki では見出しから
>   アンカが生成されるため問題にならない。
> - 「参考」の見出しは他の「参考」と衝突しないよう括弧で文脈を補った。
> - 「技術的負債」は元 Wiki では [技術](DNET_Technology) ページの該当節を
>   指していたが、独立したページ [技術的負債](DNET_TechnicalDebt) があるため
>   そちらに張り替えた。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [デザイン・パターン](MS_DesignPatterns) に張り替えた。

---

Tags: 移行, 原則, YAGNI, KISS, DRY, OAOO, SOLID, GRASP, 依存性反転原則, オブジェクト指向
