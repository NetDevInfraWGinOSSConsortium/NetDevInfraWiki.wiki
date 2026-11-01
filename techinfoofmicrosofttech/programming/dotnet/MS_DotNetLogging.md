# .NETのログ

- 戻る
  - [.NET開発](MS_DotNetDevelopment)
  - [ログ収集いろいろ](MS_LogCollection)

## 概要

.NET のログ出力のいろいろ

> **補足（現在の第一候補は `ILogger`）**: 本ページは\
> **`System.Diagnostics` 系と log4net / NLog** を並べた一覧だが、\
> 現在の .NET では **`Microsoft.Extensions.Logging`（`ILogger<T>`）** が\
> 標準の入口になっている。
>
> ```
> 【アプリのコード】
>    ILogger<T> に書く（抽象に依存する）
>          ↓
> 【プロバイダー（差し替え可能）】
>    Console / Debug / EventLog / EventSource
>    Serilog / NLog / log4net / Application Insights / OpenTelemetry …
> ```
>
> **`ILogger` に書いておけば、出力先は後から差し替えられる**\
> （[DI](MS_DI) / [依存性反転原則](MS_DependencyInversionPrinciple) の\
> 典型的な適用例）。
>
> ```csharp
> public class OrderService(ILogger<OrderService> logger)
> {
>     public void Place(Order o)
>         => logger.LogInformation("Order {OrderId} placed by {UserId}", o.Id, o.UserId);
> }
> ```
>
> **文字列を組み立てず、テンプレートとパラメータを渡す**のが要点である\
> （**構造化ログ**）。\
> こうしておくと、`OrderId` で検索・集計できるログになる。

## 詳細

### System.Diagnostics

#### EventLog

