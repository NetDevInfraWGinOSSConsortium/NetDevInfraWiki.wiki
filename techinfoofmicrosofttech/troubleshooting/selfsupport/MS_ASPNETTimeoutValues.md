# ASP.NETで考慮すべきタイムアウト値

- 戻る（ASP.NET（`MS_ASPNET.md`）、[障害解析](MS_FailureAnalysis)）
  - ASP.NETで考慮すべきタイムアウト値
  - [あるある](MS_CommonPitfalls)

## 概要

ASP.NET のタイムアウトについての考慮点を纏めました。

タイムアウトは「**どちら側が**」「**どのレイヤで**」設定されているかによって、\
タイムアウト後にサーバ側の処理が続くかどうかが変わる。\
ここが理解の要点である。

## クライアント側の設定

クライアント側のタイムアウトは、\
リクエスト − レスポンス間のタイムアウトについて言及しているものが多いので、\
タイムアウト後にサーバ側が

- 動作し続けるものと、
- 動作し続けないもの

があるので注意が必要。

### HTTPクライアント

- HTTP クライアント側（クライアント側）のタイムアウト値。
- こちらは、タイムアウト後にサーバー側が動作し続けるモノが多い。
- HTTP クライアントに依って異なるが、だいたい以下のものがある。

| 種類 | 内容 |
| --- | --- |
| `WebRequest` のタイムアウト | `WebRequest.Timeout` プロパティ |
| [HttpClient のタイムアウト](MS_HttpClientUsage) | `HttpClient.Timeout` プロパティ |
| WCF クライアントのタイムアウト | WCFのタイムアウト（`MS_WCFTimeout.md`） |

> **補足（最新化）**: `WebRequest` / `HttpWebRequest` は
> **.NET Core 以降は非推奨**（.NET 6 で `[Obsolete]`）であり、
> `HttpClient` を使用する。
>
> `HttpClient.Timeout` は「リクエスト全体」に効くため、
> 大きなレスポンスのストリーミングでは扱いにくい。
> 細かく制御するなら、
> `CancellationTokenSource` によるキャンセルや
> `SocketsHttpHandler.ConnectTimeout` /
> `PooledConnectionLifetime` を併用する。

### DBクライアント

- データ プロバイダ側（クライアント側）のタイムアウト値。
- こちらは、タイムアウト後にサーバ側が停止（ロールバック）されるモノが多い。
- データ プロバイダに依って異なるが、だいたい以下のものがある。

| 種類 | 内容 | 既定値（SQL Server） |
| --- | --- | --- |
| コネクション タイムアウト（接続のタイムアウト） | クエリの接続のタイムアウト（`SqlConnection.ConnectionTimeout`） | 15 秒 |
| コマンド タイムアウト（実行のタイムアウト） | クエリの実行のタイムアウト（`SqlCommand.CommandTimeout`） | 30 秒 |

> **補足**: コマンド タイムアウトが発生すると、
> クライアントは SQL Server に **attention（キャンセル）要求**を送るため、
> 実行中のバッチは中断される。
> ただし、**暗黙のトランザクションは自動でロールバックされない**ので、
> アプリ側で確実に `Rollback` / `Dispose` すること。

## サーバ側の設定

サーバ側のタイムアウトは、実行タイムアウト以外に様々なタイムアウトが存在する。

実行タイムアウトの場合、\
タイムアウト後にサーバ側は動作を停止する（当然といえば当然）。

### Webサーバ

#### コネクション・タイムアウト（接続のタイムアウト）

- こちらは、Keep-Alive 系のタイムアウトになる。
- TCP の RST パケットが送信されるもよう。
- IIS のサイト設定「接続の制限」 →「接続タイムアウト」（既定 120 秒）。

#### 上記以外のタイムアウト

- 意外にも、上記以外のタイムアウト値を発見できず。
- 実行タイムアウト系は、AP サーバのタイムアウトだからか。

> **補足**: IIS 側にも実際は
> **`headerWaitTimeout`**（HTTP.sys がヘッダ到着を待つ時間、既定 2 分）や
> **`minBytesPerSecond`**（応答が遅すぎる接続の切断、既定 240 bytes/sec）があり、
> 低速クライアントや Slow HTTP 攻撃の切り分けで効いてくる。

### APサーバ

#### アプリケーション プールのアイドル タイムアウト

一定時間リクエストが無いとワーカー プロセスが停止する（既定 20 分）。\
これが[初回リクエストが遅い](MS_SlowFirstRequest)原因になることがある。

