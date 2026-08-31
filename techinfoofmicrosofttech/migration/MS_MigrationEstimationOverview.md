# 移行見積もりの概要

- [TOP](MS_FrontPage) > [移行・マイグレーション](MS_Migration)
  - [移行・コンバージョン方式](MS_MigrationAndConversionMethods)
  - [各種、技術毎の移行性](MS_MigratabilityByTechnology)
  - 移行見積もりの概要

## 概要

本ページでは、主にプログラム / ソース コードの移行・コンバージョンの作業範囲を扱います。

## 詳細

[移行・マイグレーション](MS_Migration) の移行見積もりは、見積分類的には、\
[ボトムアップ見積](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?%E8%A6%8B%E7%A9%8D#tb22c5a1)的に行う（ → [移行性評価作業の作業内容](#移行性評価作業の作業内容)）。

### 前提条件（工程別の工数比率）

説明の前提条件として以下のデータを使用します。

- 工程別の工数比率を、\
  「設計 ： 開発 ： テスト = 3 ： 4 ： 3」

  > と仮定する。
- 開発工程の工数比率を、
  - 「プログラミング ： 単体・結合テスト = 3 ： 1」
  - または、「プログラミング ： 単体・結合テスト = 2 ： 2」

  > と仮定する。

### 移行性評価作業の作業内容

- [移行性評価作業の作業内容](MS_MigratabilityAssessmentTasks)

- プログラムの移行性評価作業
- 環境の移行性評価作業

### 移行作業

#### 環境移行作業

移行前環境を元に、移行後環境を構築する環境構築作業。

#### 手修正作業

- プログラム、ソースコードの改修作業。
- 主に、以下の[移行・コンバージョン方式](MS_MigrationAndConversionMethods)を扱う。
  - [ポーティング移行](MS_MigrationAndConversionMethods)
  - [手修正有りのコンバージョン移行](MS_MigrationAndConversionMethods)

### テスト工数

- [移行時のテスト工程の工数](MS_MigrationTestEffort)
- [異種環境への移行時のテスト・ポリシー](MS_CrossPlatformMigrationTestPolicy)

### ポイント

- 移行見積もりの際は、上記の工数を忘れずに積み上げてください。
- これらの作業工数を事前に算出するためには、[移行性評価作業](MS_MigratabilityAssessmentTasks)が重要になります。
- また、手修正作業の際、[母体理解（リバースエンジニアリング）](MS_ReverseEngineeringToolsForReengineering)的な作業工数が追加で必要になることもあります。

---

Tags: 移行
