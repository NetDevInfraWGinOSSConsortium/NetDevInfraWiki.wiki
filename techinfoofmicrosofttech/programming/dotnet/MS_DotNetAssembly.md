# .NETアセンブリ

- 戻る（[.NET開発](MS_DotNetDevelopment)）

## 概要

.NET アセンブリ関連

> **補足（アセンブリとは）**: **.NET における配置とバージョン管理の単位**。\
> 実体は `*.dll` / `*.exe` だが、\
> 中身は **CIL（中間言語）＋ メタデータ**であり、\
> ネイティブの DLL/EXE とは別物である。
>
> ```
> アセンブリ（*.dll / *.exe）
>   ├ アセンブリ マニフェスト … 名前、バージョン、参照する他アセンブリ
>   ├ 型のメタデータ           … クラス、メソッドの定義（自己記述的）
>   ├ CIL コード
>   └ リソース（画像、文字列 …）
> ```
>
> **自己記述的**（メタデータを内包する）である点が重要で、\
> これにより次が成立する。
>
> - **リフレクション**（[.NET の Reflection](MS_DotNetReflection)）で\
>   実行時に型情報を取得できる
> - **型情報ファイル（ヘッダ）が要らない**（C/C++ の `.h` に相当するものが不要）
> - **逆コンパイルが容易**（[逆コンパイル・難読化](MS_DecompileAndObfuscation)が問題になる理由）
>
> なお、[.NET Core](MS_DotNetCore) 以降は\
> **GAC（グローバル アセンブリ キャッシュ）が廃止**され、\
> アセンブリはアプリのフォルダに配置されるようになった\
> （[.NET Coreのデプロイ](MS_DotNetCoreDeployment) の `deps.json` の話に繋がる）。

## 詳細

### [.NETアセンブリのバージョン情報](MS_DotNetAssemblyVersion)

### [ターゲット フレームワークのバージョン](MS_TargetFrameworkVersion)

### [.NETアセンブリのtargetFrameworkを確認する方法](MS_DotNetAssemblyTargetFramework)

---

Tags: 移行, .NET開発
