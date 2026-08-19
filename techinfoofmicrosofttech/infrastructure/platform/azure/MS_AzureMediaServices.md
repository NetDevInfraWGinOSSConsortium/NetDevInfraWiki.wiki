# Azure Media Services

- 戻る（[Azure](MS_Azure)）

## 概要

メディア（大規模なビデオ）のワークフロー\
（インデックス作成、パッケージ化、保護、ストリーミング）を処理する\
クラウドベースのプラットフォーム

> **補足（最新化 / 重要）**: **Azure Media Services は 2024 年 6 月末で\
> 提供終了**した。以下は当時の記録である。
>
> 移行先として案内されているのは次のとおり。
>
> | 機能 | 移行先 |
> | --- | --- |
> | エンコード・パッケージング・配信 | **パートナー製品**（Bitmovin、Hive、Peer5、Theo、Uniqcast 等） |
> | **Video Indexer** | **Azure AI Video Indexer**（独立したサービスとして継続） |
> | Azure Media Player | 提供終了（各パートナーのプレーヤーへ） |
>
> なお、[AzureのCDN](MS_AzureCDN) でも触れたとおり、\
> 「Azure だけで DRM 付き動画配信を完結させる」構成は\
> **現在は取れない**点に注意が要る。

## 詳細

### 認証と保護

#### 認証

[Azure Active Directory](MS_AzureActiveDirectory) を使用できるらしい。

#### 保護

各種、DRM サービスと連携できるらしい。

- PlayReady
- Widevine
- FairPlay
- AES-128

> **補足（なぜ DRM が 3 種類も要るのか）**: 動画の DRM は\
> **再生環境ごとに対応方式が違う**ため、複数を用意する必要がある。
>
> | DRM | 主な対応環境 |
> | --- | --- |
> | **PlayReady** | Microsoft（Edge、Windows、Xbox） |
> | **Widevine** | Google（Chrome、Android） |
> | **FairPlay** | Apple（Safari、iOS、tvOS） |
> | AES-128 | 汎用の共通鍵暗号（**DRM ではなく単なる暗号化**） |
>
> つまり「全ブラウザ・全デバイスで保護配信したい」なら\
> **3 種すべてに対応する**必要がある（マルチ DRM）。\
> Media Services はこれを一括で扱えるのが利点だった。
>
> **AES-128 だけは性質が異なる**点に注意。\
> 鍵を渡せば復号できるため、\
> 「盗み見を防ぐ」ことはできても「保存・再配布を防ぐ」ことはできない。\
> 厳密な権利保護が要件なら DRM が必須になる。

### Video Indexer

AI でメタデータの自動生成ができる。

#### ビデオ

#### オーディオ

#### マルチチャンネル

> **補足**: [Cognitive Services](MS_AzureCognitiveServices) の\
> 視覚・音声・言語の各機能を動画に対してまとめて適用し、
>
> - **音声の文字起こしと翻訳**、
> - **話者の識別**、
> - **画面内の文字（OCR）・物体・顔の検出**、
> - **シーンの切れ目、キーワード、トピック**、
>
> といったメタデータを自動生成する。\
> 「動画を検索可能にする」のが狙いで、\
> 現在は **Azure AI Video Indexer** として単独で継続提供されている。

### Azure Media Player

Azure Media Services からメディア コンテンツを再生する Web ビデオ プレーヤー

### Azure Media Services Explorer

アセット管理用のアプリケーション

## 参考

- Azure Media Services で動画配信を試す！！\
  https://www.cloudou.net/azure-media-services/ams002/

### YouTube

- Azure | Azure Media Services 基礎 | IoT / Data / AI 編03 [#くらでべ]
  - (前編) https://www.youtube.com/watch?v=_5BQHXv43lk
  - (後編) https://www.youtube.com/watch?v=odh5b9aW18E

  - PPT
    - https://www.slideshare.net/dahatake/azure-media-services-1
    - https://www.slideshare.net/dahatake/azure-media-services-2

### Qiita

- 【Azure】AzureMediaServices でライブストリーム配信\
  https://qiita.com/Sansuusetto/items/dd607bf07201509d3ec6

- Azure Media Services のライブ配信はいったいいくらかかるのか\
  https://qiita.com/komiyasa/items/0f943b358dc5b234817c

- 毎年恒例イベントを Azure Media Services を使ってオンラインで\
  https://qiita.com/tetsuya-ooooo/items/d62a983da9887050c6ca

### microsoft.com

#### Microsoft Learn

- Azure Media Services（提供終了）\
  https://learn.microsoft.com/ja-jp/azure/media-services/latest/azure-media-services-retirement

- Azure AI Video Indexer のドキュメント\
  https://learn.microsoft.com/ja-jp/azure/azure-video-indexer/

---

Tags: 移行, インフラストラクチャ, クラウド, 通信技術, Azure
