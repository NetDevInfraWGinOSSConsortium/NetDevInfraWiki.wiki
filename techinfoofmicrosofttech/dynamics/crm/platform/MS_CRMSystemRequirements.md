# CRMのシステム要件と必須テクノロジ

- [TOP](MS_FrontPage) > [ビジネス・アプリケーション](MS_BusinessApplications) > [Dynamics](MS_Dynamics) > [Dynamics CRM](MS_DynamicsCRM)
  - CRMのシステム要件と必須テクノロジ
  - [CRMのインストールと構成](MS_CRMInstallation)

## 概要

[Dynamics CRM](MS_DynamicsCRM) のシステム要件と必須テクノロジについて説明します。

> **移行メモ（本ページ群の対象バージョン）**: 本ページ以下の CRM 系ページは、\
> **Microsoft Dynamics CRM 2013 / 2015 のオンプレミス版**を対象に書かれている。\
> 現在、この製品ラインは **Dynamics 365（クラウド前提）** に移行しており、\
> オンプレミス版（Dynamics 365 Customer Engagement on-premises）も\
> 提供が終息に向かっている（→ [Dynamics](MS_Dynamics)）。\
> 以下は**当時の設置型構築の記録**として読むこと。\
> ただし、後述の「役割を分けて配置する」「サービスの実行アカウントを最小権限にする」\
> といった考え方自体は、現在の業務システム構築でも通用する。

### 計画の概要

#### チームの役割

- 管理職
  - ビジネス・プロセスへのマッピング
  - 既定値の決定、カスタマイズの特定

- プロジェクト管理者
  - リソース管理
    - ヒト
    - モノ
    - カネ
  - QCD 管理
    - 品質管理
    - コスト管理
    - タイム管理
  - 組織管理

  - カスタマイズ技術スタッフ
    - 計画
    - 実行

  - ネットワーク技術スタッフ
    - [Active Directory](MS_ActiveDirectory)
    - Internet Facing Deployment (IFD) 構成

> **移行メモ（正誤）**: 元ページの「ビジネス・プロセスヘのマッピング」は、\
> 「ヘ」（カタカナ）が「へ」（ひらがな）の誤入力と判断し、修正した。

> **移行メモ（構造）**: 元ページでは「カスタマイズ技術スタッフ」「ネットワーク技術スタッフ」が\
> 「プロジェクト管理者」の配下にネストされていたが、\
> 内容から見て**管理職・プロジェクト管理者と並ぶ役割**と思われる。\
> 判断が分かれるため、階層は元のまま残した。

#### サービス

提供者

- 独立系ソフトウェアベンダ（ISV）
- Microsoft パートナー
- 付加価値再販業者
- コンサルタント

#### Microsoft Dynamics Sure Step methodology

- [Microsoft Dynamics Sure Step methodology](https://msdn.microsoft.com/en-us/library/dd979122.aspx)

Microsoft パートナー向けサービス

- 完全な実装方法論
  - プロジェクト管理の規範
  - 実地検証済みベストプラクティス

- 提供
  - 方法論
  - トレーニング
  - ツール
    - 展開
    - 構成
    - アップグレード・移行

> **補足**: Sure Step は Dynamics 製品の導入方法論だったが、\
> **現在は提供終了**しており、後継として\
> **Dynamics 365 Implementation Guide**（および FastTrack プログラム）が\
> 位置づけられている。

## 必須テクノロジ・要件（各ページ）

- [CRMのエディションとライセンス](MS_CRMEditionsAndLicensing)
- [CRMのサポート・テクノロジ](MS_CRMSupportingTechnologies)
- [CRMのサーバ機能](MS_CRMServerRoles)
- [CRMのサーバ要件](MS_CRMServerRequirements)
- [CRMのクライアント要件](MS_CRMClientRequirements)

## 参考

- 本 Wiki 内
  - [Dynamics CRM](MS_DynamicsCRM)
  - [CRMのインストールと構成](MS_CRMInstallation)
  - [CRMの高可用性オプション](MS_CRMHighAvailability)

> **移行メモ**: 元ページには `Tags:` 行が無かったため、\
> 元 Wiki のタグ語彙にある `Dynamics CRM` を付与した\
> （以下、本フェーズで移行した CRM 系ページも同様）。

---

Tags: Dynamics CRM
