# 開発支援ツールの種類

- 戻る（[開発支援ツール](MS_DevelopmentSupportTools)）
  - 開発支援ツールの種類
  - [開発支援ツールの自動生成方式](MS_DevSupportToolCodeGen)

## 概要

種々の開発ツールを分析した。

- 参考
  - 開発支援ツールとは？ その種類と特徴を、まとめてみした。 - OSSコンソーシアム\
    https://www.osscons.jp/jowaxn8yr-537/

## IDE

IDE：統合開発環境。

### 特徴

- 開発者向け
- 高い柔軟性
- 汎用的に利用可能

### 機能

下記機能を保有している。

- チーム開発
- バージョン管理
- プロジェクト管理
- 作成補助（インテリセンス）
- GUI の作成（GUI デザイナ）
- ビルド、デバッグ補助

### [Visual Studio](MS_VisualStudio)

Visual Studio は、VB 時代から進化を続けている\
デザイナ操作で GUI 開発をサポートする RAD 開発ツールと言える。

- Visual Studio はエンタープライズ向けとして多数のユーザを持っている。
- 実際に、stack overflow の質問数は、ASP.NET MVC が多いとのこと。
- しかし、Github 上の OSS プロジェクト数になると、Node.js などの LL 言語が勝者。

> **補足（IDE の機能一覧に加わったもの）**: 本節の 6 項目は今も妥当だが、\
> **その後に「標準機能」となったもの**がある。
>
> ```
> 【近年 IDE に組み込まれた機能】★
>    ・【AI アシスタント】（Copilot 等）★
>      → 補完・チャット・エージェント
>    ・【コンテナ／リモート開発】
>      → Dev Container、SSH 越しの編集
>    ・【静的解析（アナライザー）】
>      → Roslyn Analyzer / EditorConfig
>      → 「規約をツールで強制する」手段
>    ・【ホット リロード】
>      → 実行中にコードを差し替える
>    ・【テスト エクスプローラ / カバレッジ】
>
> 【逆に IDE から外へ出たもの】
>    ・バージョン管理
>      → Git 本体 + ホスティング サービスへ
>    ・ビルド／CI
>      → [GitHub Actions](MS_GitHubActions) 等の
>        パイプラインへ ★
>    → 「IDE がすべてを抱える」時代から、
>      「IDE は編集に集中し、
>        他はサービスと連携する」形に変わった
> ```
>
> ```
> 【「stack overflow の質問数 vs GitHub の OSS 数」の含意】★
>    原文が対比しているのは
>      ・エンタープライズでの利用量（質問数）
>      ・OSS コミュニティでの活況（プロジェクト数）
>    → この乖離は
>      【技術者の流入経路】に影響する
>      → OSS で盛り上がる技術に若手が集まる
>      → 採用・育成のコストに跳ね返る
>    → .NET が【OSS 化・クロスプラットフォーム化】へ
>      舵を切った理由も、まさにここにある
> ```

### 参考

- 統合開発環境 (IDE) - .NET 開発基盤部会 Wiki（`DNET_IDE.md`）

- 開発支援ツール徹底調査2008年版\
  Visual StudioとEclipse、満足度が高いのは？：ITpro\
  http://itpro.nikkeibp.co.jp/article/COLUMN/20080619/308761/

## EUC、RADツール

### EUCツール

- EUC : End User Computing（[End User Computing (EUC)](MS_EndUserComputing)）

- Excel や Access なども含まれるが、ここでは、\
  「システム開発向けの EUC ツール」に言及する。

※ EUC ツールとしては Excel や Access が最も活用されており、\
　EUC ツール界には、Excel VBA 最強説というものが存在する。

#### 特徴

「システム開発向けの EUC ツール」は、

- コーディング・レスを訴求ポイントにしているものが多く、\
  デザイナだけで設計・開発を行い、コーディングを行わずシステムを生成するタイプのものが多い。

