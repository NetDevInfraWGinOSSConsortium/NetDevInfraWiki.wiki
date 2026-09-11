# Amazon WorkSpaces

- [戻る](DNET_AWS)

## 概要

[Azure Bastion](MS_AzureBastion)みたいな。

## 詳細

- RDPではなく、\
  Teradici の PC-over-IP (PCoIP) ストリーミングプロトコルを使用。

- Webアクセス以外に、専用クライアントもある。

- また、LAN上からのフェデレーションを前提にすることも出来る。\
  （インターネット・アクセスを禁止し、イントラ上からの利用に制限できる）

## 参考

### AWS

- Amazon WorkSpaces（セキュアな仮想デスクトップ（VDI）サービス ）\
  https://aws.amazon.com/jp/workspaces/
  - 特徴 - Amazon WorkSpaces\
    https://aws.amazon.com/jp/workspaces/features/

> **補足**：現在は WorkSpaces Personal / WorkSpaces Pools などに整理されており、
> ストリーミングプロトコルは PCoIP のほか WSP（DCV）も選択できる。

> **移行メモ**
>
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [Azure Bastion](MS_AzureBastion) に張り替えた。

---

Tags: 移行, AWS, Amazon WorkSpaces, VDI, 仮想デスクトップ, PCoIP, Azure Bastion
