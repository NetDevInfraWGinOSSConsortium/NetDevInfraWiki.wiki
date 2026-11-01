# Azure App Service

- 戻る（[AzureのPaaS](MS_AzurePaaS)）
  - Azure App Service
    - [Azure Web Apps](MS_AzureWebApps)
    - [Azure WebJobs](MS_AzureWebJobs)
    - [Azure API Apps](MS_AzureAPIApps)
    - [Azure Web App for Containers](MS_AzureWebAppForContainers)

## 概要

[AzureのPaaS](MS_AzurePaaS)機能の一つ。

## 詳細

### タイプ

#### [Azure Web Apps](MS_AzureWebApps)

#### [Azure WebJobs](MS_AzureWebJobs)

#### [Azure API Apps](MS_AzureAPIApps)

#### [Azure Web App for Containers](MS_AzureWebAppForContainers)

> **補足（この 4 つは「同じ土台の上の呼び分け」）**: 4 タイプが並んでいるが、\
> 実体としては**すべて同じ App Service の上で動く**。\
> 違いは「何をデプロイするか」だけである。
>
> | タイプ | デプロイするもの | HTTP |
> |---|---|---|
> | **Web Apps** | Web アプリ（HTML を返す） | **受ける** |
> | **API Apps** | Web API（JSON を返す） | **受ける** |
> | **Web App for Containers** | **コンテナ イメージ** | 受ける |
> | **WebJobs** | **バックグラウンド処理** | **受けない** |
>
> Azure ポータル上でも、Web Apps と API Apps は\
> **作成時のテンプレートが違うだけ**で、\
> 作成後のリソース種別（`Microsoft.Web/sites`）は同じである。
>
> したがって、**課金・スケール・閉域化・デプロイの仕組みは\
> 4 タイプで共通**であり、個別に覚え直す必要はない。
>
> なお、これらは**App Service プラン**（実体としての VM 群）の上に載る。\
> 1 つのプランに複数のアプリを載せられるが、\
> **リソースを共有する**ため、
>
> - 1 つのアプリの負荷が他に影響する、
> - スケール設定はプラン単位
>
> という点に注意が要る。\
> **課金はアプリ数ではなくプラン単位**であるため、\
> 検証用アプリを増やしても費用は増えないが、\
> 本番と検証を同じプランに載せてはいけない。

### 閉域構成

[AppService閉域構成テクニカルリファレンス](MS_AppServiceClosedNetwork)を参照。

> **補足（App Service の閉域化は 2 方向ある）**: PaaS の閉域化は\
> **「入り」と「出」を分けて考える**必要がある。
>
> | 方向 | 手段 | 内容 |
> |---|---|---|
> | **受信（外 → アプリ）** | **Private Endpoint** | アプリに**VNET 内のプライベート IP** を割り当て、インターネットからのアクセスを遮断 |
> | 受信（制限のみ） | アクセス制限（IP 制限） | 送信元 IP / サービス タグで絞る |
> | **送信（アプリ → 外）** | **VNET 統合**（Regional VNet Integration） | アプリからの発信を**VNET 経由**にする（DB や内部 API に到達させる） |
>
> よくある誤解は、\
> **「Private Endpoint を付ければ VNET 内の DB に繋がる」** というものだが、\
> Private Endpoint は**受信専用**である。\
> アプリから VNET 内のリソースへ出て行くには\
> **VNET 統合が別途必要**になる。
>
> 両方を構成して初めて「閉域」になる、という点が要点である\
> （[Azure Private Endpoint](MS_AzurePrivateEndpoint)、\
> [Azure Private Link](MS_AzurePrivateLink)、\
> [Azureのアウトバウンド設計](MS_AzureOutboundDesign)）。

## 参考

- Azure App Service - アプリのホスティング | Microsoft Azure\
  https://azure.microsoft.com/ja-jp/services/app-service/

---

Tags: 移行, クラウド, Azure, .NET開発, OWIN, ASP.NET, ASP.NET MVC, ASP.NET Web API
