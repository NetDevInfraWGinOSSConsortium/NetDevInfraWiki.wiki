# ドキュメンテーション・ツール

- [戻る](MS_FrontPage) > [ドキュメンテーション](Documentation)
  - ドキュメンテーション・ツール
  - [Doxygen](Doxygen)

※ 元 Wiki の「戻る」は `開発ツール`（`DevelopmentTools.md`）と `ドキュメンテーション` の 2 つ。

## 概要

ドキュメンテーション・ツールは、大きく分けて、

- [納品、保守用のマニュアル生成](#納品保守用のマニュアル生成)\
  クラス・メソッド構成とコードコメントから納品用マニュアルを生成する系のツール
- [モジュール、プログラム構造の把握用](#モジュールプログラム構造の把握用)\
  グラフィカルビュー、メトリクス、プロジェクトレポートなどを生成する系のツール

しか、この世に無いのが現状（仕様書をリバースで生成してくれたりはしない）。

※ 最近、出現した、生成AIには可能性を感じる。

## 新たな可能性、生成AI(LLM)

最近、出現した、生成AIには可能性を感じる。

- GitHub Copilot（`GitHubCopilot.md`）
- Copilot（`Copilot.md`）
- [ChatGPT - 開発基盤部会 Wiki](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?ChatGPT)

## 納品、保守用のマニュアル生成

クラス・メソッド構成とコードコメントから納品用マニュアルを生成する系のツール

### [Doxygen](Doxygen)

設定ファイル一式（[doxygen.zip](Doxygen_doxygen.zip)）の使い方は [Doxygen](Doxygen) を参照。

### A HotDocument

#### 概要

こちらを確認ください。

- [VB,VC++,C#,Java,Accessドキュメント自動生成ツール【A HotDocument】](http://www.hotdocument.net/)
  - [【A HotDocument】とは](http://www.hotdocument.net/main/about.html)
  - [ドキュメント自動作成ツールスイート【A Hot Document】 Studio2.0](http://www.hotdocument.net/studio/studio20.html)

#### マニュアル

- [コメント規約(コーディング規約)](http://www.hotdocument.net/faq/man.html)

#### サンプル

- [ドキュメントギャラリー](http://www.hotdocument.net/gallery/)
- [ドキュメント出力サンプルのダウンロード](http://www.hotdocument.net/main/downfile.html)

## モジュール、プログラム構造の把握用

グラフィカルビュー、メトリクス、プロジェクトレポートなどを生成する系のツール

### [Doxygen](Doxygen)

コールグラフも生成可能。

### Visustin

- メソッド レベルのフローチャート（パッド、アクティビティ図相当）を出力できる。
- 下図がこのVisustinを使用して出力したフローチャート（パッド、アクティビティ図相当）
  - プログラム設計レベルのフローチャートと、詳細設計レベルのフローチャートでは、\
    条件分岐数に大きな違いが見られる（プログラム設計レベルのフローチャートの方が、条件分岐数が多くなる）
  - プログラムからリバースしたフローチャートを一見して、詳細設計内容を理解することは難しい。
  - プログラマによっては、母体理解に、プログラムそのものを見たほうが、効率が良い可能性がある。

![Visustin](DocumentationTools_1.png)

### Understand

#### 概要

大規模なプログラムや複雑なプログラムをすばやく理解するための\
さまざまな機能を搭載したソースコード解析ツール。

#### 参考

- [ソースコード解析ツール Understand | テクマトリックス株式会社](https://www.techmatrix.co.jp/product/understand/)
  - 機能紹介
    - グラフィカルビュー
    - ソースコードの検索
    - メトリクス
    - エンティティの情報
    - エディター
    - プロジェクトレポート
    - その他の機能
  - 稼動環境
    - 対象言語\
      Ada, Assembly, C/C++, Objective-C/C++, C#, VB.NET, COBOL, FORTRAN,\
      JOVIAL, Java, Pascal, PL/M, Python, VHDL, Web (PHP, HTML, CSS, JavaScript)\
      ※ C/C++, Objective-C/C++, C#, VB.NET, COBOL, Java, Python, Webがテクニカルサポートの対象。
- [Understand Blog](http://understand-jp.blogspot.jp)
  - ユースケース
    - [デッドコードを検出する](http://understand-jp.blogspot.jp/2016/09/blog-post.html)
- [コードの複雑度も一目で分かり技術的負債を解消：100万行のソースコードを約2分で解析して快適な開発環境を実現するプロも納得の構造解析ツールとは - ＠IT](http://www.atmarkit.co.jp/ait/articles/1504/08/news002.html)

### ChangeMiner

#### 概要

企業の複雑なアプリケーションを可視化してインサイト情報を提供する影響分析ソリューション

#### 参考

- [ChangeMiner - 企業アプリケーション統合分析ソリューション | GTONE](http://www.gtone.co.kr/products/cm_jp/index.html)
- [アプリケーション可視化ソリューション ChangeMiner（チェンジマイナー）| eSECTOR](https://www.esector.co.jp/product/changeminer/changeminer.html)
  - 主な機能
    - ダッシュボード + 統計
    - 高級検索
    - 構造 ＋ 関連関係分析
    - フロー分析
    - 変更履歴管理
    - ドキュメント自動作成
    - データ系譜分析（オプション）
    - コード品質及びセキュリティ脆弱性分析（オプション）
  - サポート
    - 言語\
      Java, JSP, XML, JavaScript, Objective C, C#.Net, VB.NET, ASP, PHP, PERL, Visual Basic,\
      PowerBuilder, Delphi, ANSI C/C++, Pro*C, Amdocs C, PL/1, RPG, Visual Gen, COBOL:ZOS, MF, HITACHI, ILE
    - データベース
    - フレームワーク
    - JOBスケジューラ
    - EAI
    - その他

---

Tags: .NET開発, ツール類, ドキュメンテーション
