# IoT

- 戻る（[サービス](DNET_Service)）
  - [SaaS設計のポイント](DNET_SaaSDesignPoints) > [要素技術](DNET_ElementalTechnologies)
  - [DXのポイント](DNET_DXPoints) > [DX設計のポイント](DNET_DXDesignPoints)、[ユースケース検証（DX系）](DNET_UseCaseVerificationDX)
    - IoT
    - [ビッグデータ](DNET_BigData)
    - [BI / AI](DNET_BIAI)

## 概要

時代はIoTのハズ？

## 詳細

### 効果の段階

IoTがもたらす効果が4段階に進化する

#### 監視

離れた場所にあるモノの状態を遠隔からモニタリングできる状態

#### 制御

通信を介した外部からの指示でモノを操作できる、\
または、一定の状態を観測したときに決められた\
動作を自動で行うようになっている状態

#### 最適化

蓄積されたデータと観測したデータをもとに、\
人間が与えた基準に基づく望ましい状態を自ら見つけ、\
モノの様態を最適に保つことのできる状態

#### 自律化

目標値などの最低限の指示のみ与えれば、細かな条件や基準がなくても、\
自律的に最適な状態を判断し、モノ同士が協調して動作できる状態

### IoTデバイス

#### センサー

- [センサー](DNET_Sensor)

デバイス上のセンサー

#### 通信規格

- [IoTデバイスの通信](DNET_IoTDeviceCommunication)

- [IoTゲートウェイ](#iotゲートウェイ)とデバイス間の通信のための通信規格

　※ IoTゲートウェイが不要の場合、IoTデバイスは、\
　直接インターネットに接続して、[IoTサーバ](#iotサーバ)と通信する。

#### 通信プロトコル

- IoTゲートウェイとデバイス間の通信のための通信プロトコル\
  （[IoT関連の通信プロトコル](MS_IoTCommunicationProtocols)を参照）

　※ IoTゲートウェイは各プロトコルのブローカとして機能することがある。

#### [Raspberry Pi](DNET_RaspberryPi)、[Raspbian](DNET_Raspbian)

- [Node-RED On Rasbian](DNET_NodeREDOnRaspbian)
- [.NET On Raspbian](MS_DotNetOnRaspbian)

### ゲートウェイとサーバ

#### IoTゲートウェイ

IoTデバイスを集約し、インターネットに接続

#### IoTサーバ

IoTデバイス、IoTゲートウェイから、データを受信する。

### アーキテクチャ

#### [IoT Edge Computing](DNET_IoTEdgeComputing)

以下はいずれも [IoT Edge Computing](DNET_IoTEdgeComputing)の該当節を参照。

- デバイス（＝モノ）層\
  前述の[IoTデバイス](#iotデバイス)と同じ。

- エッジ / フォグ層\
  [IoTゲートウェイ](#iotゲートウェイ)を強化したモノ。

- クラウド層\
  SaaS形態のアリモノが増えてきている。

#### [IoTデバイスの認証](DNET_IoTDeviceAuthentication)

#### [データ・パイプライン](DNET_DataPipeline)

#### [Microsoft Azure IoT](MS_AzureIoT)

#### 資格

> **移行メモ**: 元ページでは見出しのみで本文が無い（書きかけ）。

#### 参考

- IoTアーキテクチャ入門

  - 【第1回】IoTとは? - 本質と価値に迫る\
    https://www.hulft.com/special-column/iot-architecture_01

  - 【第2回】IoT構築時に考えるべきポイント\
    https://www.hulft.com/special-column/iot-architecture_02

  - IoTアーキテクチャ、4つの例

    - 【第3回】(上)\
      https://www.hulft.com/special-column/iot-architecture_03

    - 【第4回】(下)\
      https://www.hulft.com/special-column/iot-architecture_04

  - 【第5回】プロトコルの選択肢と検討ポイント\
    https://www.hulft.com/special-column/iot-architecture_05

  - 【第6回】IoTシステムでのファイル転送\
    https://www.hulft.com/special-column/iot-architecture_06

  - 【第7回】IoTシステムでの適用シーン\
    https://www.hulft.com/special-column/iot-architecture_07

> **移行メモ（正誤）**: 元ページでは【第7回】のURLが【第6回】と同じ\
> `iot-architecture_06` になっていたため、`_07` に修正した。

## 用語

### M2M、CPS

#### M2M

以下のようなシステム

- 機器同士が人間の介在無しにコミュニケーションをして動作
- ビッグデータ、AIを経由しないで、センサー情報から直ちにレスポンス

#### CPS

CPS (Cyber-Physical System) ≒ IoTだが、

- 「現実世界の情報」と「サイバー空間の情報」の融合に重点を置いている。

- アセットアバター（ビッグデータ、AI部分）はあるとして、\
  その結果を、現実世界にフィードバックする所までを含む。

- 現実世界にフィードバックする機器はアクチュエーターと呼ばれる\
  （[高度午前Ⅰ - 応用情報の過去問（３年分）](DNET_AdvancedAM1AppliedInfoPastExams)の該当節を参照）。

### アセットアバター

#### アセット

資産（IoT の Things、モノの部分）の属性情報

#### アセットアバター

アセットの[デジタルツイン](#デジタルツイン)

#### デジタルツイン

- フィジカル空間の情報をIoT技術を駆使して、\
  ほぼリアルタイムでサイバー空間に送り、\
  サイバー空間内に再現したフィジカル空間の環境。

- 「人工知能（AI）：予測・診断・最適化」で使用される。

> **移行メモ**: 元ページはこの箇所から
> `index.php?人工知能（AI）：予測・診断・最適化` へリンクしていたが、
> 当該ページは元 Wiki のダンプに存在しない（リンク切れ）。
> 関連する内容は [人工知能（AI）](DNET_ArtificialIntelligence) にある。

#### 参考

- MONOist（モノイスト）
  - いまさら聞けない「デジタルツイン」 (1/2)\
    https://monoist.atmarkit.co.jp/mn/articles/1808/08/news043.html
  - IoT基盤のアーキテクチャを体系化、ソフトウェア群提供\
    https://monoist.atmarkit.co.jp/mn/articles/1710/05/news018.html

## 参考

### 関連する[要素技術](DNET_ElementalTechnologies)

- [電子工作](DNET_Electronics)
- [CPUアーキテクチャ](DNET_CPUArchitecture)
- [ビッグデータ](DNET_BigData)
- [人工知能（AI）](DNET_ArtificialIntelligence)
- [データ・パイプライン](DNET_DataPipeline)

### 複数のWebサービスを連携させるツール

- [複数のWebサービスを連携させるツール](DNET_WebServiceIntegrationTools)
- [IFTTT](DNET_IFTTT)
- Zapier
- myThings
- Microsoft Flow

### [IoT](MS_IoT) - マイクロソフト系技術情報 Wiki

以下はいずれも [IoT](MS_IoT) の該当節を参照。

- 組込系Windows
- 組込系Linux
- 組込系ファームウェア
- [Microsoft Azure IoT](MS_AzureIoT)
- [IoT関連の通信プロトコル](MS_IoTCommunicationProtocols)\
  MQTT、CoAP、XMPP、AMQP、SNMP、REST API（HTTP）

---

Tags: 移行, サービス, DX, IoT, 開発基盤
