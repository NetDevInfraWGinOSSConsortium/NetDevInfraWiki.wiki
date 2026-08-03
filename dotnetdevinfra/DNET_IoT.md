# IoT (Internet of Things)

- [TOP](DNET_FrontPage)
- 戻る（[サービス](DNET_Service)、[SaaS設計のポイント](DNET_SaaSDesignPoints) > 要素技術、[DXのポイント](DNET_DXPoints) > [DX設計のポイント](DNET_DXDesignPoints)、[ユースケース検証（DX系）](DNET_DXUseCases) → IoT、[ビッグデータ](DNET_BigData)、[BI / AI](DNET_BIAI)）

## 概要

時代はIoTのハズ？

Internet of Things（モノのインターネット）- 様々な「モノ」がインターネットに接続され、情報交換することで相互に制御する仕組み。

## 詳細

### 効果の段階

IoTがもたらす効果が4段階に進化する

#### 監視

離れた場所にあるモノの状態を遠隔からモニタリングできる状態

#### 制御

通信を介した外部からの指示でモノを操作できる、または、一定の状態を観測したときに決められた動作を自動で行うようになっている状態

#### 最適化

蓄積されたデータと観測したデータをもとに、人間が与えた基準に基づく望ましい状態を自ら見つけ、モノの様態を最適に保つことのできる状態

#### 自律化

目標値などの最低限の指示のみ与えれば、細かな条件や基準がなくても、自律的に最適な状態を判断し、モノ同士が協調して動作できる状態

### IoTデバイス

#### センサー

デバイス上のセンサー

`DNET_Sensor.md`

#### 通信規格

IoTゲートウェイとデバイス間の通信のための通信規格

`DNET_IoTDeviceCommunication.md`

※ IoTゲートウェイが不要の場合、IoTデバイスは、直接インターネットに接続して、IoTサーバと通信する。

#### 通信プロトコル

IoTゲートウェイとデバイス間の通信のための通信プロトコル

※ IoTゲートウェイは各プロトコルのブローカとして機能することがある。

#### Raspberry Pi、Rasbian

- `DNET_RaspberryPi.md`
- `DNET_Rasbian.md`
- `DNET_NodeREDOnRasbian.md`
- [.NET On Rasbian](MS_DotNetOnRaspbian)

### ゲートウェイとサーバ

#### IoTゲートウェイ

IoTデバイスを集約し、インターネットに接続

#### IoTサーバ

IoTデバイス、IoTゲートウェイから、データを受信する。

### アーキテクチャ

#### IoT Edge Computing

`DNET_IoTEdgeComputing.md`

- **デバイス（＝モノ）層**  
  前述のIoTデバイスと同じ。

- **エッジ / フォグ層**  
  IoTゲートウェイを強化したモノ。

- **クラウド層**  
  SaaS形態のアリモノが増えてきている。

#### IoTデバイスの認証

`DNET_IoTDeviceAuthentication.md`

#### データ・パイプライン

`DNET_DataPipeline.md`

#### Microsoft Azure IoT

[Microsoft Azure IoT](MS_MicrosoftAzureIoT)

#### 資格

IoT関連の資格情報

#### 参考

- IoTアーキテクチャ入門
  - [【第1回】IoTとは? - 本質と価値に迫る](https://www.hulft.com/special-column/iot-architecture_01)
  - [【第2回】IoT構築時に考えるべきポイント](https://www.hulft.com/special-column/iot-architecture_02)
  - IoTアーキテクチャ、4つの例
    - [【第3回】(上)](https://www.hulft.com/special-column/iot-architecture_03)
    - [【第4回】(下)](https://www.hulft.com/special-column/iot-architecture_04)
  - [【第5回】プロトコルの選択肢と検討ポイント](https://www.hulft.com/special-column/iot-architecture_05)
  - [【第6回】IoTシステムでのファイル転送](https://www.hulft.com/special-column/iot-architecture_06)
  - [【第7回】IoTシステムでの適用シーン](https://www.hulft.com/special-column/iot-architecture_06)

## 用語

### M2M、CPS

#### M2M

以下のようなシステム

- 機器同士が人間の介在無しにコミュニケーションをして動作
- ビッグデータ、AIを経由しないで、センサー情報から直ちにレスポンス

#### CPS

CPS (Cyber-Physical System) ≒ IoTだが、

- 「現実世界の情報」と「サイバー空間の情報」の融合に重点を置いている

- アセットアバター（ビッグデータ、AI部分）はあるとして、その結果を、現実世界にフィードバックする所までを含む

- 現実世界にフィードバックする機器はアクチュエーターと呼ばれる

### アセットアバター

#### アセット

資産（IoT の Things、モノの部分）の属性情報

#### アセットアバター

アセットのデジタルツイン

#### デジタルツイン

- フィジカル空間の情報をIoT技術を駆使して、ほぼリアルタイムでサイバー空間に送り、サイバー空間内に再現したフィジカル空間の環境

- [人工知能（AI）：予測・診断・最適化](DNET_ArtificialIntelligence)で使用される

#### 参考

- MONOist（モノイスト）
  - [いまさら聞けない「デジタルツイン」 (1/2)](https://monoist.atmarkit.co.jp/mn/articles/1808/08/news043.html)
  - [IoT基盤のアーキテクチャを体系化、ソフトウェア群提供](https://monoist.atmarkit.co.jp/mn/articles/1710/05/news018.html)

## 参考

### 関連する要素技術

- 電子工作 - `DNET_ElectronicWork.md`
- CPUアーキテクチャ - `DNET_CPUArchitecture.md`
- [ビッグデータ](DNET_BigData)
- [人工知能（AI）](DNET_ArtificialIntelligence)
- データ・パイプライン - `DNET_DataPipeline.md`

### 複数のWebサービスを連携させるツール

- IFTTT - `DNET_IFTTT.md`
- Zapier
- myThings
- Microsoft Flow

### IoT - マイクロソフト系技術情報 Wiki

[IoT - マイクロソフト系技術情報 Wiki](MS_IoT)

- 組込系Windows
- 組込系Linux
- 組込系ファームウェア
- Microsoft Azure IoT
- IoT関連の通信プロトコル：MQTT、CoAP、XMPP、AMQP、SNMP、REST API（HTTP）

---

Tags: 移行, IoT, モノのインターネット, センサー, エッジコンピューティング