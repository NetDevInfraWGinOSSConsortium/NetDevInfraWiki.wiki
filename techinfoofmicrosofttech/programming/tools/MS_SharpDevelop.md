# Sharp Develop

- 戻る（[開発ツール](MS_DevelopmentTools)）
  - [Visual Studio](MS_VisualStudio)
  - Sharp Develop
  - [Mono Develop](MS_MonoDevelop)
  - [Xamarin Studio](MS_XamarinStudio)
  - [Visual Studio for Mac](MS_VisualStudioForMac)

## 概要

オープンソースで開発されている [.NET Framework](MS_DotNetFramework) のための統合開発環境（IDE）

## 詳細

- 最新版が 2016 年 4 月 14 日リリースと、現在は、≒ discon となっている。
- [Mono](MS_Mono) コミュニティの開発者が早い時期にフォークして\
  [Mono Develop](MS_MonoDevelop) が誕生。
- [Mono Develop](MS_MonoDevelop) と Sharp Develop との構造の共通点は少ない。

> **移行メモ（自己リンク）**: 移行元では最後の行が\
> 「[Mono Develop] と **[Sharp Develop]** との…」と\
> **自ページへのリンク**になっていたため、リンクを外した。

> **補足（その後の状況：完全に終了した）**: 「≒ discon」という 2016 年時点の\
> 評価は、その後**確定**した。
>
> ```
> 【SharpDevelop の最期】★
>    ・最終版 5.1.0（2016年4月）以降、【リリースなし】
>    ・GitHub リポジトリ（icsharpcode/SharpDevelop）は
>      【アーカイブ済み】＝読み取り専用
>    ・公式サイト（icsharpcode.net）も
>      SharpDevelop の配布を終了
>
> 【終了した理由】★
>    ・2014年に【Visual Studio Community が無償化】された
>      → 「無償の本格 IDE」という存在意義が消えた
>    ・2015年に【Visual Studio Code】が登場
>      → 軽量エディタの需要もそちらへ
>    ・.NET Core への追随ができなかった
> ```
>
> ```
> 【ただし遺産は生きている】★
>    ICSharpCode 由来のコンポーネントは
>    今も広く使われている
>
>    ・【AvalonEdit】
>        WPF 用のコード エディタ コントロール。
>        シンタックス ハイライト、折り畳み、補完に対応。
>        → 【LINQPad】【dnSpy】等が採用
>        → 自作ツールにエディタを載せたいときの定番 ★
>    ・【ILSpy】
>        SharpDevelop チームが Red Gate の .NET Reflector
>        有償化を受けて開発した【逆コンパイラ】
>        → 現在も活発に開発中で、
>          Visual Studio 拡張としても提供されている ★
>    ・【NRefactory】
>        C#/VB のパーサ・リファクタリング エンジン。
>        → 【Roslyn】の登場により役割を終えたが、
>          MonoDevelop / Xamarin Studio が採用していた
> ```
>
> ```
> 【今、同じ用途なら】
>    ・無償で本格的な IDE  → 【Visual Studio Community】★
>    ・軽量・クロスプラットフォーム → 【Visual Studio Code】★
>    ・macOS/Linux でフル IDE → 【JetBrains Rider】（有償）
> ```

## 参考

- SharpDevelop - Wikipedia\
  https://ja.wikipedia.org/wiki/SharpDevelop

- SharpDevelopのインストールと日本語化 | 初心者備忘録\
  https://www.ka-net.org/blog/?p=5268

### SourceForge.net

- SharpDevelop download\
  https://sourceforge.net/projects/sharpdevelop/

#### OSDN

- SharpDevelop-jp プロジェクト日本語トップページ\
  https://ja.osdn.net/projects/sharpdevelop-jp/

- /SharpDevelop 4.x/4.4/SharpDevelop_4.4.0.9722_Setup.msi をダウンロード\
  https://ja.osdn.net/projects/sfnet_sharpdevelop/downloads/SharpDevelop%204.x/4.4/SharpDevelop_4.4.0.9722_Setup.msi/
- /58370/StringResources.jp.resources-ver4.3-20130317.zip をダウンロード\
  https://ja.osdn.net/projects/sharpdevelop-jp/downloads/58370/StringResources.jp.resources-ver4.3-20130317.zip/

> **移行メモ（リンク切れの可能性）**: OSDN（旧 SourceForge.JP）は\
> **2022 年頃からサービスが不安定**となり、\
> 2024 年時点で**多くのプロジェクト ページが参照できない**状態にある。\
> 上記の OSDN リンクは**到達しない可能性が高い**。\
> SourceForge.net 側（`sourceforge.net/projects/sharpdevelop/`）は\
> アーカイブとして残っている。

### [VB ⇔ C Sharp 変換](MS_VBToCSharpConversion)

---

Tags: 移行, .NET開発, ツール類
