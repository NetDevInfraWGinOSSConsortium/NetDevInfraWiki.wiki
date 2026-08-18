# CI

- [TOP](MS_FrontPage) > [テスト](MS_Testing) > [CI/CD](MS_CICD)
  - CI
  - [CD](MS_CD)

## 概要

- 継続的なビルドとテストの自動実行を行うこと。
- 「継続的インテグレーション」、「常時結合」とも呼ばれる。
- テスト技法ではなく、品質改善や納期短縮のため継続的に実行するプラクティス。
- 特に日本においては、[CIサービス](#ciサービス)より、オンプレ構築可能な[CIツール](#ciツール)のほうが[導入件数が多い](#参考-1)印象。

## CIツール

デイリービルド＆デイリーテストで使用する。

### OSS

- [Jenkins](MS_Jenkins)
- [GitLab](MS_GitLab)

### プロダクト

#### TFS(Team Foundation Server)

（[SVN vs Git vs TFS](MS_SVNvsGitvsTFS)）

- [Team Foundation Server - Wikipedia](https://ja.wikipedia.org/wiki/Team_Foundation_Server)

  > VSSの後継製品に当たり、\
  > VSSが持つソースコード管理機能に加え、データの保存、プロジェクト管理\
  > などのソフトウェア開発プロジェクトを円滑に進めるための機能を備えている。
- [チーム・ビルドによる開発の安定化 － ＠IT](http://www.atmarkit.co.jp/fdotnet/vstfsintroduce/vstfsintroduce04/vstfsintroduce04_01.html)

  > チーム・ビルドとは、TFSのカスタム・タスクを含むMSBuildのスクリプト一式であるといえる。
- 自動ビルド、配置、およびテストのワークフローの設定

  > ビルド プロセスを使用してアプリケーションのビルド、配置、テストをスケジュールし、実行できる。\
  > ＃要件：Ultimate, Premium, Test Professional

> **補足（最新化）**: TFS は 2019年に **Azure DevOps Server** へ改称
> （クラウド版の VSTS は **Azure DevOps Services**）。
> CI 機能は [Azure Pipelines](MS_CICDPipeline) が担う。

## CIサービス

- [CIツール](#ciツール)のサービス版
- Travis CI, Circle CI, AppVeyor などが有名。

### AppVeyor

Windowsをサポートした貴重な CI 環境

### Travis CI

かなり有名で言うまでもない。

### Circle CI

Travis CI に次いで有名な CI サービス。

### Visual Studio App Center

スマホ用らしい。（[Visual Studio App Center](MS_VisualStudioAppCenter)）

> **補足（最新化）**: 本ページ執筆後、CI サービスの勢力図は大きく変わっている。
> - **GitHub Actions**（2019年GA）が事実上のデファクトになり、パブリック リポジトリでは無償で利用できる。
> - Travis CI は 2020年に OSS 向け無償枠を実質廃止し、利用が大きく減った。
> - Visual Studio App Center は 2025年3月にサービス終了。
> - Windows ビルドも GitHub Actions / Azure Pipelines の Windows ランナーで賄えるため、
>   AppVeyor を選ぶ動機は薄れている。

### 比較

- [無料で使える CI サービス 8 個まとめ - 永遠に未完成](https://thinca.hatenablog.com/entry/20150112/1421054945)
- [ブログズミ: 無料で使える CI サービス比較](https://srz-zumix.blogspot.com/2016/01/ci.html)
- [Travis CI vs CircleCI vs Appveyor 2018 Comparison | StackShare](https://stackshare.io/stackups/appveyor-vs-circleci-vs-travis-ci)

### 参考

#### AppVeyor

- [How to use AppVeyor (AppVeyorの使い方)](https://qiita.com/takahashim/items/1851b6c3e05bb140bb09)

#### Travis CI

- [GitHub と Travis CI で .NET Core の継続的インテグレーションを行う | へっぽこプログラマーの備忘録](http://kuttsun.blogspot.com/2017/11/github-travisci-net-core.html)

#### CircleCI

- [CircleCI カテゴリーの記事一覧 - しばやん雑記](https://blog.shibayan.jp/archive/category/CircleCI)
- [【CircleCI】ASP.NET Core 2.0, xUnit を使用したテスト - 小さいことの積み重ね](http://soglhf.hatenablog.com/entry/2018/04/15/171651)

## 考察

### 起源

#### サービス界隈

- スクリプト言語で開発されたサービスを、
- デイリーでエンハンスしていく。

と言った環境の中で発生した。

#### SI界隈

[コレ](#サービス界隈)がSI界隈にも輸出されたがミスマッチも多かった。

- デイリーでエンハンス → 開発して納品
- スクリプト言語 → 強い静的型付け言語

### フィッティング

SI界隈へのフィッティング案

#### スモールスタート

以下からスモールスタート

- [ビルド](MS_Build)・システムのエンハンス
  - [事例を見ると案外、複雑](https://opentouryo.osscons.jp/index.php?%E3%83%93%E3%83%AB%E3%83%89%E3%83%BB%E3%82%B7%E3%82%B9%E3%83%86%E3%83%A0%E3%81%AE%E3%82%A8%E3%83%B3%E3%83%8F%E3%83%B3%E3%82%B9)、且つ、手付かず。
  - テスト・フェーズでの効率低下の原因となっている。
- テストは
  - 疎通（レグレッション）から始めて、
  - 必要に応じてテストコードを追加する。

#### ハードル

- ビルド・システム
  - ローカル環境のビルド・システム
  - サーバ環境のビルド・システム
- テストは
  - DB初期化
  - UIテスト自動化
    - データ投入の自動化
    - 複数画面に渡ったシナリオ・レベルの自動化

#### 注意点

- [CIサービス](#ciサービス)や Open PaaS ではなくローカルやオンプレも考慮。
  - Windows上でJava書いているエンジニアもまだ多い。
  - Windows環境は、SI担当が弄り易い。
  - 今後のLinuxシフトの中で WSL（Windows Subsystem for Linux: [Windows Subsystem for Linux](MS_WSL)）が使えそう。
  - WSL から、（オンプレ）コンテナへ繋げるとよさそう。

  > ※ 参考：WSL上での.NET Core開発（`MS_DotNetCoreOnWSL.md`）
- 飛ぶべきハードルは、先ずローカル。\
  ローカルが出来上がってからがCI。\
  https://twitter.com/openhishopjpo/status/1196189967233347584

## 参考

[CIツール](#ciツール)、[CIサービス](#ciサービス) の参考

- [継続的インテグレーション - Wikipedia](https://ja.wikipedia.org/wiki/%E7%B6%99%E7%B6%9A%E7%9A%84%E3%82%A4%E3%83%B3%E3%83%86%E3%82%B0%E3%83%AC%E3%83%BC%E3%82%B7%E3%83%A7%E3%83%B3)
  - 主にプログラマーのアプリケーション作成時の品質改善や納期の短縮のための習慣。
  - エクストリーム・プログラミング (XP) のプラクティスの一つで、\
    狭義にはビルドやテスト、インスペクションなどを継続的に実行していくこと。
- [継続的インテグレーションアンチパターン | Ryuzee.com](https://www.ryuzee.com/contents/blog/4490)

### Continuous

- [CI/CD](MS_CICD), [CD](MS_CD)
- [CI/CD パイプライン](MS_CICDPipeline)

### [テスト](MS_Testing)

- [テスト自動化](MS_TestAutomation)
- [テスティング・フレームワーク](MS_TestingFrameworks)

---

Tags: テスト, デバッグ, .NET開発, ツール類, CI
