# Dockerファイル

- 戻る（[Docker](DNET_Docker)）
  - [Dockerコマンド](DNET_DockerCommand)
  - Dockerファイル
  - [Dockerレジストリ](DNET_DockerRegistry)
  - [Dockerコンポーズ](DNET_DockerCompose)

## 概要

Dockerイメージ（[Docker](DNET_Docker)の該当節を参照）を作成するために、\
Docker Build（[Docker](DNET_Docker)の該当節を参照）コマンドに指定するファイル

## 詳細

基本構文

```
# コメント
｛命令｝ ｛引数｝
```

### 命令

#### 命令の一覧

| # | 命令 | 説明 |
| --- | --- | --- |
| 1 | FROM | 以降の命令で使う ベース・イメージ を指定する。<br>１行めを FROM 命令で指定する必要がある。 |
| 2 | MAINTAINER | 生成するイメージの Author （作者）フィールドを指定する。 |
| 3 | RUN | 2つの形式があり何れもコマンドを実行する |
| 4 | CMD | RUNと似ていて、3つの形式があり、コンテナ実行時のデフォルトを提供する。 |
| 5 | LABEL | イメージにキー・バリューのメタデータを追加する。 |
| 6 | EXPOSE | 特定のコンテナが実行時にポートをリッスンすることを Docker に伝える。 |
| 7 | ENV | 環境変数と値をセットできる（１つ、若しくは複数）。 |
| 8 | ADD | ファイルやディレクトリをコピーする。 |
| 9 | COPY | ADDと似ているが、リモート、自動解凍の機能が無い。 |
| 10 | ENTRYPOINT | CMDと同様、２つの形式があり、CMDと連携して使われる。 |
| 11 | VOLUME | 指定した名前でマウントポイントを作成し、<br>他から外部マウント可能なボリュームにする。 |
| 12 | USER | RUN、CMD、ENTRYPOINTの実行アカウントを指定する。 |
| 13 | WORKDIR | 作業ディレクトリを指定する（ENVを併用できる）。 |
| 14 | ARG | docker build コマンドで使う変数、フラグを定義する。 |
| 15 | ONBUILD | 次のビルドで実行するコマンドをイメージに仕込むことができるようになる。<br>要するに，親DockerfileのDockerfileコマンドを子Dockerfileのビルド時に実行できる。 |
| 16 | STOPSIGNAL | コンテナ終了時の、システム・コール・シグナルを設定する。 |
| 17 | HEALTHCHECK | ヘルスチェックを行う。 |
| 18 | SHELL | デフォルトのシェルを上書きする。cmd と powershell を sh に変更可能にする。 |

#### CoWレイヤ

- 一行毎に、CoWのレイヤが積み上がる。
- 命令を一行にまとめるとレイヤが削減できる。

### その他

#### コメント

「#」行コメントのヘッダ。

#### シンタックス

LLBを出力するプログラム(フロントエンド)の\
コンテナイメージのreference文字列を指定。

```
# syntax = tonistiigi/pack
```

#### パーサ・ディレクティブ

特殊な操作を行うオプション

```
# ディレクティブ=値
```

#### 環境変数置換

環境変数の文字列に置換する。

```
${variable_name}
```

## 例

### 設定の例

- Dockerfileを使って設定ファイルを\
  カスタマイズしたapache環境の構築 | masaki-blog\
  https://masaki-blog.net/docker-apache-dockerfile

### ビルドの例

#### .netの例

[.NET CoreのDockerfile](MS_DotNetCoreDockerfile)

#### javaの例

## 参考

- Dockerfile reference\
  https://docs.docker.com/engine/reference/builder/
- Dockerfile のベストプラクティス — Docker-docs-ja 1.9.0b ドキュメント\
  https://docs.docker.jp/engine/articles/dockerfile_best-practice.html

### Qiita

- Docker multi stage buildで変わるDockerfileの常識\
  https://qiita.com/minamijoyo/items/711704e85b45ff5d6405

- Dockerfileを書くためのベストプラクティス【参考訳】v18.09\
  https://qiita.com/zembutsu/items/a96b68277d699f79418d

- 効率的に安全な Dockerfile を作るには\
  https://qiita.com/pottava/items/452bf80e334bc1fee69a

- Dockerfileの書き方を理解して、Dockerfileでnginxを起動させる\
  https://qiita.com/roko18366758/items/cda1291d69e334acbf24

> 移行メモ
>
> - 命令の一覧の「作業ディレクトリ指定する」は「作業ディレクトリを指定する」、
>   「コンテナを終了時の」は「コンテナ終了時の」に正した。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   リンクは、移行済みの `MS_DotNetCoreDockerfile` に張り替えた。

---

Tags: 移行, Docker, Dockerfile, コンテナ, ビルド, CoW
