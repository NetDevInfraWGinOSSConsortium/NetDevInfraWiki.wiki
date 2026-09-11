# Kompose

- 戻る（[Kubernetes](DNET_Kubernetes)）
  - [Dockerコンポーズ](DNET_DockerCompose)
  - [Compose on Kubernetes](DNET_ComposeOnKubernetes)
  - Kompose
  - [Helm Charts](DNET_HelmCharts)
  - [Rancher Charts](DNET_RancherCharts)

## 概要

- 似たようなものに [Compose on Kubernetes](DNET_ComposeOnKubernetes) というモノもある。

  - [Compose on Kubernetes](DNET_ComposeOnKubernetes)はdocker側で作られていて、

  - Komposeは[K8s](DNET_Kubernetes)側で作られている。\
    故に、コチラは、[K8s](DNET_Kubernetes)のステージング－プロダクション環境用と言える。

- しかしながら、

  > 「新規では、[K8s](DNET_Kubernetes)のマニフェストを書いた方が良い。」

  という見解もあり、所詮は、移行ツール。\
  的に捉えておいた方が良いかも知れない。

- [Node-RED](DNET_NodeRED)のデプロイで volumes（[Dockerコンポーズ](DNET_DockerCompose)の該当節を参照）辺りが\
  上手くできなかったので、実際に使ってみた。

## 詳細

### インストール

- Windowsの場合、WSLを利用する。

- 以下のようにインストールするらしい（詳しくは[Releaseページ](#github)を参照）

  ```
  curl -L https://github.com/kubernetes/kompose/releases/download/v1.22.0/kompose-linux-amd64 -o kompose
  chmod +x kompose
  sudo mv ./kompose /usr/local/bin/kompose
  ```

### コマンド

#### kompose convert

- V1、V2、及び V3 の、コンポーズ・ファイル（[Dockerコンポーズ](DNET_DockerCompose)の該当節を参照）の\
  [K8s](DNET_Kubernetes)および [OpenShift](DNET_OpenShift)オブジェクトへの変換をサポート。

- WSL上で使うときは、以下の様な感じで使う。

  ```
  $ kompose -f /mnt/c/.../docker-compose.yaml convert
  $ dir
  xxx-deployment.yaml  xxx-service.yaml xxx-claim0-persistentvolumeclaim.yaml
  $ mv xxx-deployment.yaml /mnt/c/.../
  $ mv xxx-service.yaml /mnt/c/.../
  $ mv xxx-claim0-persistentvolumeclaim.yaml /mnt/c/.../
  ```

  ※ kind毎、別々のfileに出力される。

#### kompose up

[Dockerコンポーズ](DNET_DockerCompose)アプリケーションを「kompose up」経由で\
[K8s](DNET_Kubernetes)および [OpenShift](DNET_OpenShift)にデプロイする簡単な方法をサポートする。

#### kompose down

[Dockerコンポーズ](DNET_DockerCompose)アプリケーションを「kompose down」経由で削除。\
他のリソースを削除する必要がある場合は「kubectl」コマンドを使用。

## 参考

- hawksnowlog: kompose を使って kubernetes 上で docker-compose してみる\
  https://hawksnowlog.blogspot.com/2018/03/kubernetes-with-kompose.html

- docker-composeのymlをkubernetes向けに変換するKompose使ってみた | 7me\
  https://7me.nobiki.com/2018/03/01/docker-compose-yml-convert-kubernetes-Kompose/

### kompose.io

- Kubernetes + Compose = Kompose\
  https://kompose.io/
- Translate a Docker Compose File to Kubernetes Resources | Kubernetes\
  https://kubernetes.io/docs/tasks/configure-pod-container/translate-compose-kubernetes/

### GitHub

- GitHub - kubernetes/kompose:\
  Go from Docker Compose to Kubernetes\
  https://github.com/kubernetes/kompose
  - Releases\
    https://github.com/kubernetes/kompose/releases/

### Qiita

- Helmを触ってみようと思ったらそこまでたどり着かなかった\
  https://qiita.com/s-shirayama/items/1d1e1ef639f129162ba3
- Docker ComposeからMinikube + Komposeに移行してみよう\
  https://qiita.com/progrhyme/items/116948c9fef37f3e995b

> **移行メモ**
>
> - 誤記を修正した。「インストールするらいし」→「らしい」、
>   「マニフェストを書た方が良い」→「書いた方が良い」。
> - WSL 上のコマンド例のパスが `mnt/c/...`（先頭の `/` 欠落）だったため
>   `/mnt/c/...` に修正した。
> - 参考の見出し「kx.io」は、記載されている URL（https://kompose.io/ ）と
>   合わないため「kompose.io」とした。

---

Tags: 移行, Kompose, Kubernetes, Docker Compose, コンテナ, マニフェスト変換
