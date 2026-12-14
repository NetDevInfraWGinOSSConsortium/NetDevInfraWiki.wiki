# Azure上でのリトライ設計・実装

- 戻る（[Azureの高可用性設計](MS_AzureHighAvailability)）
  - [Azureの冗長化](MS_AzureRedundancy)
  - [Azureの障害復旧](MS_AzureDisasterRecovery)
  - [AzureのDDoS対策](MS_AzureDDoSProtection)
  - Azure上でのリトライ設計・実装

## 概要

下記を参照。

> **補足（原文はリンクのみのため、要点を補う）**
>
> クラウドでは、**一時的な障害（transient fault）は正常な事象**である。\
> サービス側のスケール調整、ノードの入れ替え、\
> スロットリング（[Azure API Management](MS_AzureAPIManagement) の\
> レート制限や [Azure SQL Database](MS_AzureSQLDatabase) の DTU 上限）など、\
> **設計どおりに動いていても失敗が返る**場面が常にある。\
> したがってリトライは「例外的な保険」ではなく\
> **標準の設計要素**として組み込む必要がある。

## 詳細

> **補足（原文が概要のみのため、要点を補う）**
>
> ### リトライしてよい失敗・いけない失敗
>
> | 分類 | 例 | 対応 |
> | --- | --- | --- |
> | **一時的（transient）** | 接続タイムアウト、`429 Too Many Requests`、`503` | **リトライする** |
> | 恒久的 | `401`（認証失敗）、`403`、`404`、SQL の構文エラー | **リトライしない**（何度やっても同じ） |
> | 判定困難 | `500` | 慎重に。回数を絞る |
>
> **恒久的な失敗をリトライすると、障害を悪化させるだけ**である。\
> 「とりあえず 3 回リトライ」という実装が最も危険。
>
> ### 指数バックオフとジッター
>
> 一定間隔でリトライすると、
>
> - 復旧しかけたサービスに**再び負荷が集中**する、
> - 多数のクライアントが**同時に**リトライして波を作る（Thundering Herd）、
>
> という問題が起きる。対策は次の 2 つ。
>
> ```
> 待ち時間 = base × 2^(試行回数)   ← 指数バックオフ
>            + random(0, jitter)   ← ジッター（波をずらす）
> ```
>
> ### サーキット ブレーカーとの組み合わせ
>
> リトライだけでは、**相手が完全に落ちている場合に無駄な待ちが積み上がる**。\
> 一定回数失敗したら**しばらく呼び出し自体をやめる**（オープン）、\
> 時間経過後に少量だけ試す（ハーフオープン）という制御を併用する。
>
> ```
> Closed（通常）──失敗が閾値超──▶ Open（即座に失敗を返す）
>     ▲                                  │ 一定時間後
>     └────成功────  HalfOpen（試行）◀──┘
> ```
>
> 詳細は [クラウド アプリケーション アーキテクチャ ガイド](MS_CloudApplicationArchitectureGuide) の\
> [クラウド デザイン パターン](MS_CloudDesignPatterns)を参照。
>
> ### 実装：まず SDK の組み込み機能を使う
>
> **自前でリトライを書く前に、SDK が持つ機能を確認すること。**\
> 二重にリトライを実装すると、
>
> - 試行回数が掛け算になり（3 × 3 = 9 回）、
> - タイムアウトが想定の何倍にもなる、
>
> という事故になる。
>
> | 対象 | 組み込みのリトライ |
> | --- | --- |
> | [Azure SQL Database](MS_AzureSQLDatabase) | **EF Core の `EnableRetryOnFailure()`**（接続の回復性）、`Microsoft.Data.SqlClient` の接続回復性 |
> | Azure SDK for .NET | `RetryOptions`（各クライアントの `ClientOptions`） |
> | HTTP 全般 | **[Polly](MS_Polly)** ＋ `IHttpClientFactory` |
>
> [Polly](MS_Polly) を使う場合も、\
> **`HttpClient` のタイムアウトとリトライ回数の積**が\
> 全体のタイムアウトを超えないよう設計すること。
>
> ### 冪等性が前提になる
>
> リトライは**同じ処理が複数回実行され得る**ことを意味する。\
> 「タイムアウトしたが、サーバー側では成功していた」という場合、\
> 単純なリトライは**二重登録**になる。
>
> - 更新系には**冪等キー**（クライアント生成の一意な ID）を持たせる、
> - あるいは**サーバー側で重複を検出**する、
>
> といった設計が併せて必要になる。\
> これを欠いたリトライは、可用性を上げる代わりにデータを壊す。

## 参考

- ガイドライン適用の際はフィッティングが重要な件（リトライ実装の例） - OSS コンソーシアム\
  `https://www.osscons.jp/joww525n6-537/#_537`

### Microsoft Learn

- 一時的な障害の処理\
  https://learn.microsoft.com/ja-jp/azure/architecture/best-practices/transient-faults
- 再試行ガイダンス（サービス別）\
  https://learn.microsoft.com/ja-jp/azure/architecture/best-practices/retry-service-specific

---

Tags: 移行, インフラストラクチャ, クラウド, Azure
