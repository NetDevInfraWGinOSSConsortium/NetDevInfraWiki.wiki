# Kong

- [戻る](DNET_APIGateway)

## 概要

- Luaで作られた[API Gateway](DNET_APIGateway)。
- [nginx](DNET_nginx)と[Cassandra](DNET_Cassandra) / PostgreSQLを使って実装。

## 詳細

### 機能

#### Gateway

- [API Gateway](DNET_APIGateway)

- North / South：Kong
- East / West：Kuma

#### GUI/Konga

GUIの管理ポータルを提供する。

#### アクセス制限

- スロットリング（頻度を制限）
- アクセス・コントロール
  - Key Authentication & ACLプラグイン
  - OAuth2 / OIDCプラグイン

#### キャッシング

未記載（元 Wiki も見出しのみ）。

#### ログ

未記載（元 Wiki も見出しのみ）。

#### , etc.

未記載（元 Wiki も見出しのみ）。

### 使い方

#### 起動

未記載（元 Wiki も見出しのみ）。

#### 把握

未記載（元 Wiki も見出しのみ）。

#### 操作

未記載（元 Wiki も見出しのみ）。

### 連携

#### OAuth2

- 通常版は無償らしい。
- Introspectionは有償。

#### OIDC

Enterprise（有償）らしい。

### Konnect

フルスタック接続プラットフォームサービス

## 参考

- Kong - KongHQ\
  https://konghq.com/kong/

- Kong/kong: The Microservice API Gateway\
  https://github.com/Kong/kong

- オープンソースのAPI Gateway「Kong」 | Ryuzee.com\
  http://www.ryuzee.com/contents/blog/7048

- API GatewayのKongをインストールしてみた | 会津ラボブログ\
  https://www.aizulab.com/blog/install-kong/

- Kumaで学ぶサービスメッシュ-導入編 | SIOS Tech. Lab\
  https://tech-lab.sios.jp/archives/22453

### Qiita

- KONGことはじめ\
  https://qiita.com/AkihiroTakamura/items/f3dbcace4a9e6ca982a1

- オープンソースなAPI Gateway Kong（とKonga）を使ってみた\
  https://qiita.com/popy1017/items/0c5a135c852766330973

- APIゲートウェイとしてKongを立ち上げる\
  https://qiita.com/Y-Kanoh/items/62c2ab01f190723dde2b

- Kong + KongaをDockerComposeで使ってみる。\
  https://qiita.com/kotauchisunsun/items/ce9e476cb52b8eeffc88

- Kong API Gatewayを構築する\
  https://qiita.com/nsuhara/items/ad1d8fa1faad7940b5c1

> **移行メモ**
>
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （「Gateway」）は、GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - 本文の無い見出しは、その旨を明示した。

---

Tags: 移行, Kong, API Gateway, Lua, nginx, Cassandra, Konga, Kuma, サービスメッシュ
