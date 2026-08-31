# 共通的なレコード

- [TOP](MS_FrontPage) > [Dynamics CRM](MS_DynamicsCRM)
  - 共通的なレコード
  - [共通的な機能](MS_CRMCommonFeatures)

## 概要

「[Dynamics CRM](MS_DynamicsCRM)」の共通的なレコードについて説明します。

ここでいう「共通的な」とは、\
[マーケティング・モジュール](MS_CRMMarketingModule)・\
[営業モジュール](MS_CRMSalesModule)・\
[サービス・モジュール](MS_CRMServiceModule)の\
**いずれか一つに属さず、全モジュールから参照される**という意味である。

## 主キー フィールド

主キー フィールド（`MS_CRMPrimaryKeyField.md`）

## 顧客エンティティ

顧客エンティティ（`MS_CRMCustomerEntity.md`）

## 活動エンティティ

活動エンティティ（`MS_CRMActivityEntity.md`）

## 情報カテゴリ・ツリー

- 情報カテゴリ エンティティ\
  https://msdn.microsoft.com/ja-jp/library/gg309616.aspx
- 情報カテゴリ ツリーを使用してデータを編成する\
  http://rc.crm.dynamics.com/rc/regcont/ja_jp/op/articles/subjecttrees.aspx

以下を分類。

- サポート情報記事
- インシデント（サポート案件）
- 製品カタログ品目
- 営業資料

### 構造

情報カテゴリ・ツリーは、\
情報カテゴリやカテゴリを階層化したもの。

- タイトル
- 上位情報カテゴリ
- 説明

### 用途

- 情報のグループ化
  - 組織特有 → 事業部管理の情報カテゴリで設定
  - プロセスの決定
  - レポートでの分類に使用

> **補足（情報カテゴリ ＝ Subject）**: 「情報カテゴリ」は英語版の **Subject**\
> エンティティで、自己参照リレーションシップ（上位情報カテゴリ）によって\
> ツリーを構成する。\
> 分類対象が「サポート情報記事・サポート案件・製品カタログ品目・営業資料」と\
> **モジュールをまたいでいる**ことが、本ページで「共通的なレコード」として\
> 扱われている理由である。\
> なお現在の Dynamics 365 Customer Service では、\
> ナレッジ記事の分類には Subject ではなく\
> **カテゴリ（Category）**を使うのが標準になっている。

## 参考

- 本 Wiki 内
  - [Dynamics CRM](MS_DynamicsCRM)
  - [共通的な機能](MS_CRMCommonFeatures)
  - [CRMのカスタマイズ](MS_CRMCustomization)

---

Tags: Dynamics CRM
