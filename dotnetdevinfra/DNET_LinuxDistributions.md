# Linuxのディストリビューション

- [TOP](DNET_FrontPage) > [Linux](DNET_Linux)
- 戻る（Linux OSの基礎的トピック）

## 概要

Linuxのディストリビューションについてまとめた。

## 詳細

**Debian系**、**Red Hat系**、**Slackware系** があり、以下のものが有名。

### Debian系

ボランティアが中心になって開発を進めているディストリビューション

**参考：**
- [Debian 社会契約](https://www.debian.org/social_contract.ja.html)

#### Debian

GNUプロジェクトの精神の尊重と、同プロジェクトによるプロダクトの積極的な採用などが特徴。

**参考：**
- [Debian - Wikipedia](https://ja.wikipedia.org/wiki/Debian)

#### Ubuntu

- Debianをベースに"easy-to-use"にこだわったディストリビューション
- デスクトップLinuxにおいてシェアNo.1（最近はサーバーでもNo.1）

**特徴：**
- 使いやすさと安定性のバランス
- 豊富なパッケージとドキュメント
- 企業（Canonical）によるサポート

**参考：**
- [Ubuntu - Wikipedia](https://ja.wikipedia.org/wiki/Ubuntu)
- [【3分でわかるシリーズ】Ubuntuとは？](https://eng-entrance.com/what-is-ubuntu)
- [Ubuntuが最もシェアを持つLinux OSになった理由 - ZDNet Japan](https://japan.zdnet.com/article/35084172/)

#### Linux Mint

- Ubuntuをベースにしており、Ubuntuのリポジトリを共有している
- 最新で快適なLinuxデスクトップを提供することを目標としている
- Linux Mint は、サーバーには不向き。主にクライアントマシンで使う
- （明らかでないが、一説によると、Ubuntuのシェアを抜いたとか抜いてないとか。）

**特徴：**
- Windows風のUI
- 標準でマルチメディアコーデックを同梱
- 初心者に優しい

**参考：**
- [Linux Mint - Wikipedia](https://ja.wikipedia.org/wiki/Linux_Mint)

### Red Hat系

企業向けに特化したエンタープライズLinuxディストリビューション

#### Red Hat Enterprise Linux (RHEL)

- 商用のエンタープライズLinux
- 長期サポートと安定性が特徴
- 企業向けサポートとトレーニングを提供

#### CentOS

- RHELのクローン（無償版）
- 2021年にCentOS Streamへ移行（開発版的な位置づけに変更）
- 多くのサーバーで利用されていた

#### Fedora

- Red Hatが支援するコミュニティディストリビューション
- RHELの先行版的な位置づけ
- 最新技術をいち早く取り入れる

#### Rocky Linux / AlmaLinux

- CentOS終了を受けて登場
- RHELクローンとして安定した無償の選択肢

### Slackware系

最も古いLinuxディストリビューションの一つ

#### Slackware

- シンプルさと安定性を重視
- パッケージ管理が手動的
- 上級者向け

#### openSUSE

- Slackware系から独自に発展
- YaSTという統合管理ツールが特徴
- 企業向けSUSE Linux Enterpriseの無償版

### その他の主要ディストリビューション

#### Arch Linux

- ローリングリリース方式
- 最新パッケージを常に提供
- ユーザーが自分でシステムを構築（Do It Yourself）
- 上級者向け

#### Gentoo Linux

- ソースコードからビルド
- 高度なカスタマイズが可能
- パフォーマンス重視

## 選択のポイント

### サーバー用途

- **エンタープライズ**：RHEL, Ubuntu Server, SUSE
- **無償・コミュニティ**：Rocky Linux, AlmaLinux, Ubuntu Server

### デスクトップ用途

- **初心者向け**：Ubuntu, Linux Mint
- **中級者向け**：Fedora, openSUSE
- **上級者向け**：Arch Linux, Gentoo

### 学習・開発用途

- **汎用性**：Ubuntu（情報が豊富）
- **最新技術**：Fedora, Arch Linux
- **安定性**：Debian

## 参考

- [Linuxディストリビューション - Wikipedia](https://ja.wikipedia.org/wiki/Linux%E3%83%87%E3%82%A3%E3%82%B9%E3%83%88%E3%83%AA%E3%83%93%E3%83%A5%E3%83%BC%E3%82%B7%E3%83%A7%E3%83%B3)
- [DistroWatch](https://distrowatch.com/) - ディストリビューション情報サイト

---

Tags: 移行, Linux, ディストリビューション, Ubuntu