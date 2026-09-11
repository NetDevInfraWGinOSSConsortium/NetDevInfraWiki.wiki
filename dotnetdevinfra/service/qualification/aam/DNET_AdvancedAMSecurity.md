# 高度午前 - 技術要素 - セキュリティ

- 戻る（[高度午前 - 技術要素](DNET_AdvancedAMTechElements)）

## 概要

情報セキュリティ（高度：午前Ⅰ、午前Ⅱ）

## 詳細

### 情報セキュリティ

#### 各種攻撃手法

- [各種攻撃手法](DNET_AdvancedAMSecurityAttacks)

#### 暗号・認証

- [暗号・認証](DNET_AdvancedAMSecurityCryptoAuth)

#### シャドーIT

IT部門などの管理下に無いITハード、ソフト、外部サービスなど。

### 情報セキュリティ管理

#### クラウドへのパッチ適用

- [SC：法制度 - 情報セキュリティ、ITサービス（規格と制度）](DNET_SCLawInfoSecITService)の該当節を参照。

#### 情報セキュリティ・リスク

- PMPのリスク（[PMP：共通](DNET_PMPCommon)の該当節を参照）と大体同じ。

- ただし、情報セキュリティ・リスクなので、\
  基本的には好機は含まれない（脅威のみ）。

- 当たり前だが、脆弱性とリスクは異なる。

#### CPとBCPの違い

- [SC：基礎](DNET_SCBasics)の該当節を参照。

#### 脆弱性情報データベース

- [脅威](DNET_SecurityThreats)の該当節を参照。

#### サイバー情報共有イニシアティブ

- [脅威](DNET_SecurityThreats)の該当節を参照。

#### サイバーレスキュー隊

- [SC：法制度 - 情報セキュリティ（法律とガイドライン）](DNET_SCLawInfoSecGuidelines)\
  の該当節を参照。

#### ISMS、ISO/IEC 27000 シリーズ

- [SC](DNET_SC)の該当節（知識）を参照。

#### その他、セキュリティ規格

- PMS (Personal information protection Management Systems)\
  （[SC：法制度 - 個人情報、マイナンバー（法律と制度）](DNET_SCLawPersonalInfoMyNumber)\
  の該当節を参照）

- PCI DSS (Payment Card Industry Data Security Standard)\
  （[SC：法制度 - 情報セキュリティ、ITサービス（規格と制度）](DNET_SCLawInfoSecITService)の該当節を参照）

### セキュリティ技術評価

#### コモンクライテリア (CC : Common Criteria)

- [SC：法制度 - 情報セキュリティ、ITサービス（規格と制度）](DNET_SCLawInfoSecITService)の該当節を参照。

#### FIPS140(FIPS PUB 140-2)

- [SC：法制度 - 情報セキュリティ、ITサービス（規格と制度）](DNET_SCLawInfoSecITService)の該当節を参照。

#### CVE、CWE、CVSS

