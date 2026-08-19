# Power BI

- 戻る
  - Microsoft Power Platform（`MS_PowerPlatform.md`）
    - Power Apps（`MS_PowerApps.md`）
    - Power BI
    - Power Automate（Microsoft Power Platform（`MS_PowerPlatform.md`））
    - Power Virtual Agents（Microsoft Power Platform（`MS_PowerPlatform.md`））
  - [AzureのBI系サービス](MS_AzureBIServices)
    - Power BI
    - [Azure Analysis Services](MS_SSAS)
    - [Azure Data Explorer](MS_AzureDataExplorer)
    - [Elastic on Azure](MS_ElasticOnAzure)
    - [Azure Synapse](MS_AzureSynapse)

## 概要

> **補足（原文が空欄のため、補う）**: Microsoft の\
> **セルフサービス BI（ビジネス インテリジェンス）**の中核製品。\
> 「データを繋いで、整えて、可視化して、共有する」までを一通り担う。
>
> ```
> [データソース] ──▶ [ Power BI Desktop ]  ── 発行 ──▶ [ Power BI サービス ]
>  SQL / Excel /        ・接続（Power Query）              ・レポート共有
>  Web / SaaS …          ・モデリング（DAX）                ・ダッシュボード
>                        ・可視化                           ・スケジュール更新
> ```
>
> 本ページが 2 つの文脈（Power Platform（`MS_PowerPlatform.md`） と\
> [AzureのBI系サービス](MS_AzureBIServices)）から参照されているのは、\
> Power BI が**業務部門のツール**であると同時に\
> **Azure のデータ基盤の出口**でもあるためである。

## 詳細

> **補足（原文が空欄のため、要点を補う）**
>
> ### 製品構成
>
> | 名称 | 位置づけ |
> | --- | --- |
> | **Power BI Desktop** | **無償**の Windows アプリ。レポートを作る |
> | **Power BI サービス**（クラウド） | 発行・共有・スケジュール更新。**Pro / PPU ライセンス**が要る |
> | **Power BI Mobile** | 閲覧用アプリ |
> | **Power BI Report Server** | **オンプレミス**でホストする版（[SSRS](MS_SSRS) の系譜） |
> | **Power BI Embedded** | 自社アプリにレポートを埋め込む（Azure リソースとして課金） |
>
> ### ライセンスの落とし穴
>
> **「Desktop が無償だから Power BI は無償」ではない**。\
> 他人とレポートを共有する時点でライセンスが要る。
>
> | ライセンス | できること |
> | --- | --- |
> | 無償 | 自分の作業領域でのみ利用（共有不可） |
> | **Pro** | ユーザー単位。共有・共同作業の基本 |
> | **PPU（Premium Per User）** | Pro ＋ 大容量・高頻度更新・AI 機能 |
> | **Premium 容量 / Fabric 容量** | 容量単位。**閲覧者に Pro が不要**になる |
>
> 「全社に配りたい」場合、ユーザー単位では高額になるため\
> **容量ライセンス（Premium / Fabric）に切り替える**判断が必要になる。
>
> ### 3 つの言語
>
> Power BI を扱ううえで出てくる言語が 3 つあり、混同しやすい。
>
> | 言語 | 何に使うか |
> | --- | --- |
> | **M**（Power Query 式） | **データの取得と整形**（ETL 相当） |
> | **DAX** | **メジャー・計算列**（集計ロジック） |
> | T-SQL 等 | データソース側のクエリ |
>
> つまづきやすいのは **DAX** で、Excel の関数に似て見えるが\
> **フィルター コンテキスト**という独自の評価規則を持つ。\
> 「合計は合うのに、内訳の合計が合わない」といった現象は\
> ほぼこの理解不足に起因する。
>
> ### 接続モード
>
> | モード | 動作 | 向く場面 |
> | --- | --- | --- |
> | **インポート** | データを Power BI 内に取り込む | **既定。最も速い** |
> | **DirectQuery** | 都度データソースに問い合わせる | 大容量・リアルタイム性が要る |
> | **ライブ接続** | [Analysis Services](MS_SSAS) 等のモデルに直結 | 全社共通モデルを使う |
> | **複合モデル** | 上記の混在 | 集計はインポート、明細は DirectQuery |
>
> **DirectQuery はデータソースに負荷をかける**（閲覧のたびにクエリが飛ぶ）ため、\
> [Azure Synapse](MS_AzureSynapse) 等の側でのチューニングが前提になる。
>
> ### 現在の位置づけ（Microsoft Fabric）
>
> **Microsoft Fabric** の登場により、Power BI は\
> **Fabric の一機能（可視化レイヤー）**として位置づけ直された。\
> データセットは **セマンティック モデル**に改称され、\
> **OneLake** 上のデータを直接参照する **Direct Lake** モードが加わっている\
> （インポートの速さと DirectQuery の鮮度を両立する方式）。

## 参考

### microsoft.com

- Power BI\
  https://www.microsoft.com/ja-jp/power-platform/products/power-bi

#### Microsoft Learn

- Power BI のドキュメント\
  https://learn.microsoft.com/ja-jp/power-bi/
- DAX の基本\
  https://learn.microsoft.com/ja-jp/dax/dax-overview
- Power BI の接続モード（Direct Lake を含む）\
  https://learn.microsoft.com/ja-jp/fabric/fundamentals/direct-lake-overview

### [AzureのBI系サービス](MS_AzureBIServices)

### ビジネス インテリジェンス（BI）（`DNET_BusinessIntelligence.md`）

---

Tags: 移行, ツール類, その他、開発の色々, EUC
