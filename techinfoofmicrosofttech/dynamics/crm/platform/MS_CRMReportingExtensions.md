# CRMレポート拡張機能のインストール

- [TOP](MS_FrontPage) > [Dynamics CRM](MS_DynamicsCRM) > [CRMのインストールと構成](MS_CRMInstallation)
  - CRMレポート拡張機能のインストール
  - [CRMの高可用性オプション](MS_CRMHighAvailability)

## 概要

- [SSRS](MS_SSRS) をレポート・プラットフォームとして使用する。

- セットアップ時、若しくはセットアップ後にインストール可能。
- インストール先は [SSRS](MS_SSRS) のインストールされているサーバ。

- CRM レポート拡張機能をインストールした場合
  - カスタム・レポートの展開 / 作成、使用、スケジュールが可能になる。
  - [Fetch ベース](MS_CRMCustomization)のレポートをサポートし、\
    [委任の信頼](MS_ASPNETAndSSRS)を構成する必要がない。

- CRM レポート拡張機能をインストールしない場合
  - 追加の SQL ベースのレポートのアップロード＋実行のみ対応。

## クエリ

SQL ベース、[Fetch ベース](MS_CRMCustomization)のクエリを使用可能。

### SQLベースのレポート

組織データベースの[フィルター・ビュー](MS_CRMCustomization)を使用してデータを取得する。

設置型の Dynamics CRM のカスタム・レポート作成は、こちらが推奨される。

| 拡張機能のインストール | 既定のレポート | カスタム・レポート |
| --- | --- | --- |
| N | 使用不可、実行できない。 | スケジュールできない。アップロード・実行できる<br>（レポート拡張無しで唯一実行できる）。 |
| Y | 既定の組織を対象に発行。実行できる。 | スケジュール、アップロード・実行できる。 |

### Fetchベースのレポート

- Dynamics CRM 2011 でサポートされた FetchXML を使用してデータを取得する。
- [Dynamics CRM Online](MS_DynamicsCRMOnline) のカスタム・レポート作成は、こちらのみサポートされる。
- Dynamics CRM レポート・ウィザードでは、こちらのみサポートされる。

| 拡張機能のインストール | ウィザード・レポート | カスタム・レポート |
| --- | --- | --- |
| N | 使用不可 | アップロードできない。 |
| Y | スケジュール、作成・実行できる。 | スケジュール、アップロード・実行できる。 |

> **補足（2 つのクエリ方式の使い分け）**: 本ページの 2 つの表は、\
> **設置型かクラウドか**で選べる方式が変わることを示している。
>
> | | SQL ベース | Fetch ベース |
> | --- | --- | --- |
> | データ取得 | [フィルター・ビュー](MS_CRMCustomization)に SQL | FetchXML |
> | 設置型 | ○（推奨） | ○ |
> | [Online](MS_DynamicsCRMOnline) | **×** | ○（唯一の選択肢） |
> | 表現力 | 高い（結合・集計が自由） | 低い（CRM のクエリ機能の範囲） |
> | セキュリティ | ビュー経由で担保 | CRM の権限がそのまま効く |
>
> [Online](MS_DynamicsCRMOnline) で SQL ベースが使えないのは、\
> **DB に直接アクセスさせないため**である\
> （[CRMのサポート・テクノロジ](MS_CRMSupportingTechnologies)の\
> 「テーブルへの直接クエリはサポートされない」と同じ理由が、\
> クラウドではより厳格に適用されている）。
>
> したがって、**将来クラウドへ移す可能性があるなら、\
> 設置型でも Fetch ベースで作っておく**方が移行時の手戻りが少ない。\
> これは[移行性評価作業](MS_MigratabilityAssessmentTasks)で言う\
> 「移行性を先に見ておく」という考え方の一例になる。

## 既定のレポート

既定のレポートは全て SQL ベースのレポート。

しかし、[Dynamics CRM Online](MS_DynamicsCRMOnline) は、\
[フィルター・ビュー](MS_CRMCustomization)がサポートされないので、\
レポートの作成やカスタマイズに [Fetch ベース](MS_CRMCustomization)のレポートのみをサポートする。

> **移行メモ（正誤）**: 元ページの「全て、既定のレポートは全て SQL ベースの…」は\
> 「全て」の重複と判断し、整理した。

