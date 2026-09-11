# Linuxのディストリビューション

- 戻る（[Linux OSの基礎的トピック](DNET_LinuxBasicTopics)）
  - Linuxのディストリビューション

## 概要

Linuxのディストリビューションについてまとめた。

## 詳細

[Debian系](#debian系)、[Red Hat系](#red-hat系)、[Slackware系](#slackware系)があり、以下のものが有名。

### Debian系

ボランティアが中心になって開発を進めているディストリビューション

- 参考
  - Debian 社会契約\
    https://www.debian.org/social_contract.ja.html

#### Debian

GNUプロジェクトの精神の尊重と、\
同プロジェクトによるプロダクトの積極的な採用などが特徴。

- 参考
  - Debian - Wikipedia\
    https://ja.wikipedia.org/wiki/Debian

#### Ubuntu

- Debianをベースに"easy-to-use"にこだわったディストリビューション
- デスクトップLinuxにおいてシェアNo.1（最近はサーバーでもNo.1）。

- 参考
  - Ubuntu - Wikipedia\
    https://ja.wikipedia.org/wiki/Ubuntu
  - 【3分でわかるシリーズ】Ubuntuとは？\
    https://eng-entrance.com/what-is-ubuntu
  - Ubuntuが最もシェアを持つLinux OSになった理由\
    Canonicalのシャトルワース氏 - ZDNet Japan\
    https://japan.zdnet.com/article/35084172/

#### Linux mint

- Ubuntuをベースにしており、Ubuntuのリポジトリを共有している。
- 最新で快適なLinuxデスクトップを提供することを目標としている。
- Linux Mint は、サーバーには不向き。主にクライアントマシンで使う。
- （明らかでないが、一説によると、Ubuntuのシェアを抜いたとか抜いてないとか。）

- 参考
  - Linux Mint - Wikipedia\
    https://ja.wikipedia.org/wiki/Linux_Mint
  - サーバーをつくろうと思うんですけどubuntuとlinuxmintってどっちがいいですか？\
    https://detail.chiebukuro.yahoo.co.jp/qa/question_detail/q14149752234

#### elementaryOS

#### ZorinOS

> **移行メモ**: 元ページでは elementaryOS / ZorinOS の説明が「・・・」のまま\
> 書きかけになっている。

### Red Hat系

- Red Hat社のLinux。
- Red Hat社は
  - 個人向け、デスクトップの販売をしない。
  - エンタープライズ・ソリューションの提供にビジネスを一本化
  - オープンソースの[Fedora](#fedora)プロジェクトを全面的にサポート。

#### Red Hat Enterprise Linux

- 2003年11月にRed Hat Linux（サポートが限定された無償配布）の開発が終了。
- 現在、RedHat社のサポートがある唯一のLinux（有償）。
- 有償サポートと言うよりフィー的（initialが大きい）。

- 参考
  - Red Hat Linux - Wikipedia\
    https://ja.wikipedia.org/wiki/Red_Hat_Linux

#### CentOS

- RedHatの商標や商用パッケージ等を除去したものをリビルド。
  - ただ、幾つかの部分で違いがある模様。
  - また、有償サポートは用意されていない。

- 参考
  - CentOS - Wikipedia\
    https://ja.wikipedia.org/wiki/CentOS

  - 【3分でわかるシリーズ】CentOSとは？\
    https://eng-entrance.com/what-is-centos
  - 今更聞けない！CentOSとRed Hatの違いとは？\
    https://eng-entrance.com/centos_redhat

  - 終了
    - CentOSからCentOS Streamへ。CentOS終了の衝撃 - Qiita\
      https://qiita.com/yamada-hakase/items/1629d511ab4199d253b4
    - Ubuntu通信：CentOS プロジェクトが終了し\
      CentOS Streamへ | NTTテクノクロスブログ\
      https://www.ntt-tx.co.jp/column/tec/ubuntu2/
    - 【Infostand海外ITトピックス】\
      「CentOS Linux」終了へ 開発者の動揺と救済の動き - クラウド Watch\
      https://cloud.watch.impress.co.jp/docs/column/infostand/1303659.html

> **補足（その後）**: CentOS Linux 7 は 2024年6月にサポートを終了し、\
> CentOS Linux 系列は完全に終息した。RHEL 互換の後継としては\
> **AlmaLinux** と **Rocky Linux** が事実上の受け皿になっている。

#### Fedora

- 最新の技術を積極的に取り込むディストリビューション
- Oracle Linuxや、Amazon Linuxのベースになっている。

- 参考
  - Fedora - Wikipedia\
    https://ja.wikipedia.org/wiki/Fedora

#### Turbolinux

- 初期は、[Red Hat](#red-hat-enterprise-linux)ベースだった。
- Client 2008からはManbo CoreのLinux Kernel、gcc及びbinutilsが基

- 経緯
  - 米Pacific HiTech(その後の米Turbo Linux)で開発が始まった。
  - 1997年から日本のパシフィックハイテックにより日本国内パッケージ販売が行われた。
  - その後、ターボリナックス ジャパンが事業を買い取り、開発・販売が続けられた。
  - 現在はGreatOpenSource（中国）によって開発が続けられている。

- 参考
  - Turbolinux - Wikipedia\
    https://ja.wikipedia.org/wiki/Turbolinux

#### MIRACLE LINUX

- Ver1.0は、[Turbolinux](#turbolinux)ベース。

  > しかし、Turbolinux の衰退に伴い。

- Ver2.0からは[Red Hat](#red-hat-enterprise-linux)ベース。

- 経緯
  - Oracle Databaseのインストールが簡単なLinuxとして販売が開始された。
  - しかし、他のLinuxもOracle対応したため、存在意義が無くなった。

- 参考
  - MIRACLE LINUX - Wikipedia\
    https://ja.wikipedia.org/wiki/MIRACLE_LINUX

### Slackware系

- ディストリビューションの中でも特に歴史の長いものの一つ
- 素に近い状態から設定でき、Linuxの学習によいとされている。

- 参考
  - Slackware - Wikipedia\
    https://ja.wikipedia.org/wiki/Slackware
  - Slackware Linuxを使うべき10の理由 - (page 2) - ZDNet Japan\
    https://japan.zdnet.com/article/35004650/2/

#### SUSE

- ドイツで開発されていたため、\
  ヨーロッパで強いビジネス顧客向けのLinux製品を開発・販売
- openSUSEを開発しているopenSUSE Projectのスポンサー
- 初期は、Slackware派生だったが、途中からJurixベースの独自へ。

- 参考
  - SUSE - Wikipedia\
    https://ja.wikipedia.org/wiki/SUSE

### 組込系

#### [Raspbian](DNET_Raspbian)

[Debian系](#debian系)らしい。

#### OSMC

- OSMC（Open Source Media Center）
- LinuxをベースにしたフリーでOSSのメディアプレーヤー。

#### NOOBSに収録されているOS

NOOBS(New Out Of the Box Software)はRaspberry Pi用のOSインストールマネージャ。

- Ubuntu MATE\
  軽量なUbuntu

- SUSE\
  Raspberry Piには大きくて重いらしい。

- 以下はLinuxではない
  - RiscOS
  - Windows 10 IOT Core

#### Raspberry Pi非公式

Raspberry Pi 財団から\
正式にサポートされていない。

- PiDora
- Gentoo Linux
- Chromium OS
- CentOS
- DietPi
- AROS Research Operating System
- Slackware ARM (SARPi)
- openmediavault
- Kali Linux
- 他にも数え切れないくらいある

#### Android Things

- 参考
  - Android Things | Android Developers\
    https://developer.android.com/things
  - Android Things であそぼう！\
    https://codelabs.developers.google.com/codelabs/androidthings-playground-jp/
  - Raspberry Pi 3でAndroid Things入門 - Qiita\
    https://qiita.com/yt8492/items/e76d1f52d901f47518ad

#### [Azure Sphere](MS_AzureSphere)

## 参考

- 【目的別】初心者におすすめのLinuxディストリビューション7選\
  https://eng-entrance.com/linux_beginner_distribution
- 2009年12月24日　Slackware，Red Hat，Ubuntu…歴史を変えた5つの\
  Linuxディストリビューション：Linux Daily Topics｜gihyo.jp … 技術評論社\
  http://gihyo.jp/admin/clip/01/linux_dt/200912/24
- Linuxディストリビューション - Wikipedia\
  https://ja.wikipedia.org/wiki/Linuxディストリビューション

### 各種 比較

#### CentOSとUbuntu

- UbuntuとCentOSどっちがいいの？ 答えはDebianです | hylomの日記 | スラド\
  https://srad.jp/~hylom/journal/591154/
  - UbuntuとCentOSどっちがいいの？正しいサーバOSの選び方\
    lamichの日記 - 海外でイラスト制作を行う社長のブログ\
    http://d.hatena.ne.jp/lamich/20150330/1427731857

- CentOSとUbuntuの比較まとめ【2つのディストリビューションの違いとは？】\
  https://eng-entrance.com/linux-centos-ubuntu

- Shirabeyo:
  - UbuntuとCentOSの比較 初心者におすすめ\
    http://shirabeyo.blogspot.jp/2013/07/ubuntucentos.html
    - UbuntuとFedoraの比較 初心者におすすめ\
      http://shirabeyo.blogspot.jp/2013/11/ubuntufedora.html
    - UbuntuとDebianの比較 初心者におすすめ\
      http://shirabeyo.blogspot.jp/2013/11/ubuntudebian.html

---

Tags: 移行, Linux, OSS, 開発基盤
