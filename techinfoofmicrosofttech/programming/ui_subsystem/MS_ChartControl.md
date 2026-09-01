# Chart コントロール

- [TOP](MS_FrontPage) > [.NET開発](MS_DotNetDevelopment) > Chart コントロール
  - [Windows Forms](MS_WindowsForms)
  - [ASP.NET Web Forms](MS_ASPNETWebForms)

## 概要

.NET に同梱される Chart コントロールについて。

> **補足（正式名称と現状）**: 正式には **Microsoft Chart Controls for\
> .NET Framework**（`System.Windows.Forms.DataVisualization.Charting` /\
> `System.Web.UI.DataVisualization.Charting`）で、\
> .NET Framework 4.0 以降は**フレームワークに標準同梱**されている\
> （3.5 では別途アドオンのインストールが必要だった）。
>
> ただし **.NET Core / .NET 5 以降には移植されていない**。\
> 移行先としては次のような選択肢がある。
>
> | 対象 | 代替 |
> | --- | --- |
> | Windows Forms（.NET 6+） | ScottPlot、LiveCharts2、OxyPlot |
> | WPF | LiveCharts2、OxyPlot |
> | Web（ASP.NET Core） | Chart.js、ECharts などの JavaScript ライブラリ |
>
> なお、コミュニティによる非公式移植\
> （`System.Windows.Forms.DataVisualization`）も存在するが、\
> Microsoft のサポート対象ではない。

## 参考

- MSChart コントロール\
  http://www.kanazawa-net.ne.jp/~pmansato/net/net_compo_mschart.htm
- Samples Environments for Microsoft Chart Controls 言語: C#, HTML\
  https://code.msdn.microsoft.com/mschart

### [Windows Forms](MS_WindowsForms)

- Chart | HIRO's.NET Blog\
  http://blog.hiros-dot.net/?tag=chart
- C# でグラフを描く（Chart コントロールによる方法） - whoopsidaisies's diary\
  http://whoopsidaisies.hatenablog.com/entry/2013/11/26/030331
- .NET & Control > MS Chart Control（チャート コントロール）　IT@NET 塾\
  http://moeprog.web.fc2.com/School/Study/dotNET/Chart.htm
- Chart コントロールを使う - Qiita\
  http://qiita.com/tobira-code/items/bb48368ec2609bd4eeee

### [ASP.NET Web Forms](MS_ASPNETWebForms)

#### ［ASP.NET］チャート・コントロール - ＠IT

- で円グラフ／ドーナツ・グラフを作成するには？［3.5、C#、VB］\
  http://www.atmarkit.co.jp/fdotnet/dotnettips/1001aspchartpie/aspchartpie.html
- に凡例を追加するには？［3.5、C#、VB］\
  http://www.atmarkit.co.jp/fdotnet/dotnettips/1002aspchartlegend/aspchartlegend.html
- で積み上げ棒グラフを作成するには？［3.5、C#、VB］\
  http://www.atmarkit.co.jp/fdotnet/dotnettips/1004aspchartstack/aspchartstack.html
- で折れ線グラフを作るには？［3.5、4、C#、VB］\
  http://www.atmarkit.co.jp/fdotnet/dotnettips/1007aspchartline/aspchartline.html
- でレンジ・チャートを作成するには？［3.5、4、C#、VB］\
  http://www.atmarkit.co.jp/fdotnet/dotnettips/1010aspchartrange/aspchartrange.html
- で散布図やバブル・チャートを作成するには？［3.5、4、C#、VB］\
  http://www.atmarkit.co.jp/fdotnet/dotnettips/1013aspchartbubble/aspchartbubble.html
- でツールチップを表示するには？［3.5、4、C#、VB］\
  http://www.atmarkit.co.jp/fdotnet/dotnettips/1016aspcharttooltip/aspcharttooltip.html
- を使うには？（環境設定）［3.5、C#、VB］\
  http://www.atmarkit.co.jp/fdotnet/dotnettips/876aspchartsetting/aspchartsetting.html
- で棒グラフを作るには？［3.5、C#、VB］\
  http://www.atmarkit.co.jp/fdotnet/dotnettips/882aspchartgraph/aspchartgraph.html
- で株価グラフを作るには？［3.5、C#、VB］\
  http://www.atmarkit.co.jp/fdotnet/dotnettips/906aspajaxstockgraph/aspajaxstockgraph.html
- でレーダー・チャートを作るには？［3.5、C#、VB］\
  http://www.atmarkit.co.jp/fdotnet/dotnettips/953aspraderchart/aspraderchart.html
- で複合グラフを作成するには？［3.5、C#、VB］\
  http://www.atmarkit.co.jp/fdotnet/dotnettips/993aspchartmultigraph/aspchartmultigraph.html

> **移行メモ（リンク切れ）**: `code.msdn.microsoft.com` は\
> 2020 年にサービス終了し、サンプルは GitHub の\
> `microsoft/Windows-classic-samples` などへ移管された。\
> ＠IT の `fdotnet` 配下も再編されており、上記 URL の多くは\
> 現在たどれない。当時の記録としてそのまま残す。

### 本 Wiki 内

- [.NET開発](MS_DotNetDevelopment)
- [Windows Forms](MS_WindowsForms) / [ASP.NET Web Forms](MS_ASPNETWebForms)

---

Tags: .NET開発, ASP.NET, ASP.NET Web Forms