## カスタマイズ

以下を使用してレポートの作成やカスタマイズが可能。

- Dynamics CRM レポート・ウィザード（[Fetch ベース](MS_CRMCustomization)のみサポートされる。）
- SQL Server 2008 Report Builder 2.0
- SQL Server 2008 R2 Report Builder 3.0
- SQL Server 2012 Report Builder
- SQL Server BI Developer Studio（SQL Server 2008, SQL Server 2008 R2 用）
- SQL Server データ ツール（SQL Server 2012）
- サードパーティーの [RDL](MS_SSRS) エディター

## 要件

### インストール

- サーバに 1 回だけインストールできる。
- [SSRS](MS_SSRS) の 1 インスタンスにリンクできる。
- 複数の展開で [SSRS](MS_SSRS) の共有はできない。
- 1 サーバ・複数組織の場合、[SSRS](MS_SSRS) の共有は可能。

### 構成

- 小規模構成：Dynamics CRM サーバ、[SQL Server](MS_SQLServer)、[SSRS](MS_SSRS) 共存

  ↓ 後で分割することも可能。

- 中規模構成：Dynamics CRM サーバ、[SQL Server](MS_SQLServer) ＋ [SSRS](MS_SSRS) 分割
- 大規模構成：Dynamics CRM サーバ、[SQL Server](MS_SQLServer)、[SSRS](MS_SSRS) 分割

### セキュリティ

[SQL Server](MS_SQLServer)、[SSRS](MS_SSRS) の実行アカウントを使用。\
（Dynamics CRM コンポーネントを実行しないように？？）

> **補足（元ページの「？？」について）**: 著者が疑問符を付けている箇所だが、\
> 意図は **CRM のサービス アカウントと [SSRS](MS_SSRS) の実行アカウントを\
> 分けるべき**という最小権限の原則にあると読める。\
> [CRMのインストールと構成](MS_CRMInstallation)でも\
> 「各サービスに対してそれ以外では使用しない特権の低いアカウントを使用する」\
> とされており、同じ方針である。

### カスタマイズ

[Fetch ベース](MS_CRMCustomization)のレポートの開発には、

- SQL Server BI Developer Studio（SQL Server 2008, SQL Server 2008 R2 用）
- SQL Server データ ツール（SQL Server 2012）

の開発ツールがインストールされている環境に、\
Dynamics CRM Report Authoring 拡張のインストールが必要。

この機能は、Dynamics CRM サーバに FetchXML 入出力するために使用される。

### アップグレード

2011 → 2013 アップグレードは一括アップグレードがサポートされない。\
＃ 2011 アンインストール後、2013 をインストールする。

> **補足**: [CRMのアップグレード（2011→2013）](MS_CRMUpgrade2011To2013)も参照。\
> レポート拡張機能だけ「アンインストール → 再インストール」になる点は、\
> アップグレード手順の中で見落としやすい。

## インストール

### 必要な権限

ドメイン管理者である必要はないが、\
ローカルコンピューターの Administrators グループの\
メンバとなっているユーザとしてドメインにログオンしてインストール。

### インストール手順

`SetupSrsDataConnector.exe` を起動

- 更新プログラムを取得する（推奨）
- 使用許諾条件（同意）
- 構成データベースサーバの指定
- [SSRS](MS_SSRS) インスタンス名の指定
- Microsoft Update 基本設定の選択
  - 更新プログラムの確認に Microsoft Update を使用する（推奨）
  - Microsoft Update を使用しない（[WSUS](MS_WSUS)、[SCCM](MS_SystemCenter)、手動の場合）
- インストールの場所の設定
- システムのチェック
- サービス中断の警告
- 準備の完了 → インストール → 完了

## 参考

- 本 Wiki 内
  - [CRMのインストールと構成](MS_CRMInstallation)
  - [CRMのサーバ機能](MS_CRMServerRoles)
  - [CRMのサポート・テクノロジ](MS_CRMSupportingTechnologies)
  - [CRMのカスタマイズ](MS_CRMCustomization)
  - [SSRS](MS_SSRS)
  - [ASP.NETとSSRSの連携と認証](MS_ASPNETAndSSRS)

---

Tags: Dynamics CRM
