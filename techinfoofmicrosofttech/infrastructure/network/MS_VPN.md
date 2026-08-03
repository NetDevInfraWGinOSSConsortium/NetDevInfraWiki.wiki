# VPN

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [通信技術](MS_CommunicationTechnologies)
  - [メール](MS_Mail)
  - VPN
  - [ネットワーク機器一覧](MS_NetworkDeviceList)

## 概要

- Virtual Private Network、仮想プライベートネットワーク、仮想専用線とも呼ばれる。
- 公衆網に跨って、プライベートネットワークを拡張する技術、およびそのネットワーク。
  - イントラネットなどのプライベートネットワークが、
  - 本来公的なネットワークであるインターネットに跨って、
  - 専用線で接続されているかのような管理上のポリシーの恩恵（機能的・セキュリティ的）が実現される。

### プロトコル

- 暗号化通信
  - SSH（`MS_SSH.md`）
  - [SSL/TLS](MS_SSLTLS)
  - [IPsec](MS_IPsec)
- [トンネリング](MS_Tunneling)
  - [PPTP](MS_PPTP)
  - SSTP（[SSTP](MS_SSTP)）
  - [L2TP](MS_L2TP)
  - L2F
- その他：[MPLS](#mpls)

> **補足（最新化）**: PPTP は MS-CHAPv2 の脆弱性により安全でないとされ、
> Windows Server 2025 / Windows 11 では PPTP・L2TP がリモートアクセス VPN の既定から
> 非推奨（deprecated）となった。新規は IKEv2 / SSTP、または
> **WireGuard** などのモダンなプロトコルを検討する。

### 種類

| # | VPN | 回線 | 構築 | アクセス回線 | 帯域 | 技術等 | レイヤ | プロトコル |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 専用線 | 専用線 | 専用線を引く | 専用線 | ギャランティ型<br>（帯域を確保） | － | L2 | IP以外も可 |
| 2 | 広域イーサネット | 閉域網 | 各社サービスを利用 | 多種多様<br>（高速デジタル、Ethernet、ATM、フレッツ等） | ギャランティ型 | [VLAN](MS_NetworkBasics)、[MPLS](#mpls)、PBB 等 | L2 | IP以外も可 |
| 3 | IP-VPN | 閉域網 | 各社サービスを利用 | 同上 | ギャランティ型 | [MPLS](#mpls) | L3 | IPのみ<br>（カプセル化によりIP以外も可） |
| 4 | エントリーVPN | 閉域網 | 各社サービスを利用 | ADSL、FTTH等 | ベストエフォート型<br>（トラフィック状況により変化） | [MPLS](#mpls) | L3 | 同上 |
| 5 | インターネットVPN | 広域網 | インターネット契約<br>＋[VPN Gateway](#vpn-gateway)などの調達 | ADSL、FTTH等 | ベストエフォート型 | インターネット | L3 | 同上 |

## 網での分類

### IP-VPN

- レイヤー3（L3）で使うプロトコルはIPだけ
- 通信事業者のIP網の中で、[MPLS](#mpls)網を利用する。
- [MPLS](#mpls)の付加機能により、ギャランティ型のVPNを実現する。

### エントリーVPN

- [IP-VPN](#ip-vpn) と [インターネットVPN](#インターネットvpn)の中間
- 網はベストエフォート型のセキュアな閉域網だが、
  - QoS制御を除く[MPLS](#mpls)の制御を受けている。
  - モノによってインターネットの場合もある。

### インターネットVPN

- 拠点間の経路にインターネットを含むVPN
- ベストエフォートで別途[VPN Gateway](#vpn-gateway)が必要になるが廉価

## 機器での分類

### IPsec-VPN

- [IPsec](MS_IPsec)によるVPN
- モードによって特徴とユースケースが異なる。

#### トランスポート・モード

- データの暗号化（メッセージ認証）を、クライアントが直接行う。
  - すべてのクライアントにVPNソフトウェアをインストールする必要があるが、
  - モバイル端末からのアクセスなどには利用しやすい。
- 暗号化（メッセージ認証）\
  すべての通信で
  - データは暗号化（メッセージ認証）されているが、
  - IPヘッダの暗号化（メッセージ認証）は行われない。

#### トンネル・モード

- データの暗号化（メッセージ認証）を、VPNゲートウェイで行う。
  - ネットワークを構成する必要があるが、
  - クライアント端末はVPNの存在を意識しない。\
    クライアントは、暗号化（メッセージ認証）されていないデータを送信する。
- 暗号化（メッセージ認証）
  - ローカルネットワーク内の通信は暗号化（メッセージ認証）されない。
  - VPNゲートウェイ間通信でのみ暗号化（メッセージ認証）される。\
    データ及び受信クライアントあてのIPヘッダはカプセル化される。

### SSL-VPN

- [SSL/TLS](MS_SSLTLS)によるVPN
  - 特定ソフトウェアとSSL-VPNサーバ間のVPN
  - [SSL-VPNサーバ毎にデジタル証明書](MS_Certificate)を組み込む必要がある。
- [IPsec](MS_IPsec) の NAT / NAPT問題が無い。

#### 方式

[IPsec](MS_IPsec)による一般的なVPNとは異なる。

- リバースプロキシ方式（HTTPSのリバース・プロキシ）
  - SSL確立：Webブラウザを用いて、リモートアクセス端末とSSL-VPNサーバー間でSSLを確立。
  - 仕組み：Webブラウザでリモートアクセス端末のユーザ認証
  - 用途の制限：Webブラウザ上で動作するアプリケーションしか使用できない
- ポート・フォワーディング（[SSL/TLS](MS_SSLTLS)）\
  プロトコル毎のクライアント（専用アプリケーション）を使用する。\
  これが、ローカル・プロキシとして動作するようなケースもある。
  - SSL確立：JavaアプレットなどのクライアントとSSL-VPNサーバー間でSSLを確立。
  - 仕組み：XXXX over SSL/TLSに変換する際にポート変換する。
  - 用途の制限：通信中にポート番号が変わるアプリケーションは使えない。
- L2フォワーディング
  - SSL確立：仮想NICとSSL-VPNサーバー間でSSLを確立。
  - 仕組み：SSL-VPNクライアントソフトウェアをインストールし、\
    仮想NICでL2パケットを上位層のHTTPSでカプセル化する。
  - 用途の制限：殆どのアプリケーションを使用できる。

> **補足（最新化）**: Java アプレットは全ブラウザでサポートが終了しているため、
> 現在のポート・フォワーディング方式は
> 専用のネイティブ クライアント（エージェント）で実装されている。

#### プロトコル

[SSL/TLSを使用するアプリケーション層プロトコル](MS_SSLTLS)をサポート。

- HTTPSの場合\
  リバース・プロキシ的なSSL-VPNサーバーを配置すれば、ブラウザ（クライアント）から直接アクセス可能。
- メーラー系（ポートフォワーディングを行う専用アプリケーション）
  - SMTPS(SMTP over SSL/TLS)
  - POP3S(POP3 over SSL/TLS)
  - IMAPS(IMAP over SSL/TLS)
- [FTPS](MS_FTP)(FTP over SSL/TLS)\
  ポートフォワーディングを行う専用アプリケーション。
- LDAPS(LDAP over SSL/TLS)

### VPN Gateway

（[Azure の VPN Gateway](MS_VPNGateway)）

- [トンネル・モード](#トンネルモード)が用いられる。
- [トランスポート・モード](#トランスポートモード)や、[SSL-VPN](#ssl-vpn)は用いられない。
- 以下の様なパターンがある。
  - Site-to-Site VPN (S2S)
  - Point-to-Site VPN (P2S)
  - VNet-to-VNet VPN (V2V)

## MPLS

- 以下の様な付加機能を持つ
  - 到達性の制御（VLAN的な機能）
  - 障害回復機能（ルーティングによる）
  - 多種のネットワークの集約（IP網以外のパケット網の集約）
  - トラフィック・エンジニアリング（各種QoS制御）
  - マルチキャスト（IPマルチキャスト）
- 参考
  - [Multi-Protocol Label Switching - Wikipedia](https://ja.wikipedia.org/wiki/Multi-Protocol_Label_Switching)
  - [MPLS - MPLSの概要](https://www.infraexpert.com/study/mpls1.html)

## 参考

- [Virtual Private Network - Wikipedia](https://ja.wikipedia.org/wiki/Virtual_Private_Network)
- [様々なVPNの比較（IPsec-VPN，SSL-VPN） - Qiita](https://qiita.com/yuyasat/items/81c32d7e235af97515c0)
- [在宅勤務を実現するリモート・アクセスVPN構築術：最終回 Windows OSで作るVPNサーバ - ＠IT](https://atmarkit.itmedia.co.jp/ait/articles/1109/01/news146.html)
- [VPNプロトコルの比較と特徴 - PPTP, L2TP, SSTP, IKEv2, OpenVPN](https://bestvpn.jp/vpn-protocol/)

---

Tags: インフラストラクチャ, セキュリティ, 暗号化, 通信技術
