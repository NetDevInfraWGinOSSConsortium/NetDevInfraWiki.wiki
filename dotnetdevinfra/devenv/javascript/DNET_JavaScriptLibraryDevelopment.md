# JavaScriptライブラリの作り方

- 戻る（[JavaScript](DNET_JavaScript)の該当節を参照）

## 概要

最近のJavaScriptモジュールには、以下のような文字列が入っていたりしてフリーズしますね。

```javascript
var myModule = require('...');
```

何気に、[React](DNET_React)も書いてますが、JavaScriptやってる自覚がなかったりします（ES6ですし）。

## 詳細

### モジュール化API

最近は[AMD(Asynchronous Module Definition)](#amdasynchronous-module-definition)ではなく

- [CommonJS](#commonjsモジュール化api)あるいは[ES2015 Module](#es2015-moduleモジュール化api)で定義し、
- [webpack](#webpack)でビルドするほうが主流

#### CommonJS（モジュール化API）

CommonJS（[JavaScript](DNET_JavaScript)の該当節を参照）上でのモジュール化仕様

#### ES2015 Module（モジュール化API）

ES2015（[JavaScript](DNET_JavaScript)の該当節を参照）の仕様が策定されたことにより、\
標準でモジュール化が可能となった。

#### AMD(Asynchronous Module Definition)

- 非同期処理を利用したブラウザ・ファーストな手法
- ブラウザ環境でモジュールの恩恵が受けられる。
- [RequireJS](#requirejs)で遅延ロード or コンパイル
- サーバサイドの仕組みとAMDは合わない。

### 参照方法

#### scriptタグ

ブラウザからモジュール化されていないJSを使用する。

```html
<script src="XXXX.js"></script>
```

#### require構文

- 概要\
  JSをモジュール化する仕組み。

  - require()は[CommonJS](#commonjsモジュール化api)の仕様
  - Node.jsで外部ライブラリを参照する方法
  - [npm](DNET_npm)でインストールしたものはrequire()で読み込める。

- メリット
  - 再利用し易くなる。
  - 単体テストがし易くなる。
  - 特に、Reactとは相性がイイ。

- デメリット
  - 学習コストがかかる。
  - ブラウザで気軽に試せない（[scriptタグ](#scriptタグ)ではない）。

- 利用\
  以下のように利用する。

  ```javascript
  var util = require('ossc-test-library1');

  ...

  util.sayAdd(1, 2); // 3
  util.saySubtract(2, 1); //1
  util.say // error. util.say is not a function
  ```

  > ※ ossc-test-library1 については [npmパッケージの開発と公開](DNET_NpmPackagePublish)の該当節を参照。

#### module構文(import)

- 概要
  - ES2015（[JavaScript](DNET_JavaScript)の該当節を参照）から利用できる書き方。
  - 対応ブラウザがまだ少ない。
  - Babelを通じて require構文 に変換後、\
    [webpack](#webpack)などを通じて依存関係を解決する。

- 利用\
  以下のように利用する。

  ```javascript
  import util from 'ossc-test-library1';

  ...

  util.sayAdd(1, 2); // 3
  util.saySubtract(2, 1); //1
  util.say // error. util.say is not a function
  ```

  > ※ ossc-test-library1 については [npmパッケージの開発と公開](DNET_NpmPackagePublish)の該当節を参照。

#### ※ AMD（参照方法）

```javascript
define(['myModule', 'myOtherModule'], function(myModule, myOtherModule) {
  console.log(myModule.hello());
});
```

### モジュール・ローダー（バンドラー）

#### RequireJS

[AMD](#amdasynchronous-module-definition)派からRequireJSが生まれる。

- ブラウザでモジュールを使いたい場合に使用する。
  - scriptタグで使う方法
  - コンパイルで使う方法

  > がある。

- トレンド
  - 非同期で読み込み可能なのが優位点だった。
  - 主流ではなくなってきており採用する機会は少ない。

#### Browserify

CommonJS 派からも RequireJS に対抗して Browserify が生まれる\
（[JavaScript](DNET_JavaScript)の該当節を参照）。

#### webpack

- [RequireJS](#requirejs)と[Browserify](#browserify)のイイとこ取りをした後発のモジュールシステムが webpack
  （[JavaScript](DNET_JavaScript)の該当節を参照）。

- html から src で js を呼び出す js 側で CommonJS を使用したいケースで使用する。

  - webpackのインストール

    ```
    npm init
    npm install webpack --save-dev
    ```

  - ルートフォルダにwebpack.config.jsを作成する

    ```javascript
    // output.pathに絶対パスを指定する必要があるため、pathモジュールを読み込んでおく
    const path = require('path');
    module.exports = {
      // モードの設定、v4系以降はmodeを指定しないと、webpack実行時に警告が出る
      mode: 'development',
      // エントリーポイントの設定
      entry: './www/scripts/index.js',
      // 出力の設定
      output: {
        // 出力するファイル名
        filename: 'bundle.js',
        // 出力先のパス（絶対パスを指定する必要がある）
        path: path.join(__dirname, 'www/scripts')
      }
    };
    ```

    - entry値は、Cordovaの場合

      ```
      './www/scripts/index.js'
      ```

    - ビルド出力は

      ```
      'www/scripts/bundle.js'
      ```

  - webpackでビルドする

    ```
    call webpack
    ```

- 具体的な事例は[コチラ](#開発と公開)。

### モジュール実装方法

[CommonJS](#commonjsモジュール化api)あるいは[ES2015 Module](#es2015-moduleモジュール化api)で定義。

#### CommonJS（モジュール実装方法）

- 概要
  - 関数をモジュール化する場合はexportsを使う。
  - クラスをモジュール化する場合はmodule.exportsを使う。
  - exports と module.exports の間の関係が魔法の\
    ように見えるなら、module.exports だけを使う。

- 例

  - 静的なクラス

    - 定義\
      util.js

      ```javascript
      exports.sayAdd = function(a, b) {
        say(a + b);
      }

      exports.saySubtract = function(a, b) {
        say(a - b);
      }

      say = function(word) {
        console.log(word);
      }
      ```

    - 利用

      ```javascript
      var util = require('./util');

      util.sayAdd(1, 2); // 3
      util.saySubtract(2, 1); //1
      util.say // error. util.say is not a function
      ```

  - 通常のクラス\
    movie.js

    - 定義\
      ・例１

      ```javascript
      // コンストラクタ
      var Movie = function(title) {
        this.title = title;
      }

      Movie.prototype.sayTitle = function() {
        say(this.title);
      }

      say = function(word) {
        console.log(word);
      }

      module.exports = Movie;
      ```

      ・例２

      ```javascript
      module.exports = function(title) {
        this.title = title;

        this.sayTitle = function() {
          say(this.title);
        }
      }

      function say(word) {
        console.log(word);
      }
      ```

    - 利用

      ```javascript
      var Movie = require('./movie');

      var movieA = new Movie('Star Wars');
      movieA.sayTitle(); //Star Wars

      var movieB = new Movie('Mad Max');
      movieB.sayTitle(); // Mad Max
      movieB.say(); // error. movieB.say is not a function
      ```

- 参考
  - Node.jsのexportsとmodule.exportsの違いについてのメモ\
    https://qiita.com/toshihirock/items/e98363a4c99950be5abc
    - Node.js : exports と module.exports の違い（解説編） - ぼちぼち日記\
      https://jovi0608.hatenablog.com/entry/20111226/1324879536

#### ES2015 Module（モジュール実装方法）

- 概要

  - named exports は、幾つかの値をエクスポートするときに便利で、\
    インポートする側は、参照する際に同じ名前を使うことができる。

  - default export は、1モジュールにつき一つの初期エクスポートで、\
    関数やクラス、オブジェクトなど何でも設定できるが、\
    requireするときにdefaultが必要になるので、ライブラリ作成には敬遠したい。

  > 従って、ここでは、named exports の例のみ紹介。

- 例

  - 静的なクラス

    - 定義\
      my-module.js

      ```javascript
      export function cube(x) {
        return x * x * x;
      }
      const foo = Math.PI + Math.SQRT2;
      export { foo };
      ```

    - 利用

      ```javascript
      import { cube, foo } from 'my-module';
      console.log(cube(3)); // 27
      console.log(foo);    // 4.555806215962888
      ```

  - 通常のクラス\
    （定義・利用ともに元 Wiki では未記載）

- 参考
  - CommonJS と ES6の import/export で迷うなら\
    https://qiita.com/rooooomania/items/4c999d93ae745e9d8657
  - javascript - Home does not contain an export named Home - Stack Overflow\
    https://qiita.com/rooooomania/items/4c999d93ae745e9d8657

#### ※ AMD（モジュール実装方法）

```javascript
define([], function() {
  return {
    hello: function() {
      console.log('hello');
    },
    goodbye: function() {
      console.log('goodbye');
    }
  };
});
```

### npmパッケージ

#### 開発と公開

[npmパッケージの開発と公開](DNET_NpmPackagePublish)

#### プライベート・リポジトリ

[npmプライベート・リポジトリ](DNET_NpmPrivateRepository)

## 参考

- JavaScriptの文脈でたまに出てくるAMDとは何か？ - なっく日報\
  https://yukidarake.hateblo.jp/entry/2015/08/21/194520

- JavaScriptとECMAScript、\
  CommonJS/AMD/Browserify/RequireJS/Webpack、\
  TypeScriptに関する覚え書き | IDEA*IDEA\
  https://www.ideaxidea.com/archives/2015/02/javascript_history.html

### Qiita

- require()とは何か？何が便利なのか\
  https://qiita.com/uryyyyyyy/items/b10b012703b5396ded5a

- AMD & RequireJS\
  https://qiita.com/nanocloudx/items/70f1316debf05b93ac82

- RequireJS使い方メモ\
  https://qiita.com/opengl-8080/items/196213867b859daea719

#### [意訳]初学者のためのJavaScriptモジュール講座

- Part1\
  https://qiita.com/chuck0523/items/1868a4c04ab4d8cdfb23
- Part2\
  https://qiita.com/chuck0523/items/c88abe4fac828b7b5f4e

> **移行メモ**
>
> - 概要の「最近、のJavaScriptモジュール以下のような文字列が入っていたりして」は
>   助詞が崩れていたため「最近のJavaScriptモジュールには、以下のような文字列が〜」とした。
> - 参考の記事名の先頭にあった「# 」（PukiWiki 側の入力ミスと思われる）を除去した。
>   なお「CommonJS と ES6の import/export で迷うなら」と
>   「javascript - Home does not contain an export named Home - Stack Overflow」に
>   同一の URL が記載されている（元 Wiki のとおり。後者はリンク先が異なる可能性がある）。
> - 「通常のクラス」（ES2015 Module）の定義・利用は「...。」のみだったため、
>   未記載である旨を明示した。
> - 同名の見出し（「CommonJS」「ES2015 Module」「※ AMD」）が複数あり
>   GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, JavaScript, モジュール, CommonJS, AMD, ES2015, RequireJS, Browserify, webpack, npm
