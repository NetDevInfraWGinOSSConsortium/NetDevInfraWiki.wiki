# ログ出力方式 (log4net)

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > ログ出力方式 (log4net)
  - ログ出力方式 (log4net)
  - [ログ出力方式 (NLog)](OTR_LoggingNLog)

## 概要

Open 棟梁のログ出力方式を説明する。既定のログ・ライブラリは Apache log4net。

- アプリケーションからは、**`LogIF` の static メソッドだけを使う**。log4net や NLog を直接使わない。
- ログ・ライブラリは設定で log4net / NLog を切り替えられ、ユーザ・コードは変わらない（[ログ出力方式 (NLog)](OTR_LoggingNLog)）。

## 詳細

### API

`LogIF`（`Touryo.Infrastructure.Public.Log`）。シグネチャはすべて `(string loggerName, string message)`。

| メソッド | レベル |
| --- | --- |
| `LogIF.DebugLog` | DEBUG |
| `LogIF.InfoLog` | INFO |
| `LogIF.WarnLog` | WARN |
| `LogIF.ErrorLog` | ERROR |
| `LogIF.FatalLog` | FATAL |

```csharp
using Touryo.Infrastructure.Public.Log;

LogIF.InfoLog("OPERATION", "受注を登録した。受注ID=" + orderId);
```

- ロガー名は文字列で指定する（定数は無い）。**綴りを間違えてもコンパイルも実行も通る**ので、既存コードや下表と照合する。

### ログの種類（ロガー名）

| ロガー名 | ログ | 出力するもの |
| --- | --- | --- |
| `ACCESS` | アクセス・トレース・ログ | フレームワーク（親クラス2） |
| `SQLTRACE` | SQL トレース・ログ | フレームワーク（`MyBaseDao`） |
| `OPERATION` | オペレーション・トレース・ログ（業務イベント） | **アプリケーション（開発者）** |
| `SERVICE-IF` | サービス・インターフェイスのログ | フレームワーク |

開発者が書くのは `OPERATION` だけである。書式はプロジェクトで決める。

#### アクセス・トレース・ログ

アプリケーションへのアクセス状況と処理状況（処理内容・処理時間）を、フレームワークに埋め込んだトレースから出力する。\
デバッグや、性能・アクセスの分析に使う。例外発生時の情報もここに出力する。

```
ユーザ名, IPアドレス, レイヤ, 画面名, コントロール名, メソッド名, 処理名,
処理時間（実行時間）, 処理時間（CPU時間）, エラーメッセージID, エラーメッセージ
```

| レイヤ列の記号 | 意味 |
| --- | --- |
| `----->` | P 層に入る |
| `----->>` | B 層に入る |
| `<<-----` | B 層から出る |
| `<-----` | P 層から出る |

- 正常時の出力は、性能の観点から最小限にする。
- 異常時は、原因究明のため詳細に出力する（エラー・メッセージ、スタックトレース など）。

#### SQL トレース・ログ

実行した SQL（パラメタ含む）と処理時間を出力する。設定 `FxSqlTraceLog` を `on` にすると出力する（未設定なら出力しない）。

```
処理時間（実行時間）, 処理時間（CPU時間）, 実行したSQL
```

### 設定

- log4net の定義ファイルの場所は、設定 `FxLog4NetConfFile` で指定する。
- 定義ファイルの既定値の例：[SampleLogConf.xml](https://github.com/OpenTouryoProject/OpenTouryo/blob/develop/root/files/resource/Log/SampleLogConf.xml)
  - ロガー（ACCESS など）ごとに、アペンダ（出力先）とレイアウトを定義する。
  - log4net のヘッダ部（タイムスタンプ、ログ・レベル、スレッド ID）は、レイアウトで出力する。

### コーディング・エージェントに任せる場合

- スキル `opentouryo-logging` を使わせる。出力したログの分析には `opentouryo-log-analysis` がある。
- エージェントが `ACCESS` や `SQLTRACE` を業務コードから出力していないか、`ILogger` などを直接使っていないかを確認する。

## 参考

- [ログ出力方式 (NLog)](OTR_LoggingNLog)
- [例外処理方式](OTR_ExceptionHandling)
- [Apache log4net](MS_ApacheLog4net)
- [.NETのログ](MS_DotNetLogging)

---

Tags: 再構築
