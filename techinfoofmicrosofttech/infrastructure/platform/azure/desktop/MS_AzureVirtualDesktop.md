# Azure Virtual Desktop（AVD）

- 戻る（[OA-LANとAzureのVNETの分離](MS_OALANAndAzureVNet)）
  - [Azure Bastion](MS_AzureBastion)
  - ~~Windows Virtual Desktop（WVD）~~
  - Azure Virtual Desktop（AVD）

## 概要

- インターネットからの接続のためのシン・クライアントの DaaS
- リモートワーク用なので、業務用として利用される。

> **補足（AVD が解決するもの）**: [OA-LANとAzureのVNETの分離](MS_OALANAndAzureVNet) で\
> 述べられている「画面だけ渡して分断する」方式を、\
> **クラウド上のマネージド サービスとして提供する**もの。
>
> ```
> 【従来（RDS）】自前で RDS-GW / 接続ブローカー / セッション ホストを構築・保守
> 【AVD】       コントロール プレーンは Microsoft が管理
>               利用者はセッション ホスト（VM）だけを持つ
> ```
>
> [リモートデスクトップサービス](MS_RemoteDesktopServices) の\
> [接続ブローカー](MS_RDConnectionBroker)・[ゲートウェイ](MS_RDGateway)・\
> [Web アクセス](MS_RDWebAccess)・[ライセンス](MS_RDLicensing)に\
> 相当する部分をまるごと Microsoft が持つ、という理解が近い。

## 詳細

- コントロールプレーンが、[RDS-GW](MS_OALANAndAzureVNet) 的な役割を果たす。
- RDP のリダイレクトの制御は[グループ・ポリシー](MS_GroupPolicy)や RDP プロパティを使用して行う。
- ネイティブではインターネット環境が必要になる。
- サードパーティ製のプロダクトを使用して完全な閉域化が可能。
  - Citrix Cloud with AVD
  - Vmware Horizon Cloud with AVD

> **補足（最新化 / 閉域化について）**: 「ネイティブでは完全な閉域化ができない」\
> という原文の指摘は、当時は正しかったが**現在は解消されている**。
>
> **AVD の Private Link**（[Azure Private Link](MS_AzurePrivateLink)）が\
> 一般提供され、
>
> - クライアント → コントロール プレーン（フィード / 接続ブローカー）、
> - セッション ホスト → コントロール プレーン、
>
> の両方を**私設 IP 経由に閉じられる**ようになった。\
> したがって、閉域化のためだけにサードパーティ製品を入れる必要は\
> 現在は薄れている。
>
> **補足（構成の要点）**:
>
> | 要素 | 誰が持つか |
> | --- | --- |
> | **コントロール プレーン**（ブローカー、ゲートウェイ、診断） | **Microsoft**（無償。VM 代のみ） |
> | **セッション ホスト**（実際のデスクトップ VM） | **利用者**（VM とディスクの課金） |
> | **ID**（[Entra ID](MS_AzureActiveDirectory) / AD DS） | 利用者 |
> | **プロファイル**（FSLogix ＋ [Azure Files](MS_AzureStorage)） | 利用者 |
>
> **ライセンス**は Windows 10/11 Enterprise の\
> マルチセッション権を含む M365 / Windows E3 以上が必要で、\
> [RD ライセンス](MS_RDLicensing)（CAL）とは体系が異なる。
>
> **FSLogix によるプロファイル コンテナー**が実務上の要点で、\
> 「どのセッション ホストに繋がっても同じ環境が出る」ことを\
> これで実現する。ここの設計（[Azure Files](MS_AzureStorage) の性能）が\
> 使用感を大きく左右する。

## 参考

- 新しくなった WVD（Windows Virtual Desktop）を\
  使ってみましょう - アルファテック・ソリューションズ株式会社\
  https://www.alphatec-sol.co.jp/blog-wvd-202009/

### NE + Azure

- Azure Virtual Desktop（AVD 旧 Windows Virtual Desktop）とは！\
  Microsoft の DaaS がついに公開︕︖\
  https://cloud.nissho-ele.co.jp/vdiblog/windows-virtual-desktop/
- テレワークで Azure Virtual Desktop（AVD 旧 Windows Virtual Desktop）を\
  利用するメリット！よくある質問も解説\
  https://cloud.nissho-ele.co.jp/vdiblog/telework_wvd_merit/
- Microsoft AVD（旧 WVD – Windows Virtual Desktop）と\
  Amazon Workspaces の 6 つの違いを解説\
  https://cloud.nissho-ele.co.jp/vdiblog/wvd_workspaces_6differences/

### Microsoft Learn

- Azure Virtual Desktop のドキュメント\
  https://learn.microsoft.com/ja-jp/azure/virtual-desktop/
- Azure Virtual Desktop で Private Link を使用する\
  https://learn.microsoft.com/ja-jp/azure/virtual-desktop/private-link-overview

---

Tags: 移行, インフラストラクチャ, クラウド, Azure, セキュリティ, 通信技術
