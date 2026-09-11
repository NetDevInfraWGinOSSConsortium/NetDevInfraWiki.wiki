# Github - CI / CD関連

- [戻る](DNET_GithubUsage)

## 概要

[GitLab ＋ CI/CD](MS_GitLab)などで盛り上がっている界隈ありますよね。

## 詳細

### 構成要素

#### GitHub Actions

[GitHub Actions](MS_GitHubActions)

#### Docker Hub

[Docker Hub](DNET_DockerHub)

### 上手く行かない理由

[GitHub（クローン系）のCI/CD関連](MS_GitLab)が、\
なかなか、上手く行かない理由を幾つかメモしておく。

#### Windowsでビルドしている。

SaaS系ではLinux上でビルドされる。

#### ビルド・プロセスが複雑

Gitクローンして

ビルド・バッチ１つ。

だけでは終わらない。

#### image化の前にconfigが必要

[Dockerコンポーズ](DNET_DockerCompose)に指定する環境変数で全て解決できないケース

- XMLやJSONのセクションなどの複雑なconfig

- npmビルドする前のJavaScriptファイルに設定が必要になるケース

> **移行メモ**
>
> - 元 Wiki では見出しそのものが他ページへのリンクになっていたが、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しはプレーン・テキストとし、リンクは直下の本文に置いた。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [GitHub Actions](MS_GitHubActions) /
>   [GitLab](MS_GitLab) に張り替えた。

---

Tags: 移行, GitHub, CI/CD, GitHub Actions, Docker Hub, Dockerコンポーズ, ビルド
