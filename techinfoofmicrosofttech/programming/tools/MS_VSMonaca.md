# Visual Studio＋Monaca

- 戻る（[Visual Studio](MS_VisualStudio)）

## 概要

...。

## 詳細

...。

> **移行メモ（未執筆）**: 移行元では「概要」「詳細」ともに\
> 本文が「...。」のみで**内容が存在しない**。\
> 参照元からの到達性のため、見出しは残したうえで、\
> **以下に補足を追記**した。

> **補足（Monaca for Visual Studio は提供終了）**: 本ページが未執筆のため、\
> 対象の技術について要点を補う。
>
> ```
> 【Monaca とは】★
>    アシアル株式会社（日本）が提供する
>    【HTML5 ハイブリッド アプリ開発環境】
>      ・実体は【Apache Cordova】のクラウド ビルド サービス
>      ・HTML / CSS / JavaScript で書いて
>        iOS / Android のネイティブ アプリを生成する
>      ・【Mac がなくても iOS アプリをビルドできる】ことが
>        最大の売りだった ★
>      ・UI フレームワークとして【Onsen UI】を併せて提供
> ```
>
> ```
> 【Monaca for Visual Studio】
>    Visual Studio 拡張として提供され、
>    VS 上で編集 → Monaca クラウドでビルド、という流れだった。
>
>    → 【現在は提供されていない】★
>      ・Visual Studio Marketplace に拡張が存在しない
>      ・Monaca 側の案内も
>        【Monaca Cloud IDE】【Monaca Localkit】
>        【VS Code 用の連携】に移っている
> ```
>
> ```
> 【背景：Visual Studio のハイブリッド開発支援も終了した】★
>    Microsoft 自身の
>    【Visual Studio Tools for Apache Cordova（TACO）】も
>    Visual Studio 2019 を最後に【廃止】された。
>      → ハイブリッド開発の主戦場が
>        【VS Code + Cordova Tools 拡張】や
>        【Ionic / Capacitor】へ移ったため
>
>    詳細は
>      ・[Visual Studio Tools for Apache Cordova](MS_VSToolsForApacheCordova)
>      ・[Cordova Tools Extension](MS_CordovaToolsExtension)
>      ・[Visual Studio＋Apache Cordova](MS_VSApacheCordova)
>    を参照。
> ```
>
> ```
> 【今、同種のことをするなら】
>    ・Web 技術でネイティブ アプリ
>        → 【Capacitor】（Cordova の後継。Ionic チーム製）★
>        → Cordova 本体は 2024年に
>          【Apache Attic 入り（開発終了）】が議論される状況
>    ・Web 技術のまま配布
>        → 【PWA】（インストール可能な Web アプリ）★
>    ・.NET でクロスプラットフォーム
>        → 【.NET MAUI】（Blazor Hybrid で Web UI も使える）
> ```

## 参考

- Monaca for Visual Studio - ローカル型HTML5ハイブリッドアプリ開発ツール\
  https://ja.monaca.io/visualstudio.html

> **移行メモ（リンク切れ）**: 上記 URL は\
> **現在到達しない**（Monaca 側で当該製品ページが撤去されている）。\
> 記録として残す。

---

Tags: 移行, .NET開発
