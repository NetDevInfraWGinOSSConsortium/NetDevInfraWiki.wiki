# マイクロソフト認定資格プログラムについて調査した。

- 戻る（[Microsoft Partner Network](MS_MicrosoftPartnerNetwork)）
  - マイクロソフト認定資格プログラムについて調査した。
  - [Microsoft Partner Network の コンピテンシーを調査した。](MS_MPNCompetency)
  - [Microsoft Partner Network の アクション パックを調査した。](MS_MPNActionPack)

## 概要

MCP（マイクロソフト認定資格プログラム : Microsoft Certified Program）について\
調査した。\
※ 旧制度の MCP（マイクロソフト認定プロフェッショナル :\
Microsoft Certified Professional）とは異なる。

> **補足（この体系も既に廃止されている）**: 本ページが整理している\
> **MTA / MCSA / MCSE / MCSD の体系は、2021 年 6 月末で\
> 大半が廃止**された（MTA は 2022 年 6 月末）。\
> 現在の体系は **ロールベース認定**で、次の 3 層になっている。
>
> | 層 | 例 |
> | --- | --- |
> | **Fundamentals** | AZ-900、[AI-900](MS_AzureAI900)、DP-900、SC-900 |
> | **Associate** | AZ-104（管理者）、AZ-204（開発者）、[AI-102](MS_AzureAI102) |
> | **Expert** | AZ-305（ソリューション アーキテクト）、AZ-400（DevOps） |
>
> 旧体系との対応をあえて言えば\
> **MTA ≒ Fundamentals、MCSA ≒ Associate、MCSE/MCSD ≒ Expert** だが、\
> 新体系は「製品」ではなく **「職務（ロール）」で区切る**点が\
> 根本的に異なる。\
> また、**Associate 以上は 1 年ごとの無償更新（オンライン評価）が必須**に\
> なった（旧体系は取得したら期限なし、または長期）。
>
> なお、[GitHub 資格](MS_GitHubCertification)は\
> Microsoft 認定とは**別体系**である。

## MCP

MCSA 認定資格と MCSE/MCSD 認定資格で構成される資格の総称

### 認定レベル

#### MTA

MTA（マイクロソフト テクノロジー アソシエイト）

- エントリーレベルの認定資格
- 熱心な技術者、および基本的なテクノロジ概念の知識を求める人を対象とした認定
- 幅広い角度からテクノロジの基本的な概念を扱い、コアとなる技術知識を評価
- 3 つのトラックがある。
  - IT インフラストラクチャ
  - データベース
  - デベロッパー

#### MCSA

マイクロソフト認定ソリューションアソシエイト

- エントリーレベルの仕事を求める人を対象
- 上位の認定（下記 MCSE/MCSD）を取得するために事前に取得すべき必須要件\
  上位の認定の専門分野によって必要になる MCSA 認定資格が異なる。

- 現在リリースされている MCSA 認定資格
  - Cloud Platform
  - Web Applications
  - Universal Windows Platform
  - Windows Server 2008
  - Windows Server 2012
  - Windows Server 2016
  - Windows 10
  - SQL Server 2012/2014
  - SQL 2016 Database Development
  - SQL 2016 Database Administration
  - SQL 2016 Business Intelligence Development
  - Office 365
  - Linux on Azure

#### MCSE/MCSD

- 5 年程度の実務経験を積んだエキスパートを対象とし、5 つの専門分野がある。

- MCSE\
  マイクロソフト認定ソリューションエキスパート
  - インフラ・エンジニア向け
  - オンプレミスとクラウドの両方の複数のテクノロジにわたる\
    革新的なソリューションを構築する能力を実証する。

  - 専門分野
    - Data Management and Analysis\
      オンプレミスとクラウド ベースのデータ製品・サービスに関するスキルを実証
    - Cloud Platform and Infrastructure\
      Windows Server と Microsoft Azure に関するスキルを実証
    - Productivity\
      Office 365、SharePoint、Exchange、Skype for Business に関するスキルを実証
    - Mobility\
      Windows クライアントおよび Enterprise Mobility Suite に関するスキルを実証

