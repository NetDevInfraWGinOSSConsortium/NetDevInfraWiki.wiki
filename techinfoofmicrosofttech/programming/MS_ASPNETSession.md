# ASP.NET Session

- 戻る（ASP.NETの状態管理方式（`MS_ASPNETStateManagement.md`））
  - ASP.NET Session
  - [ASP.NET](MS_ASPNET) / [ASP.NET Core](MS_ASPNETCore)
  - [Cookie](MS_Cookie)

## 概要

近年の Web アプリケーションでは

- メモリの大容量化、
- Session の冗長化構成対応

により、イントラネット内の業務システムでは、Session の使用は一般的になっている。

## 詳細

### 設定

Session の設定に関しては、[Web.config](MS_DotNetConfig)の\
`system.web.sessionState` セクションにパラメタを設定する。

### Session timeout

- Session timeout 値の [ASP.NET](MS_ASPNET)のデフォルトは **20（分）** となっている。
- Session は、明示的な破棄、明示的な Session timeout まで、\
  メモリ上のオブジェクトが破棄されないので\
  **[メモリリーク](MS_MemoryLeak)しないように注意して利用する。**

> **補足（Session はメモリを食う）**: `InProc` モードの Session は\
> **`w3wp.exe` のメモリ上に、ユーザー数 × 保持データ分**が積み上がる。
>
> ```text
> 同時 1000 ユーザー × 100KB = 約 100MB（タイムアウトまで解放されない）
> ```
>
> さらに、[IIS](MS_IIS)のアプリケーション プールが\
> **リサイクル（既定 29 時間 / メモリ上限）すると全消失**する。\
> 「たまにログインし直しになる」という相談の多くはこれが原因である。\
> 詳細は[IISのパフォーマンス カウンタ](MS_IISPerformanceCounters)の\
> `Sessions Active` / `Private Bytes` を参照。

### Session Cookie

[ASP.NET](MS_ASPNET)のデフォルトの設定では、\
Session の識別に [Cookie](MS_Cookie)を使用する（Cookie に SessionID を保持する）。

#### Session Cookieは揮発性

- 揮発性 Cookie はプロセス内のメモリに保持されるため、\
  ブラウザの別プロセスで共有することはできない。
  - このため、複数のブラウザ プロセスを起動した場合、\
    揮発性 Cookie である SessionID に紐付く Session は、\
    其々、別の Session として認識される。
  - 揮発性 Cookie は、ブラウザが閉じられると消失するため、\
    SessionID に紐付く Session も消失する。
- 不揮発性 Cookie（ファイルに保存できる Cookie）は、\
  ブラウザの別プロセスで共有できるが、\
  **Session Cookie は不揮発性 Cookie に設定できない。**

#### 携帯アプリの場合

ASP.NET Mobile Web（携帯端末）の場合、\
端末によっては Cookie をサポートしていないケースがあるため、\
[Web.config](MS_DotNetConfig)に `cookieless="true"` を記述する。

```xml
<sessionState timeout="20" cookieless="true" mode="InProc"></sessionState>
```

この場合、URL に SessionID が埋め込まれる。

```text
http://[FQDN名]/[アプリケーション名]/S(SessionID)F(認証チケット)/xxx.aspx
```

> **補足（`cookieless` は使ってはならない）**: 現在の観点では、\
> `cookieless` は**セキュリティ上、明確に避けるべき**設定である。
>
> | 問題 | 内容 |
> | --- | --- |
> | **セッション ID が URL に露出** | ブラウザ履歴・**Referer**・プロキシ ログ・アクセス ログに残る |
> | **セッション固定攻撃** | URL を送りつけるだけで攻撃が成立する |
> | URL の共有で乗っ取り | 「この URL 見て」で他人にセッションを渡してしまう |
>
> [OAuth 2.0 Form Post Response Mode](MS_OAuth20FormPostResponseMode)で\
> 述べた「URL に載せると意図しない場所に残る」という問題と同根である。\
> 対象端末が Cookie をサポートしない、という前提自体が\
> 現在では成り立たない。

