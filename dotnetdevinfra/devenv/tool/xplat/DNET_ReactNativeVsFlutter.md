# ReactNative vs Flutter

- [戻る](DNET_CrossPlatformDevTools)
  - [Flutter](DNET_Flutter)
  - [ReactNative](DNET_ReactNative)

## 概要

スマホアプリ開発の領域では、[Flutter](DNET_Flutter)に軍配が上がった感あり。

## 詳細

この理由は、なんとなく、以下のような感じでは？と思う。

### ReactNative

- ネイティブに振り過ぎ。

  - スマホに限定していない。

  - ネイティブ・アプリを[ReactNative](DNET_ReactNative)開発者に開発してもらうためのもの。\
    React Native for Windows（[ReactNative](DNET_ReactNative)の該当節を参照）でo365のUIを実装するケース等が解りやすい。

  - UIは、ネイティブ・コンポーネントを使用している。

- [React](DNET_React)同様にWeb技術の採用によりSPA系の知識が必要になる。

### Flutter

- ネイティブに振り過ぎていない。

  - スマホ向けに特化している。\
    ...が、以下のような機能もある。
    - Flutter for Desktop（[Flutter](DNET_Flutter)の該当節を参照）
    - Flutter for Web（[Flutter](DNET_Flutter)の該当節を参照）

  - ...が、パフォーマンスも良好。

  - UIは、独自レンダリング。

- Web技術（SPA系）は採用されていない（[Flutter](DNET_Flutter)の該当節を参照）。

- よく使う範囲はpluginが用意されている。\
  （pluginが書ける＝ネイティブ連携も可能）

### まとめ

- 全体的に、[Flutter](DNET_Flutter)が、

  - バランス良く洗練されている。

  - ドキュメンテーションの面でも優れている。

  - 最近は、IDEや周辺ツール含め、RADっぽくなってきた。

- ...と言う事で、

  - 用途によるが、汎用性は[Flutter](DNET_Flutter)が上。

  - ネイティブ・モジュールの再利用では[ReactNative](DNET_ReactNative)が上。\
    （「[Flutter](DNET_Flutter)/[Dart](DNET_Dart) => [Java](DNET_Java)/Swift => C/C++」らしい。）

  - [Flutter](DNET_Flutter)が、全体的にシェアを握った。

## 参考

- [Androidネイティブアプリ開発者から見たFlutter. | by Tsukamoto Takeshi | Medium](https://medium.com/@itometeam/android%E3%83%8D%E3%82%A4%E3%83%86%E3%82%A3%E3%83%96%E3%82%A2%E3%83%97%E3%83%AA%E9%96%8B%E7%99%BA%E8%80%85%E3%81%8B%E3%82%89%E8%A6%8B%E3%81%9Fflutter-e85248b29ed1)

- React Native経験者がFlutterをさわってみた - ANDPAD Tech Blog\
  https://tech.andpad.co.jp/entry/2020/02/12/114953

- モバイルアプリ開発にGoogleのFlutterを使うべき8つの理由 | Workship MAGAZINE(ワークシップマガジン)\
  https://goworkship.com/magazine/mobile-apps-google-flutter/

- Flutter for React Native developers - Flutter\
  https://flutter.dev/docs/get-started/flutter-for/react-native-devs

- 一部の企業でReact Native離れが始まる - CIOニュース：CIO Magazine\
  https://project.nikkeibp.co.jp/idg/atcl/idg/14/481709/082000458/

> **移行メモ**
>
> - 元 Wiki の `[[Swift]]` はリンク先のページが元 Wiki 側に存在しないため
>   （リンク切れ）、プレーン・テキストとした。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, Flutter, ReactNative, クロスプラットフォーム, Dart, モバイル, 比較
