# ASP.NET Coreをスクラッチでコンテナ化する際の手順

- 戻る（[Docker](DNET_Docker) / [.NET Core on Linux](DNET_DotNetCoreOnLinuxOverview) / [Github上の成果物](DNET_GitHubAchievements)）
  - [ASP.NET Coreをコンテナ化する際の設定ポリシー](DNET_ASPNETCoreContainerPolicy)
  - ASP.NET Coreをスクラッチでコンテナ化する際の手順

## 概要

生成AIを活用しスクラッチでコンテナ化する際の手順をメモ

## 詳細

- ASP.NET Core アプリケーションのコンテナ化をツール（[Visual Studio Tools for Docker](MS_VSToolsForDocker)）に頼らず手動で行う。
- [.NET CoreのDockerコンテナ化](MS_DotNetCoreDockerization)を確認すると、むしろ手動でないと問題になりそう（開発用は仕込みが多過ぎる）。

### Dockerファイルの作成

[Dockerファイル](DNET_Dockerfile)

プロジェクト・ルートに Dockerfile を作成

#### ソース（Dockerfile）

```dockerfile
# ビルドステージ
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# プロジェクト・ファイルをコピーして依存関係を復元
COPY ["MyApp.csproj", "."]
RUN dotnet restore "./MyApp.csproj"

# ソースコードをコピーしてビルド
COPY . .
RUN dotnet build "MyApp.csproj" -c Release -o /app/build

# 発行ステージ
FROM build AS publish
RUN dotnet publish "MyApp.csproj" -c Release -o /app/publish /p:UseAppHost=false

# 実行ステージ（軽量イメージ）
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app
EXPOSE 8080
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "MyApp.dll"]
```

#### 解説（Dockerfile）

※ マルチステージ・ビルドという手法を使っている。

- ステージ1: build

  - buildステージを初期化\
    各種のSDKを含む開発用の重量級イメージ

    ```dockerfile
    FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
    ```

  - buildステージの「カレント・ディレクトリ」を設定

    ```dockerfile
    WORKDIR /src
    ```

  - 初めに、プロジェクト・ファイルをコピーして依存関係を復元

    ```dockerfile
    COPY ["MyApp.csproj", "."]
    RUN dotnet restore "./MyApp.csproj"
    ```

  - 次に、ソース全体をコピーしてReleaseビルド

    ```dockerfile
    COPY . .
    RUN dotnet build "MyApp.csproj" -c Release -o /app/build
    ```

- ステージ2: publish

  - publishはbuildステージを引き継ぐ

    ```dockerfile
    FROM build AS publish
    ```

  - /app/publish へ本番用の成果物を生成\
    （/p:UseAppHost=false は、OS依存の実行ファイルを生成しない設定）

    ```dockerfile
    RUN dotnet publish "MyApp.csproj" -c Release -o /app/publish /p:UseAppHost=false
    ```

- ステージ3: final（実行用・軽量ステージ）

  - finalステージを初期化\
    SDKを含まないランタイム専用の軽量イメージ

    ```dockerfile
    FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
    ```

  - コンテナ内の「カレント・ディレクトリ」を設定

    ```dockerfile
    WORKDIR /app
    ```

  - ポート公開

    ```dockerfile
    EXPOSE 8080
    ```

  - publishステージで作られた成果物だけを取り込む

    ```dockerfile
    COPY --from=publish /app/publish .
    ```

  - アプリ起動

    ```dockerfile
    ENTRYPOINT ["dotnet", "MyApp.dll"]
    ```

※ COPYコマンドのポイント

- 角括弧を使うと、JSON配列形式で、スペースを含むパスを正確に扱える。
  - COPY My App/MyApp.csproj .
  - COPY ["My App/MyApp.csproj", "."]

- 左右のオペランド
  - COPY `<ホスト側（コピー元）>` `<コンテナ側（コピー先）>`
  - COPY --from=前ステージ名 `<前ステージ側（コピー元）>` `<現ステージ側（コピー先）>`

### .dockerignoreの作成

#### ソース（.dockerignore）

```
**/bin/
**/obj/
**/out/
.git/
.vs/
*.user
```

#### 解説（.dockerignore）

不要なファイルをビルドコンテキストから除外。

### Dockerコマンドで実行

[Dockerコマンド](DNET_DockerCommand)

#### 準備

- Dockerfileをビルドし名称付与されたイメージを生成

  ```
  docker build -t myapp:latest .
  ```

