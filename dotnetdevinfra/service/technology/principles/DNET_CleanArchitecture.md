# クリーン・アーキテクチャ

- 戻る
  - [依存性反転原則](DNET_DependencyInversionPrinciple)

> 以下、「DI」「最小構成の依存性反転原則」などの参照先は、いずれも
> [依存性反転原則](DNET_DependencyInversionPrinciple)の該当節である。

## 概要

最小構成の依存性反転原則を多層に適用している。

## 詳細

コア・ロジックは外部I/Oインターフェイス（UI、DB等）を使用する際、

- インターフェイス経由で利用することで、コンパチ可能に実装する。
- DIにより、インターフェイスを継承したインスタンスが設定される。

### メリット・デメリット

#### メリット

これにより、

- コア・ロジックは
- 外部I/Oインターフェイス（UI、DB等）に

依存しないようにできる。

#### デメリット

- 依存性反転原則の注意事項にあった

  - なんでもかんでも抽象化するとコードが 複雑化し、混沌となる
  - 抽象度を上げる時は、必ず必要最小限にすること

  > などを超えている感があるのと、

- ホントにコンパチのシナリオはあり得るのか？
  - 疑問と言えば疑問。
  - ただし、コンパチ・シナリオの可能性は増えつつある。
    - RDB、NoSQL、WebAPI
    - エンジニアリングの[配管工化](https://www.google.com/search?q=site%3Aosscons.jp+%E9%85%8D%E7%AE%A1%E5%B7%A5)

- MVC系の例が多いが、DesktopやFrontend系では、また別途検討が必要になる。

#### 利用シーン

以下のようなユースケースでハマりそう。

- EAI/ETL系のデータフロー・オーケストレーションを実行する\
  プロダクト（[Apache NiFi](DNET_ApacheNiFi)のような）ではなく、フレームワーク。

- デファクトのフレームワークに\
  御呪いを書くと繋がる系（ASP.NET の Startup.cs）

- 以下の段階があり、どの段階が適合するか、よく検討する必要がある。
  - ラッパー
  - DI + IoC
  - 依存性反転原則
  - クリーン・アーキテクチャ

### 構成要素

#### Controller

外部I/Oインターフェイス（UI）

- MVCのController
- ユーザの入力を解釈し、[UseCase](#usecase--interactor)にそれを伝える。

#### UseCase + Interactor

コア・ロジック

- MVCでServiceManagerとも呼ばれる。
- UseCaseがインターフェイスで、Interactorが実装。
- DIにより、[Controller](#controller)から呼び出される。

- コア・ロジックであるInteractorは、
  - [Repository](#repository)
  - [Presenter](#presenter)

  > などの外部I/Oインターフェイスを呼び出す。

#### Repository

外部I/Oインターフェイス（DB）

- Storeとも呼ばれ、データ・アクセスをする。
- [同様](#usecase--interactor)にインターフェイスと実装に分かれる。
- DIにより、[Interactor](#usecase--interactor)から呼び出される。

#### Presenter

外部I/Oインターフェイス（UI⇔DB）間の情報伝達を行う。

- MVCのViewModelを生成する。
- [同様](#usecase--interactor)にインターフェイスと実装に分かれる。
- DIにより、[Interactor](#usecase--interactor)から呼び出される。

### ドメイン駆動設計（DDD）

正直、微妙（実践が難しい）かなと。

#### 概要（DDD）

高位の概念と実践について多数述べられている。

- 複雑なドメインの設計は、モデルベースで行うべき

- 大半のソフトウェアプロジェクトでは、
  - システムを実装するための特定の技術ではなく、
  - ドメインそのものとドメインのロジックに焦点を置くべき。

#### 参考（DDD）

- ドメイン駆動設計 - Wikipedia\
  https://ja.wikipedia.org/wiki/%E3%83%89%E3%83%A1%E3%82%A4%E3%83%B3%E9%A7%86%E5%8B%95%E8%A8%AD%E8%A8%88

## 参考

- 世界一わかりやすいClean Architecture - nuits.jp blog\
  https://www.nuits.jp/entry/easiest-clean-architecture-2019-09

### Qiita

- 実装クリーンアーキテクチャ\
  https://qiita.com/nrslib/items/a5f902c4defc83bd46b8
- フロントエンドでClean Architectureを適用してみる(+サンプルコード)\
  https://qiita.com/ttiger55/items/50d88e9dbf3039d7ab66

### OSSコンソーシアム

#### 開発基盤部会 Blog

- DDDに関して思った事（難し過ぎるとOOADの二の舞になるよ。的な話）。\
  https://www.osscons.jp/jok7exzd5-537/

  > https://twitter.com/openhishopjpo/status/1237548569696985088

- 色々考え、汎用認証サイトのクリーン・アーキテクチャを放棄した件\
  https://www.osscons.jp/jobvap48p-537/

  > https://twitter.com/openhishopjpo/status/1284107881344757761

> **正誤**
>
> - 「Controller」を指すページ内リンクのアンカ（`#bc3fe389`）が、
>   実際の「Controller」の見出しのアンカ（`#m1c9b02b`）と一致しておらず
>   元 Wiki 上でリンク切れになっていたため、正しい見出しへのリンクとした。

> **移行メモ**
>
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替えた。
> - 「依存性反転原則」ページのアンカを指すリンク（「DI」「DI + IoC」
>   「最小構成の依存性反転原則」）は多数あるが、GitHub Wiki では
>   アンカを再現できないため、冒頭にまとめて参照を置き本文中はプレーン・テキストとした。
> - 同名の見出し（「概要」「参考」）が衝突するため、括弧で文脈を補って一意にした。

---

Tags: 移行, クリーン・アーキテクチャ, Clean Architecture, 依存性反転原則, DI, DDD, UseCase, Interactor, Repository, Presenter
