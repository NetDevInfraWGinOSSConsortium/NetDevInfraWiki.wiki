# プログラムの配付技術

- 戻る（[.NET開発](MS_DotNetDevelopment)、アプリケーション・アーキテクチャ（`MS_ApplicationArchitecture.md`））
  - プログラムの配付技術
  - [グループ・ポリシー](MS_GroupPolicy)

## 概要

以下の配付技術を利用できるが、\
**技術特性を理解したうえで導入する必要がある。**

## インストーラー

- Microsoft Windows Installer（`MS_WindowsInstaller.md`）
- クイック実行形式（C2R）（`MS_ClickToRun.md`）

## パッケージ・マネージャ

### NuGet

- .NET 向けのパッケージ管理システム。
- **アプリケーションではなく、ライブラリ、パッケージを配布するもの。**

> **補足**: `dotnet tool install -g` により、
> NuGet は **CLI ツールの配布**にも使われるようになった。
> ただし「エンド ユーザ向けアプリの配布」用途でないのは変わらない。

### OneGet、Chocolatey

Windows 10のパッケージ・マネージャ（`MS_WindowsPackageManager.md`）

> **補足（最新化）**: 現在の Windows 標準は
> **winget**（Windows Package Manager、Windows 11 に標準搭載）である。
> OneGet（PackageManagement）は残っているが、
> 利用者向けの入口は winget に移った。
> 企業配布では、winget とストア（Microsoft Store for Business は終了）より、
> 後述の Intune が主流である。

### npm, bower

- Node.js 製
- JavaScript 用パッケージ・マネージャ

> **補足**: **bower は 2017 年に非推奨**となり、
> 現在は npm / yarn / pnpm に統合されている。

## 純配付技術

クライアントにプログラムをインストールを支援する。\
プル型だけでなく、プッシュ型をサポートするものもある。

### Active Directory（GPO）

[ドメイン サービス (AD DS)](MS_ADDS) の [グループ・ポリシー](MS_GroupPolicy) による配布。

「公開」と「割り当て」の 2 種類が選択できる配布機能を持っている。\
ソフトウェアのインストールの際にユーザーに要求される作業が異なる\
（**共にプッシュ型ではなくプル型、且つ再起動が必要**なので注意）。

| 種別 | 対象 | 挙動 |
| --- | --- | --- |
| **公開** | ユーザ | デスクトップやスタート メニューに表示されない。「アプリケーションの追加と削除」にリストが追加されるのみ。ログオン後に**手動で**インストールする |
| **割り当て** | ユーザ or コンピュータ | ログオン時にショートカットが自動作成される。起動するだけで自動的にインストールが開始される |

選択の指針

- ユーザーに利用したいソフトウェアを**自分で選択させたい**場合は**公開**を利用する。
- ユーザーに**強制的に**ソフトウェアを利用させたい場合は**割り当て**を利用する。
- 適用対象として**コンピュータ**を選択した場合、**割り当てのみ**が利用可能。

> **補足**: GPO によるソフトウェア インストールは
> **MSI 形式に限られる**（EXE 形式は配れない）点が最大の制約である。
> また、大きなパッケージを一斉配布すると
> ログオンが極端に遅くなるため、実務では敬遠されてきた。
>
> Microsoft は GPO ソフトウェア インストールの機能拡張を止めており、
> 新規に選ぶ理由は乏しい。

### SCCM

SCCM にソフトウェアの配布機能がある（**プッシュ可能**）。

> **補足（最新化）**: SCCM は
> **Microsoft Configuration Manager**（旧 SCCM / MECM）に改称された。
> 現在の選択肢は次のとおり。
>
> | 手段 | 向く場面 |
> | --- | --- |
> | **Microsoft Intune** | クラウド管理。Entra 参加デバイス、リモート ワーク前提 |
> | Configuration Manager | オンプレ中心、細かい制御・大規模配信（コデプロイで Intune と併用可） |
> | GPO ソフトウェア インストール | 小規模・MSI のみ。新規採用は非推奨 |
> | winget / Chocolatey | 開発者端末、スクリプトによる構成 |
>
> Intune では **Win32 アプリ（.intunewin）** 形式で
> EXE 形式のインストーラも配布でき、
> 検出規則・依存関係・置換（Supersedence）まで扱える。

## その他の配付技術

> **補足**: .NET アプリ固有の選択肢として、次がある。
>
> - **ClickOnce**（[ClickOnce](MS_ClickOnce)）\
>   自動更新を伴うプル型配布。**.NET 6 以降でも Windows 向けに復活**している。
>   ただし [管理特権が必要になる処理](MS_OperationsRequiringAdminPrivileges) のとおり、
>   [UAC](MS_UAC) による管理者昇格はできない。
> - **MSIX**\
>   Windows の現行のパッケージ形式。
>   クリーンなインストール／アンインストールと自動更新を備え、
>   Intune / ストアの両方から配布できる。
> - **自己完結型の発行**（`dotnet publish --self-contained`）\
>   ランタイムを同梱するため、実行環境に .NET を入れなくてよい。
>   単一ファイル発行と組み合わせると、配布は「コピーするだけ」になる。

## 参考

- [.NET開発](MS_DotNetDevelopment)
- [グループ・ポリシー](MS_GroupPolicy)
- [ドメイン サービス (AD DS)](MS_ADDS)
- [管理特権が必要になる処理](MS_OperationsRequiringAdminPrivileges)
- [グループ ポリシー ソフトウェア インストールの概要 - Microsoft Learn](https://learn.microsoft.com/ja-jp/previous-versions/windows/it-pro/windows-server-2003/cc738858(v=ws.10))
- [Microsoft Intune のアプリ管理 - Microsoft Learn](https://learn.microsoft.com/ja-jp/mem/intune/apps/app-management)

---

Tags: .NET開発, インフラストラクチャ, Active Directory, デプロイ
