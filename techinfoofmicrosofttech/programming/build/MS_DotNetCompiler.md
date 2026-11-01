# .NETコンパイラ

- 戻る（[開発ツール](MS_DevelopmentTools)）

## 概要

.NET のコンパイラ（[参考](MS_DotNetCrossPlatform)）

> **補足（.NET のコンパイルは 2 段階）**: .NET のコンパイラを理解するには、\
> **ビルド時と実行時で 2 回コンパイルされる**という構造を押さえる必要がある。
>
> ```
> C# / VB のソース
>      │ ① 本ページが扱うコンパイラ（csc / vbc / Roslyn）
>      ▼
> CIL（共通中間言語）＋ メタデータ ＝ アセンブリ（*.dll / *.exe）
>      │ ② 実行時に JIT（Just-In-Time）がネイティブ コードへ
>      ▼
> ネイティブ コード
> ```
>
> ① があるため**言語が違っても同じ CIL になる**（C# と VB.NET の相互運用）、\
> ② があるため**同じアセンブリが異なる CPU で動く**（[.NET Coreのデプロイ](MS_DotNetCoreDeployment) の FDD）。
>
> なお、②を**事前に**行う **Native AOT** / ReadyToRun という選択肢もある\
> （起動が速くなる代わりに柔軟性を失う）。

## 詳細

### 標準付属

#### [C#](MS_CSharp)

csc.exe

#### [VB.NET](MS_VBNET)

vbc.exe

### .NET Compiler Platform (Roslyn)

[C#](MS_CSharp) 及び [VB.NET](MS_VBNET) のフリーかつ OSS のコンパイラ・コード解析 API

#### コード解析及びリファクタリング

字句解析 / セマンティック解析のための API

#### 共通中間言語 (CIL) 生成

動的コンパイル及びコード排出（[System.Reflection.Emit](MS_SystemReflectionEmit)）のための API

#### [Language Server Protocol](MS_VisualStudioCode)

[Visual Studio Code](MS_VisualStudioCode) をイニシアティブの原動力に、\
Roslyn や、[TypeScript](MS_TypeScript)をベースにして開発された。

> **補足（Roslyn が変えたこと）**: Roslyn の本質は\
> **「コンパイラをブラックボックスから API に変えた」** ことにある。
>
> ```
> 【従来】ソース ──[ csc.exe（中は見えない） ]──▶ アセンブリ
>
> 【Roslyn】ソース ──▶ 構文木 ──▶ セマンティック モデル ──▶ アセンブリ
>                       ↑ この途中経過を外から触れる
> ```
>
> これにより、次のものが**コンパイラと同じ理解**で作れるようになった。
>
> | 機能 | 例 |
> | --- | --- |
> | **アナライザー** | コーディング規約違反の検出（ビルド時に警告） |
> | **コード修正（Code Fix）** | 電球アイコンからの自動修正 |
> | **リファクタリング** | 名前変更、メソッド抽出 |
> | **Source Generator** | ビルド時にコードを**生成**する（リフレクション代替） |
> | **エディタ機能** | 補完、定義へ移動（LSP 経由で VS Code でも） |
>
> **Source Generator** は近年特に重要で、\
> 実行時のリフレクションをビルド時のコード生成に置き換えることで、\
> **Native AOT やトリミングと両立**できるようになる。\
> `System.Text.Json` のソース生成モードなどが代表例。

### C# コンパイラー(mcs)（[Mono](MS_Mono)）

[Xamarin](MS_Xamarin) の基盤となっている「[Mono](MS_Mono)」に対応するコンパイラ

> **補足（最新化）**: **Mono の C# コンパイラ（mcs）は役目を終えている**。\
> Mono 自体は .NET へ統合され（`dotnet/runtime` の一部）、\
> **コンパイラは Roslyn に一本化**された。\
> Xamarin も **.NET MAUI** に統合されている。

### dotnet コマンドによるビルド（[dotnetコマンド](MS_DotNetCommand)）

[.NET Core](MS_DotNetCore)、[.NET Standard](MS_DotNetStandard) に対応するコンパイラ

> **補足**: `dotnet build` は**コンパイラそのものではなく**、\
> [MSBuild](MS_MSBuild) を通じて Roslyn（`csc`）を呼び出す。\
> `csc.exe` を直接叩くのは、\
> **単一ファイルを手早くコンパイルする**場合などに限られる。

## 参考

### 標準付属

- C# コンパイラ (csc.exe) の使い方 - C# 入門\
  http://kaitei.net/csharp/csc/
- Visual Studio なんていらないよ - Paepoi\
  https://palepoli.skr.jp/tips/dotnet/csc.php

#### Microsoft Learn

- csc.exe を使用したコマンド ラインからのビルド\
  https://learn.microsoft.com/ja-jp/dotnet/csharp/language-reference/compiler-options/
- Visual Basic コマンドライン コンパイラ\
  https://learn.microsoft.com/ja-jp/dotnet/visual-basic/reference/command-line-compiler/

#### Qiita

- コマンドラインコンパイラ csc.exe で C# コードをコンパイルする\
  https://qiita.com/yuki451/items/c9c6a2b79ce96ae0d252
- Visual Studio を使わずにコンパイルする方法（備忘録）\
  https://qiita.com/smzknt_ast/items/6a8a396a6a4b0dfe9bbc
- Visual Studio ではなく、Windows 付属の csc.exe だけで C# 実行ファイルを作る\
  https://qiita.com/toshirot/items/dcf7809007730d835cfc

### Roslyn

- Roslyn - Wikipedia\
  https://ja.wikipedia.org/wiki/Roslyn

- 次世代コンパイラー"Roslyn"概説 【正式版対応】 - Build Insider\
  https://www.buildinsider.net/enterprise/roslyn

#### Qiita

- Roslyn は怖くない\
  https://qiita.com/kyonsy/items/ef658112614dba462e1f

#### Microsoft Learn

- .NET Compiler Platform SDK (Roslyn API)\
  https://learn.microsoft.com/ja-jp/dotnet/csharp/roslyn-sdk/
- Roslyn アナライザーを使用したコード分析 - Visual Studio\
  https://learn.microsoft.com/ja-jp/visualstudio/code-quality/roslyn-analyzers-overview
- ソース ジェネレーター\
  https://learn.microsoft.com/ja-jp/dotnet/csharp/roslyn-sdk/source-generators-overview

---

Tags: 移行, .NET開発, テスト, デバッグ, デプロイ, ツール類, CI