#### ASP.NETのタイムアウト

`Web.config`（`httpRuntime` タグの `executionTimeout` 属性）に記述する（既定 110 秒）。

```xml
<httpRuntime executionTimeout="110" />
```

> **補足**: `executionTimeout` は
> **`<compilation debug="true" />` のときは無視される**。
> 「開発機ではタイムアウトしないのに本番で切れる」という典型的な罠である。
>
> また ASP.NET Core にはこの設定自体が存在しない
> （代わりにホスト側の `RequestTimeout` や
> `RequestTimeouts` ミドルウェアを使う）。

#### WCFサーバーのタイムアウト

WS-* だけあって、色々あって難しい\
（…のが普及しなかった理由でもありそう）。\
WCFのタイムアウト（`MS_WCFTimeout.md`）

#### ASP.NETのSessionタイムアウト

`Web.config`（`sessionState` タグの `timeout` 属性）に記述する（既定 20 分）。

#### 各種認証のタイムアウト

- Forms 認証のタイムアウト（`MS_ASPNETFormsAuthentication.md`）
- ASP.NET Identity のタイムアウト（`MS_ASPNETIdentity.md`）

### DBサーバ

- DB に依って異なるが、だいたい以下のものがある。
- 通常、DB の実行タイムアウト相当は、データ プロバイダ側にある。

#### ロック・タイムアウト（DBのロック待ちのタイムアウト）

ロックによるブロッキングのタイムアウト値。\
SQL Server の既定は「無期限（`SET LOCK_TIMEOUT -1`）」である。

- SQL Server でのロック・タイムアウト（`MS_SQLServerLockTimeout.md`）
- DBMSのロック・分離戦略と同時実行制御（`MS_DBMSLockingAndConcurrency.md`）

#### トランザクション・タイムアウト（トランザクション実行のタイムアウト）

- トランザクション処理の実行のタイムアウト。
- `TransactionScope` に実装されていることから、\
  コマンド タイムアウト同様に、クライアント側の設定である。

> **補足**: `TransactionScope` の既定は 1 分、
> `machine.config` の `maxTimeout` は既定 10 分で、
> **コードで 10 分超を指定しても `maxTimeout` に切り詰められる**。

## コネクション・タイムアウト（接続のタイムアウト）

- クライアント側設定とサーバ側設定がある。
- コネクション レベルのタイムアウトなので、\
  どちら側の設定の場合も、タイムアウト時に、サーバは動作をしていないことになる。

| 側 | 設定 |
| --- | --- |
| クライアント側 | DB のクライアント側タイムアウト（`SqlConnection.ConnectionTimeout`） |
| サーバ側 | IIS のサーバ側タイムアウト（接続タイムアウト） |

## コマンド・タイムアウト（実行のタイムアウト）

| 側 | 設定 |
| --- | --- |
| クライアント側 | DB のコマンド タイムアウト、トランザクション タイムアウト |
| サーバ側 | ASP.NET の `executionTimeout` |

## タイムアウトとトランザクションとの関連

### クライアント側タイムアウト

- クライアント側タイムアウトでは、AP サーバの Thread は停止しないことがある。
- 停止しない場合、Transaction の結果は AP サーバの処理結果に依る。

### サーバ側タイムアウト

- サーバ側タイムアウトでは、AP サーバの Thread が停止する。
- 停止する場合は、Transaction はロールバックされる。
  - Connection や Transaction オブジェクトは、\
    Close されないで GC されると Transaction をロールバックする仕様であるため。
  - 従って、Exception が上がっているのに\
    Transaction オブジェクトを Commit するようなコードを書いてはダメ。

> **補足**: 「GC されるとロールバックされる」に依存するのは危険で、
> GC のタイミングまでロックが保持され続けるため
> 後続の処理をブロックする。
> `using` で確実に `Dispose` するのが正しい。
>
> また、ASP.NET の `executionTimeout` はスレッドを
> `ThreadAbortException` で中断する仕組みだったが、
> **.NET Core / .NET 5 以降は `Thread.Abort` が非サポート**であり、
> `CancellationToken` による協調的キャンセルへ移行している。

## 参考

- [障害解析](MS_FailureAnalysis)
- [初回リクエストが遅い](MS_SlowFirstRequest)
- [あるある](MS_CommonPitfalls)
- [ASP.NET Core での要求タイムアウト - Microsoft Learn](https://learn.microsoft.com/ja-jp/aspnet/core/performance/timeouts)

---

Tags: あるある, .NET開発, ASP.NET, 障害対応, 性能
