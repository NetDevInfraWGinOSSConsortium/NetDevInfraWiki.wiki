# Graph API

- 戻る（[OData](MS_OData)、[Microsoft Azure Active Directory](MS_AzureActiveDirectory)）
  - Graph API

## 概要

### Microsoft Graph

メール、カレンダー、連絡先、ドキュメント、ディレクトリ、デバイスなどの、\
生産性を高める（Office 365 の）データにアクセスできる。

### Azure AD Graph API

- [OData](MS_OData) REST API エンドポイントを介して
  [Azure AD](MS_AzureActiveDirectory) にプログラムによってアクセス
- [Azure AD](MS_AzureActiveDirectory) のデータとオブジェクトに対して、CRUD の各操作を実行

> **移行メモ（最新化）**: **Azure AD Graph API は 2023 年に廃止された**
> （`graph.windows.net`）。同様に Office 365 固有の API も統合が進み、
> 現在は **Microsoft Graph**（`graph.microsoft.com`）に一本化されている。
>
> | 旧 | 新 |
> | --- | --- |
> | Azure AD Graph API（`graph.windows.net`） | Microsoft Graph（`graph.microsoft.com`） |
> | Office 365 REST API（Outlook / OneDrive 等の個別 API） | Microsoft Graph |
> | `Microsoft.Azure.ActiveDirectory.GraphClient` | `Microsoft.Graph` SDK |
>
> 新規実装では **Microsoft Graph 一択**である。
> 本ページ内の「Azure AD Graph API」の記述は、
> 歴史的経緯として読むこと。

## Microsoft Graph

### エンドポイント

```
https://graph.microsoft.com/v1.0/{リソース}
https://graph.microsoft.com/beta/{リソース}   ← 検証用。本番利用は非推奨
```

[OData](MS_OData) ベースであるため、`$select` / `$filter` / `$expand` などの
クエリ オプションがそのまま使える。

```
GET https://graph.microsoft.com/v1.0/me?$select=displayName,mail
GET https://graph.microsoft.com/v1.0/users?$filter=startswith(displayName,'山田')
```

### 認証

[WebAPIの認証](MS_WebAPIAuthentication)のとおり、
[OAuth 2.0](MS_OpenIDOAuth)のアクセス トークンを
`Authorization: Bearer` ヘッダに付与する。

アクセス許可（スコープ）には 2 種類がある。

| 種別 | 用途 | 同意 |
| --- | --- | --- |
| 委任（Delegated） | サインインしたユーザとして動く | ユーザまたは管理者 |
| アプリケーション（Application） | ユーザ不在のバッチ・デーモン | **管理者のみ** |

> **補足**: アプリケーション アクセス許可は
> テナント全体に効くため、`User.Read.All` のような広い権限を
> 安易に付けないこと。
> 対象を絞るには **アプリケーション アクセス ポリシー**
> （Exchange 系）や、Azure リソースからの利用であれば
> **マネージド ID** の併用を検討する。

### スロットリング

> **補足**: Microsoft Graph には厳しめのスロットリングがある。
> `429 Too Many Requests` が返った場合、
> **`Retry-After` ヘッダの秒数に従って待つ**のが正しい実装である。
> 無条件の即時リトライは状況を悪化させる。
> [Exponential Backoff（指数バックオフ）](MS_ExponentialBackoff)や
> [Polly(Retry, Circuit Breaker, Timeout, Bulkhead, Fallback)](MS_Polly)を参照。
>
> 大量件数を扱う場合は `$batch`（複数リクエストの一括送信）や
> **デルタ クエリ**（差分のみ取得）を使う。

## 参考

- [OData](MS_OData)
- [Microsoft Azure Active Directory](MS_AzureActiveDirectory)
- [WebAPIの認証](MS_WebAPIAuthentication)
- [Microsoft Graph のドキュメント - Microsoft Learn](https://learn.microsoft.com/ja-jp/graph/)
- [Microsoft Graph のスロットリング ガイダンス - Microsoft Learn](https://learn.microsoft.com/ja-jp/graph/throttling)
- [AzureADのGraph API触ってみた](https://blog.freedom-man.com/azuread-graph/)

---

Tags: 認証基盤
