# Reactのファースト・ステップ

- 戻る（[React](DNET_React) -> [Redux](DNET_Redux)）
  - Reactのファースト・ステップ
  - [Reactのセカンド・ステップ](DNET_ReactSecondStep)
  - [Reactのサード・ステップ](DNET_ReactThirdStep)
  - [Reactの4thステップ](DNET_React4thStep)
  - [Reactの5thステップ](DNET_React5thStep)
  - ...[Reactのファースト・ステップ２](DNET_ReactFirstStep2)

## 概要

create-react-appを使用した、[React](DNET_React) の step by step。

このあたりを確認しつつ、下記ステップを進める。

- [React](DNET_React)
- [参考](#参考)

## 手順１

### インストール（手順１）

- [npm](DNET_npm)（Node.js（[JavaScript](DNET_JavaScript)の該当節を参照））をインストールしておく。

- create-react-app（[npm](DNET_npm) ,etc.のNode.js系のツール）のインストール

  ```
  npm install -g create-react-app
  ```

- 以下は、既定の構成

| # | カテゴリ | ツール/言語 | 備考 |
| --- | --- | --- | --- |
| 1 | 開発言語 | EcmaScript6 | - |
| 2 | トランスパイラ | Babel | - |
| 3 | パッケージング | Webpack | ・webpack-dev-server<br>・html-webpack-plugin<br>・style-loader |
| 4 | コード解析 | ESLint | - |
| 5 | テストツール | Jest | - |

### サンプルの生成と実行

#### 生成

react-appと言う名称でサンプルを生成する。

```
create-react-app react-app
```

#### 構成

create-react-appを使用した場合、configは隠蔽されているので、\
カスタマイズする必要がある場合、npm run ejectでエクスポートできる。

```
react_app
 ├ public
 ｜  ├ favicon.ico
 ｜  ├ index.html
 ｜  └ manifest.json
 ├ src
 ｜  ├ App.css
 ｜  ├ App.js
 ｜  ├ App.test.js
 ｜  ├ index.css
 ｜  ├ index.js
 ｜  ├ logo.svg
 ｜  ├ Menu.js
 ｜  └ registerServiceWorker.js
 ├ .gitignore
 ├ package.json
 ├ package-lock.json
 └ README.md
```

#### 実行（手順１）

- Gitなどから復元した場合は、事前に、\
  npmのインストール・コマンド（[npmのコマンド](DNET_NpmCommands)の該当節を参照）で\
  node_modulesを復元する必要がある。

  ```
  npm i
  ```

- サンプルを実行する\
  （サンプルのルート・ディレクトリで以下コマンドを実行）。

  ```
  npm start
  ```

  ※ npm start（ ≒ npm run-script start）で、package.jsonの\
  "start": "react-scripts start"が実行され、webpack開発サーバが起動する。

## 手順２

### 概要（手順２）

- 「[基本的な事項](DNET_React)」
- 「[データおよびイベント連携](DNET_React)」

を考慮し、以下のように実装する（いずれも [React](DNET_React) の該当節を参照）。

### 対象

[手順１](#手順１)で生成したサンプルに追加実装を行う。

### サンプルの実装

#### App.jsを書換

https://github.com/OpenTouryoProject/SampleProgram/blob/master/Template/SPATemplate/react_app/src/App.js

#### Menu.jsを追加

- https://github.com/OpenTouryoProject/SampleProgram/blob/master/Template/SPATemplate/react_app/src/Menu1.js
- https://github.com/OpenTouryoProject/SampleProgram/blob/master/Template/SPATemplate/react_app/src/Menu2.js

## 手順３

- [ASP.NET Core SPAテンプレート](MS_ASPNETCoreSPATemplate)の該当節に書いた、移行を実施する。
- [ASP.NET Core React.jsテンプレート](MS_ASPNETCoreReactTemplate) -> create-react-appで生成した土台に移行
- 様々なエッセンスが移行される。

### サーバの準備

#### Express

[Express](DNET_Express)で実装する場合、他の[SPA](DNET_MVStarUIFramework)アプリケーションからも利用するので、別フォルダに準備すると良い。

- Expressサーバをインストール（[Express](DNET_Express)の該当節を参照）
- JSONを返すExpressサーバを準備（[Express](DNET_Express)の該当節を参照）

#### ASP.NET Core

[ASP.NET Core](MS_ASPNETCore)で実装する場合、以下を流用するなどする。

- ~~https://github.com/OpenTouryoProject/OpenTouryoTemplates/tree/master/root_VS2017/programs/CS/Samples/WS_sample/ASPNETWebService~~
- ~~https://github.com/OpenTouryoProject/OpenTouryoTemplates/tree/master/root_VS2017/programs/CS/Samples4NetCore/Backend/ASPNETWebService~~
- https://github.com/OpenTouryoProject/OpenTouryoTemplates/tree/master/root_VS2019/programs/CS/Samples4NetCore/Backend/ASPNETWebService

### プロジェクト生成

#### ASP.NET Core React.jsテンプレート

[ASP.NET Core React.jsテンプレート](MS_ASPNETCoreReactTemplate)

#### create-react-app

create-react-appなので大文字はNG

```
create-react-app react-template
```

### 比較

#### Component（比較）

- [ASP.NET Core React.jsテンプレート](MS_ASPNETCoreReactTemplate)の該当節\
  componentsフォルダに格納

- create-react-app\
  srcフォルダに格納

#### CSS（比較）

- [ASP.NET Core React.jsテンプレート](MS_ASPNETCoreReactTemplate)の該当節\
  cssフォルダに格納

- create-react-app\
  srcフォルダに（componentsと同じフォルダに同じ名称で）格納

### 移植の方針

#### Component（移植の方針）

componentsフォルダに格納

#### CSS（移植の方針）

- 共通のCSSはcssフォルダに格納
- 個別のCSSはcomponentsと同じフォルダに同じ名称で格納

### 移植の開始

- ReactTemplate（[ASP.NET Core React.jsテンプレート](MS_ASPNETCoreReactTemplate)） ---> react_template
- ルートから徐々に移行をしていく。

#### package.json

必要そうなモジュールをインストールするように設定。

- バージョン番号なども関係するので一筋縄ではいかない。
- 結局、ReactTemplate（[ASP.NET Core React.jsテンプレート](MS_ASPNETCoreReactTemplate)）を主にして置き換えた。

#### *.cshtml --- > index.html

土台となる *.html ファイル

- \Views\Home\Index.cshtml
- \Views\Shared\_Layout.cshtml
- --- > \public\index.html

#### boot.js ---> index.js

土台から呼び出される *.js ファイル

- \ClientApp\boot.js --- > \src\index.js

- 依存関係のコピー
  - \ClientApp\css\site.css ---> \src\css\site.css
  - \ClientApp\css\routes.js ---> \src\[routes.js](#routesjs)

#### routes.js

ルーティングを行う *.js ファイル

- 依存関係のコピー\
  \src\components
  - [Layout.js](#layoutjs)
  - [NavMenu.js](#navmenujs)
  - [Home.js](#homejs)
  - [Counter.js](#counterjs)
  - [FetchData.js](#fetchdatajs)

#### Layout.js

レイアウト部分を移植

- \src\App.js --- > \src\components\Layout.js

- 依存関係のコピー
  - \src\App.css --- > \src\components\Layout.css
  - \src\logo.svg --- > \src\components\logo.svg

#### NavMenu.js

冗長なコードを削除。

#### Home.js

冗長なコードを削除。

#### Counter.js

変更不要。

#### FetchData.js

変更不要。

### 実行（手順３）

#### WebAPI側

- [Express](DNET_Express)サーバを起動

  ```
  >node server/server.js
  ```

- 若しくは、[ASP.NET Core](#aspnet-core)を起動

#### React側

[SPA](DNET_MVStarUIFramework)アプリケーションの起動

```
>npm start
```

### サンプル（手順３）

- https://github.com/OpenTouryoProject/FrontendTemplates/tree/develop/SPA/React/react_template
- 上記サンプルは、サーバー・サイドに[ASP.NET Core](#aspnet-core)を利用している。

## 手順４

ここでは、以降、難易度が上がるので、Visual Studio Codeでのデバッグ設定を行う。

### インストール（手順４）

Debugger for Chrome extensionをインストールする。

### デバッグ・ビューを表示

Debug viewを表示。

- 「Ctrl+Shift+D」押下
- 若しくは左のデバッグ・マークを押下

#### 歯車マークを押下

Debug viewの歯車マークを押下してlaunch.jsonを新規作成する。

#### launch.jsonの設定

launch.jsonのconfigurationsセクションに以下の要素を追加する。

```json
{
  "type": "chrome",
  "request": "launch",
  "name": "Launch Chrome against localhost",
  "url": "http://localhost:3000",
  "webRoot": "${workspaceFolder}"
}
```

### デバッグ実行

#### デバッグ実行の設定

- Visual Studio的操作性で、\
  ソース・コードにブレーク・ポイントを設定できる。

- console.logでデバッグ情報を出力できる。

  ```javascript
  console.log("XXX: " + JSON.stringify(state));
  ```

#### デバッグ実行の開始

- デバッグ実行の開始前に、npm startを実行しておく。

- 次いで、Debug viewで、[▶]（デバッグの開始）ボタンを\
  DDLから「Launch Chrome against localhost」を\
  選択した状態で押下してデバッグ実行を開始する。

#### デバッグ実行の確認

- ブレーク・ポイントでブレークする。
- デバッグ・コンソールにデバッグ情報が出力される。

![デバッグ実行](DNET_ReactFirstStep_1.png)

### 参考（手順４）

- React JavaScript Tutorial in VS Code\
  https://code.visualstudio.com/docs/nodejs/reactjs-tutorial
- [react:day1] Reactをはじめます＆デバッグ環境も\
  https://qiita.com/ozepon/items/d5659f068ed1408f3c17

## 参考

- [正真正銘のReactだけの不純物なしでReact入門](https://sbfl.net/blog/2019/02/20/react-only-tutorial/)

### React初心者のまとめ

- 基本編：1/3\
  https://qiita.com/tomi_shinwatec/items/6563eacd88e63bda5de3
- 基本編：2/3\
  https://qiita.com/tomi_shinwatec/items/cdd319d8fce8bdb829d0
- 基本編：3/3\
  https://qiita.com/tomi_shinwatec/items/975eceda3d07b152547c

### 今からはじめるReact.js

- 〜準備〜\
  https://qiita.com/kuniken/items/19fccc27b8bfa8068d22
- 〜初めてのコンポーネント〜\
  https://qiita.com/kuniken/items/963cb977dffd3e662e40
- 〜コンポーネントをまとめる〜\
  https://qiita.com/kuniken/items/c0f5ed06695ce52d4854
- 〜スタイルの適用〜\
  https://qiita.com/kuniken/items/b06de893c22f33499a22
- 〜React ver0.14〜\
  https://qiita.com/kuniken/items/2fc5b782da5d302247ab
- 〜propsとstate、それからrefs〜\
  https://qiita.com/kuniken/items/a22adda392ccc30011b1
- 〜・・・〜\
  https://qiita.com/kuniken/items/・・・
- 〜画面遷移〜\
  https://qiita.com/kuniken/items/89c8bbef3b71d2af662d
- 〜Flux〜\
  https://qiita.com/kuniken/items/b532d4fa980b53fd6bd5

### 0からreact習得記 まとめ

https://qiita.com/ryo_t/items/67e319f8cc41c2d96eb9

- [DAY 01] ReactでHelloWorldとカードアプリ作成
- [DAY 02] 手軽にes2015を実行する為にreplツールを調査しました
- [DAY 03] styled-componentsを使用してスタイリングを行う
- [DAY 04] ES2015を覚えるならコレ！ES2015のおすすめ学習リソース一覧
- [DAY 05] JavaScriptの関数を簡単にまとめる
- [DAY 06] JavaScriptの高階関数って何ですか？
- [DAY 07] Reactでカウンターアプリを作る！
- [DAY 08] ReactのStateとPropsの違いについて
- [DAY 09] Reactのコンポーネントをステートレスに！！！recomposeとは？
- [DAY 10] recomposeを使って電卓アプリを作る！
- [DAY 11] React Storybookを使って開発効率を爆速に！！
- [DAY 12] 結局どれを使うのがいいの？Reactスターターキット比較
- [DAY 13] Prettierで書いたコードを見やすく綺麗に！
- [DAY 14] ダミーデータを簡単に生成するライブラリ、faker.jsを使ってみる
- [DAY 15] Next.jsを使ってみる

### create-react-app

- React初心者が環境構築でつまづかないためのCreate React Appの始め方 - WPJ\
  https://www.webprofessional.jp/create-react-app/

- Create React AppでReactアプリを開発する : エキサイト公式　エンジニアブログ\
  https://blog.excite.co.jp/exdev/25487209/

- npm run eject で create-react-app はアプリケーションの長寿を保証する - valid,invalid\
  http://ohbarye.hatenablog.jp/entry/2016/11/20/141135

#### Qiita（create-react-app）

- Facebook公式のcreate-react-appコマンドを使ってReact.jsアプリを爆速で作成する\
  https://qiita.com/chibicode/items/8533dd72f1ebaeb4b614

- Facebook 公式ツール Create React App を使って React 開発の初歩を学ぶチュートリアル\
  https://qiita.com/kent_ocean/items/d429804b5ad0d7570ece

- create-react-app が裏で何をやっているか理解する\
  https://qiita.com/naohikowatanabe/items/71a8bf477216ef56a5b7

> **移行メモ**
>
> - 「デバッグ実行の開始の開始前に、npm startを実行しておく。」は
>   「開始」が重複していたため「デバッグ実行の開始前に、」とした。
> - 「0からreact習得記 まとめ」「React初心者のまとめ」「今からはじめるReact.js」は、
>   見出しと本文が 1 行ずつ交互に並ぶ構成だったため箇条書きにまとめた。
> - 同名の見出し（「インストール」「実行」「概要」「参考」「Component」「CSS」「サンプル」）が
>   複数あり GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [ASP.NET Core SPAテンプレート](MS_ASPNETCoreSPATemplate) /
>   [ASP.NET Core React.jsテンプレート](MS_ASPNETCoreReactTemplate) /
>   [ASP.NET Core](MS_ASPNETCore) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 添付は 1 点で、`DNET_ReactFirstStep_1.png` として取得した。

---

Tags: 移行, React, create-react-app, npm, SPA, Visual Studio Code, デバッグ, ASP.NET Core
