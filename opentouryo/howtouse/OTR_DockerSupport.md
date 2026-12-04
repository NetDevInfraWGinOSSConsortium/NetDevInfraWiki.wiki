# Docker対応

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > Docker対応

## 概要

.NET（net10.0）版の Open 棟梁のアプリケーションを、Linux コンテナで動かすための方式。

- サンプル一式は、OpenTouryo リポジトリの直下の `container/` にある（2026-12-04 時点の `origin/develop` `310ef369`）。\
  2026-11-04 に、`root/programs/CS/Samples4NetCore/Docker/` から移した（中のフォルダ名は、compose のプロジェクト名とボリュームを保つため変えていない）。
- 設定は「`appsettings.json` → `appsettings.Container.json` → 環境変数」の順に上書きする。

## 詳細

### サンプルの構成

| フォルダ | 対象 | ポート（ホスト側） |
| --- | --- | --- |
| `container/MVC_Sample/` | `Backend/MVC_Sample`（画面あり、Cookie 認証） | HTTP 8080 / HTTPS 8081 |
| `container/ASPNETWebService/` | `Backend/ASPNETWebService`（Resource Server、Bearer） | HTTP 8090 / HTTPS 8091 |

- ポートをずらしてあるので、2 つを同時に起動でき、MVC から Resource Server を呼ぶ構成を試せる。
- **ホストビルド型**：ホストで `dotnet publish` した成果物を、ランタイム・イメージに置く。
- DB は [LocalServicesOnDocker](https://github.com/NetDevInfraWGinOSSConsortium/LocalServicesOnDocker) を先に起動し、そのネットワークに相乗りする。

### 手順

| スクリプト | 内容 |
| --- | --- |
| `0_SetupCert.ps1` | 開発用の証明書を PEM で書き出す（初回のみ） |
| `1_PublishAndUp.bat` | `dotnet publish` → `docker compose up --build -d` |
| `2_Down.bat` | `docker compose down`（ボリュームは残す） |
| `3_Test.ps1`（`ASPNETWebService` のみ） | リダイレクト・IDL・Web API・DB までの到達を確かめる |

前提：Docker エンジン（Linux コンテナ）、.NET 10 SDK、フレームワークのビルド（`root/programs/1_BuildAll.ps1`）。

### 設定をどこに書くか

| 置き場所 | 入れるもの |
| --- | --- |
| `appsettings.json` | 既定値 |
| `appsettings.Container.json` | 配置に依らない「コンテナならこう」（パス・HTTPS・Cookie・鍵）。`ASPNETCORE_ENVIRONMENT=Container` のときだけ読まれ、**書いたキーだけを上書きする** |
| compose の `environment` | 配置ごとに変わる値、秘密（リソースの場所・接続文字列・証明書） |

#### 環境変数で上書きする

`__`（下線 2 つ）がセクション区切りになる。

```
appSettings__FxXMLSPDefinition=/app/files/resource/Xml/SPDefinition.xml
connectionStrings__ConnectionString_SQL=Data Source=sqlserver;...
```

`Startup` が `IConfiguration` をそのまま `GetConfigParameter.InitConfiguration` に渡しているので、\
フレームワーク側から読む値にも効く（[.NET版の初期化処理](OTR_DotNetCoreInitialization)）。

#### `%OT_RESOURCE_ROOT%` の展開

- 設定値中の `%変数%` は、OS ではなく Open 棟梁（`ResourceLoader.ResolveFilePath`）が展開する。Linux コンテナでも効く。
- 定義ファイル（`FxXML*Definition`）、log4net の定義、SQL ファイルのパスは、いずれも展開の対象になる。

#### `FxContainerization` は別の仕組み

v02-30 で追加した旧来の方式。`FxContainerization` を `ON` にすると、**接頭辞なしのキー名**の環境変数で値を置き換える。

| | 読む環境変数 | 有効化 |
| --- | --- | --- |
| `appSettings__` 方式（現在のサンプル） | `appSettings__FxXMLSPDefinition` | 不要（既定で効く） |
| `FxContainerization` | `FxXMLSPDefinition` | `FxContainerization=ON` |

現在の net10.0 のサンプルは、前者を使っている。

### コーディング・エージェントに任せる場合

- リポジトリの `container/README.md`（各フォルダの `README.md` が一次情報）と `root/programs/13_CONFIGURATION.md` を読ませる。
- DB などのコンテナは、メモリを節約しないとホストごとハングすることがある。\
  エージェントに勝手に起動させず、1 つずつ起動して終わったら止める（LocalServicesOnDocker の `CHEATSHEET.md`）。

## 参考

- [.NET版の初期化処理](OTR_DotNetCoreInitialization)
- [ASP.NET Coreをコンテナ化する際の設定ポリシー](DNET_ASPNETCoreContainerPolicy)
- [ASP.NET Coreをスクラッチでコンテナ化する際の手順](DNET_ASPNETCoreContainerSteps)
- [.NET Coreのコンテナ化](MS_DotNetCoreDockerization)
- [.NET CoreのDockerfile](MS_DotNetCoreDockerfile)
- [Docker](DNET_Docker)
- GitHub（NetDevInfraWGinOSSConsortium）
  - [LocalServicesOnDocker](https://github.com/NetDevInfraWGinOSSConsortium/LocalServicesOnDocker)
  - [MVCSampleOnDocker](https://github.com/NetDevInfraWGinOSSConsortium/MVCSampleOnDocker)
  - [OAuth2OidcArchitOnDocker](https://github.com/NetDevInfraWGinOSSConsortium/OAuth2OidcArchitOnDocker)（OAuth2 / OIDC アーキテクチャ対応版のセットを Docker 化したもの）

---

Tags: 再構築
