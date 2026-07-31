# Exponential Backoff（指数バックオフ）

- [戻る](MS_FrontPage) > [インフラストラクチャ](Infrastructure) > [通信技術](CommunicationTechnologies) > [HttpClientの類の使い方](HttpClientUsage)
  - Exponential Backoff（指数バックオフ）
  - [Polly](Polly)

※ 元 Wiki の「戻る」は クラウド設計パターン（`CloudDesignPatterns.md`）と
[HttpClientの類の使い方](HttpClientUsage) の 2 つ。

## 概要

ライブラリを実装しようと思い調べてみた。

## 詳細

- 指定の[リトライ回数](#リトライ回数)の最大値まで、
- [リトライ間隔](#リトライ間隔)を指数関数的に後退させながら
- リトライ処理を繰り返す方式のこと。

### リトライ回数

最大値がある。

### リトライ間隔

リトライ間隔は

> min ( ( ( 2^n ) + random_number_milliseconds ), maximum_backoff )

で、計算可能。

#### n

[リトライ回数](#リトライ回数)

#### random_number_milliseconds

1,000 ミリ秒以下の乱数。

- なんらかの状況によって多数のクライアントが同期され、\
  多数の再試行が同着するような状況を避けることができる（サンダリング・ハード対策）。
- この値は、再試行リクエストの後に毎回再計算される。

#### maximum_backoff

リトライ間隔の最大値。

- 通常、32 秒または 64 秒。
- 適切な値はユースケースによって異なる。

> **補足**: 上式は Google Cloud の「切り捨て型指数バックオフ」の定義そのままで、
> `2^n` の単位は**秒**、`random_number_milliseconds` は**ミリ秒**である点に注意
> （実装時は単位を揃える）。
>
> また、ジッタの入れ方には Full Jitter（`random(0, 2^n)`）や
> Decorrelated Jitter といった方式もあり、
> AWS の検証では **Full Jitter** のほうが競合を減らせるとされている。
> 上式（固定上限のジッタを加算）は同着の抑止効果が相対的に弱い。

> **補足**: サーバが `Retry-After` ヘッダ（429 / 503 で返る）を返す場合は、
> 計算値より **サーバの指示を優先**するのが正しい。

## 参考

色々あるが、以下が一番、解り易い。

- [切り捨て型指数バックオフ | Cloud Storage | Google Cloud](https://cloud.google.com/storage/docs/retry-strategy?hl=ja)
- [Exponential Backoff And Jitter - AWS Architecture Blog](https://aws.amazon.com/jp/blogs/architecture/exponential-backoff-and-jitter/)

---

Tags: 通信技術, .NET開発, ASP.NET
