# bower

- [戻る](DNET_JavaScript)（の該当節）

## 概要

- 最近、非推奨になり、[Yarn](DNET_Yarn)と[webpack](DNET_Webpack)が推奨になっているらしい。

- 従って、以下、旧情報
  - 「バウワー」と読み、Twitter 社が作成したパッケージ・マネージャ。
  - JavaScript や、CSS などブラウザ用JSを管理する。
  - パッケージ間の依存関係も管理できる。[Node.js](DNET_NodeJs)製。
  - 同じ[Node.js](DNET_NodeJs)製ということで、全体的な仕様は、[npm](DNET_npm)と似ている。

### インストール（bower 自体）

- インストール

  ```
  npm install -g bower
  ```

- バージョン確認

  ```
  bower -v
  ```

- バージョンアップ

  ```
  npm update -g bower
  ```

### 設定

[bower.json](#bowerjson)に設定する。

## 詳細

### プロジェクトとして初期化

- 省略初期化

  ```
  bower init -y
  ```

- 対話型インタフェースで初期化

  ```
  bower init
  ```

### 基本的なコマンド

- [インストール](#インストール)
- [アンインストール](#アンインストール)
- [インストール・パッケージの表示](#インストールパッケージの表示)

### bower.json

bowerにおけるpackage.config（[npm](DNET_npm)の該当節を参照）的なファイル。

#### 生成

以下のbower initとbower installで生成されるのでそれを使用する。

```
npm install -g bower
bower init
・・・
bower install Font-Awesome --save
```

#### 復元

以下のbower installでbower.jsonからパッケージが復元される。

```
bower install
```

### .bowerrc

インストール先のディレクトリ、プロキシの設定の設定を行う。

```json
{
  "directory": "wwwroot/lib",
  "json": "bower.json"
}
```

#### 参考（.bowerrc）

- Configuration · Bower\
  https://bower.io/docs/config/

### 連携

#### npmとの連携

- [npm](DNET_npm)

- npmを使ってbowerをインストールする - Qiita\
  https://qiita.com/suisui654/items/bd1719fe9cee49720ec1

### 各種コマンド

#### インストール

- [bower.json](#bowerjson)に設定を保存しつつパッケージをインストール

  ```
  bower install --save パッケージ名
  ```

- [bower.json](#bowerjson)に設定を使用してパッケージをインストール

  ```
  bower install
  ```

#### アンインストール

```
bower uninstall パッケージ名 --save
```

#### インストール・パッケージの表示

```
bower list
```

## 参考

- Bower（フロントエンド用パッケージマネージャー）の導入方法と使い方 | 株式会社LIG\
  http://liginc.co.jp/web/programming/other-programming/134044

### Qiita

- bowerのインストールとコマンド\
  https://qiita.com/koshihikari/items/015d92595fa22a8ee336
- Bowerまとめ（概要・導入・コマンド一覧）\
  https://qiita.com/oreo3@github/items/eb790fc091aa28af8d33
- bowerのdependenciesのインストール先を指定する - Qiita\
  https://qiita.com/sys1yagi/items/0a7b13395cf5c16ecd57

- bowerが非推奨になったので別れを告げることを決意した\
  https://qiita.com/Mic-U/items/2f458febb851480f487a

### CodeZine（コードジン）

- Web開発ライブラリを自動的に入手できるパッケージ管理ツールBower\
  https://codezine.jp/article/detail/8765
- Grunt連携や自作ライブラリ登録でパッケージ管理ツールBowerをもっと活用\
  https://codezine.jp/article/detail/8956

> **移行メモ**
>
> - 元 Wiki の「基本的なコマンド」は本文の無い見出しがページ内リンクとして
>   3 つ並んでいるだけだったため、箇条書きにまとめた。
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （「npmとの連携」）は、GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - 同名の見出し（「インストール」「参考」）が衝突するため、
>   括弧で文脈を補って一意にした。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
>   フェンス付きコードブロックにした。

---

Tags: 移行, bower, パッケージ・マネージャ, npm, Yarn, webpack, Node.js, フロントエンド
