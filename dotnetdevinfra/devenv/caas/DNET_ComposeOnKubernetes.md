# Compose on Kubernetes

- 戻る（[Kubernetes](DNET_Kubernetes)）
  - [Dockerコンポーズ](DNET_DockerCompose)
  - Compose on Kubernetes
  - [Kompose](DNET_Kompose)
  - [Helm Charts](DNET_HelmCharts)
  - [Rancher Charts](DNET_RancherCharts)

## 概要

- Compose on Kubernetesは、

  > 「docker-compose.yml を [K8s](DNET_Kubernetes) API に変換して[K8s](DNET_Kubernetes)上にリソースを展開」

  と言う処理を自動化してくれるものらしい。

  - Docker社がオフィシャルに開発しているツール

  - docker stackコマンドを使用する。

  - コンポーズ・ファイル（[Dockerコンポーズ](DNET_DockerCompose)の該当節を参照）で [K8s](DNET_Kubernetes)クラスタにデプロイ。

  - [Dockerコンポーズ](DNET_DockerCompose)でコンテナを動かしていて、\
    これから[K8s](DNET_Kubernetes)に移行予定の人におすすめ。

  - 元々は Docker Swarm（[Docker](DNET_Docker)の該当節を参照）上に\
    [Compose 構成](DNET_DockerCompose)を展開するためのコマンド。\
    [K8s](DNET_Kubernetes)がデファクトになり、[K8s](DNET_Kubernetes)にも展開できるようになった。

- [Docker](DNET_Docker)のフロントエンドが動作する、開発環境用。

- ステージング－プロダクション環境用に[Kompose](DNET_Kompose)がある。

## 詳細

- [K8s](DNET_Kubernetes)マニフェストを使用する場合、[Dockerコンポーズ](DNET_DockerCompose)の5倍もの量の設定が必要。
- [Dockerコンポーズ](DNET_DockerCompose)はAPIではないが、開発者の生産性に特化した高レベルなツール

### 準備

[K8s](DNET_Kubernetes)クラスタに対して、[Dockerコンポーズ](DNET_DockerCompose)用の[K8s](DNET_Kubernetes)コントローラを導入する。

- 手元に使える[K8s](DNET_Kubernetes)がなければ Docker Desktop（[Kubernetes](DNET_Kubernetes)の該当節を参照）を使う。
  - Docker Desktopは[K8s](DNET_Kubernetes)と[Dockerコンポーズ](DNET_DockerCompose)コントローラを内蔵
  - 設定でチェックボックスをチェックするだけでそれらを有効にできる。

- [K8s](DNET_Kubernetes)クラスタにコントローラを手動でインストールする
  - GitHub - docker/compose-on-kubernetes:\
    Deploy applications described in Compose onto Kubernetes clusters\
    https://github.com/docker/compose-on-kubernetes

### コンポーズ・ファイルの作成

[Dockerコンポーズ](DNET_DockerCompose)の該当節を参照。

### K8sクラスタにデプロイ

#### 開始

次にDockerクライアントを使用し、\
コントローラを実行している[K8s](DNET_Kubernetes)クラスタにデプロイして、開始。

```
docker stack deploy STACK_NAME --compose-file docker-compose.yml
```

#### 停止

停止する時は以下。

```
docker stack rm STACK_NAME
```

#### ビルドはされない。

- 以下のように、ビルドは無視される。

  ```
  service "XXXX": build is ignored
  ```

- 従って、ビルドが含まれる場合は一度、\
  Dockerコンポーズを起動（[Dockerコンポーズ](DNET_DockerCompose)の該当節を参照）しておく。

  ```
  >docker-compose up -d
  ```

### Stackというリソース

- [Dockerコンポーズ](DNET_DockerCompose)用の[K8s](DNET_Kubernetes)コントローラは、
  - Stackというリソースを[K8s](DNET_Kubernetes) APIに導入。
  - 今やStackはネイティブのKubernetesオブジェクト

- アプリケーションを構築する際、
  - すべての問い合わせと管理を、同じ抽象化レベルで行うことが可能。
  - その他のKubernetesツールを同時に使用して作業することも可能

  ```
  $ kubectl get stack
  NAME      STATUS      PUBLISHED PORTS   PODS     AGE
  XXXXX     Running     33000             5/5      4m
  ```

### 試行した際の手順

Docker Desktop for Windows - マイクロソフト系技術情報 Wiki > 動確 > K8s\
（[Docker Desktop for Windows](MS_DockerDesktopForWindows)の該当節を参照）

## 参考

- Docker Composeなどの便利なツールでKubernetesをわかりやすくしよう\
  #docker #kubernetes #k8s - クリエーションライン株式会社\
  https://www.creationline.com/lab/25164

- Compose on Kubrenetes を使ってみる - 主夫ときどきプログラマ\
  https://masayuki14.hatenablog.com/entry/2019/04/19/Compose_on_Kubenetes_%E3%82%92%E4%BD%BF%E3%81%A3%E3%81%A6%E3%81%BF%E3%82%8B

> **移行メモ**
>
> - 「マニュフェスト」は「マニフェスト」の誤記のため修正した。
> - 本文が無かった見出し「コンポーズ・ファイルの作成」に、
>   参照先（[Dockerコンポーズ](DNET_DockerCompose)）へのポインタを補った。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの
>   [Docker Desktop for Windows](MS_DockerDesktopForWindows) に張り替えた。
> - Compose on Kubernetes は 2022 年頃に開発が終了しており、
>   現在の Docker Desktop には同梱されていない点に留意。

---

Tags: 移行, Compose on Kubernetes, Kubernetes, Docker Compose, docker stack, コンテナ