- [FP生産性](https://ja.wikipedia.org/wiki/%E3%83%95%E3%82%A1%E3%83%B3%E3%82%AF%E3%82%B7%E3%83%A7%E3%83%B3%E3%83%9D%E3%82%A4%E3%83%B3%E3%83%88%E6%B3%95)\
  を測定すれば、恐らく、どのツールより高い生産性を示すと思われる。\
  （対象となる工程範囲は詳細設計から結合テストまで。\
  基本設計以前やユーザ・テスト以降は含まれない。）

- しかし、どちらも IDE より柔軟性が低いので、要求仕様に応えられないケースがある。\
  従って、UX を重視したり仕様をコントロールできない案件では問題になり易い。
  - エントリ系＋条件検索などの単純な画面の開発。
  - 自部門が使うツールなど、UX が重視されず、仕様を制御できるモノの開発。

- 参考
  - ［見積もり編］FPを過信してはいけない | 日経 xTECH（クロステック）\
    http://tech.nikkeibp.co.jp/it/article/COLUMN/20080528/304554/

> **移行メモ（誤字）**: 移行元の「コーディングを行わずシステムを**生成タイプ**の」を\
> 「システムを**生成する**タイプの」に修正した。

#### 注意点

- ツールに慣れる必要がある。

- ベンダーロックインの危惧がある。

- ツールによっては
  - 実装できない処理がある。
  - 採用できない処理方式がある。
  - アドオン開発の I/F があっても、\
    アドオン開発が増えると逆効果になる。

> **補足（「アドオン開発が増えると逆効果」という指摘）**: 3 番目の項目が\
> **EUC ツール導入の失敗パターンを言い当てている**。
>
> ```
> 【なぜ逆効果になるのか】★
>    ツール導入の前提
>      「コーディング不要 ＝ 安く速く作れる」
>    ↓
>    要求がツールの想定を超える
>    ↓
>    アドオン（拡張コード）で対応
>    ↓
>    ・【ツール固有の API】を学ぶコストが発生
>    ・アドオンは【デバッグしにくい】
>    ・ツールのバージョンアップで【壊れる】★
>    ・結果、通常の開発より高くつく
>
> 【判断の目安】★
>    ・アドオンが【全体の 2 割】を超えたら
>      ツール採用の前提が崩れている
>    ・「ツールで 8 割、残りは諦める（要件を変える）」
>      という交渉ができる案件でのみ成功する
>    → だから原文が挙げる適合条件
>      （単純な画面 / 仕様を制御できるモノ）が
>      【本質的に正しい】
> ```

### RADツール

RAD : Rapid Application Development

#### RADツールの現状

強力な [Visual Studio](MS_VisualStudio) などの IDE との競争に晒され、衰退傾向。

- 色々なプロダクトが開発されてきたが、強力な IDE との競争に晒され、衰退傾向。

- 昨今のトレンドを分析すると、下記のように強力な IDE との差別化を図っている模様。
  - RAD・EUC 機能の追加
  - クロスプラットフォーム対応

#### プロダクト

- [4GL系](http://en.wikipedia.org/wiki/Fourth-generation_programming_language)
  - [PowerBuilder](http://www.powerbuilder.jp/)
  - [Delphi](http://www.embarcadero.com/jp/products/delphi)
  - Oracle Developer
    - Oracle Forms
    - Oracle Reports
    - .etc
  - FoxPro
  - Progress
  - Informix 4GL
  - .etc

- Office
  - Excel
  - Access

- 画面デザインのみ
  - [FileMaker](http://www.filemaker.co.jp/)
  - [Lotus Notes](http://ja.wikipedia.org/wiki/Lotus_Notes)
  - [Forguncy](http://www.forguncy.com/)

#### 注意点

- ツールに慣れる必要がある。
- ベンダーロックインの危惧がある。

> **移行メモ（見出しの重複）**: 移行元では EUC ツールと RAD ツールの\
> 双方に「注意点」という見出しがあり、**PukiWiki のアンカー ID も\
> `#ya4dfab5` で重複**していた。見出しはそのまま残した。

> **補足（挙げられたプロダクトのその後）**: 「衰退傾向」という見立ては\
> **概ね当たった**が、生き残ったものもある。
>
> | プロダクト | 現況 |
> | --- | --- |
> | **PowerBuilder** | Appeon が継承。**現在も新版が出ている** ★ |
> | **Delphi** | Embarcadero が継続。**モバイル対応で延命** ★ |
> | **Oracle Forms/Reports** | 提供継続だが**新規採用はほぼない** |
> | **FoxPro** | **2015 年にサポート終了**（廃止） |
> | **Progress** | OpenEdge として継続 |
> | **Informix 4GL** | IBM が提供継続（保守中心） |
> | **Access** | **Microsoft 365 に同梱され現役** ★ |
> | **FileMaker** | **Claris FileMaker として現役** |
> | **Lotus Notes** | **HCL Domino** として継続（HCL が買収） |
> | **Forguncy** | グレープシティ（現メシウス）が提供継続 |
>
> ```
> 【生き残ったものの共通点】★
>    ・【既存資産が大量にある】（移行コストが壁になる）
>    ・【クロスプラットフォーム対応で延命した】
>      → Delphi はモバイル（FireMonkey）へ
>      → 原文の分析（差別化の 2 方向）が的中している ★
>
> 【新しい世代の「RAD」】
>    ・【ノーコード・ローコード】★
>      → Power Apps / OutSystems / kintone /
>        Retool / Bubble
>      → 位置付けは 4GL とほぼ同じ
>      → 【同じ注意点（ロックイン、柔軟性）が
>        そのまま当てはまる】★
>      → 詳細は
>        ノーコード・ローコード（`DNET_NoCodeLowCode.md`）
>    ・【AI コード生成】
>      → 「コーディング・レス」ではなく
>        「コーディングを速くする」方向
>      → 出力が【普通のコード】である点が
>        4GL との決定的な違い ★
> ```

#### 参考

- 記者のつぶやき - “4GL・MML・EUD”は死んだ？それとも生きている？：ITpro\
  http://itpro.nikkeibp.co.jp/article/COLUMN/20071003/283725/

- クラウドに最適化した 4GL アプリケーションを開発してデプロイする\
  http://www.ibm.com/developerworks/jp/cloud/library/cl-3gl4glclouddev/

- 本当に"死んで"いる? さびれゆくコンピュータスキル"トップ10" - 米誌調査\
  (1) "死んでいる" or "死につつある"スキルを眺めてみる | マイナビニュース\
  http://news.mynavi.jp/articles/2007/05/28/deadskills/
  - ColdFusion
  - PowerBuilder

- Delphi
  - Delphiはなぜ廃れた？\
    http://detail.chiebukuro.yahoo.co.jp/qa/question_detail/q1129082271
  - Delphiは何故流行らないか？\
    http://www.w-frontier.com/delphi/famous.html
  - Delphi10の無料版が出たので使ってみた - Qiita\
    https://qiita.com/kujirahand/items/926e3459fc51e9a1f476

- 4GL懐古主義者の\
  「企業アプリ開発には、Javaは行き詰まっている」という主張\
  http://www.anlyznews.com/2010/11/4gljava.html

## BRMSツール

### 注意点

- 専門の設計者が必要
- ベンダーロックインの危惧
- ツールによっては
  - 実装できない処理がある。
  - 採用できない処理方式がある。
  - 生産性の向上は詳細設計～単体テストの範囲で期待できる。

### BRMSツールのタイプ

BRMS ツールには、以下の２つのタイプが存在する。

- オールインワン型
  - Web アプリ全体を固有のツールで開発する。
  - 開発言語に詳しくなくてもアプリケーションを開発可能。
  - 生産性（高い）と柔軟性（低い）のトレードオフがあるため\
    基幹システムというより部門システムなどの小規模の開発に適合する。

- ルール特化型
  - ビジネス・ルールだけを対象にしている。
  - 複雑なルールが必要なシステムやルールが頻繁に変わるようなシステムに適合。
  - オールインワン型ではないので、組み合わせ次第で基幹システムにも適用可能。
  - 対象業務
    - 分岐や四則演算が複雑で、頻繁に変更するもの。

> **補足（BRMS とは何の略か）**: 本文中に展開がないため補っておく。
>
> ```
> 【BRMS】★
>    Business Rule Management System
>    （ビジネス ルール管理システム）
>
>    ・「業務ルール」をコードから【外に出して管理する】
>      → 料金計算、与信判定、割引条件、
>        保険料率、配送可否 など
>    ・ルールの変更に【リリースを伴わない】ことが売り
>      → 業務部門が自分で変えられる（建前）
>
> 【代表的な実装】
>    ・Drools（OSS。現 Drools / KIE）
>    ・IBM ODM（Operational Decision Manager）
>    ・InRule（.NET 系）
>    ・【DMN】（Decision Model and Notation）★
>      → OMG の標準記法。デシジョン テーブルを標準化した
>      → ベンダーロックインへの一つの回答
>
> 【原文の「ルール特化型」が推されている理由】★
>    ・オールインワン型は
>      前述の EUC ツールと【同じ問題】を抱える
>    ・ルール特化型は
>      「変わりやすい部分だけ」を切り出すので、
>      本体のアーキテクチャを縛らない
>    → 適用範囲を絞る設計が肝である
>
> 【現在の代替手段】
>    ・設定テーブル + 判定ロジック（自前）
>      → 小〜中規模ならこれで足りることが多い ★
>    ・ワークフロー エンジン（Camunda 等）と組み合わせる
>    ・「頻繁に変わる」が本当かを確認する
>      → 年 1 回の変更なら
>        BRMS の導入コストは回収できない ★
> ```

### 参考情報

- 「GeneXus, Wagby, Web Performer 徹底比較セミナー」でわかったこと-ジャスミンソフト日記\
  http://yoshinorinie.hatenablog.com/entry/2014/02/12/093632
  - [Wagby](http://wagby.com/)
  - [Genexus](http://www.genexus.com/japan/genexus-japan?ja)
  - [WebPerformer](http://www.canon-soft.co.jp/product/web_performer/)

- [SmartBPM](http://www.pega.com/jp/products/smartbpm)

- ITpro
  - NC特集 - 「超高速開発」が日本を救う\
    http://itpro.nikkeibp.co.jp/article/NC/20120309/385541/
  - 記者の眼 - あなたの知らない超高速開発\
    http://itpro.nikkeibp.co.jp/article/Watcher/20120316/386842/

- 超高速開発ツールはWebアプリケーションに革新をもたらすか! IT Leaders\
  http://it.impressbm.co.jp/articles/-/11050

## パッケージ・アドオン系

- 古くからパッケージ・アドオン開発用の言語や開発ツールが提供されている。
  - SAP：[ABAP](http://ja.wikipedia.org/wiki/ABAP)
  - Dynamics AX（`MS_DynamicsAX.md`）：X++、AOT（Dynamics AX開発 (AOT)（`MS_DynamicsAXAOT.md`））
  - Dynamics CRM（`MS_DynamicsCRM.md`）：CRMのカスタマイズ（`MS_CRMCustomization.md`）
    - ソリューションを使用した拡張機能のパッケージ化および配布\
      https://msdn.microsoft.com/ja-jp/library/gg334530.aspx

- 近年は、パッケージ側が WebAPI を提供するので、\
  HTML5 でクライアントを開発するパターンが主流になっている。

- Microsoft は RAD 開発環境である Visual Studio を提供している。\
  このため Dynamics CRM のアドオン開発（データアクセス）に\
  [LINQ](MS_LINQ) を採用するなど製品間の連携にも力を入れている。

### SAP

- HTML5対応のシンプルで使いやすいアプリ群「SAP Fiori」\
  http://www.sapjp.com/blog/archives/3711
- Developing Mobile Apps for Microsoft Dynamics AX 2012 R3\
  https://www.microsoftpressstore.com/articles/article.aspx?p=2240846&seqNum=4

### Dynamics

- 参考：Dynamicsのカスタマイズ（`MS_DynamicsCustomization.md`）

#### CRM

- 参考：CRMのカスタマイズ（`MS_CRMCustomization.md`）

#### AX

リッチクライアントであり、\
Dynamics CRM とアーキテクチャが異なる。

- 参考：Dynamics AX開発 (AOT)（`MS_DynamicsAXAOT.md`）

> **補足（Dynamics 製品群の改称）**: 本節の製品名は\
> **2016 年以降の再編で大きく変わっている**。
>
> ```
> 【現在の名称】★
>    Dynamics CRM
>      → 【Dynamics 365 Customer Engagement】
>        （Sales / Customer Service / Marketing 等に分割）
>    Dynamics AX
>      → 【Dynamics 365 Finance and Operations】
>        （Finance / Supply Chain Management に分割）
>    Dynamics NAV
>      → 【Dynamics 365 Business Central】
>
> 【カスタマイズ手段の変化】★
>    ・CRM のプラグイン／ワークフロー
>      → 【Power Platform】に統合された
>        （Power Apps / Power Automate / Dataverse）
>      → データ層は【Dataverse】（旧 Common Data Service）
>    ・AX の X++ / AOT
>      → X++ は継続だが、
>        開発は【Visual Studio ベース】に移行
>      → AOT は Visual Studio の
>        Application Explorer に置き換わった ★
>
> 【原文の「WebAPI + HTML5 クライアント」という予測】
>    → 【的中した】
>    → 現在は Dataverse Web API（OData v4）が窓口
>    → 画面はモデル駆動アプリ or キャンバス アプリ
> ```

## 統合CASEツール

ソフトウェアの設計・開発・保守といった各プロセスの作業をコンピュータで支援する。\
多くの統合 CASE ツールは、DFD や DOA の設計情報をリポジトリに格納し、\
リポジトリを使用して自動生成を行う\
（[開発支援ツールの自動生成方式](MS_DevSupportToolCodeGen) を参照）\
自動生成方式を採用している。

### 分類

統合 CASE ツールのサブコンポーネントは、以下の 2 種類に分類される。

#### 上流CASEツール

ソフトウェアの分析・設計工程に関するツール群

- 図作成ツール
- 報告書作成ツール
- 分析ツール
- , etc.

#### 下流CASEツール

- データベーススキーマ生成ツール
- プログラム生成ツール
- 実装ツール
- テストツール
- 構成管理ツール

### 参考

- Computer Aided Software Engineering - Wikipedia\
  https://ja.wikipedia.org/wiki/Computer_Aided_Software_Engineering

- 情報システム用語事典：CASE（しーえいえすいー） - ITmedia エンタープライズ\
  http://www.itmedia.co.jp/im/articles/1109/09/news128.html

- 統合CASEツールの類は何故、廃れたのか？ - OSSコンソーシアム\
  https://www.osscons.jp/joeii3bn2-537/

> **補足（CASE ツールが遺したもの）**: 統合 CASE ツールは廃れたが、\
> **個々の要素は現在も別の形で生きている**。
>
> ```
> 【上流 CASE ツールの後継】★
>    ・図作成
>      → 【PlantUML / Mermaid】★
>        テキストで書き、Git で差分管理できる
>        （本 Wiki のような Markdown にも埋め込める）
>      → draw.io / Excalidraw
>    ・モデリング
>      → Enterprise Architect（現役）
>      → 【ADR】（Architecture Decision Record）
>        → 図より「決定と理由」を残す方向へ ★
>
> 【下流 CASE ツールの後継】
>    ・DB スキーマ生成
>      → 【EF Core Migrations】★
>      → Flyway / Liquibase（コードでスキーマを管理）
>    ・プログラム生成
>      → 【スキャフォールディング】（dotnet ef / scaffold）
>      → 【ソース ジェネレータ】★
>      → OpenAPI からのクライアント生成
>    ・テストツール
>      → xUnit / Playwright / Testcontainers
>    ・構成管理
>      → [Git](MS_Git)
>
> 【なぜ「統合」が失敗したのか】★
>    ・すべてを 1 ベンダに束ねると
>      【1 箇所の停滞が全体を止める】
>    ・現在は
>      【個別に最良のものを選び、
>        テキストとファイルで疎に繋ぐ】
>      → Unix 哲学に近い
>      → だから Git で差分管理できる形式が勝った ★
> ```

## 参考

### エンタープライズ分野

#### EclipseとVisual Studio

- 開発支援ツール徹底調査 2009
  - マイクロソフトが1、2位を独占 利用数はMS Project が圧倒：ITpro\
    http://itpro.nikkeibp.co.jp/article/COLUMN/20090713/333713/
  - EclipseとVisual Studioの2強対決 総合満足度でEclipse が1位を堅持：ITpro\
    http://itpro.nikkeibp.co.jp/article/COLUMN/20090713/333732/

#### 古いプログラミング言語

- 古いプログラミング言語がなくならない理由\
  http://readwrite.jp/archives/13680

- COBOL
  - 既存資産というものがあるので、一定のニーズが維持される。
    - COBOLコンソーシアム － 増え続けるCOBOL資産・必要とされ続けるCOBOL技術者\
      http://www.cobol.gr.jp/knowledge/report/report002/index.html
  - 若い世代が使用しない言語は、将来廃れる可能性がある。
    - 焦点を読む - 損保ジャパンがCOBOL一掃を決断　金融機関が変われば、IT業界も変わる：ITpro\
      http://itpro.nikkeibp.co.jp/atcl/column/14/531236/101300035/
  - COBOL will outlive us all | ITworld\
    http://www.itworld.com/article/2832862/it-management/cobol-will-outlive-us-all.html

### サービス分野

- Is Node.js better than ASP.NET?\
  https://thomasbandt.com/is-nodejs-better-than-aspnet

> **移行メモ（リンク切れ）**: 本ページの参考リンクのうち、\
> **`itpro.nikkeibp.co.jp` / `tech.nikkeibp.co.jp`** は\
> 日経 xTECH への統合により URL 体系が変わっており、\
> **`readwrite.jp`**（日本版は 2016 年に終了）、\
> **`www.ibm.com/developerworks`**（2019 年に閉鎖）、\
> **`msdn.microsoft.com`** は到達しない可能性が高い。\
> また、製品ページ（PowerBuilder / Delphi / FileMaker / Forguncy）は\
> 提供元の変更・改称により移転している。記録として残す。

---

Tags: 移行, .NET開発, ツール類
