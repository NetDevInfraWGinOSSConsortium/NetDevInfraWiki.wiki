# Windows Form vs WPF

- 戻る（[デスクトップ・アプリ](MS_DesktopApplications)、[VS系コンテンツ](MS_VisualStudioContents)）
  - Windows Form vs WPF
  - [ASP.NET Web Forms vs ASP.NET MVC](MS_ASPNETWebFormsVsMVC)

## 概要

[Windows Forms](MS_WindowsForms) と [WPF](MS_WPF) どちらを選ぶべきか？

### 要員確保が可能ならば、[WPF](MS_WPF)の採用を検討する。

[WPF](MS_WPF) では[Windows Forms](MS_WindowsForms)の問題点が改善されている。

### 実際の所、要員確保が難しいので[Windows Forms](MS_WindowsForms)が、まだ現役。

- [WPF/Silverlight](MS_WPFSilverlight)を参照すると、\
  [WPF](MS_WPF)のXAML-based開発に必要なスキル・レベルを実感できる（難しい）。
- [Windows Forms](MS_WindowsForms)は、現役で利用されているため、\
  4.7でも、高DPIサポートなどが追加されている。
  - WPFとWinFormsを改善した .NET Framework 4.7\
    https://www.infoq.com/jp/news/2017/05/net47

### [WPF](MS_WPF)と書いたけど、[XAML](MS_XAML)系は大体、不人気。

- Metro or Modern（[XAML](MS_XAML) 内）
- [UWP](MS_UWP)
- [Xamarin](MS_Xamarin)
- [Uno Platform](MS_UnoPlatform)

> **補足（判断のための整理）**: 「要員確保」という軸は今も有効だが、\
> 2026年 時点では**新規開発かどうか**でまず切り分けるのが実務的である。
>
> | 状況 | 推奨 |
> | --- | --- |
> | **既存の Windows Forms 資産の保守・改修** | そのまま [Windows Forms](MS_WindowsForms)。[.NET 8](MS_DotNet8) へのランタイム移行だけ検討する |
> | **新規の Windows 業務クライアント** | [WPF](MS_WPF)（MVVM で組める要員がいるなら）。いないなら Windows Forms でも可 |
> | **Windows 以外も視野に入る** | [.NET MAUI](MS_DotNetMAUI) か [Blazor](MS_Blazor) / Web |
> | **配布を軽くしたい・SEO 不要の社内画面** | Web（[ASP.NET Core](MS_ASPNETCore)）に寄せる方が結局速いことが多い |
>
> なお「要員が確保できないから Windows Forms」という判断は、\
> **短期的には正しく、長期的には負債になりやすい**。\
> WPF が難しいのは事実だが、MVVM の考え方自体は\
> 現代のフロントエンド（React / Vue の状態管理）と共通しており、\
> 学習の転用が効く点は評価してよい。

> **補足（決着した部分）**: 「XAML 系は大体、不人気」という評価のうち、\
> **Windows デスクトップに閉じた XAML（WPF）は不人気ではなかった**。\
> 不人気だったのは「XAML でクロスプラットフォームを狙った系統」\
> （[Silverlight](MS_Silverlight) / Windows ストアアプリ / [UWP](MS_UWP) /\
> [Xamarin.Forms](MS_XamarinForms)）である。\
> この区別は、現在この表を読むときに重要である。

## 参考

- 全盛期を過ぎても生き残り続ける10の開発テクノロジ - ZDNet Japan\
  https://japan.zdnet.com/article/35018888/

- .NET Core 3 は Windows デスクトップアプリをサポートする\
  https://www.infoq.com/jp/news/2018/05/net-core3-announced

- ASP.NET - Windows 業務系アプリ開発の選択肢\
  (Windows Forms、WPF、UWPなど)｜teratail\
  https://teratail.com/questions/254441

  ```text
  例えばアメリカでコンサルやってるこのオッサンによると
  ...
  ```

  とのことで、「圧倒的多数が Windows Forms」を使ってるそうです。

- Windows Forms から移行するべきプラットフォームは？ - Qiita\
  https://qiita.com/kakisoft/items/6cc9b6869010599c5824

---

Tags: 移行, .NET開発, UIサブシステム, WPF/Silverlight, XAML
