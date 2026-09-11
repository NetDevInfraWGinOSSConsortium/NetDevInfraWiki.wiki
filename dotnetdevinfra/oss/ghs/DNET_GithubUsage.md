# Githubの使い方

- 戻る（[GitHub](DNET_GitHub)）

## 概要

GitHubを使用しているプロジェクトにおける運用の中で気が付いたこと。

## 初歩

### Gitについて理解が必要。

[Git](DNET_Git)

- [Gitの基本](DNET_GitBasics)
- [Gitコマンド](DNET_GitCommands)
- インストール（[Git](DNET_Git)の該当節を参照）

### 機能

#### 基本機能（初歩）

OSSホスティング・サービスの基本機能（[OSSホスティング・サービス](MS_OSSHostingService)の該当節を参照）

#### 固有機能

- セキュリティ・チェック\
  [Security関連](#security関連)

- CI / CD関連機能\
  [CI / CD関連](#ci--cd関連)

### 採用するフロー

[Github - フロー関連](DNET_GithubFlow)

- GitHub Flow（[Github - フロー関連](DNET_GithubFlow)の該当節を参照）
- git-flow（[Github - フロー関連](DNET_GithubFlow)の該当節を参照）

### 各種ユースケース

[Github - ユースケース](DNET_GithubUseCases)

## 詳細

### 基本機能（詳細）

- [Github - Pull Request関連](DNET_GithubPullRequest)
- [Github - Issue、Label、Milestone関連](DNET_GithubIssueLabelMilestone)
- [Github - Markdown関連](DNET_GithubMarkdown)

### 運営・運用 関連

#### branchの設定をする。

- /settings/branchesから、削除を不可能にしたり、\
  マージの際のレビューを必須にしたりできる。\
  https://github.com/OpenTouryoProject/OpenTouryo/settings/branches

#### バックアップする。

- GitHub の Backupを作成するBATファイル\
  https://gist.github.com/daisukenishino2/2b88205eb5c49feeb695a09aee0c62c6

### CI / CD関連

[Github - CI / CD関連](DNET_GithubCICD)

- [GitHub Actions](MS_GitHubActions)
- [Docker Hub](DNET_DockerHub)

### Security関連

[Github - Security関連](DNET_GithubSecurity)

- [GitHub Code Scanning (CodeQL)](DNET_GitHubCodeScanning)
- [GitHub Dependabot](DNET_GitHubDependabot)

### AIサポート

- [GitHub Copilot](MS_GitHubCopilot)

## 参考

- GitHub
  - https://github.com/
  - https://github.co.jp/

- GitHub - Wikipedia\
  https://ja.wikipedia.org/wiki/GitHub

- サポートエンジニアが解説するGitHub\
  連載一覧：CodeZine（コードジン）\
  https://codezine.jp/article/corner/752

### GitHub 資格

[GitHub 資格](MS_GitHubCertification)

### OSSコンソーシアム

- [OSSホスティング・サービス - マイクロソフト系技術情報 Wiki](MS_OSSHostingService)

- 在宅に適した分散型バージョン管理システム、Git(GitHub)の利用方法\
  （[VM起動後の開発環境のセットアップ（Windows）](DNET_DevEnvSetupWindows)の該当節を参照）

> **移行メモ**
>
> - 元 Wiki では見出しそのものが他ページへのリンクになっていたが、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しはプレーン・テキストとし、リンクは直下の本文（箇条書き）に置いた。
> - 同名の見出し（「基本機能」）が複数あり GitHub Wiki でアンカが衝突するため、
>   括弧で文脈を補って一意にした。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [GitHub Actions](MS_GitHubActions) /
>   [GitHub Copilot](MS_GitHubCopilot) / [GitHub 資格](MS_GitHubCertification) /
>   [OSSホスティング・サービス](MS_OSSHostingService) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, GitHub, 運用, ブランチ保護, CI/CD, Security, GitHub Copilot, OSSホスティング
