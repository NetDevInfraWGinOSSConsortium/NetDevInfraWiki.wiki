# Flux

- 戻る（[React](DNET_React)の該当節を参照）

## 概要

Facebookの提唱する

- observerパターン。
- MV*とは全く違う概念ではなく、延長線上。
- MVVM的だが、バインディングが（出力の）一方向のみ。

## 特徴

- アプリケーションを以下の4つの[ドメイン](#ドメイン)で構築する。
  - [Action](#action)
  - -> [Dispatcher](#dispatcher)
  - -> [Store](#store)
  - -> [View](#view-controller-view)

- [ドメイン](#ドメイン)間のやり取りを疎結合な機構を用いて以下のように行う。
  - ユーザの入力が[View](#view-controller-view)に対して発生したことをロジック側に伝える。
  - ロジック処理の結果にデータが変更したことを[View](#view-controller-view)に伝える。

- 各[ドメイン](#ドメイン)間のメッセージの送信方向は、\
  組み合わせによって必ず一方向に決定される。

```
Views ---> (Action) ----> Dispatcher ---> (registered callback) ---> Stores -------+
∧                                                                                  |
|                                                                                   ∨
+-- (Controller-Views "change" event handlers) ---- (Stores emit "change" events) --+
```

## ドメイン

### Action

- [View](#view-controller-view)に対するユーザー入力やネットワーク経由の入力を待ち受ける。
- 入力を基に[Dispatcher](#dispatcher)にメッセージを発行する。

### Dispatcher

- シングルトンで、インスタンスの管理不要。
- [Store](#store)に向けてメッセージを発行する場合に経由する。
- [Store](#store)間の処理順序の依存性を解決する。

### Store

- データ処理の領域を取り扱う。
- 内部は完全に隠蔽されている。

### View (Controller-View)

Facebookの流儀では、ここで[React](DNET_React)を用いて描画コストの問題を解消する。

- ユーザからの入力と
- データの出力（表示）を
  - [Store](#store)のメッセージを購読する。
  - [Store](#store)の入力データを出力する。

  > 取り扱う。

- 複数インスタンス作成可能。

- 過剰なコンポーネント化\
  複雑な状態の保持や、予期せぬ[Action](#action)の呼び出しを発生させる。

## メリット

「データが更新された」というメッセージが発行されれば、\
そのメッセージを購読しているビューが勝手に更新される。

- [ドメイン](#ドメイン)間の依存性地獄の回避し、煩わしい管理をする必要が無くなる。
- データフローが常に一つになり、処理の予測が可能になる。
- [ドメイン](#ドメイン)間の連携が非同期（疎結合）。

## 参考

- Fluxアーキテクチャの概要 | Simplie Post\
  http://post.simplie.jp/posts/36

- Fluxアーキテクチャについて調べてみた - しめ鯖日記\
  http://www.cl9.info/entry/2016/04/18/233316

- Fluxとはなんなのか\
  https://qiita.com/knhr__/items/5fec7571dab80e2dcd92

### Redux

[Redux](DNET_Redux)

### メリット・事例

- Fluxアーキテクチャの覚え書きを書いた - saneyuki_s log\
  https://saneyukis.hatenablog.com/entry/2014/09/26/174750

- Facebook の決断：MVCはスケールしない。ならば Flux だ。\
  https://www.infoq.com/jp/news/2014/05/facebook-mvc-flux

- Androidアプリ開発にFluxアーキテクチャを導入したら\
  保守性も品質も上がりました - Start Today Technologies TECH BLOG\
  http://tech.starttoday-tech.com/entry/android-flux

### POSTD

- FacebookのFluxアーキテクチャの始め方
  - Part 1\
    https://postd.cc/introduction-to-facebooks-flux-architecture-1/
  - Part 2\
    https://postd.cc/introduction-to-facebooks-flux-architecture2/

- さらに多くのことが変化する – Fluxは新しい”WndProc”である\
  https://postd.cc/the-more-things-change/

- Reactを用いたアプリケーションアーキテクチャ：Fluxを再考する\
  https://postd.cc/application-architecture-with-react-rethinking-flux/

> **移行メモ**
>
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, Flux, React, アーキテクチャ, Dispatcher, Store, 単方向データフロー
