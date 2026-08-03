# CI/CD パイプライン

- [TOP](MS_FrontPage) > [テスト](MS_Testing) > [CI/CD](MS_CICD)
  - [CI](MS_CI)
  - [CD](MS_CD)
  - CI/CD パイプライン
  - [コンテナのチェーン](MS_ContainerChain)

## 概要

[CI/CD](MS_CICD)で行われる処理を論理的に纏めて、

- それらを順番に実行する機能。
- その機能を構成するツール。

## 詳細

以下の様なツールがある。

### CIツール・サービス同梱機能

以下のような機能が存在する。（[CI](MS_CI)）

- Travis CI — Build Stages
- CircleCI — ワークフロー
- GitLab CI — CI/CD Pipeline（GitLab: `MS_GitLab.md`）
- Jenkins — Pipeline（`MS_Jenkins.md`）
- [GitHub Actions](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?GitHub%20Actions)

### クラウド機能

#### Azure Pipelines

Azure の機能として提供される、[CI/CD](MS_CICD) パイプライン。

## 参考

- [モダンなCI/CDでは欠かせないワークフローを使った高度なビルド管理：CodeZine](https://codezine.jp/article/detail/11306)

### [コンテナのチェーン](MS_ContainerChain)

### Azure Pipelines

- [Azure Pipelines documentation | Microsoft Learn](https://learn.microsoft.com/ja-jp/azure/devops/pipelines/)

#### Qiita

- [azure pipeline を使った CI がとても使いやすかった](https://qiita.com/yamuuuuuun/items/8ceaae59bea3837c57e1)
- [1rep - 3分でできるAzure DevOps Azure Pipelines編](https://qiita.com/MarcyMarcy/items/c48b6ad5570a4c883c7f)

#### しばやん雑記

- [Azure Pipelines を使って Web App for Containers (Windows) への自動デプロイを行う](https://blog.shibayan.jp/entry/20190424/1556032756)
- [Azure Pipelines で NuGet パッケージのデプロイを自動化](https://blog.shibayan.jp/entry/20190629/1561793614)
- [ASP.NET Core アプリケーションにも Azure Pipelines でバージョンを付ける](https://blog.shibayan.jp/entry/20190630/1561901742)
- [Azure Storage と Azure Pipelines で静的サイトのホスティングとデプロイ自動化を行う](https://blog.shibayan.jp/entry/20190716/1563267264)
- [Azure Pipelines での Multi-stage pipelines の利用と既存パイプラインの移行](https://blog.shibayan.jp/entry/20190719/1563525611)
- [Azure Pipelines の Pipeline Caching (Preview) を試してみた](https://blog.shibayan.jp/entry/20190720/1563583475)
- [AppVeyor を捨てて Azure Pipelines に全て移行した話](https://blog.shibayan.jp/entry/20190728/1564300561)
- [Node.js アプリを Azure App Service へ最適な形でデプロイする](https://blog.shibayan.jp/entry/20190807/1565161017)
- [Azure Pipelines でよく使う YAML のチートシートを作った](https://blog.shibayan.jp/entry/20190808/1565267180)
- [Templates を使って Azure Pipelines から複数 App Service へのデプロイを効率化する](https://blog.shibayan.jp/entry/20190819/1566154600)
- [Azure Pipelines を使った Azure Web Apps / Azure Functions (Linux) へのデプロイを試した](https://blog.shibayan.jp/entry/20190901/1567324979)

### GitHub Actions

- [GitHubがCI／CDサービスを標準サポートへ | TechCrunch Japan](https://jp.techcrunch.com/2019/08/09/2019-08-08-github-actions-is-now-a-ci-cd-service/)
- [GitHub、フルセットのCI/CDに対応した「GitHub Actions」新版を11月にリリース - クラウド Watch](https://cloud.watch.impress.co.jp/docs/news/1205405.html)

> **補足（最新化）**: 本ページの GitHub Actions 関連の記事は、いずれも 2019年のリリース直前・直後のもの。
> その後 GitHub Actions は GA を経てデファクトの CI/CD となり、
> 記法（`workflow_dispatch`、再利用可能ワークフロー、OIDC による
> クラウドへのキーレス認証など）も大きく拡張されている。
> 現行の仕様は公式ドキュメントを参照のこと。
> - [GitHub Actions のドキュメント](https://docs.github.com/ja/actions)

#### GitHub

- [Actions | GitHub](https://github.com/features/actions)
- [GitHub ActionsにCI/CD機能を搭載〜パブリックリポジトリでは無料で利用可能 - The GitHub Blog](https://github.blog/jp/2019-08-21-github-actions-now-supports-ci-cd/)

#### Qiita

- [「Github Actions」の検索結果](https://qiita.com/search?q=Github+Actions)
- [GitHub Actionsセミナーメモ](https://qiita.com/yrockfield/items/d57fd2f6d6ee0a7d0501)
- [Github Actionsが使えるようになったので使ってみる](https://qiita.com/1915keke/items/8b18097d2981e88eca93)

#### その他

- [新 GitHub Actions 入門 - 生産性向上ブログ](https://www.kaizenprogrammer.com/entry/2019/08/18/205010)
- [GitHub Actions(v2)ファーストインプレッション - Hack Your Design!](https://blog.toshimaru.net/github-actions-first-impression/)
- [GitHub Actions (beta) が使えるようになったので調査した - はやくプログラムになりたい](https://rhysd.hatenablog.com/entry/2018/12/10/201302)
- [GitHubの新機能「GitHub Actions」でワークフローを自動化しよう：CodeZine](https://codezine.jp/article/detail/11450)
- [GitHub ActionsがCI/CDをビルトインサポート、具体的にはどうなっているか - ＠IT](https://www.atmarkit.co.jp/ait/articles/1908/21/news030.html)

### OSSコンソーシアム

- [GitHub Actionsの導入を考えてみた（...が、...）。](https://www.osscons.jp/jox8w22xj-537/#_537)

---

Tags: テスト, デバッグ, .NET開発, ツール類, CI
