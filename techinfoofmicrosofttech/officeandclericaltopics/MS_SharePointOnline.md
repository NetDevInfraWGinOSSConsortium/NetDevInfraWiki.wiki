# Microsoft SharePoint Online

- [TOP](MS_FrontPage) > [Office 365（Microsoft 365）](MS_Office365)
  - Microsoft Teams（`MS_MicrosoftTeams.md`）
  - Microsoft Forms（`MS_MicrosoftForms.md`）
  - [Microsoft Exchange Online](MS_ExchangeOnline)
  - Microsoft SharePoint Online
  - [Microsoft Power Automate](MS_PowerAutomate)

## 概要

いつの間にか所属企業のイントラも Microsoft SharePoint Online になってた。

> **移行メモ**: 元ページは「概要」の一文のみで、「詳細」「参考」の見出しは空だった。\
> [SharePoint](MS_SharePoint)（オンプレミス版）との差分を中心に補っている。

## 詳細

> **補足（元ページ未記載のため補足）**

[SharePoint](MS_SharePoint) の SaaS 版で、Microsoft 365 に含まれる。\
オンプレミス版との主な違いは次のとおり。

| | [SharePoint Server](MS_SharePoint)（オンプレ） | SharePoint Online |
| --- | --- | --- |
| 基盤 | IIS - ASP.NET - SQL Server を自前で運用 | Microsoft が運用 |
| サイト構成 | サイト コレクション + サブ サイトの階層 | **フラット + ハブ サイト**が推奨 |
| コンテンツ DB | 容量設計が必要 | 意識しない（サイト単位の容量） |
| カスタマイズ | サーバー サイドのコード（フル トラスト ソリューション） | **SharePoint Framework（SPFx）**（クライアント サイド） |
| ワークフロー | SharePoint Designer / 組み込みワークフロー | [Microsoft Power Automate](MS_PowerAutomate) |
| バックアップ | [SharePoint のバックアップ](MS_SharePointBackup)を自前で設計 | 保持ポリシー / ごみ箱 / バージョン管理 |

### Microsoft 365 の他サービスとの関係

SharePoint Online は、単体のサービスというより\
**Microsoft 365 のファイル基盤**として機能している点が重要。

- **Microsoft Teams** — チームを作ると、その裏側で\
  SharePoint サイトが自動的に作られ、［ファイル］タブの実体になる。
- **OneDrive for Business** — 個人用の SharePoint サイトにあたる。
- **Microsoft Lists** — SharePoint のリスト機能を切り出したもの。
- **[Power Apps](MS_PowerApps)** — SharePoint リストをデータ ソースにできる。
- **[Microsoft Power Automate](MS_PowerAutomate)** — SharePoint 起点の\
  承認・通知フローが最も多く使われる。

つまり、**Teams でファイルを扱う＝ SharePoint を使っている**ことになるため、\
権限設計や保持ポリシーは SharePoint 側で考える必要がある。

### 移行時の注意

オンプレミスの [SharePoint](MS_SharePoint) から移行する場合、\
上表のとおり**カスタマイズとワークフローが最大の障壁**になる。

- **サーバー サイドのコード（フル トラスト ソリューション）は動かない**\
  → SPFx（TypeScript）への作り直し、または Power Platform への置き換え。
- **サブ サイト階層はそのまま持ち込まない方がよい**\
  → フラット + ハブ サイトへの再設計。
- **SharePoint Designer ワークフローは動かない**\
  → [Microsoft Power Automate](MS_PowerAutomate) へ作り直し。

移行そのものは SharePoint Migration Tool（SPMT）等で行えるが、\
上記は**ツールでは移行できない範囲**であり、\
[移行性評価作業](MS_MigratabilityAssessmentTasks)で工数を見積もるべき対象になる。

## 参考

- 本 Wiki 内
  - [Office 365（Microsoft 365）](MS_Office365)
  - [SharePoint](MS_SharePoint)
  - [SharePoint のバックアップ](MS_SharePointBackup)
  - [Microsoft Exchange Online](MS_ExchangeOnline)
  - [Microsoft Power Automate](MS_PowerAutomate)

---

Tags: クラウド, Azure, Microsoft Office
