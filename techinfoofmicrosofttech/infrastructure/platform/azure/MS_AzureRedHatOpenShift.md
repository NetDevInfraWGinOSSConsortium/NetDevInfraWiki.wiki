# Azure Red Hat OpenShift

- 戻る（[AzureのPaaS](MS_AzurePaaS)）
  - Azure Red Hat OpenShift
  - [Azure Kubernetes Service (AKS)](MS_AKS)

## 概要

（記載なし）

## 詳細

（記載なし）

> **移行メモ**: 原典は「概要」「詳細」「参考」の見出しのみで、\
> 本文は参考リンク 1 件のみである。\
> 以下の補足で概要を補っておく。

> **補足（ARO とは何か）**: **Azure Red Hat OpenShift（ARO）**は、\
> **Red Hat OpenShift を Azure 上のマネージド サービスとして提供**するものである。\
> Microsoft と Red Hat が**共同で運用・サポート**する点が特徴で、\
> 障害時の窓口が一本化される。
>
> OpenShift 自体は Kubernetes のディストリビューションであり、\
> Kubernetes に**企業利用向けの機能を上乗せ**したものと理解するとよい。
>
> | | **AKS** | **ARO（OpenShift）** |
> |---|---|---|
> | 中身 | **素の Kubernetes** | **Kubernetes + OpenShift の追加機能** |
> | ビルド機能 | **無い**（別途 CI が要る） | **ある**（S2I：Source-to-Image、BuildConfig） |
> | Web コンソール | 簡易 | **高機能な開発者向けコンソール** |
> | 認証・マルチテナント | 自分で構成 | **Project 単位で分離。標準で厳格** |
> | ルーティング | Ingress を自分で入れる | **Route が標準搭載** |
> | サポート | Microsoft | **Microsoft ＋ Red Hat の共同** |
> | 費用 | AKS の管理は無料（ノード代のみ） | **OpenShift のライセンス料が上乗せ** |
> | 制御プレーンの管理 | Azure が管理 | Azure/Red Hat が管理 |
>
> 選択の判断は概ね次のようになる。
>
> | 状況 | 選択 |
> |---|---|
> | Azure で Kubernetes を使いたい | **AKS**（既定） |
> | **オンプレの OpenShift 資産・運用ノウハウがある** | **ARO**（同じ操作感で移行できる） |
> | マルチクラウドで**同一の基盤**を使いたい | ARO（OpenShift は各クラウド／オンプレで動く） |
> | Kubernetes の運用自体を避けたい | Container Apps（[AzureのPaaS](MS_AzurePaaS)） |
>
> ARO が「Open PaaS」に分類されているのは、\
> **特定クラウドに閉じない PaaS 基盤**（ベンダ ロックインの回避）という\
> 位置付けによる。実際、OpenShift はオンプレミス、AWS、\
> Google Cloud でも同じものが動く。
>
> なお、ARO には**最低構成の下限**（コントロール プレーン 3 ノード＋\
> ワーカー 3 ノード）があり、**小規模な検証には向かない**。\
> 費用面での前提が AKS とは大きく異なる点に注意が要る。

## 参考

### OpenShift

- [OpenShift（.NET開発基盤部会 Wiki）](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?OpenShift)

---

Tags: 移行, クラウド, コンテナ, Azure, AKS
