# 次世代認証基盤

- 戻る（[認証基盤](DNET_AuthenticationInfrastructure)）

## 概要

[以下](#詳細)を組み合わせた、次世代認証基盤

## 詳細

まず、

> [eKYC（electronic Know Your Customer）](#ekycelectronic-know-your-customer)

がトレンドで、

コレを

> [自己主権型アイデンティティ（SSI）](#自己主権型アイデンティティssi)

によって、財布化できる。

...が、PKI（代替）が必要になり、

> [分散型アイデンティティ（DID）](#分散型アイデンティティdid)\
> （＋[ブロックチェーン](DNET_Blockchain)）

が有力な候補になっている。

※ なお、財布は、TPMとPKI機能を持った、\
　ユーザ・エージェントになるもよう。

### eKYC（electronic Know Your Customer）

- [eKYC（electronic Know Your Customer）](DNET_eKYC)

### 自己主権型アイデンティティ（SSI）

- [自己主権型アイデンティティ（SSI）](DNET_SelfSovereignIdentity)

### 分散型アイデンティティ（DID）

- [分散型アイデンティティ（DID）](DNET_DecentralizedIdentity)

## 参考

- デジタルアイデンティティ ～自己主権型/分散型アイデンティティ～\
  https://www.nri.com/-/media/Corporate/jp/Files/PDF/service/ips/technology_1.pdf

### CIO Magazine

- ブロックチェーンが実現する自己証明型身分証明とは\
  http://itpro.nikkeibp.co.jp/atcl/idg/17/013000108/

#### （上）

- 導入部分\
  http://itpro.nikkeibp.co.jp/atcl/idg/17/013000108/013000001/
- 自己証明型身分証明とは\
  http://itpro.nikkeibp.co.jp/atcl/idg/17/013000108/013000001/?P=2\
  http://itpro.nikkeibp.co.jp/atcl/idg/17/013000108/013000001/?P=3

#### （中）

- オンラインIDの問題点\
  http://itpro.nikkeibp.co.jp/atcl/idg/17/013000108/013000002/
- IDのジレンマをブロックチェーンが解決\
  http://itpro.nikkeibp.co.jp/atcl/idg/17/013000108/013000002/?&P=2

#### （下）

- ブロックチェーンが実現する自己証明型身分証明とは\
  https://tech.nikkeibp.co.jp/it/atcl/idg/17/013000108/013000003/
- 自己証明型IDシステムの重要な特徴\
  https://tech.nikkeibp.co.jp/it/atcl/idg/17/013000108/013000003/?P=2
- 比較的新しい概念で、急速に変化しつつある。\
  https://tech.nikkeibp.co.jp/it/atcl/idg/17/013000108/013000003/?P=3

### naohiro.fujie

- これからの KYC と Identity on Blockchain の動向\
  https://www.slideshare.net/naohiro.fujie/kyc-identity-on-blockchain

- (2) BYOIDとDecentralized Identityで実現するOffice365のB2Bシナリオ - YouTube\
  https://www.youtube.com/watch?v=qI3qNP4JPMI

#### IdM実験室

- 自己主権型アイデンティティとブロックチェーンの話し\
  https://idmlab.eidentity.jp/2019/04/blog-post.html

- European Identity & Cloud Conference 2019でBYOID＋DIDの話をします\
  https://idmlab.eidentity.jp/2019/05/european-identity-cloud-conference.html

- de:code 2019でKYCとDecentralized Identityの話をします\
  https://idmlab.eidentity.jp/2019/05/decode-2019kycdecentralized-identity.html

#### slideshare

- 教育機関におけるBYOIDとKYC\
  https://www.slideshare.net/naohiro.fujie/byoidkyc

- SSIとDIDで何を解決したいのか？（β版）\
  https://www.slideshare.net/naohiro.fujie/ssidid

- これからの KYC と Identity on Blockchain の動向\
  https://www.slideshare.net/naohiro.fujie/kyc-identity-on-blockchain

### サービス的なもの

- Selfkey Wallet - SelfKey\
  https://selfkey.org/selfkey-wallet/

- Civic Secure Identity Platform (SIP) - Decentralized via Blockchain\
  https://www.civic.com/products/secure-identity-platform/

> **移行メモ**
>
> - 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所
>   （「eKYC（electronic Know Your Customer）」
>   「自己主権型アイデンティティ（SSI）」「分散型アイデンティティ（DID）」）は、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替えた。
> - 未移行のページはファイル名を予約し、TODO.md に記録した。

---

Tags: 移行, 認証基盤, eKYC, 自己主権型アイデンティティ, SSI, 分散型アイデンティティ, DID, ブロックチェーン, デジタルアイデンティティ