### State Service・State Database

[ASP.NET](MS_ASPNET)では、同一プロセスだけでなく、\
別プロセス・サーバ（State Service）、\
[SQL Server](MS_SQLServer)（State Database）などに\
Session 情報を保存する機能もある。

| モード | 保存先 | 特徴 |
| --- | --- | --- |
| **`InProc`**（既定） | `w3wp.exe` のメモリ | **速い**。プロセス再起動で消える |
| `StateServer` | 別プロセス（ASP.NET State Service） | 再起動に耐える。**シリアライズが必要** |
| `SQLServer` | [SQL Server](MS_SQLServer) | 永続化。**最も遅いが最も堅い** |
| `Custom` | 任意（Redis など） | 現在の主流 |

### 負荷分散（冗長化）構成とSession

障害時にも Session 情報を保持したり、クラスタ構成で\
1 人のクライアントが複数のノードに振り分けられたりする場合、\
別プロセス・サーバ（State Service）、\
[SQL Server](MS_SQLServer)（State Database）などに\
Session 情報を保存する方式を検討する。

この場合、**Session に格納するオブジェクトはシリアル化可能に実装する必要がある。**

> **補足（[NLB](MS_NLB)との関係）**: [NLB](MS_NLB)や\
> [ARR](MS_ARR)で負荷分散する際、選択肢は 2 つある。
>
> | 方針 | 内容 | 評価 |
> | --- | --- | --- |
> | **アフィニティで固定** | 同じユーザーを同じノードへ | 簡単だが**フェイル オーバーで消える**・偏る |
> | **Session を外部化** | State Service / DB / Redis へ | **推奨**。ノードが完全にステートレスになる |
>
> 後者にすればノードの追加・削除・再起動が自由になり、\
> クラウドのオートスケールとも噛み合う。\
> [NLB](MS_NLB)や[クラウド設計パターン](MS_CloudDesignPatterns)の\
> 記述とも一貫する結論である。

> **補足（[ASP.NET Core](MS_ASPNETCore)の Session は別物）**: 移行時に\
> 大きく変わる箇所なので整理しておく。
>
> | | [ASP.NET](MS_ASPNET) | **[ASP.NET Core](MS_ASPNETCore)** |
> | --- | --- | --- |
> | 既定 | **有効**（`InProc`） | **無効**（明示的に `AddSession()`） |
> | 格納できる型 | 任意のオブジェクト（シリアライズ可能なら） | **`byte[]` / `string` / `int` のみ** |
> | 複雑な型 | そのまま入る | **自分で JSON 等にシリアライズする** |
> | 分散ストア | State Service / SQL Server | **`IDistributedCache`**（Redis / SQL Server） |
>
> ```csharp
> builder.Services.AddStackExchangeRedisCache(o =>
>     o.Configuration = "redis:6379");
> builder.Services.AddSession();
> // ...
> HttpContext.Session.SetString("user", JsonSerializer.Serialize(user));
> ```
>
> 「`Session["key"] = obj` がそのまま動かない」というのが\
> [ASP.NET Coreへの移行](MS_MigrationToASPNETCore)での定番の詰まりどころである。
>
> より根本的には、**Session を使わずトークン（[JWT](MS_JWT)）で\
> ステートレスにする**設計も検討したい。

## 参考

- ASP.NET でSessionCookie、Cookie認証Ticketを共有する方法\
  （[ASP.NET でSessionCookie、Cookie認証Ticketを共有する方法](MS_ASPNETCookieSharing)）

### Microsoft Learn

- ASP.NET セッション状態の概要\
  https://learn.microsoft.com/previous-versions/aspnet/ms178581(v=vs.100)

- ASP.NET Core のセッションと状態管理\
  https://learn.microsoft.com/aspnet/core/fundamentals/app-state

---

Tags: 移行, .NET開発, ASP.NET, ASP.NET Web Forms, ASP.NET MVC
