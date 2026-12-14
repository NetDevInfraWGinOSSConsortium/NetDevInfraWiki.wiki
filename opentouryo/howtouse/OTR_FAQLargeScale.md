# FAQ - 大規模案件導入

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > [FAQ](OTR_FAQ) > 大規模案件導入
  - [P層フレームワーク](OTR_FAQPLayer)
  - [B層フレームワーク](OTR_FAQBLayer)
  - [D層フレームワーク](OTR_FAQDLayer)
  - [その他](OTR_FAQOther)
  - 大規模案件導入
  - [コーディング・エージェント](OTR_FAQCodingAgent)

## 概要

大規模案件に導入する際によくある質問。

## 詳細

### バグ対応とバージョンアップ

#### Q. 稼働中のアプリの基盤をバージョンアップすべきか？

下位互換を維持していても、バージョンアップにはテストが要る。テスト工程の予算から、大規模案件では次の対応が一般的である。

- セキュリティの脆弱性など、至急の対応が必要なもの以外はバージョンアップしない。
- OS・ミドルウェアのバージョンアップに合わせて、一緒にバージョンアップする。

不定期・緊急のリリースは、これまで案件の要請による少数の事例（net452 対応、POCO マップの性能対策）だけである。\
バージョン番号の付け方と適用方法は[Open棟梁のバージョン番号付与ポリシー](OTR_VersioningPolicy)。

#### Q. 前提・同梱のパッケージを調べたい。

[サポートについて](OTR_Support)の「基本的な対応」を参照。依存パッケージの脆弱性は `CheckVulnerability.ps1` で確認できる。

### ライブラリ

#### Q. NuGet.org に依存したくない。

ローカル（プライベート）のパッケージ・ソースに切り替えられる（[NuGet導入、NuGet登録](OTR_NuGetIntroduction)）。

#### Q. ライブラリのバージョンの組み合わせ（jQuery など）は保証されているか？

OSS なので保証ではなく AS-IS である。基本的にパッケージ・マネージャー（NuGet、npm）の依存関係に従い、一般に食い合わせの問題が無いバージョンを選んでいる。\
特定の機能・条件でだけ起きる問題は、個別に対応する。

#### Q. 使わないライブラリは削除してよいか？

- Public・Framework 名前空間は、ライブラリ単体で提供している。
- Business 名前空間やテンプレート側は、複数のライブラリを統合しているので、プロジェクトによっては使わないものがある。\
  そのままでも動作上の問題は無いが、必要に応じて削除できる（代表例は DB ごとの Dam：`DamManagedOdp`、`DamMySQL`、`DamPstGrS`）。

### WBS・設計

#### Q. ドキュメント標準や処理方式設計についての情報は？

一般的な知識なので FAQ の対象外だが、次を参考にする。

- 処理方式：[処理シーケンス](OTR_ProcessingSequence)、[データアクセス設計](OTR_DataAccessDesign)、[画面の構成](OTR_ScreenComposition)
- 性能・信頼性：[性能設計](OTR_PerformanceDesign)、[高信頼性設計のポイント](MS_HighReliabilityDesignPoints)
- テスト：[負荷テストのポイント](MS_LoadTestingPoints)、[脆弱性対策のポイント](OTR_VulnerabilityCountermeasurePoints)

#### Q. プロジェクトごとのカスタマイズについての情報は？

- [親クラス2 のカスタマイズ](OTR_Base2Customize)
- [テーブル駆動制御（権限・状態・閉塞・多言語化）](OTR_TableDrivenControl)
- [キャッシュ制御](OTR_CacheControl)

### 性能

大規模案件は性能要求が厳しい。D 層周辺の性能は[FAQ - D層フレームワーク](OTR_FAQDLayer)の「性能」を参照。

### 構成・ビルド・デプロイ

一般的な知識なので FAQ の対象外。[ビルド](MS_Build)、[デプロイ](MS_Deploy)（マイクロソフト系技術情報 Wiki）などを参考にする。

### その他

#### Q. Visual Studio の出力に例外が表示される。

「マイ コードのみ」をオフにすると、自分のコード以外で発生した例外も表示される。プログラム内で適切に処理されていれば問題は無い。

### コーディング・エージェントを使う場合

大規模案件ほど、方式のブレの影響が大きい。エージェントを使うなら、\
リードエンジニアが方式を決めて `AGENTS.md`・`PROJECT-POLICY.md`・仕様（spec）に書き出してから実装させる\
（[仕様駆動の開発](OTR_SpecDrivenDevelopment)、[FAQ - コーディング・エージェント](OTR_FAQCodingAgent)）。

## 参考

- Open棟梁、エンプラ大規模案件への導入系FAQを纏めてみた。 - OSSコンソーシアム（`https://www.osscons.jp/jo170afhx-537/`）
- 大規模な基幹系案件にセルフサポートでOpen棟梁を導入するには？ - OSSコンソーシアム（`https://www.osscons.jp/johl1lacw-537/`）

---

Tags: 再構築
