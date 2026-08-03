# DX設計のポイント

- [TOP](DNET_FrontPage)
- 戻る（[サービス](DNET_Service)、[SaaS設計のポイント](DNET_SaaSDesignPoints) > 要素技術、[DXのポイント](DNET_DXPoints) > DX設計のポイント、[ユースケース検証（DX系）](DNET_DXUseCases)）

## 概要

DX（デジタルトランスフォーメーション）を実現するための設計ポイントを整理します。

## 詳細

### SaaSとの共通項は多い

[SaaS設計のポイント](DNET_SaaSDesignPoints)と共通する設計要素が多数あります。

### SaaSと異なる点

#### 現実世界の取り込み

[DXのポイント](DNET_DXPoints)では見えてこなかったが、

- **現実世界を取り込みつつある**
  - 運用技術（OT）と情報技術（IT）の融合
  - 情報技術（IT）による下記への関与
    - 「行動」
    - 「知識・経験」
    - 「モノ」

- **要素技術系との関連が増えてきている**
  - [IoT](DNET_IoT) (Internet of Things)
  - [ビッグデータ](DNET_BigData)
  - [人工知能（AI）](DNET_ArtificialIntelligence)
    - [機械学習（machine learning）](DNET_MachineLearning)（意思決定支援等）
    - [深層学習（deep learning）](DNET_DeepLearning)（画像・音声認識等）

#### ２つのアーキテクチャ！？

##### データ・パイプライン

現時点（≒ 2020年ぐらい）では、DXって、≒ データ・パイプラインを構築するんだよね？と言う感が強い。...と言うのも、[IoT](DNET_IoT)、[ビッグデータ](DNET_BigData)、[BI / AI](DNET_BIAI)の要素が含まれるため。

`DNET_DataPipeline.md`

##### ハブ＆メッセージ・サービス

より高度なシステムに、「OTとITを組み合わせデジタルソリューションを実現する」ハブ＆メッセージ・サービスがある。

`DNET_HubAndMessageService.md`

#### IoT、ビッグデータ、BI / AI

ある意味、DXあるある要素技術とも言える。

- [IoT](DNET_IoT)
- [ビッグデータ](DNET_BigData)
- [BI / AI](DNET_BIAI)

## 参考

### デジタルトランスフォーメーション

- [デジタルトランスフォーメーション - Wikipedia](https://ja.wikipedia.org/wiki/%E3%83%87%E3%82%B8%E3%82%BF%E3%83%AB%E3%83%88%E3%83%A9%E3%83%B3%E3%82%B9%E3%83%95%E3%82%A9%E3%83%BC%E3%83%A1%E3%83%BC%E3%82%B7%E3%83%A7%E3%83%B3)

- [DX（デジタルトランスフォーメーション）とは？言葉の意味を事例を交えてわかりやすく解説 | モンスター・ラボ DXブログ](https://monstar-lab.com/dx/about/digital_transformation/)

### デジタルトランスフォーメーション（DX）：FUJITSU JOURNAL（富士通ジャーナル）

#### DX入門編

- [①今更聞けないデジタルトランスフォーメーションの定義とは？](https://blog.global.fujitsu.com/jp/2019-09-26/01/)
- [②企業が今、デジタルトランスフォーメーションに取り組むべき3つの理由](https://blog.global.fujitsu.com/jp/2019-09-26/02/)

#### 「Data×AI」

- [DX実現を加速する【前編】データ価値を最大化する目的志向型とは？](https://blog.global.fujitsu.com/jp/2019-09-10/01/)
- [先行事例から見る【後編】データを活用したビジネス成果の出し方](https://blog.global.fujitsu.com/jp/2019-09-10/02/)

#### 日本のDXは本当に遅れているのか？「DXサーベイ」から見る900社の実態

- [【前編】](https://blog.global.fujitsu.com/jp/2020-04-17/01/)
- [【後編】](https://blog.global.fujitsu.com/jp/2020-04-17/02/)

#### DXを推進するポイントは？先進事例から成功への近道を探る

- [【前編】](https://blog.global.fujitsu.com/jp/2020-06-12/01/)
- [【後編】](https://blog.global.fujitsu.com/jp/2020-06-12/02/)

---

Tags: 移行, DX, デジタルトランスフォーメーション, アーキテクチャ