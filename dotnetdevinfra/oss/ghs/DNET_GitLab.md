# GitLab

- 戻る（[Git](DNET_Git)）
  - GitLab
  - [GitHub](DNET_GitHub)
  - [GitBucket](DNET_GitBucket)

## 概要

- GitHubクローンのGitホスティング・サービス
- GitLabはオンプレ構築も可能。
- 「[GitLab CI/CD](#gitlab-cicd)」という[CI/CD](MS_CICD)機能も付属している。

## 特徴

- 著名な企業や団体が利用している。
- Rubyで記述されているが、一部は後にGoで再記述された。

### GitLab CI/CD

説明を見ていると、GitLab CI/CDは、\
GitLabとGitLab Runnerから構成されるらしい。

- 参考
  - Qiita
    - GitLab CIを使って仕事で楽をする\
      https://qiita.com/t-kono/items/2e389a86e14176ad5822
    - GitLab CIでテスト・ビルド・デプロイを自動化する\
      https://qiita.com/bremen/items/f47f383b9931a840a25c

### GitLab CEとGitLab EE

#### GitLab CE

- GitLab CE: Community Edition

#### GitLab EE

- GitLab EE: Enterprise Edition
- 2014年2月以降、プロプライエタリライセンスとし、
- CEバージョンには搭載しない機能で構成される。

## トピック

### 認証系でハマる

#### 資格情報が古い

社内のパスワードローテーションとディレクトリ同期の組み合わせで発生\
（[TortoiseGit](DNET_TortoiseGit)の該当節を参照）

#### Tokenを使う。

- [GitLab EE](#gitlab-ee)では、Tokenを使用することがある。
- Create personal access tokenから作成して、CLIからクレデンシャルとして入力

- 参考
  - 【GitLab】アクセストークン（Access Token）の発行手順 | カピ通信\
    https://capibara1969.com/55/

## 参考

- GitLab - Wikipedia\
  https://ja.wikipedia.org/wiki/GitLab

- The only single product for the complete DevOps lifecycle - GitLab | GitLab\
  https://about.gitlab.com/

> **移行メモ**
>
> - 元 Wiki の「戻る」の並びで GitLab が HTML 実体参照（`&#71;itLab`）で
>   書かれていたが、PukiWiki のページ内リンク自動生成を避けるための記法と
>   思われるため、通常の文字列に戻した。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [CI/CD](MS_CICD) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, GitLab, Gitホスティング, CI/CD, GitLab Runner, GitLab CE, GitLab EE, アクセストークン
