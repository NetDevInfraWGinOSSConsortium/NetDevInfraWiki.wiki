# Dockerレジストリ

- 戻る（[Docker](DNET_Docker)）
  - [Dockerコマンド](DNET_DockerCommand)
  - [Dockerファイル](DNET_Dockerfile)
  - Dockerレジストリ
  - [Dockerコンポーズ](DNET_DockerCompose)

## 概要

コンテナ・イメージを登録する「コンテナ・レジストリ」で、\
Dockerを使用して作成したDockerイメージ（[Docker](DNET_Docker)の該当節を参照）を公開するサービス。

## 詳細

### 種類

#### Docker Hub

[Docker Hub](DNET_DockerHub)

- 「[Docker](DNET_Docker)」向けに、作成したDockerイメージ（[Docker](DNET_Docker)の該当節を参照）を公開するサービス

- https://hub.docker.com/
  - Docker社が営利目的で開発・運営しているサービス。
  - 「[Docker for Windows](MS_DockerForWindows)」向けの、Windowsコンテナも公開される。

#### Docker Trusted Registry

- オンプレでDockerレジストリを構築するためのDockerイメージ（[Docker](DNET_Docker)の該当節を参照）

- https://hub.docker.com/_/registry
  - Docker RegistryというDocker公式のリポジトリ実装
  - v1系の方が古くREADMEではv2系が推奨

  > ※ 厳密には、上記の公式イメージ `registry` は OSS の「Docker Registry（distribution）」で、\
  >   「Docker Trusted Registry（DTR）」は、これに認証・権限管理・UI などを加えた\
  >   Docker Enterprise の商用製品（現 Mirantis Secure Registry）を指す。

- 参考
  - Dockerプライベートリポジトリ(Docker Registry)構築レシピ ｜ Developers.IO\
    https://dev.classmethod.jp/cloud/docker-registry-recipes/

#### GKE, AKS, EKSのレジストリ

各種「[K8s](DNET_Kubernetes)」サービスがもつレジストリ。

- GKE : Google Container Registry
- AKS : Azure Container Registry
- EKS : Amazon Elastic Container Registry

※ 上記を使用する際に利用することになる。

### ユースケース

#### K8sへのデプロイ

[K8s](DNET_Kubernetes)、XKE / XKSにデプロイする場合、Dockerレジストリを使用する。

#### コンテナのチェーン

[コンテナのチェーン](MS_ContainerChain)の該当節を参照。\
SIの、UT / CT / TT / ST環境など、分離環境の構築のために利用する。

> **移行メモ**
>
> - 「Docker Trusted Registry」の節が、実際には OSS の公式イメージ `registry` を
>   指していたため、名称の関係を補足として追記した（本文の主張は変えていない）。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [Docker for Windows](MS_DockerForWindows) /
>   [コンテナのチェーン](MS_ContainerChain) に張り替えた。

---

Tags: 移行, Docker, Dockerレジストリ, コンテナ・レジストリ, Docker Hub, Kubernetes