- MCSD\
  マイクロソフト認定ソリューションデベロッパー
  - デベロッパー向け
  - 専門分野
    - App Builder\
      Web アプリおよびモバイル アプリ開発に関するスキルを実証

> **移行メモ（数の不一致）**: 「5 つの専門分野がある」とあるが、\
> 実際に列挙されているのは MCSE の 4 つ＋ MCSD の 1 つで、\
> 合わせて 5 つと数えていると読める。\
> また MCSD の項に「・・・」という空の箇条書きがあったため省いた。

#### MCSM

日本国内での試験は実施されていない。

> **補足（MCSM とは）**: MCSM は **Microsoft Certified Solutions Master** で、\
> MCSE の上位にあたる最上位資格だった\
> （さらに上に MCA：Microsoft Certified Architect があった）。\
> 実技試験と口頭試問を含む厳しいもので、\
> **2016 年に MCSM / MCA ともに廃止**されている。

### 認証カテゴリ

#### Data

BI の特殊な指向についてのデリバリー、デプロイ、サポートに対する認証

#### Cloud

Azure 上の SaaS のための Infrastructure と Software に対する認証

#### Mobility

大企業向けの強力で安全な Mobility 管理ソリューションに対する認証

#### 生産性

Microsoft Office と Hybrid ソリューションの展開に対する認証

#### Business

Microsoft Dynamics テクノロジーに対する認証

#### App Builder

SES 的なアプリケーション開発のリソース提供能力に対する認証

> **補足（認証カテゴリは MPN 側の分類）**: この 6 カテゴリは、\
> 資格そのものではなく\
> [MPN のセンター オブ エクセレンス](MS_MPNCompetency)に対応する分類である。\
> **パートナーがどのコンピテンシーを取るかによって、\
> 社員に取らせるべき資格が決まる**という関係になっており、\
> 本ページが MPN の配下に置かれているのはそのためである。

## 参考

- マイクロソフト認定プロフェッショナル - Wikipedia\
  https://ja.wikipedia.org/wiki/マイクロソフト認定プロフェッショナル

- IT 人材ラボ
  - マイクロソフトの認定資格制度「MCP」の資格体系を整理してみた\
    https://itjinzai-lab.jp/article/detail/31
  - マイクロソフト認定資格 マイクロソフト認定プロフェッショナル（MCP）とは\
    https://itjinzai-lab.jp/article/detail/30

- マイクロソフト社の IT 技術者向け新資格体系を探る | Think IT（シンクイット）\
  https://thinkit.co.jp/story/2013/01/10/3910

- IT 認定 | MCP | マイクロソフト\
  https://www.microsoft.com/ja-jp/learning/certification-overview.aspx
- マイクロソフト認定資格試験一覧\
  https://www.microsoft.com/ja-jp/learning/exam-list.aspx

- 元ネットワークエンジニアの MCSE 取得への道\
  (MCSA 編その 1 及び Windows Server 2012 70-410 始動編) -\
  Windows2012(MCSA) 学習記録\
  http://neshikakuget.blog.fc2.com/blog-entry-183.html

> **移行メモ（リンク切れ）**: `microsoft.com/ja-jp/learning/` 配下は\
> Microsoft Learn（`learn.microsoft.com/ja-jp/credentials/`）へ\
> 移行しており、上記 URL は失効している。\
> 当時の記録としてそのまま残す。

### 本 Wiki 内

- [Microsoft Partner Network](MS_MicrosoftPartnerNetwork)
- [Microsoft Partner Network の コンピテンシーを調査した。](MS_MPNCompetency)
- [Azure AI 資格（AI-900）](MS_AzureAI900)
- [GitHub 資格](MS_GitHubCertification)

---

Tags: Microsoft Partner Network