- .NET Tips (VB.NET,C#...)
  - イベントログにエントリを書き込む\
    https://dobon.net/vb/dotnet/system/writeeventlog.html
  - イベントログに書き込まれたことを知る\
    https://dobon.net/vb/dotnet/system/eventlogentrywritten.html
  - イベントログを取得する\
    https://dobon.net/vb/dotnet/system/geteventlogs.html
  - イベントログを削除する\
    https://dobon.net/vb/dotnet/system/deleteeventlog.html

- EventLog.Log プロパティ (System.Diagnostics)\
  https://learn.microsoft.com/ja-jp/dotnet/api/system.diagnostics.eventlog.log

> **補足（イベント ログの制約）**: **Windows 専用**であり、\
> .NET Core 以降では `System.Diagnostics.EventLog` パッケージが要る。
>
> ```
> ・イベント ソースの作成に管理者権限が必要（初回のみ）
> ・出力が遅い（同期書き込み）
> ・大量出力に向かない（ログがローテーションで流れる）
> ```
>
> **サービス・常駐プログラムの「起動/停止/致命的エラー」** のような\
> **少量の重要イベント**に限って使うのが妥当である。\
> 業務ログは別の出力先に分ける。

#### Trace や Debug

- .NET Tips (VB.NET,C#...)
  - My.Application.Logを使用してトレースする、ログに書き込む\
    https://dobon.net/vb/dotnet/programing/myapplicationlog.html
  - TraceやDebugのWriteメソッドでファイルに出力する\
    https://dobon.net/vb/dotnet/programing/tracelisteners.html
  - 重要度に応じて（トレーススイッチを使用して）トレースやデバッグでの出力を制御する\
    https://dobon.net/vb/dotnet/programing/traceswitches.html

> **補足（`Debug` と `Trace` の違い）**: 混同されやすいが、\
> **コンパイル時に消えるかどうか**が決定的に違う。
>
> | | **`Debug`** | **`Trace`** |
> | --- | --- | --- |
> | 有効化する定数 | `DEBUG` | `TRACE` |
> | Release ビルド | **消える**（呼び出しごと削除） | **残る**（既定で `TRACE` 定義） |
> | 用途 | 開発時の確認 | **本番でも残す診断出力** |
>
> どちらも **`[Conditional]` 属性**で実装されており、\
> 定数が未定義なら**呼び出し自体がコンパイル時に除去される**\
> （引数の評価コストもかからない）。

#### TraceListener

- .NETでのトレースの方法と独自のトレースリスナの実装 (1/2)：CodeZine（コードジン）\
  https://codezine.jp/article/detail/138

#### TraceSource

- TraceSourceを使用してトレースする、ログに書き込む\
  https://dobon.net/vb/dotnet/programing/tracesource.html

> **補足（`TraceSource` は `Trace` の上位版）**: `Trace` が\
> **アプリ全体で 1 系統**なのに対し、`TraceSource` は\
> **名前付きの系統を複数持てる**（`ILogger<T>` のカテゴリに近い発想）。
>
> ```xml
> <system.diagnostics>
>   <sources>
>     <source name="MyApp.Data" switchValue="Warning">
>       <listeners><add name="file" /></listeners>
>     </source>
>   </sources>
> </system.diagnostics>
> ```
>
> ただし、**設定が `app.config` の XML であること**、\
> **構造化ログに向かないこと**から、\
> 新規では `ILogger` を使う方がよい。
>
> なお、**`ILogger` から `TraceSource` へ流す**プロバイダー\
> （`Microsoft.Extensions.Logging.TraceSource`）もあるため、\
> 既存の `TraceListener` 資産を活かしたまま移行できる。

### ライブラリ

#### [Apache log4net](MS_ApacheLog4net)

#### [NLog](MS_NLog)

> **補足（現在のライブラリの選択肢）**: 原文が挙げる 2 つに加え、\
> **Serilog** が近年の主流である。
>
> | ライブラリ | 特徴 | 現況 |
> | --- | --- | --- |
> | **Serilog** | **構造化ログが前提**。シンクが豊富 | **最も使われている** |
> | **NLog** | 設定が柔軟。高速 | 現役 |
> | log4net | 歴史が長い。Java の log4j 由来 | **新規採用は減少** |
> | **`ILogger` + 標準プロバイダー** | 追加依存なし | **単純な用途ならこれで足りる** |
>
> ```csharp
> // Serilog の例（ILogger の裏に入れる）
> builder.Host.UseSerilog((ctx, cfg) => cfg
>     .ReadFrom.Configuration(ctx.Configuration)
>     .WriteTo.Console()
>     .WriteTo.File("logs/app-.log", rollingInterval: RollingInterval.Day));
> ```
>
> **どれを選んでも、アプリ側は `ILogger<T>` に書く**——\
> というのが現在の設計指針である。

> **補足（現在のログ設計の要点）**: 出力先の選択より、\
> **何をどう書くか**の方が実務では効く。
>
> **① ログ レベルを使い分ける**
>
> | レベル | 用途 |
> | --- | --- |
> | `Trace` / `Debug` | 開発時のみ。**本番では出さない** |
> | **`Information`** | **業務上の節目**（注文確定、バッチ開始/終了） |
> | `Warning` | 想定内だが注意すべき事象（リトライ、既定値の使用） |
> | **`Error`** | **処理が失敗した**（例外を伴う） |
> | `Critical` | アプリ全体が継続できない |
>
> **② 構造化ログにする**
>
> ```csharp
> // ✗ 文字列を組み立てると、後で検索・集計できない
> logger.LogInformation($"Order {id} placed by {userId}");
>
> // ○ テンプレートとして記録される
> logger.LogInformation("Order {OrderId} placed by {UserId}", id, userId);
> ```
>
> [国際化対応項目](MS_InternationalizationItems) で述べた通り、\
> **ログはユーザーの言語ではなく固定の言語で出す**（検索性のため）。
>
> **③ 個人情報・秘密情報を出さない**
>
> ```
> パスワード、トークン、クレジットカード番号、
> 個人を特定できる情報（氏名・住所・メールアドレス）
>   → ログに出さない。出すならマスクする
> ```
>
> **④ スコープで文脈を付ける**
>
> ```csharp
> using (logger.BeginScope("{TraceId}", Activity.Current?.Id))
> {
>     // このブロック内のログすべてに TraceId が付く
> }
> ```
>
> **⑤ 分散環境では OpenTelemetry を検討する**
>
> 複数サービスにまたがる処理を追跡するには、\
> ログ単体ではなく**トレース（分散トレーシング）** が要る。\
> .NET には `System.Diagnostics.Activity` が標準で入っており、\
> **OpenTelemetry** で外部の可観測性基盤に送れる\
> （[ログ収集いろいろ](MS_LogCollection)）。

## 参考

- ログ出力方式 - Open 棟梁 Wiki\
  https://opentouryo.osscons.jp/index.php?%E3%83%AD%E3%82%B0%E5%87%BA%E5%8A%9B%E6%96%B9%E5%BC%8F

### Microsoft Learn

- .NET でのログ記録\
  https://learn.microsoft.com/ja-jp/dotnet/core/extensions/logging
- ASP.NET Core でのログ記録\
  https://learn.microsoft.com/ja-jp/aspnet/core/fundamentals/logging/
- .NET Framework の ETW イベント\
  https://learn.microsoft.com/ja-jp/dotnet/framework/performance/etw-events
- .NET でのログ記録のベスト プラクティス\
  https://learn.microsoft.com/ja-jp/dotnet/core/extensions/logging-library-authoring
- .NET の可観測性（OpenTelemetry）\
  https://learn.microsoft.com/ja-jp/dotnet/core/diagnostics/observability-with-otel

---

Tags: 移行, プログラミング, .NET開発
