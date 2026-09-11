# Docker Hub

- 戻る
  - [Dockerレジストリ](DNET_DockerRegistry)
  - [Github - CI / CD関連](DNET_GithubCICD)
  - [パッケージ管理システム](DNET_PackageManagementSystem)

## 概要

- Dockerのコンテナ・レジストリの内、最も一般的なもの。

- Docker Hubは既定で使っている状態なので、ココでは、\
  主にDockerイメージ（[Docker](DNET_Docker)の該当節を参照）を登録する方法について言及する。

## 詳細

### 基本的な使い方

#### 単体使い

- Docker Hubは、[Dockerレジストリ](DNET_DockerRegistry)のうちの、\
  [Docker](DNET_Docker)社による公開のコンテナ・レジストリ。

- 他にも、ACR（Azure Container Registry）などがある。

- [コチラ](MS_AKS)でやったように「docker push コマンド（[Dockerコマンド](DNET_DockerCommand)の該当節を参照）」で\
  Dockerイメージ（[Docker](DNET_Docker)の該当節を参照）を登録できる。

#### GitHub連携

- ソレだけではなく、[GitHub](DNET_GitHub)のリポジトリにDockerfile（[Docker](DNET_Docker)の該当節を参照）を登録して

- Docker Hubと連携させることで、Dockerイメージの\
  登録・更新を自動化（Automated Build）できる。

  - GitHubにDockerfileを公開
  - Docker Hubにアカウント間のリンクを設定
  - GitHub上のDockerfileを選択してビルド
  - Docker Hubリポジトリにイメージが追加される。

### パブリックとプライベート

#### パブリック

既定で利用可能（登録にはサインアップが必要）。

#### プライベート

Docker Hub プランをアップグレードすると利用可能。

### 個人と組織

何れも、名前空間として使用できる模様。

#### 個人

```
docker push <hub-user>/<repo-name>:<tag-name>
```

#### 組織

```
docker push <organization>/<repo-name>:<tag-name>
```

### 管理

管理画面で管理が可能。

#### パブリック ⇔ プライベート

変更可能。

#### イメージ＆リポジトリの削除

- 他のパッケージ・マネージャと異なり、削除ができる。
  - タグの削除は[Tags]の [Action] → [Delete] からできるらしい。
  - リポジトリ自体の削除はDocker Registryでもイレギュラーらしいのだが、\
    Docker Hubでは、WebのGUIに[Settings]に[Delete Repository]がある。

- 参考
  - [【docker】DockerHubリポジトリのコンテナイメージの削除 - 自由気ままに書いちゃおう](https://www.guri2o1667.work/entry/2020/11/03/%E3%80%90docker%E3%80%91DockerHub%E3%83%AA%E3%83%9D%E3%82%B8%E3%83%88%E3%83%AA%E3%81%AE%E3%82%B3%E3%83%B3%E3%83%86%E3%83%8A%E3%82%A4%E3%83%A1%E3%83%BC%E3%82%B8%E3%81%AE%E5%89%8A%E9%99%A4)
  - repository - How to delete a repo from Docker Hub - Stack Overflow\
    https://stackoverflow.com/questions/63833569/how-to-delete-a-repo-from-docker-hub

## 参考

- Docker Hub\
  https://hub.docker.com/

### Qiita

- DockerImageをDockerHubに登録する方法\
  https://qiita.com/kon_yu/items/7c40f4dfbd1cce006ce7

- DockerhubにDockerイメージを登録してみた\
  https://qiita.com/ksugawara61/items/e98edc767c79fd2856e1

- Docker Hub の新しいコンテナ・イメージ保管ポリシー（参考訳）\
  https://qiita.com/zembutsu/items/e92a2e2f46b147e5a206

### Publickey

- Docker Hubに保存したコンテナイメージ、\
  無料プランでは6カ月間使われないと削除へ\
  https://www.publickey1.jp/blog/20/docker_hub6.html

- Docker Hub、6カ月使われていないコンテナイメージの\
  削除計画を保留に。従量課金ベースの料金プランを検討へ\
  https://www.publickey1.jp/blog/20/docker_hub6_1.html

- Docker Hubの無料プランにおける利用制限、\
  オープンソースのプロジェクトは適用外にするとDocker社が発表\
  https://www.publickey1.jp/blog/20/docker_hubdocker.html

- 「GitHub Container Registry」\
  パブリックベータとしてサービス開始。\
  無料でコンテナのパブリックイメージ公開可能\
  https://www.publickey1.jp/blog/20/github_container_registry.html

- AWSがDocker Hubの代替サービスを発表予告。\
  パブリックにコンテナイメージを公開可能で\
  50GBまで無料、AWSからなら何度でもプルし放題に\
  https://www.publickey1.jp/blog/20/awsdocker_hub50gbaws.html

> **移行メモ**
>
> - 「単体使い」の冒頭が「Docker Hubは、Dockerレジストリのうちの、」と
>   「Docker社による公開のコンテナ・レジストリ。」の 2 つの箇条書きに
>   分断されていたため、1 文にまとめた。また、末尾が「登録できるが、」で
>   途切れていたため「登録できる。」とした。
> - 「管理」配下にあった見出し「...」（本文なし）は除去した。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [AKS](MS_AKS) に張り替えた。

---

Tags: 移行, Docker Hub, Dockerレジストリ, コンテナ・レジストリ, Automated Build, GitHub
