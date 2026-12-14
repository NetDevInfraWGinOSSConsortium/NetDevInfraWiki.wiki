# 評価

- [TOP](OTR_FrontPage) > [プロモーション](OTR_Promotion) > 評価

## 概要

Open 棟梁を評価するための方法と、利用者からの評価を纏める。

## 詳細

### 評価方法

#### チュートリアルで評価する

- [OpenTouryo Wiki（GitHub）](https://github.com/OpenTouryoProject/OpenTouryo/wiki/Home.ja)のチュートリアルと、\
  [OpenTouryoTemplates](https://github.com/OpenTouryoProject/OpenTouryoTemplates) を使って評価できる。
- 評価・導入の流れ：Open棟梁の評価・導入について。 - OSSコンソーシアム（`https://www.osscons.jp/jod5jrvo7-537/`）

#### ファースト ステップ ガイド（開発基盤部会 Blog）

| 回 | 基礎編 | 実践編 |
| --- | --- | --- |
| 1 | 改めて、Open 棟梁とはどんなもの？（`https://www.osscons.jp/joq6z3xoj-537/`） | Open 棟梁でモバイルアプリ開発 (1)（`https://www.osscons.jp/joop2ngam-537/`） |
| 2 | Open 棟梁の開発環境を作ってみよう（`https://www.osscons.jp/jo0fvy2af-537/`） | Open 棟梁でモバイルアプリ開発 (2)（`https://www.osscons.jp/jo8zq1hj9-537/`） |
| 3 | サンプルアプリケーションを動かしてみよう（`https://www.osscons.jp/jo1tfc2ll-537/`） | Open 棟梁でモバイルアプリ開発 (3)（`https://www.osscons.jp/joofrx0yg-537/`） |
| 4 | プロジェクトテンプレートを作ってみよう (前編)（`https://www.osscons.jp/jo1sc5bc9-537/`） | Open 棟梁でモバイルアプリ開発 (4)（`https://www.osscons.jp/jo0c7wpqx-537/`） |
| 5 | プロジェクトテンプレートを作ってみよう (後編)（`https://www.osscons.jp/jojuxjlk3-537/`） | |
| 6 | Open 棟梁の付属ツールを使ってみよう（`https://www.osscons.jp/jo4dbq1h5-537/`） | |

> ファースト ステップ ガイドは公開当時の環境で書かれている。最新の環境は[導入前の御相談](OTR_PreAdoptionFAQ)を参照。

#### コーディング・エージェントで評価する

エージェントを使う前提なら、次の観点で評価するとよい（[開発基盤の選定ガイドライン](OTR_DevInfraSelectionGuideline)）。

1. OpenTouryo のリポジトリをクローンし、エージェントに `AGENTS.md` から読ませる。
2. 同じ業務処理（例：1 テーブルの CRUD 画面）を、複数回・複数のエージェントに実装させる。
3. 出力の方式（書いた場所、トランザクション・例外・ログの扱い）が揃うかを比べる。\
   揃うほど「標準化の度合い」が高い（[開発基盤のKPIとKGI](OTR_DevInfraKPIandKGI)）。
4. リポジトリのビルド・単体テスト・疎通のスクリプトで、エージェントの変更を検証できるかを確かめる。

### 利用者からの評価

#### ニュース・リリース

- [大林組の営業情報システムを再構築し、情報共有と業務効率向上を実現 - 日立ソリューションズ](http://www.hitachi-solutions.co.jp/company/press/news/2017/0330_2.html)

#### Open 棟梁の開発利用者の感想（開発基盤部会 Blog）

- （1）（`https://www.osscons.jp/jo1ahfrr9-537/`）
- （2）（`https://www.osscons.jp/joa9xjqoq-537/`）
- （3）（`https://www.osscons.jp/joxseo1e5-537/`）
- （4）（`https://www.osscons.jp/jooanbmu5-537/`）

## 参考

- [開発基盤の選定ガイドライン](OTR_DevInfraSelectionGuideline)
- [開発基盤のKPIとKGI](OTR_DevInfraKPIandKGI)
- [適用効果](OTR_ApplicationEffects)

---

Tags: 再構築
