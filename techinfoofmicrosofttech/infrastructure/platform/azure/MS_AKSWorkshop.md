# Azure Kubernetes Service ワークショップ

- 戻る（[Azure Kubernetes Service (AKS)](MS_AKS)）

## 概要

Microsoft Learn が提供する、AKS のハンズオン形式の学習コンテンツ。

> **補足（原文が空欄のため、要点を補う）**: 本ページは元 Wiki では\
> 参考リンクのみが置かれた状態だった。\
> ここでは、[AKSをセキュアに利用するためのテクニカルリファレンス](MS_AKSSecureReference) が\
> 「K8s は難しい」「一気通貫に 1 週間位かかる」と述べている文脈を踏まえ、\
> **学習の入口としての位置づけ**を補う。

## 詳細

> **補足**
>
> ### 何を学ぶものか
>
> ワークショップは、**アプリを AKS にデプロイして動かすまで**を\
> 一通り体験する構成になっている。おおむね次の流れ。
>
> ```
> ① AKS クラスタを作成する
> ② アプリのイメージを [ACR](MS_AzureContainerRegistry) に push する
> ③ Deployment / Service をデプロイする
> ④ Ingress で公開し、TLS を構成する
> ⑤ スケールと監視（[Container Insights](MS_AzureMonitor)）
> ```
>
> ### 本 Wiki の他ページとの関係
>
> 学習の順序としては、次のように読み進めるのが分かりやすい。
>
> | 段階 | ページ |
> | --- | --- |
> | ① まず動かす | **本ワークショップ**、[Azure Kubernetes Service (AKS)](MS_AKS) のチュートリアル |
> | ② 仕組みを理解する | [AKSをセキュアに利用するためのテクニカルリファレンス](MS_AKSSecureReference) |
> | ③ 権限を設計する | [AKSクラスタ作成・操作に必要な権限](MS_AKSClusterPermissions)、[AKS Master APIにAzAD認証を統合する。](MS_AKSMasterAPIAzAD) |
> | ④ 閉域化する | [プライベートAKSクラスタを作成する。](MS_PrivateAKSCluster)、[ACR（コンテナ・レジストリ）をプライベート化する。](MS_AKSPrivateACR)、[AKSのアウトバウンドをAzure Firewallで制限する。](MS_AKSOutboundFirewall) |
> | ⑤ 運用を計画する | [AKSのバージョン、サポート、基盤保守について。](MS_AKSVersionSupport) |
>
> ### 注意
>
> ワークショップは**動かすことが目的**なので、\
> パブリックなクラスタ・レジストリを前提に進む。\
> エンタープライズで実際に構築する際は、\
> ④ の閉域化と ③ の権限設計が別途必要になる点に注意。
>
> また、演習で作成したリソースは**課金され続ける**ため、\
> 終了後に必ずリソース グループごと削除すること。

## 参考

- Azure Kubernetes Service ワークショップ - Microsoft Learn\
  https://learn.microsoft.com/ja-jp/training/modules/aks-workshop/

---

Tags: 移行, クラウド, Azure, AKS, IaC
