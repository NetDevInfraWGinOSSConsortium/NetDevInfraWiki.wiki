# 高度午前 - 技術要素 - ネットワーク

- 戻る（[高度午前 - 技術要素](DNET_AdvancedAMTechElements)）

## 概要

技術要素 - ネットワーク（高度：午前Ⅰ、午前Ⅱ）

## 詳細

### 通信方式

#### ストレージ

- [ストレージ](DNET_Storage)

#### IEEE 802

- 多重アクセスと衝突回避方式

  - IEEE 802.3
    - CSMA/CD（信号を確認し衝突を検出）
    - 有線LANのアクセス方式

  - IEEE 802.5
    - トークンパッシング方式（トークンを使用）
    - 有線LANのアクセス方式

  - IEEE 802.11a/b/g/n（[無線LAN](MS_WirelessLAN)の該当節を参照）
    - CSMA/CA（電波を確認し衝突を回避）
    - 無線LANのアクセス方式

  - その他
    - LAPB：X.25パケット交換網
    - ...。

  > 衝突が頻繁に起きると、スループットが低下する。

- LAN接続時に使用する認証規格\
  IEEE 802.1X（[SC：対策技術 - 認証・アクセス制御](DNET_SCAuthAccessControl)の該当節を参照）

  - EAP（Extended authentication protocol）認証
    - 認証プロトコルを選択するプロトコル
    - データリンク層とAuthentication層の間に位置する。

  - 認証システムは、以下から構成される。

    - サプリカント（Supplicant）\
      認証クライアント・ソフトウェア。\
      接続しようとするパソコン上で必要。

    - オーセンティケータ\
      802.1Xに対応したLANスイッチ

    - 認証サーバ\
      認証を判断するサーバ\
      RADIUSまたはDIAMETER認証サーバも可

#### 変調・多重化方式

- 変調方式

  - CCK
    - Complementary Code Keying（相補型符号変調）
    - スペクトラム拡散の変調で情報要素をもたせ高速化する技法

- 多重化方式

  - FDM
    - Frequency Division Multiplex（周波数分割多重化）
    - 複数のデジタル信号をそれぞれ異なる周波数領域で送信するアナログ多重化技法

  - TDM
    - Time Division Multiplexing（時分割多重化）
    - 入力ストリームを分割し、それらを交互に並べて送信するデジタル多重化技法

  - SDM
    - Space Division Multiplex（空間分割多重化）
    - 有線通信の空間分割多重化（複数本の電線）
    - 無線通信の空間分割多重化（アレイアンテナ）\
      MIMO (multiple-input and multiple-output)\
      SIMO (single-input and multiple-output)\
      MISO (multiple-input and single-output)

  - CDM
    - Code Division Multiplexing（符号分割多重化）
    - スペクトラム拡散の変調により多重化する技法

  - OFDM（[無線LAN](MS_WirelessLAN)の該当節を参照）
    - Orthogonal Frequency Division Multiplexing（直交周波数分割多重化）
    - データをサブキャリアに分割し、周波数方向に並列に送信する技法

- 参考
  - Wikipedia
    - 変調方式\
      https://ja.wikipedia.org/wiki/%E5%A4%89%E8%AA%BF%E6%96%B9%E5%BC%8F
    - 多重化\
      https://ja.wikipedia.org/wiki/%E5%A4%9A%E9%87%8D%E5%8C%96

### 無線

以下は、いずれも[無線LAN](MS_WirelessLAN)の該当節を参照。

#### AP : Access Point

- [無線LAN](MS_WirelessLAN)

#### SSID

- BSS（Basic Service Set）と\
  ESS（Extended Service Set）
  - BSS-ID（Basic SSID）
  - ESS-ID（Extended SSID：拡張SSID）

- マルチSSID
  - マルチESS-ID
  - マルチBSS-ID

- ゲストSSID
- ローミング

#### WEP / WPA

- 暗号化
  - WEP
  - WPA
  - WPA2
  - WPA3

- モード
  - Personal
  - Enterprise

#### WPS

- [無線LAN](MS_WirelessLAN)の該当節を参照。