- 使用する場合は、[Dockerコンポーズを定義](#dockerコンポーズ)する。

#### 実行

- [Dockerコマンド](DNET_DockerCommand)によるコンテナ起動

  ```
  docker run -d -p 8080:8080 --name myapp myapp:latest
  ```

- [Dockerコンポーズ](DNET_DockerCompose)によるコンテナ起動

  ```
  docker compose up -d
  ```

- ログ確認

  ```
  docker logs myapp
  ```

- コンテナに入る

  ```
  docker exec -it myapp /bin/bash
  ```

### Dockerコンポーズ

[Dockerコンポーズ](DNET_DockerCompose)

プロジェクト・ルートに docker-compose.yml を作成

#### 例１

最も簡潔な例

```yaml
version: '3.8'

services:
  ap:
    build:
      context: .
      dockerfile: Dockerfile
    ports:
      - "8080:8080"
    environment:
      - ASPNETCORE_ENVIRONMENT=Production
      - ConnectionStrings__Default=Server=db;Database=MyDb;...
    depends_on:
      - db

  db:
    image: mcr.microsoft.com/mssql/server:2022-latest
    environment:
      - SA_PASSWORD=YourPassword123!
      - ACCEPT_EULA=Y
    ports:
      - "1433:1433"
```

#### 例２

２つのファイルを使用する場合

- 定義

  - DB側

    ```yaml
    version: '3.8'

    services:
      db:
        image: mcr.microsoft.com/mssql/server:2022-latest
        environment:
          - SA_PASSWORD=YourPassword123!
          - ACCEPT_EULA=Y
        ports:
          - "1433:1433"
        networks:
          - shared-net

    networks:
      shared-net:
        name: myapp-network  # 固定名を指定（server側から参照するため）
        driver: bridge
    ```

    ※ 各サービスは「参加する」ネットワークを指定し、末尾で、そのネットワークを「定義」する。\
    ※ driver: bridge は networks のデフォルト値なので、今回のケースでは書かなくても動作は同じ。

  - AP側

    ```yaml
    version: '3.8'

    services:
      ap:
        build:
          context: .
          dockerfile: Dockerfile
        ports:
          - "8080:8080"
        environment:
          - ASPNETCORE_ENVIRONMENT=Production
          - ConnectionStrings__Default=Server=db;Database=MyDb;...
        networks:
          - shared-net

    networks:
      shared-net:
        name: myapp-network  # db側と同じ名前を指定する。
        external: true       # 新規作成せず、既存を使う。
    ```

    ※ ファイルを跨いだ depends_on は使えないため削除する。

- 起動・停止

  - 起動

    ```
    # 1. まずDBを起動
    docker compose -f docker-compose.db.yml up -d
    # 2. DBが準備できたらサーバーを起動
    docker compose -f docker-compose.server.yml up -d
    ```

  - 停止

    ```
    # 停止する場合（逆順）
    docker compose -f docker-compose.server.yml down
    docker compose -f docker-compose.db.yml down
    ```

  ※ ネットワークはコマンドで作成してファイル中は全て「external: true」にすると起動順は任意になる。

  ```
  docker network create --driver bridge shared-net
  ```

### ホストビルド方式

- ホストビルド方式では、コンテナ内部ではなく、ホストOS（WindowsやLinux上）側でビルドした生成物をコンテナに詰める方式。
- ホストでpublishした内容をコンテナに詰める方式なので、プロジェクト出力以外は別途コピーする必要がある。
- Dockerfile中にビルド・スクリプトを長々書く必要がないので良い。非常にメジャーな構成。
- CI/CDパイプラインでも一度ビルド・サーバ（Linux）で全ビルドを行い、ソレをコンテナに詰める方が楽。
- 発展系の方式として、ビルド・サーバ自体をコンテナ化して「環境のドリフト」を防ぐと言う方法もある。

#### Dockerファイル（ホストビルド方式）

```dockerfile
# 実行ステージ（軽量イメージのみ）
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app
EXPOSE 8080
COPY ./publish .
ENTRYPOINT ["dotnet", "MyApp.dll"]
```

#### ビルド＆イメージ作成の手順

- 1. ホストでビルド・発行

  ```
  dotnet publish "MyApp.csproj" -c Release -o ./publish /p:UseAppHost=false
  ```

- 2. Dockerイメージをビルド

  ```
  docker build -t myapp .
  ```

> **移行メモ**
>
> - 生成AIの出力をそのまま貼り付けたことによりコードの先頭に
>   コード・ブロックの言語名が混入していた箇所（`dockerfile# ビルドステージ`）は、
>   言語名を除去してコード・フェンスの言語指定に移した。
> - 「そのネットワークの「定義」する。」→「そのネットワークを「定義」する。」に修正した。
> - 「[[Dockerコマンド]]によるコンテナ起動」が 2 回連続していたが、
>   2 つ目は `docker compose up -d` の説明であるため
>   「[Dockerコンポーズ](DNET_DockerCompose)によるコンテナ起動」に修正した。
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （「Dockerファイルの作成」「Dockerコマンドで実行」「Dockerコンポーズ」）は、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - 同名の見出し（「ソース」「解説」「Dockerファイル」）が複数あり
>   GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの
>   [Visual Studio Tools for Docker](MS_VSToolsForDocker) /
>   [.NET CoreのDockerコンテナ化](MS_DotNetCoreDockerization) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替えた。

---

Tags: 移行, ASP.NET Core, Docker, Dockerfile, マルチステージビルド, docker compose, コンテナ化, ホストビルド
