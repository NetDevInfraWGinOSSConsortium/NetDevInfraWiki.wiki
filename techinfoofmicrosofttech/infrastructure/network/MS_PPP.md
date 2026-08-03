# PPP

- 戻る（[通信技術](MS_CommunicationTechnologies)、[ネットワークの基礎編](MS_NetworkBasics)）
  - [ICMP](MS_ICMP)
  - PPP

## 概要

データリンク層のプロトコル

- 同期式・非同期式ポイントツーポイントのシリアルリンク上で、\
  各種プロトコル（例えば、IPパケット）を伝送するための標準プロトコル
- LCPとNCPという2つのプロトコルを使用してPPP接続が確立する。
  - LCPでPAPやCHAPを使ってユーザを認証し、
  - NCPでネットワーク層のプロトコルに対応した制御、\
    ネットワーク アドレスの割り当てや、パケットの圧縮
- PPPをデータリンク層の上位層から直接使用するには、
  - PPPoE(PPP over Ethernet)：Ethernet上でPPPによるセッションを確立する。
  - PPPoA(PPP over ATM)：ATM上でPPPによるセッションを確立する。

> **移行メモ（正誤）**: 認証（PAP / CHAP）を行うのは LCP そのものではなく、
> LCP のネゴシエーションで認証プロトコルを合意したあとに実行される
> **認証フェーズ**（LCP → 認証 → NCP の順）。
> 原文の「LCPで PAP や CHAP を使って」は、この一連の流れを縮めた表現と解される。

## 参考

- [Point-to-Point Protocol - Wikipedia](https://ja.wikipedia.org/wiki/Point-to-Point_Protocol)

---

Tags: IT国際標準, インフラストラクチャ, 通信技術