- [脆弱性情報データベース](#脆弱性情報データベース)を参照。

#### 日本の評価・認証の制度・機関

評価・認証の制度・機関は、国別に存在するのが慣例らしい。

- ISMSの認証@日本（[SC：基礎](DNET_SCBasics)の該当節を参照）

- CC : Common Criteriaの認証@日本\
  （[SC：法制度 - 情報セキュリティ、ITサービス（規格と制度）](DNET_SCLawInfoSecITService)の該当節を参照）

- [FIPS140(FIPS PUB 140-2)](#fips140fips-pub-140-2)の認証@日本

#### その他、評価・認証制度

その他いろいろ

- Wi-Fi Alliance\
  Wi-Fi Protected Access（WPA）

- FIDO Alliance\
  FIDO Certified

- OpenID Foundation\
  OpenID Certified

### 情報セキュリティ対策

#### 各種攻撃手法（対策）

- [各種攻撃手法](DNET_AdvancedAMSecurityAttacks)

#### 無線LAN

- [無線LAN](MS_WirelessLAN)

#### DNSサーバの設定

- [SC：脆弱性](DNET_SecurityVulnerabilities)の該当節（対策（DNS））を参照。

#### SMTPサーバの設定

- [SC：脆弱性](DNET_SecurityVulnerabilities)の該当節（対策（電子メール））を参照。

#### アプリケーション

- デスクトップ

  - サンドボックス\
    外部から受け取ったプログラムを保護された領域で動作させることによって、\
    システムが不正に操作されるのを防ぐセキュリティ機構のことをいう。

- Web/APサーバー

  - WAF (Web Application Firewall)\
    [Webアプリケーションへの攻撃](#アプリケーションへの攻撃)を監視・阻止する。

#### アンチウィルスソフト

[ウィルス検出手法](#ウィルス検出手法)により、ウィルスを検疫し、隔離、削除する。

#### デジタル・フォレンジック

- 概要\
  インシデントレスポンスの法的紛争・訴訟に際し、電磁的記録の、
  - 証拠保全及び調査・分析を行うとともに、
  - 改ざん・毀損等についての分析・情報収集等を行う
  - 一連の科学的調査手法・技術

- コンピュータ・フォレンジック\
  デジタル・フォレンジックの中の小分野で、\
  デジタル製品の最新の状態を明らかにする。

  - （セキュリティ侵害）インジケーター\
    NW上またはOS内で観測された痕跡
    - ウィルス・シグネチャ
    - ファイルのMD5ハッシュ値
    - サーバのURLまたはドメイン名

### セキュリティ実装技術

#### SSL/TLS

- [SSL/TLS](MS_SSLTLS)

#### SSH / RDP

- [SSH](MS_SSH) / [RDP](MS_RDP)

#### VPN

- [VPN](MS_VPN)

SSH / TLS (SSL) / IPsec / PPTP / L2TP / L2F / MPLSなどを使用。

#### DNS

[前述の DNSサーバの設定](#dnsサーバの設定)

- DNSSEC (DNS Security Extensions)
- RFC2845: DNSにおける秘密鍵のトランザクション認証(TSIG)

#### メール

- [前述の SMTPサーバの設定](#smtpサーバの設定)

#### AAAフレームワーク

- AAAフレームワークの構成要素
  - 認証（Authentication）
  - 認可（Authorization）
  - 課金（Accounting）

- 以下が提供すべき機能を表す。
  - [RADIUS](#radius)
  - DIAMETER（RADIUSの後継）

#### RADIUS

RADIUS（Remote Authentication Dial In User Service）

- ネットワーク資源の利用の
  - 認証と、
  - 記録を、

  > ネットワーク上のサーバに一元化することを目的とした、IP上のプロトコル。

- 目的と利用
  - 元来は、ダイヤルアップ・インターネット接続サービスの実現を目的として開発
  - 昨今は、サービス提供者側設備で、認証と記録を実現するプロトコルとして幅広く利用。
    - 無線LAN、VLAN、
    - コンテンツ提供サービス
    - 常時接続方式のインターネット接続サービス

#### IDPS

- パケットキャプチャにより侵入を検知、防止する。
  - 侵入検知システム (IDS : Intrusion Detection System)
  - 侵入防止システム (IPS : Intrusion prevention system)

- オープンソースのIDPS であるSnortの例
  - パケットキャプチャ部\
    ネットワーク上を流れるパケットを収集する。
  - プリプロセッサ部\
    キャプチャしたパケットを解析し易い形に正規化する。
  - 検知エンジン部\
    正規化されたパケットを相関分析する。
  - アウトプットプロセッサ部\
    パケットが攻撃だと判断された場合、管理者にアラートする。

#### ファイア・ウォール

- ファイアウォールの方式

  - ステートフル・インスペクション方式\
    パケット・フィルタリングを拡張したもの。\
    TCP/IP通信のセッション状態に適合したパケットのみ通過させる。

  - トランスポート・ゲートウェイ方式\
    特定のプロトコルのみを通過させる

  - アプリケーション・ゲートウェイ方式\
    アプリケーション・プロトコル毎にインストールし、通信を監視・阻止する。

- WAF (Web Application Firewall)\
  [Webアプリケーションへの攻撃](#アプリケーションへの攻撃)を監視・阻止する。

  - 通過させない通信を登録するブラックリスト方式
  - 通過させる通信を登録するホワイトリスト方式

- パーソナル・ファイアウォール\
  ブラウザのローカル・プロキシとして動作し送信を監視。

#### アプリケーションへの攻撃

- [各種攻撃手法](DNET_AdvancedAMSecurityAttacks)の該当節を参照。

#### ウィルス検出手法

- [脅威](DNET_SecurityThreats)の該当節を参照。

#### ダーク・ネット、ダーク・ウェブ

- [脅威](DNET_SecurityThreats)の該当節を参照。

> **移行メモ**
>
> - 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は多数あるが、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - 同名の見出し「各種攻撃手法」が 2 箇所にあり GitHub Wiki でアンカが衝突するため、
>   括弧で文脈を補って一意にした（「各種攻撃手法（対策）」）。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [無線LAN](MS_WirelessLAN) / [SSL/TLS](MS_SSLTLS) /
>   [SSH](MS_SSH) / [RDP](MS_RDP) / [VPN](MS_VPN) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 未移行のページはファイル名を予約し、TODO.md に記録した。

---

Tags: 移行, 資格, 高度午前, 技術要素, セキュリティ, シャドーIT, デジタル・フォレンジック, CVE, CVSS, RADIUS, IDPS, ファイアウォール, WAF
