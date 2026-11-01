# OA-LANとAzureのVNETの分離

- 戻る
  - [Azure Subscriptionの管理@エンプラ](MS_AzureSubscriptionMgmt)
  - [Azureの仮想ネットワーク > VNETに接続する。](MS_AzureVirtualNetwork)
    - [VPN Gateway](MS_VPNGateway)
    - [Azure ExpressRoute](MS_AzureExpressRoute)
    - [Azure Peering Service](MS_AzurePeeringService)
    - [仮想ネットワーク ピアリング](MS_AzureVNetPeering)
    - [Azure Private Link](MS_AzurePrivateLink) / [Endpoint](MS_AzurePrivateEndpoint)
    - OA-LANとAzureのVNETの分離

## 概要

- 大手などの OA-LAN はセキュリティ・レベルの異なる\
  ネットワークの接続を IT 部門が許さないケースが多い。

- このため、「[オンプレ延伸](MS_FgCF)」なる環境をクラウドに作るというのも、\
  単純に、「OA-LAN」と「[AzureのVNET](MS_AzureVirtualNetwork)」を [VPN](MS_VPN) 接続すれば\
  いいという話にはならない。

> **補足（なぜ単純につなげないのか）**: VPN で直結すると、\
> **OA-LAN と Azure VNET が同一のセキュリティ境界になってしまう**。\
> つまり OA 端末が 1 台マルウェアに感染しただけで、\
> クラウド上の業務システムまで到達可能になる\
> （[FgCF](MS_FgCF) の言う**ラテラル・ムーブメント**）。
>
> ```
> 【単純な VPN 接続】
>   OA 端末 ─── VPN ─── Azure VNET  … 感染が横に広がる
>
> 【本ページの方式】
>   OA 端末 ─▶ RDS-GW（画面転送で分断）─▶ Azure VNET
>              ↑ ファイル・クリップボードを遮断できる
> ```
>
> 要点は「**経路をつなぐ**」のではなく「**画面だけ渡して分断する**」こと。

## 詳細

### [RDS-GW](#rds-gw) ＋ [VNET 接続](#vnet-接続)

- イントラ（OA-LAN）からの接続

- RDP 接続の所で分離するのには、
  - [RDS-GW](#rds-gw) を導入、分離し、
  - そのセグメントから、[VNET 接続](#vnet-接続)を行う

  > 方式を採用することが多い。

#### RDS-GW

- [RDS](MS_RemoteDesktopServices) の GW には、\
  [クライアント リソースのリダイレクト](MS_RemoteDesktopServices)を止める機能を持つモノがある。
- この様な、RDS-GW を用いると、ファイルの持ち出しなどの防止が可能になる。

- 例：
  - RD ゲートウェイ、[リモート デスクトップ ゲートウェイ](MS_RDGateway)
  - [Azure Virtual Desktop（AVD）のコントロール・プレーン](MS_AzureVirtualDesktop)

> **補足（何を止められるか）**: RDP のリダイレクトは\
> グループ ポリシーや [RD ゲートウェイ](MS_RDGateway) の\
> **RD CAP（接続承認ポリシー）** で個別に無効化できる。
>
> | リダイレクト対象 | 止めると |
> | --- | --- |
> | ドライブ | ローカル PC へのファイル持ち出しを遮断 |
> | クリップボード | コピー＆ペーストによる持ち出しを遮断 |
> | プリンター | 印刷による持ち出しを遮断 |
> | USB / ポート | デバイス経由の持ち出しを遮断 |
>
> ただし**画面キャプチャは防げない**ため、\
> 「完全な持ち出し防止」ではなく「経路の限定と抑止」と理解すべきである。\
> 厳格な要件では、[FgCF](MS_FgCF) が挙げる\
> 「DaaS 録画型の行動ログ取得」と組み合わせる。

#### VNET 接続

[RDS-GW](#rds-gw) を経由させた後に [VNET 接続](MS_AzureVirtualNetwork)する。

### シン・クライアント

- インターネットからの接続
- [VDI](#vdi) や [DaaS](#daas) 等のソリューションがある。

#### VDI

自社で運用するシン・クライアントを VDI と呼ぶ。

#### DaaS

サービス事業者が提供するシン・クライアントを DaaS と呼ぶ。

- [DaaS](#daas) は [VDI](#vdi) より
  - スケーラビリティがある。
  - コストは利用頻度に依存する。

- マイクロソフトは、元来、
  - ファット・クライアント（≒ Windows）推し。

  - しかし、インターネットからの接続のための\
    シン・クライアントの DaaS をリリースしている。
    - [Azure Bastion](MS_AzureBastion)
    - [Azure Virtual Desktop（AVD）](MS_AzureVirtualDesktop)

> **移行メモ（補足）**: [Azure Bastion](MS_AzureBastion) は\
> 厳密には DaaS（デスクトップ配信サービス）ではなく、\
> **ブラウザから VM へ RDP/SSH するための踏み台サービス**である。\
> デスクトップ環境そのものを提供するわけではない。
>
> | | [Azure Bastion](MS_AzureBastion) | [AVD](MS_AzureVirtualDesktop) |
> | --- | --- | --- |
> | 提供物 | **既存 VM への接続経路** | **デスクトップ / アプリそのもの** |
> | 主な用途 | 管理・保守作業 | エンドユーザの業務端末 |
> | ライセンス | 不要 | Windows / M365 のライセンスが必要 |
>
> 原文が「管理端末、保守端末向き（他の DaaS はリモワなどの業務用）」と\
> 述べているとおり、**用途で使い分ける**のが正しい。

#### 参考

- VDI（デスクトップ仮想化）と DaaS の違いとは | NE + Azure\
  https://cloud.nissho-ele.co.jp/vdiblog/vdi_daas/

---

Tags: 移行, インフラストラクチャ, クラウド, セキュリティ, 通信技術, Azure
