# Androidのデバッグ

- [戻る](DNET_SmartphoneNative)
  - [Android](DNET_Android) > [Android開発](DNET_AndroidDevelopment)
  - [スマホのエミュレータ](DNET_SmartphoneEmulator)
  - [スマホの実機開発](DNET_SmartphoneRealDevice)
    - Androidのデバッグ
    - [iOSのデバッグ](DNET_iOSDebugging)

## 概要

SaaS開発で調べた[スマホネイティブ](DNET_SmartphoneNative)/Androidのデバッグについてのメモ。

## 詳細

### 実機 or エミュレータ

- [エミュレータ](DNET_AndroidEmulator)
- [実機](DNET_AndroidRealDevice)

### デバッガ（ツール）

#### Android Debug Bridge (adb)

[Android Debug Bridge (adb)](DNET_ADB)

.NET Core の DebugAdapterHost（[WSL上での.NET Core開発](MS_DotNetCoreOnWSL)の該当節を参照）的な

### トラブルシュート

- [Androidのデバッグ - トラブルシュート](DNET_AndroidDebuggingTroubleshoot)

## 参考

- Android での Apache Cordova アプリの実行\
  https://msdn.microsoft.com/ja-jp/library/dn757059.aspx

- Visual Studio 2017 Emulator for Android? — Xamarin Forums\
  https://forums.xamarin.com/discussion/90263/visual-studio-2017-emulator-for-android

- Xamarin でも使える高速 Android エミュレータを簡単に作る方法(Windows編) - Qiita\
  https://qiita.com/amay077/items/6176fdaf4aa3a13b9a6d

- WindowsでAndroidを動かすアンドロイドエミュレータBEST３+3を紹介\
  https://matome.naver.jp/odai/2147306495544455301

> **移行メモ**
>
> - 「デバッガ（ツール）」配下にあった見出し名の無い空見出しは除去した。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [WSL上での.NET Core開発](MS_DotNetCoreOnWSL) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 本フェーズで新たに参照された「Androidのエミュレータ」「Androidの実機」
>   「Android Debug Bridge (adb)」を TODO.md に予約した。
> - 元 Wiki では子ページ「Androidのデバッグ - トラブルシュート」への導線が無かった（子ページ側の「戻る」だけが当ページを指していた）ため、
>   移行後に当ページからのリンクを補った。

---

Tags: 移行, Android, デバッグ, adb, エミュレータ, 実機, モバイル
