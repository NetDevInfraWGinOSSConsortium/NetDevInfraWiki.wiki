# Azure API Apps

- 戻る（[Azure App Service](MS_AzureAppService)）
  - [Azure Web Apps](MS_AzureWebApps)
  - [Azure WebJobs](MS_AzureWebJobs)
  - Azure API Apps
  - [Azure Web App for Containers](MS_AzureWebAppForContainers)

## 概要

[Azure Web Apps](MS_AzureWebApps)の[WebAPI](MS_WebAPI)版の機能。

> **補足（「Web Apps の WebAPI 版」という説明が実態に即している）**: 前掲のとおり、\
> API Apps と Web Apps は**同じリソース種別**（`Microsoft.Web/sites`）であり、\
> **ポータル上の分類が違うだけ**である。
>
> 当初（2015 年頃）の API Apps は、
>
> - API 定義（Swagger）の管理、
> - API ゲートウェイ機能、
> - Marketplace での API 公開
>
> といった**独自の機能を持つ別サービス**として構想されていたが、\
> その後**それらの機能は Azure API Management に集約**され、\
> API Apps は「Web Apps と同じもの」に収束した。
>
> したがって、現在の実務では次のように考えるとよい。
>
> | やりたいこと | 使うもの |
> |---|---|
> | **API をホストする** | **App Service（Web Apps でも API Apps でも同じ）** |
> | **API を管理・公開する**（認証、レート制限、バージョン管理、開発者ポータル） | **[Azure API Management](MS_AzureAPIManagement)** |
> | イベント駆動の軽量な API | [Azure Functions](MS_AzureFunctions) |
>
> 「API Apps を選ぶべきか」と悩む必要はなく、\
> **App Service に API をデプロイすればよい**、というのが結論になる。\
> API の管理機能が必要になった時点で\
> API Management を前段に置く、という構成が一般的である\
> （[API Gateway](MS_APIGateway)）。

## 参考

- ASP.NET Web API を Azure の API App として動かす - miso_soup3 Blog\
  http://miso-soup3.hateblo.jp/entry/2015/03/25/121143

### microsoft.com

#### Microsoft Azure

- Azure API Apps – API サービス\
  https://azure.microsoft.com/ja-jp/services/app-service/api/

#### [Microsoft Docs](MS_AzureWebApps)

---

Tags: 移行, クラウド, Azure, .NET開発, OWIN, ASP.NET, ASP.NET Web API
