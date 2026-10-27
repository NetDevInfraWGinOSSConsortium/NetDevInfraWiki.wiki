# タイムアウト値の設計

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > タイムアウト値の設計

## 概要

ASP.NET と Open 棟梁で考慮すべきタイムアウト値と、その大小関係。

- **原則：呼び出し元（外側）ほど長くする。** 内側が先にタイムアウトし、その失敗を外側が受け取れるようにする。
- 外側が先に切れると、内側の処理が孤児になり（続行中なのに呼び出し元は諦める）、本当の失敗も掴めない。

## 詳細

### リクエスト経路（外側 → 内側）

| 階層 | タイムアウト | 設定場所 | 既定 | 備考 |
| --- | --- | --- | --- | --- |
| ① クライアント | `HttpClient.Timeout` など | コード | 100 秒 | OAuth2 / OIDC は `OAuth2AndOIDCClient.HttpClient` |
| ② ASP.NET のリクエスト処理 | `httpRuntime executionTimeout` | `Web.config` | 110 秒（`debug="false"` 時） | net48 |
| ③ DB 接続の確立 | `Connect Timeout` | 接続文字列 | 15 秒 | |
| ④ DB コマンドの実行 | `CommandTimeout` | 設定 | 30 秒 | **Open 棟梁は設定 `FxSqlCommandTimeout` で共通に設定する** |
| ⑤ DB のロック待ち | `SET LOCK_TIMEOUT`（SQL Server） | セッション・SQL | 無限 | 最も内側 |

- 目安は **① ＞ ② ＞ ④ ＞ ⑤**。特に ② を ④ より長くしないと、DB の実行の途中で ASP.NET がリクエストを打ち切る。
- 長時間の処理（バッチ、帳票）は、② を延ばすか、非同期化する（[バッチ処理方式](OTR_BatchProcessing)、[リッチクライアントの非同期呼び出し](OTR_RichClientAsync)）。

### セッション・アイドル系

| タイムアウト | 設定場所 | 既定 | 備考 |
| --- | --- | --- | --- |
| セッション | `<sessionState timeout>` | 20 分 | タイムアウトの検出は[状態管理](OTR_StateManagement) |
| アプリケーション・プールのアイドル | IIS | 20 分 | **アイドル ≧ セッション**にする（短いと、セッションが生きているつもりでプロセスが先に落ちる） |

### コーディング・エージェントに任せる場合

- スキル `opentouryo-app-design`（`references/timeout-values.md`）を使わせる。
- タイムアウト値をコードに直書きさせず、`FxSqlCommandTimeout` などの共通の設定を使わせる。

## 参考

- [外部パラメタ（構成）](OTR_ConfigParameter)
- [同時実行性のチューニング](OTR_ConcurrencyTuning)

---

Tags: 再構築
