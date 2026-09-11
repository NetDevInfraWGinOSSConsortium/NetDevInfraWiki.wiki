# Yarn

- [戻る](DNET_JavaScript)（の該当節）

## 概要

- [npm](DNET_npm)と互換性のあるパッケージ・マネージャ
- ただし「依存性解決」の機能のみで「開発環境系管理」の機能は無い。

- 利用シーン
  - 非推奨となった[bower](DNET_bower)の移行先として利用できる。
  - [npm](DNET_npm)の「依存性解決」部分に不満がある場合に利用できる。

### インストール（Yarn 自体）

未記載（元 Wiki も見出しのみ）。

### 設定

未記載（元 Wiki も見出しのみ）。

## 詳細

### プロジェクトとして初期化

未記載（元 Wiki も見出しのみ）。

### 基本的なコマンド

- [インストール](#インストール)
- [アンインストール](#アンインストール)
- [インストール・パッケージの表示](#インストールパッケージの表示)

### xxxx.json

NuGetで言うpackage.configの代わりに[npm](DNET_npm)と同じpackage.json（[npm](DNET_npm)の該当節を参照）を使用する。

#### 生成

未記載（元 Wiki も見出しのみ）。

#### 復元

未記載（元 Wiki も見出しのみ）。

## 連携

未記載（元 Wiki も見出しのみ）。

## 各種コマンド

### インストール

未記載（元 Wiki も見出しのみ）。

### アンインストール

未記載（元 Wiki も見出しのみ）。

### インストール・パッケージの表示

未記載（元 Wiki も見出しのみ）。

## 参考

- Yarn
  - https://yarnpkg.com/ja/
  - https://yarnpkg.com/lang/ja/

- Bower は deprecated なので Yarn へ移行した\
  http://ohbarye.hatenablog.jp/entry/2018/01/15/224232

- Yarnとnpmの違い：JavaScriptパッケージマネジャーを比較する - WPJ\
  https://www.webprofessional.jp/yarn-vs-npm/

- npm & Bower | deadwood\
  https://www.d-wood.com/blog/category/front-end_all/npm-bower
  - Yarn 入門: npm との違いを探る\
    https://www.d-wood.com/blog/2017/05/25_8979.html

- npm からの移行 | Yarn\
  https://yarnpkg.com/lang/ja/docs/migrating-from-npm/
- そろそろYarnを使ってもいいんじゃない？\
  https://aloerina01.github.io/blog/2017-02-13-1

### Qiita

- yarnを使ってみた\
  https://qiita.com/masterkey1009/items/50f95b1187646a7db385
- npmから乗り換えてわかったYarnの4つのメリット\
  https://qiita.com/tonkotsuboy_com/items/0242928ab32794d11f76
- yarnがnpmと何が違うのか試してみた\
  https://qiita.com/0829/items/ec5271c06f8ff0633dd3

> **補足**：元 Wiki の記述は Yarn 1.x（Classic）当時のもの。
> 2020 年以降は Yarn 2 以降（Berry）が本流となり、Plug'n'Play や
> ワークスペース、プラグイン機構など「依存性解決」以外の機能も加わっている。

> **移行メモ**
>
> - 元 Wiki は見出しの骨組みのみでほとんどの節に本文が無いため、
>   その旨を各節に明示した。
> - 元 Wiki の「基本的なコマンド」は本文の無い見出しがページ内リンクとして
>   3 つ並んでいるだけだったため、箇条書きにまとめた。
> - 同名の見出し（「インストール」）が衝突するため、括弧で文脈を補って一意にした。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, Yarn, npm, bower, パッケージ・マネージャ, package.json, 依存性解決
