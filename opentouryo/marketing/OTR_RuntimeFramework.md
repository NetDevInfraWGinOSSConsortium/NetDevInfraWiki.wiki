# ランタイム・フレームワーク

- [TOP](OTR_FrontPage) > [マーケティング](OTR_Marketing) > [開発基盤とは](OTR_WhatIsDevelopmentInfrastructure) > ランタイム・フレームワーク

## 概要

ASP.NET や ADO.NET などと同じレイヤにある、汎用的なフレームワークの実装を、\
当 Wiki では**ランタイム・フレームワーク**と呼ぶ。

- かつて、純正の .NET 系フレームワークは、すべてランタイム（CLR / .NET Framework）に同梱されていた。
- 現在は [NuGet](MS_NuGet) などのパッケージ・マネージャーから取得するものが多いが、レイヤとしての位置付けは変わらない。
- [開発基盤](OTR_WhatIsDevelopmentInfrastructure)（Open 棟梁）は、このランタイム・フレームワークを下位スタックとして使い、その上位を開発している。

## 詳細

### 主なランタイム・フレームワーク

#### Web

- [ASP.NET](MS_ASPNET)
  - [ASP.NET Web Forms](MS_ASPNETWebForms)
  - [ASP.NET MVC](MS_ASPNETMVC)
  - [ASP.NET Web API](MS_ASPNETWebAPI)
  - ASP.NET Identity（Open 棟梁では、汎用認証サイトで使用）

#### リッチクライアント

- [Windows Forms](MS_WindowsForms)
- [WPF](MS_WPF)
- [UWP](MS_UWP)

#### データアクセス

| フレームワーク | 備考 |
| --- | --- |
| [ADO.NET](MS_ADONET) | 各 DB が提供する ADO.NET プロバイダ、OLE DB、ODBC |
| [Entity Framework](MS_EntityFramework) | 各 DB が提供する Entity Framework プロバイダ。Open 棟梁のコネクション・トランザクションと組み合わせ可能 |
| [Dapper](MS_Dapper) | Open 棟梁のコネクション・トランザクションと組み合わせ可能 |

### 開発基盤との関係

- ランタイム・フレームワークは、得手・不得手があり、世代交代もする（Web Forms → MVC、ADO.NET → ORM、など）。
- 開発基盤は、業務ロジックとランタイム・フレームワークの間の**緩衝層**として機能し、\
  ランタイム・フレームワークを入れ替えても業務ロジックへの影響を小さくする（互換性・移行性。[開発基盤のKPIとKGI](OTR_DevInfraKPIandKGI)）。
- 例えば、Open 棟梁では、データアクセスに ADO.NET・Entity Framework・Dapper のいずれを使っても、\
  コネクション・トランザクションの制御は B 層の親クラスに任せられる。

## 参考

- [フレームワークの機能について。](MS_FrameworkFeatures)
- [ADO.NET vs ORM (Entity Framework, Dapper)](MS_ADONETVsORM)
- [VS系コンテンツ](MS_VisualStudioContents)

---

Tags: 再構築
