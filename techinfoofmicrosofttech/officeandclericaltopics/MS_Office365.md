# Office 365

- 戻る（[Microsoft Office](MS_MicrosoftOffice)）
  - Office 365
  - [Excel、Excel VBA](MS_ExcelAndExcelVBA)
  - [Access、Access VBA](MS_AccessAndAccessVBA)

## 概要

Office 365 (O365) → Microsoft 365 に名称が変更されている。

> **移行メモ（名称の整理）**: 名称変更は 2020年4月で、\
> 単なる改称ではなく**含まれるものが広がった**。
>
> | | 内容 |
> | --- | --- |
> | **Office 365** | Office アプリ + クラウド サービス（Exchange / SharePoint / Teams） |
> | **Microsoft 365** | 上記 **+ Windows のライセンス + Intune 等の管理・セキュリティ** |
>
> つまり Microsoft 365 は「Office + Windows + EMS（管理）」の\
> バンドルであり、法人プランでは**デバイス管理まで含む**点が\
> Office 365 との最大の違いである。
>
> さらに 2022年10月、デスクトップ アプリの名称も\
> **「Microsoft Office」→「Microsoft 365 アプリ」**に変わっている。

### プラン

- Business（中規模組織向け）
- Enterprise（管理者がいる企業向け）
- Education（教育機関や学校向け）
- Office 365 Solo\
  プランではないが、個人向けの「Office 365 Solo」というものもある\
  （サーバー系が無い）。

> **補足（最新化：プラン名）**: 個人向けの **Office 365 Solo** は\
> **Microsoft 365 Personal** に改称されている。\
> 法人向けも Business Basic / Standard / Premium、\
> E3 / E5 という体系に整理された。

### 製品

#### クライアント

- クイック実行形式（C2R）（`MS_ClickToRun.md`）
  - Office 365 ProPlus（現：**Microsoft 365 Apps for enterprise**）
  - Visio Pro for Office 365
- Office Online（ブラウザベースのバージョン。現：**Microsoft 365 for the web**）
- タブレット/スマホ向けアプリ（アプリストアで配布）

#### サーバー系

- Microsoft Teams（`MS_MicrosoftTeams.md`）
- Microsoft Forms（`MS_MicrosoftForms.md`）
- Microsoft Exchange Online（`MS_ExchangeOnline.md`）
- Microsoft SharePoint Online（`MS_SharePointOnline.md`）
- Microsoft Power Automate（`MS_PowerAutomate.md`）

> **補足（開発者から見た Microsoft 365）**: 業務システムから\
> Microsoft 365 を扱う場合、入口は**[Microsoft Graph API](MS_GraphAPI)**に\
> ほぼ一本化されている。
>
> | やりたいこと | Graph でのエンドポイント |
> | --- | --- |
> | メール送信・受信 | `/me/messages`、`/users/{id}/sendMail` |
> | 予定表 | `/me/events` |
> | ファイル（OneDrive / SharePoint） | `/me/drive`、`/sites/{id}/drive` |
> | Teams への投稿 | `/teams/{id}/channels/{id}/messages` |
> | ユーザー・グループ | `/users`、`/groups` |
>
> 認証は [Microsoft Entra ID](MS_AzureActiveDirectory) の\
> [OAuth 2.0](MS_OAuth20) / [OpenID Connect](MS_OpenIDConnect)で、\
> アプリ登録してスコープ（`Mail.Send` 等）を要求する形になる。
>
> 旧来の Exchange Web Services (EWS) や\
> SharePoint の REST API も残っているが、\
> **EWS は 2026年10月にクラウド側で廃止**が予告されており、\
> 新規は Graph 一択である。

> **補足（サーバーサイド オートメーションとの関係）**: 「サーバーで Office を\
> 動かすな」という原則（[サービス・タスク系のいろいろ](MS_ServiceAndTaskTopics)を参照）は\
> クラウド側でも同じで、\
> **Microsoft 365 のライセンスは「人」に紐づく**ため、\
> サーバー処理用に 1 ライセンス割り当てて動かす、\
> といった使い方はライセンス上も技術上も適切ではない。\
> ファイル生成が目的なら Open XML 系のライブラリ、\
> 自動化が目的なら Power Automate / Graph API を使う。

## 参考

- Microsoft 365 とは? Office 365 との違い\
  https://www.microsoft.com/ja-jp/microsoft-365/what-is-microsoft-365

- Microsoft Graph のドキュメント\
  https://learn.microsoft.com/graph/

---

Tags: 移行, クラウド, Azure, Microsoft Office
