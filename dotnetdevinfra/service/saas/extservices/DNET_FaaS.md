# FaaS

- [戻る](DNET_Serverless)

## 概要

FaaS（Function-as-a-Service）、イベント駆動型サービスとも言う。

- FaaSをただのPaaSだと考えている人もいる。
- FaaSとPaaSの運用上の大きな違いは、スケーリング。
- FaaSの浸透には、[ツール](#その他)と[API Gateway](DNET_APIGateway)の成熟が必要になる。

## 詳細

サービス

### Open FaaS

Open FaaS（[Open PaaS](DNET_OpenPaaS)の該当節を参照）

### メガクラ

#### AWS Lambda

#### Azure Functions

[Azure Functions](MS_AzureFunctions)

#### Google Cloud Functions

### その他

#### IBM OpenWhisk

#### Iron.io

#### Webtask

> **移行メモ**
>
> - 元 Wiki の「ツール」へのページ内アンカ（`#j12dcd6e`）は、
>   同ページ内に存在しないアンカだったため、
>   文脈上、対応すると考えられる「その他」（各種 FaaS プロダクトの一覧）への
>   リンクとした。
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （「Open FaaS」「Azure Functions」）は、GitHub Wiki では見出しから
>   アンカが生成されるため、見出しをプレーン・テキストとし、
>   リンクは直下の本文に置いた。
> - 「メガクラ」「その他」配下は元 Wiki でも見出しのみで本文が無い。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [Azure Functions](MS_AzureFunctions) に張り替えた。

---

Tags: 移行, FaaS, サーバレス, AWS Lambda, Azure Functions, Google Cloud Functions, OpenWhisk
