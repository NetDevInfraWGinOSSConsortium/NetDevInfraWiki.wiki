# Azure Portal Dashboard

- 戻る（[Azureの監視と管理](MS_AzureMonitoring)）

## 概要

### 視覚化

- さまざまな種類のデータを組み合わせて、\
  Azure ポータル内の 1 つのウィンドウに表示
  - [メトリック（Metrics）](MS_AzureMonitor)のグラフ・タイル
  - [アクティビティ ログ（Activity logs）](MS_AzureMonitor)の表
  - [Application Insights](MS_ApplicationInsights) の使用状況グラフ
  - [Log Analytics](MS_LogAnalytics) のログ検索の結果

- また、[Log Analytics](MS_LogAnalytics) のデータを\
  [Power BI](MS_PowerBI)にエクスポートし、追加の視覚化ができる。

### その他

- [RBAC](MS_RBAC) による共有時のアクセス制御
- [ARM テンプレート](MS_ARMTemplate)を使用した、展開をサポート

> **補足（ダッシュボードはコード化できる）**: ダッシュボードは\
> `Microsoft.Portal/dashboards` という**れっきとした Azure リソース**であり、\
> ポータルから JSON をエクスポート／インポートできる。\
> したがって、
>
> - 環境（開発 / 検証 / 本番）ごとに**同じダッシュボードを配布**する、
> - **Git で差分管理**する、
>
> といった運用が可能。個人設定として作り込むと属人化するため、\
> 共有すべきものはテンプレート化しておくのが望ましい。

## 詳細

### 作成方法

#### Azure Portal から

#### その他の機能から

[Azure Monitor](MS_AzureMonitor) のログから\
クエリを作成 → チャートを編集し、\
Azure Portal Dashboard にピン止めする。

> **補足（Workbooks との使い分け）**:
>
> | | Dashboard | Workbooks |
> | --- | --- | --- |
> | 位置づけ | **ポータルのホーム画面**（タイルの寄せ集め） | **分析レポート**（文章・パラメタ・条件分岐を含む） |
> | 入力パラメタ | 基本的に固定 | **パラメタで対象を切替可能** |
> | 用途 | 常時表示する現況把握 | 障害調査・定期報告 |
>
> 「いつも眺めるもの」は Dashboard、\
> 「調べるとき / 報告するときに開くもの」は Workbooks が向く。

## 参考

### Microsoft Learn

- Azure portal
  - Azure portal でダッシュボードを作成する\
    https://learn.microsoft.com/ja-jp/azure/azure-portal/azure-portal-dashboards
  - プログラムによる Azure ダッシュボードの作成\
    https://learn.microsoft.com/ja-jp/azure/azure-portal/azure-portal-dashboards-create-programmatically
  - Azure ロールベースのアクセス制御を使用した Azure portal ダッシュボードの共有\
    https://learn.microsoft.com/ja-jp/azure/azure-portal/azure-portal-dashboard-share-access

---

Tags: 移行, インフラストラクチャ, クラウド, セキュリティ, Azure
