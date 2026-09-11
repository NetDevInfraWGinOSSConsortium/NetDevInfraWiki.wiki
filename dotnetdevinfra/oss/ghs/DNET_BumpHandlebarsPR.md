# 'Bump handlebars from X to Y in Z' と言う PR

- 戻る
  - [GitHub Dependabot](DNET_GitHubDependabot)
  - [Github - Pull Request関連](DNET_GithubPullRequest)

## 概要

- [Dependabot](DNET_GitHubDependabot)による脆弱性の修正が含まれる Pull Request。
- 例 : https://github.com/OpenTouryoProject/FrontendTemplates/pulls

## 詳細

### タイトル

- 脆弱性があると、[Dependabot](DNET_GitHubDependabot) から、

  > 'Bump handlebars from X to Y in Z'
  >
  > と言う Pull Request が送られてくる。

  - X : 現バージョン番号
  - Y : 新バージョン番号
  - Z : 対象フォルダ パス

### 対象

DefaultのBranchに送られてくる模様。

### 内容

[Dependabot](DNET_GitHubDependabot)なので、基本は、依存関係管理ファイルの修正。

### 対応

#### マージする

- 単純にマージして良いのか？と言う話。

- 脆弱性の多くは、[npm](DNET_npm)系で、
  - 手動操作も npm audit fix（[npmのコマンド](DNET_NpmCommands)の該当節を参照）してるだけなら、
  - マージしても問題はないが、
  - ビルドとテストは必要と考える。

#### マージしない

- 放置すると、[Dependabot](DNET_GitHubDependabot)により、Branchが追加されていく。
- Pull RequestをCloseしたり、BranchをDeleteしたりすると、
  - [Dependabot](DNET_GitHubDependabot)は、「このリソースについてはお知らせしません。」と言ってくる。
  - その後、BranchをRestoreして、Pull RequestをReOpenすると、[Dependabot](DNET_GitHubDependabot)により、
    - Branchが、最新に更新される。
    - 若しくは、別途、修正がされていると、\
      一時的に、Conflictの状態になるが、その後、\
      Pull RequestがClose、BranchがDeleteされる。

> **移行メモ**
>
> - 「Brunch」（複数箇所）は「Branch」の誤記のため修正した。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, GitHub, Dependabot, Pull Request, 脆弱性, npm, handlebars, npm audit fix
