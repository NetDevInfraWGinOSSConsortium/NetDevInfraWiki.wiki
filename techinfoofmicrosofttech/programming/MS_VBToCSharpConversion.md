# VB ⇔ C Sharp 変換

- 戻る（[.NET言語](MS_DotNetLanguages)）
  - VB ⇔ C Sharp 変換
  - [VB.NET](MS_VBNET)
  - [C Sharp](MS_CSharp)

## 概要

メモです。

> **補足（前提）**: [VB.NET](MS_VBNET) と [C#](MS_CSharp) は\
> **同じ .NET（CLR / BCL）上で動く**ため、\
> 相互変換は「言語の書き換え」に留まり、\
> [VB 6.0](MS_VB6) → VB.NET のような**基盤ごとの移行とは難易度が桁違い**である。\
> 多くの構文は機械的に対応づけられる。

## 詳細

### Sharp Develop（`MS_SharpDevelop.md`）

私は、Sharp Develop ver4.4 を使ってました。\
（Open棟梁の VB プロジェクトを作成する際に）

> **補足（最新化：現在使える変換ツール）**: SharpDevelop は\
> **開発終了**（2016 年頃）しているため、現在は以下が使われる。
>
> | ツール | 形態 | 備考 |
> | --- | --- | --- |
> | **ICSharpCode.CodeConverter** | VS 拡張 / [オンライン](https://codeconverter.icsharpcode.net/) | SharpDevelop チームの後継。**事実上の標準** |
> | Telerik Code Converter | オンライン | 手軽。断片向け |
> | 各種 AI コーディング支援 | IDE 拡張 | 文脈を見て書き換えられる（[Copilot](MS_Copilot)） |
>
> ICSharpCode.CodeConverter は Roslyn ベースで、\
> **プロジェクト単位の変換**にも対応する。

### 変換で詰まりやすい点

> **補足**: 機械変換で通っても、**意味が変わる**ことがある箇所。
>
> | 項目 | VB | C# | 注意 |
> | --- | --- | --- | --- |
> | 既定の厳密性 | `Option Strict Off` が既定になりがち | 常に静的 | **暗黙の型変換・レイトバインドが消える**ため、変換後にコンパイル エラーが多発する |
> | 配列の宣言 | `Dim a(10)` は**要素数 11** | `new int[10]` は 10 | **オフバイワン**を生みやすい |
> | 文字列比較 | `=` は `Option Compare` に依存 | 常に序数比較 | `Option Compare Text` だと**大文字小文字を無視**していた |
> | `Nothing` | 値型に代入すると**既定値** | `null` は参照型のみ | `Nothing` → `default` が正しいことがある |
> | 整数除算 | `\` が整数除算、`/` は常に浮動小数点 | `/` が型依存 | **`/` をそのまま移すと結果が変わる** |
> | イベント | `Handles` 句 | `+=` で購読 | デザイナ生成コードの扱いが変わる |
> | `On Error Resume Next` | あり | 無し | **設計ごと見直しが必要** |
>
> 特に **整数除算（`/` と `\`）** と **配列の上限** は、\
> コンパイルが通るのに結果だけが変わるため、発見が遅れやすい。
>
> 変換後は**必ずテストで確認する**こと\
> （[単体・結合テスト方式](MS_UnitAndIntegrationTestMethods)を参照）。

## 参考

- Visual BasicからC#への変換について - Qiita\
  https://qiita.com/yaju/items/3afb486bfbbddc1e6aa8
- C#のコードをVB.NETへ変換する、VB.NETのコードをC#へ変換する - .NET Tips (VB.NET,C#...)\
  https://dobon.net/vb/dotnet/links/convertcs2vb.html
- icsharpcode/CodeConverter\
  https://github.com/icsharpcode/CodeConverter

---

Tags: 移行, .NET開発, プログラミング
