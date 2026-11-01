# PowerShell プロバイダとドライブ

- [TOP](MS_FrontPage) > [シェル](MS_Shell) > [PowerShell](MS_PowerShell)
  - [PowerShell オブジェクトベースのシェル](MS_PowerShellObjectBasedShell)
  - PowerShell プロバイダとドライブ
  - [PowerShell Cmdletの作り方](MS_PowerShellCmdlet)

## 概要

- PowerShell ドライブ\
  PowerShell の中では、`C:` や `D:` などのドライブの他に、
  - [レジストリ](MS_RegistrySettings)のドライブ（`HKCU:` `HKLM:`）
  - 証明書ドライブ（`Cert:`）
  - [Active Directory](MS_ActiveDirectory) モジュールが定義する Active Directory ドライブ（`AD:`）
  - その他、追加インストールした[モジュール](MS_PowerShellModuleVsSnapin)や\
    [PSSnapin](MS_PowerShellModuleVsSnapin) が定義するドライブ

  > などの Windows PowerShell ドライブがあり、PowerShell の中では、

  - `cd` コマンドを使ってカレントドライブを移動したり、
  - `get-childitem AD:` の様に、その他のコマンドで使用したり、

  > できる。

- PowerShell プロバイダ\
  これらの[ファイルシステム](MS_FileSystem)以外のものを\
  [ファイルシステム](MS_FileSystem)のドライブレターのように扱うための機構を提供するのがプロバイダ。

> **補足（設計思想としての面白さ）**: これは\
> **「すべてを階層的な名前空間として扱う」** という発想で、\
> Unix の「すべてはファイルである」に対応する考え方といえる。
>
> 利点は、**同じコマンドレット群が対象を問わず使える**こと。\
> `Get-ChildItem`（`dir`）、`Get-Item`、`Set-Item`、`Remove-Item`、\
> `Copy-Item`、`Test-Path` が、
>
> - ファイル システム
> - [レジストリ](MS_RegistrySettings)
> - 証明書ストア
> - 環境変数
> - [Active Directory](MS_ActiveDirectory)
>
> のいずれに対しても同じように働く。\
> [CMD](MS_CMD) では `reg query` / `certutil` / `set` と\
> **対象ごとに別のコマンドを覚える**必要があったのに対し、\
> 覚える語彙が減るという実利がある。

## 使い方

- いろいろな、[ファイルシステム](MS_FileSystem)以外のディレクトリが `Dir`（`Get-PSDrive`）できる。
  - HDD
  - [レジストリ](MS_RegistrySettings)
  - AD Directory サービス
  - 環境変数
  - , etc.

- 参考
  - Windows PowerShell ドライブの管理\
    https://docs.microsoft.com/ja-jp/powershell/scripting/samples/managing-windows-powershell-drives

> **移行メモ**: 上記リンクは `msdn.microsoft.com/…/cookbooks/…` から\
> 移転しているため、現在の URL に修正した。

> **補足（`Get-PSDrive` の実行例）**: 現在利用できるドライブは次のように確認できる。
>
> ```powershell
> Get-PSDrive
>
> # プロバイダの一覧
> Get-PSProvider
>
> # レジストリを dir する
> Get-ChildItem HKLM:\SOFTWARE\Microsoft | Select-Object -First 5
>
> # 環境変数を dir する
> Get-ChildItem Env:
> ```

### cert:、AD:、SQLSERVER:

Certificate（`cert:`）、Active Directory（`AD:`）、SQL Server（`SQLSERVER:`）

- Certificate Provider\
  http://technet.microsoft.com/ja-jp/library/dd347615.aspx
- AD DS の新機能: Windows PowerShell の Active Directory モジュール\
  http://technet.microsoft.com/ja-jp/library/dd378783%28v=ws.10%29.aspx
- SQL Server PowerShell プロバイダの使用\
  http://technet.microsoft.com/ja-jp/library/cc281947%28v=sql.100%29.aspx

> **補足（`AD:` / `SQLSERVER:` は追加モジュールが要る）**: これらは\
> 標準では存在せず、
>
> - `AD:` — RSAT の Active Directory モジュール（`Import-Module ActiveDirectory`）
> - `SQLSERVER:` — `SqlServer` モジュール（PowerShell ギャラリーから導入）
>
> をインストールして初めて使える\
> （→ [PowerShell Module vs Snapin](MS_PowerShellModuleVsSnapin)）。\
> `cert:` は標準で利用できる。

### 既存のパスにドライブ名をつける

既存のパスにドライブ名をつける（DOS プロンプトの `subst` コマンドに似ている）。

```powershell
New-PSDrive -Name regms -PSProvider Registry -Root HKLM\Software\Microsoft
dir regms:
Remove-PSDrive regms:
```

> **補足**: `New-PSDrive` で作ったドライブは、\
> 既定では**そのセッション内でのみ有効**である。\
> 恒久的に使いたい場合は `-Persist`（ネットワーク ドライブの場合）か、\
> プロファイル（`$PROFILE`）に定義を書いておく。

## プロバイダの開発

C# でプロバイダを開発できる。

- Designing Your Windows PowerShell Provider\
  http://msdn.microsoft.com/en-us/library/windows/desktop/ee126198%28v=vs.85%29.aspx
- Provider Cmdlets\
  http://msdn.microsoft.com/en-us/library/windows/desktop/ee126197%28v=vs.85%29.aspx
- DriveCmdletProvider Class\
  http://msdn.microsoft.com/en-us/library/windows/desktop/system.management.automation.provider.drivecmdletprovider%28v=vs.85%29.aspx

> **補足**: 自作プロバイダは、[Cmdlet](MS_PowerShellCmdlet) を作るより手間がかかる。\
> **対象が本当に階層構造を持つ**（ツリーとして辿れる）場合にのみ意味があり、\
> そうでなければ素直に [Cmdlet](MS_PowerShellCmdlet) を作る方がよい。

## 参考

- プロバイダとドライブ - Windows PowerShell | ++C++; // 未確認飛行 C\
  http://ufcpp.net/study/powershell/psdrive.html

### 本 Wiki 内

- [PowerShell](MS_PowerShell)
- [PowerShell オブジェクトベースのシェル](MS_PowerShellObjectBasedShell)
- [PowerShell Module vs Snapin](MS_PowerShellModuleVsSnapin)
- [PowerShell Cmdletの作り方](MS_PowerShellCmdlet)
- [レジストリの設定方法](MS_RegistrySettings)
- [ファイルシステム](MS_FileSystem)

---

Tags: シェル, インフラストラクチャ, Windows
