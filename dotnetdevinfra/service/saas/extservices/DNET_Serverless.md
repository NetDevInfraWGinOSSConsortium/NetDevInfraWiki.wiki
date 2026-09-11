# サーバレス・アーキテクチャ

- [戻る](DNET_SaaSDesignPoints)

## 概要

マネージドサービスのみを利用してシステムを構築するアーキテクチャ

- [mBaaS](#mbaas)の機能を使用してフロントエンドのみで開発を行う。
- バックエンドが必要な場合、AWS LambdaやAzure Functionsと言った\
  PaaSとSaaS（マネージドサービス）の中間の[FaaS（Function-as-a-Service）](#faas)を利用して、\
  様々なUOC（ユーザーが記述した）スクリプトをホスティング & イベント駆動する。

## 要素

### FaaS

[FaaS](DNET_FaaS)

### mBaaS

[mBaaS](DNET_mBaaS)

### API Gateway

[API Gateway](DNET_APIGateway)

## 参考

### 特徴

- FaaS、PaaS、サーバーレスアーキテクチャのメリット\
  https://www.infoq.com/jp/news/2016/06/faas-serverless-architecture

- サーバーレスの実力 - サーバーレスが盛り上がる二つの事情：ITpro\
  http://itpro.nikkeibp.co.jp/atcl/column/17/062000249/062000001/

- サーバーレスアーキテクチャという技術分野についての簡単な調査 - Qiita\
  https://qiita.com/zerobase/items/3bc0d15980b472af841d

- サーバレスアーキテクチャとは何か？〜AWS LambdaとAPI Gateway\
  による簡単なAPIの実装を試す (1/3)：CodeZine（コードジン）\
  https://codezine.jp/article/detail/10332

### 事例

事例を見ると、

- WebAPI単品やWebAPIのマッシュアップで組めるレベル/系のアプリで利用されている。
- ポータビリティーの問題を解決しないと、基幹系では採用されない感じがする。

#### ITpro > ニュース

- セブン銀行、スマホアプリによる海外送金サービスをAzure上で提供\
  http://itpro.nikkeibp.co.jp/atcl/news/17/091102213/

- 毎日放送、動画配信サービスでサーバーレスアーキテクチャー採用\
  http://itpro.nikkeibp.co.jp/atcl/news/17/011000036/

> **移行メモ**
>
> - 元 Wiki では見出しそのものが他ページへのリンクになっていたが、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しはプレーン・テキストとし、リンクは直下の本文に置いた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替えた。

---

Tags: 移行, サーバレス, FaaS, mBaaS, API Gateway, AWS Lambda, Azure Functions, マネージドサービス
