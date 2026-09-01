# Visual Studio for Mac

- 戻る（[Mono](MS_Mono)、[Xamarin](MS_Xamarin)、[開発ツール](MS_DevelopmentTools)）
  - [Visual Studio](MS_VisualStudio)
  - [Sharp Develop](MS_SharpDevelop)
  - [Mono Develop](MS_MonoDevelop)
  - [Xamarin Studio](MS_XamarinStudio)
  - Visual Studio for Mac

## 概要

- [Xamarin Studio](MS_XamarinStudio) が .NET と C# 向けの\
  真のモバイルファースト、クラウドファーストの開発ツールへと進化

- [Xamarin](MS_Xamarin) による iOS、Android、および Mac のネイティブ開発と、\
  [.NET Core](MS_DotNetCore) と Azure の統合によるサーバー開発

- バックエンドの作成のため、最新の [ASP.NET Core](MS_ASPNETCore) Web 開発プラットフォームをサポート

## 詳細

- 上記のプロモ文言を意訳すると、

  - GUI は [Xamarin](MS_Xamarin)、ソレ以外は [.NET Core](MS_DotNetCore) と言う感じ。

  - ...と言う事で、

    - あまり、[Visual Studio](MS_VisualStudio) っぽくない。

    - と言うか、[Mono Develop](MS_MonoDevelop) 寄り。

      > [Mono Develop](MS_MonoDevelop) に [Xamarin](MS_Xamarin) 製品アドインを追加したものが\
      > [Xamarin Studio](MS_XamarinStudio) で、その後継が、Visual Studio for Mac。

  - [Xamarin](MS_Xamarin) を使用しない場合は、\
    [Visual Studio Code](MS_VisualStudioCode) で良い感じ。

- Visual Studio Community と同様、\
  非エンタープライズでは無償利用可能。

> **補足（サポート終了：2024年8月31日）**: 本ページの評価は\
> 当時として的確だったが、**製品自体が終了**した。
>
> ```
> 【公式アナウンス】★
>    2023年8月30日に廃止が発表され、
>    【2024年8月31日にサポート終了】
>      ・最終版は Visual Studio for Mac 17.6
>      ・以降、セキュリティ更新も提供されない
>      ・新規ダウンロードも終了
>
> 【Microsoft が示した移行先】
>  ① 【VS Code + C# Dev Kit】★（公式の第一推奨）
>       → C# Dev Kit（2023年提供開始）により
>         ソリューション エクスプローラ、テスト エクスプローラ、
>         IntelliCode が VS Code で使えるようになった
>  ② 【Mac 上の仮想環境 / Dev Box で Windows 版 VS を使う】
>  ③ 【JetBrains Rider】（Microsoft の案内にはないが実質的な選択肢）
>       → 2024年から【非商用利用が無償化】された ★
> ```
>
> ```
> 【原文の指摘は正しかった】
>    「あまり Visual Studio っぽくない」
>    「MonoDevelop 寄り」
>      → その通りで、中身は MonoDevelop のままだった
>      → Windows 版とコードベースを共有しておらず、
>        機能差・不具合の解消が進まなかったことが
>        【廃止の実質的な理由】とされる ★
> ```
>
> ```
> 【iOS/Mac 開発で Mac が要る点は変わらない】
>    ・iOS/macOS 向けのビルド・署名には
>      【Xcode（＝Mac 実機）が必須】
>    ・Windows の Visual Studio から
>      【Mac をビルド ホストとして遠隔利用】する構成
>      （Pair to Mac）は .NET MAUI でも踏襲されている
> ```

## 参考

### microsoft.com

- Visual Studio 開発 – Visual Studio for Mac について\
  https://msdn.microsoft.com/magazine/mt790182

- Visual Studio - Visual Studio for Mac でのコードの編集とデバッグ\
  https://msdn.microsoft.com/ja-jp/magazine/mt845621

- Visual Studio 2019 for Mac - macOS 用 IDE\
  https://visualstudio.microsoft.com/ja/vs/mac/

> **移行メモ（リンク切れ）**: `msdn.microsoft.com` のリンクは\
> Microsoft Learn への統合により**リダイレクトされるか、到達しない**。\
> また、製品ページ（`visualstudio.microsoft.com/vs/mac/`）は\
> **サポート終了の告知ページ**に置き換わっている。

### Qiita

- Visual Studio for Macを試してみた\
  https://qiita.com/nomunomu/items/25a64a8b068ccd8a73d0

---

Tags: 移行, .NET開発, Mono, ツール類
