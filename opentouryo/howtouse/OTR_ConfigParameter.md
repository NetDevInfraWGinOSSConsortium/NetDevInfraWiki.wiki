# 外部パラメタ（構成）

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > 外部パラメタ（構成）

## 概要

Open 棟梁での設定値（外部パラメタ）の置き場と、読み方。

- .NET Framework では `*.config`（`app.config` / `web.config`）、.NET では `appsettings.json` を使う。
- 読み出しは、**`GetConfigParameter` だけを使う**。`ConfigurationManager` や `IConfiguration` を直接使わない（ランタイムの差とコンテナ対応を吸収している）。

## 詳細

### 何をどこに置くか

| 種類 | 置き場 | 取得 |
| --- | --- | --- |
| 一般設定・接続文字列 | `appSettings` / `connectionStrings` | `GetConfigParameter.GetConfigValue` / `GetConnectionString` |
| アプリ共通の独自パラメタ（key-value） | 共有情報定義（`SPDefinition.xml`） | `GetSharedProperty.GetSharedPropertyValue` |
| メッセージ | `MSGDefinition.xml` / `.resx` | [メッセージ定義](OTR_MessageDefinition) |
| 接続文字列と分離レベルの組み合わせ | `TCDefinition.xml` | [トランザクション制御](OTR_TransactionControl) |

- XML の定義ファイル（`FxXML*Definition`）は、ランタイムによらず XML のまま。

### API

```csharp
using Touryo.Infrastructure.Public.Util;

string path = GetConfigParameter.GetConfigValue("FxLog4NetConfFile");
string conn = GetConfigParameter.GetConnectionString("ConnectionString_SQL");
```

| メソッド | 読む場所 | net48 | net10.0 |
| --- | --- | --- | --- |
| `GetConfigValue(key)` | `appSettings` | ○ | ○ |
| `GetConnectionString(key)` | `connectionStrings` | ○ | ○ |
| `GetAnyConfigValue(key)` | 任意のキー（`:` 区切りで階層指定） | ✗ | ○ |
| `GetAnyConfigSection(key)` | 任意のセクション | ✗ | ○ |

両方のランタイムに対応するコードでは、`GetConfigValue` / `GetConnectionString` だけを使う。

### ランタイムによる違い

| | net48 | net10.0 |
| --- | --- | --- |
| 構成ファイル | `app.config` / `web.config` | `appsettings.json` |
| 初期化 | 不要 | **`GetConfigParameter.InitConfiguration()` が必須**（[.NET版の初期化処理](OTR_DotNetCoreInitialization)） |
| 環境変数での上書き | — | `appSettings__キー名` などで上書きできる（[Docker対応](OTR_DockerSupport)） |

- 設定値の中の `%変数%`（`%OT_RESOURCE_ROOT%` など）は、Open 棟梁が環境変数で展開する（OS に依存しない）。

### 設定の変更

- 設定は起動時に読み、キャッシュする前提である。オンライン中の変更は反映されない。
- 変更は再起動（`web.config` の変更では IIS がアプリケーション・プールを再起動する）、無停止ならローリング・アップグレードで運用する。

### 独自の設定ファイルを読む場合

既定のコンストラクタを使ったシングルトンで独自の XML や DB テーブルを読み込み、key-value ストア（`Dictionary` など）に格納しておくと、性能面でもよい。

### コーディング・エージェントに任せる場合

- スキル `opentouryo-config` と、リポジトリの `root/programs/13_CONFIGURATION.md` を読ませる（2026-11-20 に `CONFIGURATION.md` から改名）。
- 設定ファイルの「仕組み」の説明は `13_CONFIGURATION.md` に集約されている。エージェントに設定ファイルへ長い説明を書き足させない。

## 参考

- [.NET版の初期化処理](OTR_DotNetCoreInitialization)
- [Docker対応](OTR_DockerSupport)
- [メッセージ定義](OTR_MessageDefinition)

---

Tags: 再構築