#### NFC

Near field communication（NFC）

- 狭義では、世界共通の規格の、非接触、P2P、の１ｍ程度の近距離無線通信
- ICチップを内蔵したNFCタグをNFCのリーダ・ライタで読・書する。
- RFIDというパッシブタイプのICタグを使用した個体識別の技術を使用する。

### QoS(Quality Of Service)

通信の品質を保証するQoS(Quality Of Service)

#### 帯域保証型

通信速度の最低限が保証されている通信サービス。

- 常に保証された最低速度以上の速度で通信が行われる。
- 高価である代わりに、質の高いサービスが受けれる。

#### 帯域確保型

定められた通信速度以上の速度を「可能な限り」提供することを約束するサービス。

- 帯域確保型は帯域保証型に比べて安価。
- 通信速度を約束しないさらに安価なサービスを[ベストエフォート型](#ベストエフォート型)と呼ぶ。

#### ベストエフォート型

通信速度を約束しないさらに安価なサービス

### トラフィック制御

#### アドミッション制御

通信をおこなう2者間で、指定の通信帯域が\
確保できるかどうかを判断することをいう。

#### 帯域制御

- シェービング\
  制限レートを超えたパケットは
  - I/Fのキューにバッファさせる。
  - 遅延が生じる可能性がある。

- ポリシング\
  制限レートを超えたパケットは
  - ドロップさせる。
  - またはパケットの優先度の変更を行う。

ポリシングもシェーピングもトークン・バケット機能を利用して、パケットレートを測定。

#### 優先制御

通信のリアルタイム性を実現する。

- パケットに優先度を付けて送出する
- パケットは送出する前に、キューに置く。
  - キューには優先度があり、
  - それに応じてパケットが送出される。

### TCP/IP

#### IPv4, v6

- [IPv4, v6](MS_IPv4v6)

#### TCP, UDP

- [TCP, UDP](MS_TCPUDP)

### 通信インフラ

[TCP/IP](#tcpip)のスタックで使う...。

#### ネットワーク機器

- [ネットワーク機器一覧](MS_NetworkDeviceList)

#### プロトコル（下記）

- [下記のプロトコル](#プロトコル)を参照。

#### DNS

- [DNSサーバ](MS_DNSServer)

- リソース・レコード

- FQDN : IPアドレス = n : n
  - 異なるFQDNに同じ一つの IPアドレスに対応付けることは可能。
  - 同じFQDNに複数の IPアドレスを対応付けることが可能（DNSラウンドロビン

### プロトコル

- PPP（[ネットワークの基礎編](MS_NetworkBasics)の該当節を参照）
- ARP, RARP（[ネットワークの基礎編](MS_NetworkBasics)の該当節を参照）
- スパニング ツリー（[スイッチの冗長化](MS_SwitchRedundancy)の該当節を参照）
- VoIP（[ネットワークの基礎編](MS_NetworkBasics)の該当節を参照）
- [その他、ネットワーク管理系プロトコル](#管理)
- その他、TCP/IPモデルの上位プロトコル\
  （[ネットワークの基礎編](MS_NetworkBasics)の該当節を参照）

### 計算問題

#### 伝送時間

- 構成図

  ```
  端末A <- (1   G Bit/sec) -> ┌───┐
                              │ホスト│
  端末B <- (100 M Bit/sec) -> └───┘
  ```

- ターンアラウンドタイム
  - 端末A : 100 msec
  - 端末B : 820 msec

- 通信速度(x)を求める。\
  ホストの処理時間(y)は、端末A・Bで同じ。

  - 連立方程式から

    ```
    x + y = 100
    10x + y = 820
    10x + (100 - x) = 820
    9x = 720
    x = 80
    ```

  - 選択肢から

| 端末 | 区分 | 選択肢1 | 選択肢2 | 選択肢3 | 選択肢4 |
| --- | --- | --- | --- | --- | --- |
| 端末A | 片道 | 10 | 20 | 30 | 40 |
| 端末A | 往復 | 20 | 40 | 60 | 80 |
| 端末A | ホスト | 80 | 60 | 40 | 20 |
| 端末B | 片道 | 370 | 380 | 390 | 400 |
| 端末B | 往復 | 740 | 760 | 780 | 800〇 |
| 端末B | ホスト | 80 | 60 | 40 | 20 |

#### ビット誤り率

（単位に注意）

- 単位時間あたりにXXXビット誤る。
- = 単位時間に誤るビット数 / 単位時間あたりの通信ビット数

#### 同時接続数

（単位に注意）

= １クライアント接続の単位時間当たりの平均通信データ量 / クライアント・サーバ間の帯域幅（単位時間あたりの通信データ量）

#### 論理回線の多重度

- 輪切りにして、各区間別の論理回線数のうち最小のモノになる。

- 経路の組合せから合計して応えるのは少々難しい。
  - 経路の多重度は、経路中の地点間の多重度の最小値になる。
  - 経路の組合せによって地点間の多重度を超えた地点間は、\
    新たな経路で使用できなくなるので、その考慮が必要になる。

### 管理

- NTP（[ネットワークの基礎編](MS_NetworkBasics)の該当節を参照）
- DHCP, BootP（[ネットワークの基礎編](MS_NetworkBasics)の該当節を参照）
- [ICMP](MS_ICMP)
- [ルーティング プロトコル](MS_RoutingProtocols)
- SNMP（[IoT関連の通信プロトコル](MS_IoTCommunicationProtocols)の該当節を参照）

#### Open Flow (SDN

- コントローラからネットワーク機器を制御
- SDNは仮想化技術と共に発展
- Openな仕様としてOpen Flowが登場
- 現在は、ベンダ独自仕様が優勢？

### 応用

※ 元 Wiki では見出しのみで、本文は書かれていない。

## 参考

### マイクロソフト系技術情報 Wiki

- [OSI参照モデル](MS_OSIReferenceModel)

- ネットワーク3部作
  - [ネットワークの基礎編](MS_NetworkBasics)
  - [Windowsネットワーク編](MS_WindowsNetworking)
  - [監視・パケット解析編](MS_NetworkMonitoringAndPacketAnalysis)

> **移行メモ**
>
> - 「Qos(Quality Of Service)」→「QoS(Quality Of Service)」に正した。
> - CDM の「OCode Division Multiplexing」→「Code Division Multiplexing」に正した。
> - 「帯域確保型」の「通信速度を約束しないさらに安価なサービスをと呼ぶ。」は、
>   直後の「ベストエフォート型」を指すため、その旨を補った。
> - 「単位時間に謝るビット数」→「誤るビット数」に正した。
> - 元 Wiki の行頭空白による構成図・連立方程式は、
>   フェンス付きコードブロックにした。
> - 元 Wiki の結合セル（`>`）を含む「選択肢から」の表は、
>   GitHub Wiki では再現できないため、端末の区別を列に展開して平坦な表にした。
> - 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
>   本文の無い見出し（他ページへのリンク）が並ぶだけの「プロトコル」「管理」配下は、
>   箇条書きにまとめた。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [無線LAN](MS_WirelessLAN) / [IPv4, v6](MS_IPv4v6) /
>   [TCP, UDP](MS_TCPUDP) / [ネットワーク機器一覧](MS_NetworkDeviceList) /
>   [DNSサーバ](MS_DNSServer) / [ネットワークの基礎編](MS_NetworkBasics) /
>   [スイッチの冗長化](MS_SwitchRedundancy) / [ICMP](MS_ICMP) /
>   [ルーティング プロトコル](MS_RoutingProtocols) /
>   [IoT関連の通信プロトコル](MS_IoTCommunicationProtocols) /
>   [OSI参照モデル](MS_OSIReferenceModel) /
>   [Windowsネットワーク編](MS_WindowsNetworking) /
>   [監視・パケット解析編](MS_NetworkMonitoringAndPacketAnalysis) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, 資格, 高度午前, 技術要素, ネットワーク, IEEE 802, IEEE 802.1X, 変調, 多重化, 無線LAN, SSID, WPA, NFC, QoS, 帯域制御, TCP/IP, DNS, SDN, OpenFlow
