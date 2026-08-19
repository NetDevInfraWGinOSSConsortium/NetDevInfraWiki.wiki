# Azure SQL Databaseをプライベート化する。

- 戻る
  - [Azure SQL Database](MS_AzureSQLDatabase)
  - [Azure](MS_Azure) > [AKS](MS_AKS)
    - [AKSをセキュアに利用するためのテクニカルリファレンス](MS_AKSSecureReference)
    - AKSをセキュアに利用する構築デモ（`MS_AKSSecureDemo.md`）

## 概要

- [Azure Private Link](MS_AzurePrivateLink) ではなく\
  [Azure Private Endpoint](MS_AzurePrivateEndpoint) 単品利用らしい。
- [Azure SQL Database](MS_AzureSQLDatabase) のマネージド・インスタンスには適用されないとのこと。

> **補足（Private Link と Private Endpoint の関係）**: この 2 つは対になる概念で、\
> 「どちらを使うか」ではなく**立場の違い**である。
>
> | | 誰が作るか | 何をするか |
> | --- | --- | --- |
> | **Private Endpoint** | **利用する側** | 自分の VNET に、相手のサービス用の私設 IP を生やす |
> | **Private Link Service** | **提供する側** | 自分のサービスを、他人に Private Endpoint で公開する |
>
> Azure SQL Database のような **Microsoft 提供の PaaS** を利用する場合、\
> 提供側（Private Link Service）は Microsoft が用意済みなので、\
> 利用者は **Private Endpoint を作るだけ**でよい。\
> 原文の「Private Link ではなく Private Endpoint 単品利用」は、この意味で正しい。
>
> Private Link Service を自分で作るのは、\
> **自社の [Load Balancer](MS_AzureLoadBalancer) 配下のサービスを\
> 他テナントへ閉域公開する**といったケースに限られる。

> **移行メモ（マネージド インスタンスについて）**: 「マネージド・インスタンスには\
> 適用されない」は、**そもそも仕組みが違う**ためである。\
> SQL Managed Instance は**最初から VNET のサブネットにデプロイされる**\
> （VNET インジェクション）ので、Private Endpoint を作る必要がない。\
> 「閉域化できない」という意味ではない点に注意。
>
> なお、その後 Managed Instance にも\
> **パブリック エンドポイントを持つ構成**が追加され、\
> さらに接続元を絞るための Private Endpoint 対応も進んでいる。

## 詳細

### 手順

[コチラのクイックスタート](MS_AzurePrivateEndpoint)が参考になる。

> **補足（要点）**: 手順の骨子は他の PaaS の閉域化と同じ 3 段構えである。
>
> 1. **経路** — 対象の SQL Server（論理サーバー）に対して\
>    Private Endpoint を作成する。サブグループは `sqlServer`。
> 2. **名前解決** — プライベート DNS ゾーン `privatelink.database.windows.net` を\
>    VNET にリンクする。\
>    `<名前>.database.windows.net` が CNAME で\
>    `<名前>.privatelink.database.windows.net` に向き、\
>    そこから私設 IP に解決される。
> 3. **遮断** — 論理サーバーの\
>    **「パブリック ネットワーク アクセス」を無効化**する。\
>    これをやらないと公衆経路が残ったままになる。
>
> 加えて、接続文字列の**接続ポリシー**に注意が必要である。
>
> | ポリシー | 動作 | 閉域構成では |
> | --- | --- | --- |
> | `Redirect` | ゲートウェイで宛先を教わり、**ノードへ直接接続**（ポート 11000-11999） | 追加ポートの許可が要る |
> | `Proxy` | 常にゲートウェイ経由（ポート 1433 のみ） | **Private Endpoint では既定でこちら** |
>
> `Redirect` の方が低レイテンシだが、\
> Private Endpoint 経由では `Proxy` が既定になるため、\
> **性能要件がある場合は事前に確認**しておくこと。

## 参考

- [Azure Private Link](MS_AzurePrivateLink)
- [Azure Private Endpoint](MS_AzurePrivateEndpoint)
- [Azure SQL Database](MS_AzureSQLDatabase)

### Microsoft Learn

- Azure SQL Database と Azure Synapse Analytics の Private Link\
  https://learn.microsoft.com/ja-jp/azure/azure-sql/database/private-endpoint-overview

- Azure SQL Database の接続アーキテクチャ\
  https://learn.microsoft.com/ja-jp/azure/azure-sql/database/connectivity-architecture

---

Tags: 移行, クラウド, コンテナ, Azure, AKS, セキュリティ, 通信技術
