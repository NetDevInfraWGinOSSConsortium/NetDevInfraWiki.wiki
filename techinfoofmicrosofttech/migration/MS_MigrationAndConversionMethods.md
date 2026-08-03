# 移行・コンバージョン方式

- [TOP](MS_FrontPage) > [移行・マイグレーション](MS_Migration)
  - 移行・コンバージョン方式
  - [各種、技術毎の移行性](MS_MigratabilityByTechnology)
  - [移行見積もりの概要](MS_MigrationEstimationOverview)

## 概要

本ページでは、主にプログラム / ソース コードの移行・コンバージョンの作業範囲を扱います。

## 詳細

ここでは、移行・コンバージョン方式の種別として、「便宜上」以下の用語を使用します。

### 環境移行

本ページでは、環境移行を、

```text
「プログラムはそのまま利用できるが、プラットフォーム、ミドルなどが変更される場合」
```

とする。

プログラム / ソース コードの修正作業は発生しないが、\
サーバなどの構築作業が発生するので、DBMSの移行（データ移行、再構築）などは比較的作業量が多くなる。

- 例： XP → Vista、7（Windows, IE移行: `MS_WindowsAndIEMigration.md`）、IIS5.x、6.0 → IIS7.0（IISバージョンアップ(ASP移行): `MS_IISUpgradeASPMigration.md`）など。

### ポーティング移行

本ページでは、ポーティング移行を、

```text
「いくらか手修正が必要になるプラットフォーム移植」
```

とする。

条件付コンパイルやツール / ライブラリ、ソース互換性サブシステムを使用することで移植性を向上させることもあるが、\
プラットフォーム間でAPIのI/Fや挙動に差異がある場合は、ポーティング（移植）が必要になる。

- 例：
  - Win16 → Win32
  - x86 → x64
  - UNIX / Linux → Windows
  - .NET Framework → .NET Standard、.NET Core

### コンバージョン移行

本ページでは、コンバージョン移行を

```text
「コンバージョン ツールを使ってソース コードをコンバージョンする場合」
```

とする。

※ 「VB6.0からVB（.NET）へのコンバージョン」（`MS_VB6ToVBNETConversion.md`）などが代表的。

#### 手修正無しのコンバージョン移行

本ページでは、手修正無しのコンバージョン移行を、

```text
「コンバージョン ツールを使用してソース コードをコンバージョンし、そのままビルド、リリースできる場合」
```

とする（ただしテストは必要）。

開発ツール（ランタイム）のアップグレード（バージョンアップ）をする場合などに多い。

ただし、

- バージョンアップに伴う後方互換の打ち切り（予告）によるエラー（ワーニング）落とし
- 変数スコープ変更への対応
  - （関数単位から、コード ブロック単位のスコープへ変更）
  - （修正量は少なくても、修正の際に必要な母体理解作業に工数がかかることがあるので注意が必要）

などにより、若干のプログラム修正が必要になることもある。

- 例： .NETバージョンアップ（`MS_DotNetVersionUpgrade.md`）、VC++バージョンアップ（`MS_VCPlusPlusUpgrade.md`）など。

#### 手修正有りのコンバージョン移行

本ページでは、手修正有りのコンバージョン移行を

```text
「コンバージョン ツールだけでは対応しきれない部分があり、その部分の手修正が必要になる場合」
```

とする。

開発ツール（ランタイム）の

- アップグレード、
- バージョンアップ、
- コード コンバージョン

などの内、

使用する3rdパーティ製コンポーネントの

- 「サポート期間切れ」や、
- 「当該プラットフォーム上でのサポート無し」

による代替品の利用により、ライブラリのI/O、I/F変更が発生するため、修正の範囲が非常に大きくなることがあるので注意が必要。

- 例：VB6.0からVB（.NET）へのコンバージョン（`MS_VB6ToVBNETConversion.md`）、ASP.NET 1.1 → ASP.NET 2.0（.NETバージョンアップ: `MS_DotNetVersionUpgrade.md`）など。

### その他の移行

#### 開発ツール、ランタイム移行

開発ツール、ランタイムのアップグレード、バージョンアップなどが発生する。

- 基本的には、上記の[コンバージョン移行](#コンバージョン移行)と同等だが、ライブラリの変更のみの場合など、手修正のみの（コンバージョンを伴わない）場合もある。
- アップグレード、バージョンアップでないケース、例えば「.NET Framework → .NET Standard、.NET Core」は[ポーティング移行](#ポーティング移行)に相当する。

#### 再構築

本ページでは、再構築を、

```text
「母体システムの仕様を基にしてシステムを作り直す場合」
```

とする（本ページでは扱わない）。

例えば、

- COBOL → Java
- .NET → Java
- Access（VBA） → .NET（VB）

等の移行を行う場合。

## 参考

マイクロソフト製品のサポートの提供について

- [Microsoft ライフサイクル ポリシー](https://learn.microsoft.com/ja-jp/lifecycle/)
  - [製品の検索（ライフサイクル）](https://learn.microsoft.com/ja-jp/lifecycle/products/)
- [.NET および .NET Core のサポート ポリシー](https://dotnet.microsoft.com/ja-jp/platform/support/policy/dotnet-core)
- [.NET Framework のサポート ポリシー](https://dotnet.microsoft.com/ja-jp/platform/support/policy/dotnet-framework)

> **移行メモ**: 元 Wiki が参照していた `support.microsoft.com/lifecycle/` 系および
> `msdn.microsoft.com` 系の URL は、現在 Microsoft Learn のライフサイクル ページに統合されている。
> Visual Basic 6.0 / Visual Studio 6.0 / Visual Studio .NET 2003 の個別ページも同様のため、
> 上記の現行 URL に置き換えた。

---

Tags: 移行
