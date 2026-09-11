# 分散型アイデンティティ（DID）

- 戻る
  - [次世代認証基盤](DNET_NextGenAuthInfrastructure)
  - [ブロックチェーン](DNET_Blockchain)

## 概要

- DID : decentralized identity（非中央集権型アイデンティティ）
- 非一元的IDの探索を可能にし、一元的なディレクトリを不要にするシステム。
- また、[User](#user)、[Issuer](#issuer)を特定するID値

## 詳細

### 特徴

| # | 性質 | 説明 |
| --- | --- | --- |
| 1 | 永続性 | 永続的（作成した本人が所有し、削除したり複製できない） |
| 2 | 対等性 | CS型ではなくP2P（主権も責任もユーザ） |
| 3 | プライバシ | 情報の共有方法は本人の管理下（名寄せ、追跡されると問題） |
| 4 | 可搬性 | 証明書の可搬性、システム相互運用性 |

### 役割

#### User

- OAuth2で言うResource Owner相当
- [User Agent](#user-agent)のオーナー

- （前述の定義で言うと、）\
  自身のIdentity情報を所有・コントロールする個人

#### Issuer

- [User](#user)に対する\
  Identity情報を発行する第3者（機関）

- [User](#user)と同様に、\
  [Distributed Ledger](#distributed-ledger)上にDIDと、[DID Document](#did-document)を登録・公開している。

### 要素

#### User Agent

従来通り、[User](#user)が所有するスマホやブラウザだが、

- Identity Wallet（キーペアの生成・保持ソフト）の機能を持ち、
- [DID Document](#did-document)を生成して、[Distributed Ledger](#distributed-ledger)に登録する。
- これにより、[DID Auth](#did-auth)における認証器の役割を果たすことが出来る。

と言う点が従来のUser Agentと異なる。

#### Distributed Ledger

- 分散台帳
  - ブロックチェーン的なもの。
  - 必ずしもブロックチェーンである必要は無い。

- [DID Document](#did-document)を保持する。

#### Identity Hub

DIDに関連するIdentity情報（[Verifiable Credentials](#verifiable-credentials)）を保持。

#### Universal Resolver

- 他の分散台帳にある[DID Document](#did-document)を解決する。
- ...

### 用語

#### DID Document

- 識別子と公開鍵を含む。

- 以下の2つのモノがある。

  - [User Agent](#user-agent)が生成したモノ\
    [User Agent](#user-agent)（を所有するUser）\
    からの要求であることを検証するために使用される。

  - [Issuer](#issuer)が生成したモノ\
    [Verifiable Credentials](#verifiable-credentials)が、[Issuer](#issuer)から発行された\
    正規の情報であることを検証するために使用される。

#### Verifiable Credentials

- [Issuer](#issuer)から提供された検証可能な\
  DIDに関連付いたIdentity情報を表すデータと、データ構造の標準

- DIDのIdentity情報はクレームのようなもので、\
  検証可能クレームなどと呼ばれることもある。

- [Issuer](#issuer)により発行される。
  - [Issuer](#issuer)の秘密鍵で署名される。
  - [Issuer](#issuer)の公開鍵を使用して検証が可能。

#### DID Auth

- 非中央集権型アイデンティティによる認証

- 以下のシーケンスで認証される。

  - チャレンジ＆レスポンス
    - アプリケーションがチャレンジを送信する。
    - [User Agent](#user-agent)が秘密鍵を使用してレスポンス
    - アプリケーションが公開鍵を使用してレスポンスを検証する。

  - [Verifiable Credentials](#verifiable-credentials)の検証
    - ユーザに紐付く[Verifiable Credentials](#verifiable-credentials)を[Identity Hub](#identity-hub)から取得する。
    - これは、[Issuer](#issuer)の[DID Document](#did-document)に含まれる公開鍵を使用して検証できる。

## 参考

※ 元 Wiki では見出しのみで、本文は書かれていない。

> **移行メモ**
>
> - 「チャンレジ」→「チャレンジ」に正した（3 箇所）。
> - 「検証するのために使用される」→「検証するために使用される」に正した（2 箇所）。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替えた。
> - 未移行のページはファイル名を予約し、TODO.md に記録した。

---

Tags: 移行, 認証基盤, 分散型アイデンティティ, DID, SSI, DID Document, Verifiable Credentials, DID Auth, 分散台帳, ブロックチェーン
