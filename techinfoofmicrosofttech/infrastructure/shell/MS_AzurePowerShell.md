# Azure PowerShell

- 戻る（[PowerShell](MS_PowerShell)、[Azureのシェル](MS_AzureShell)）
  - Azure PowerShell
  - [Azure Cloud Shell](MS_AzureCloudShell)
  - [Azure CLI](MS_AzureCLI)

## 概要

- [Azure](MS_Azure) Subscription の管理で、そろそろ必要になったので。
- [Azure Resource Manager (ARM)](MS_AzureResourceManager)モデルを使う\
  一連のコマンドレット

## 詳細

### 準備

[Azure Cloud Shell](MS_AzureCloudShell)なら準備は不要。

#### インストール

- [PowerShell](MS_PowerShell) 7 をインストール

- アップデート

  ```powershell
  Update-Module
  ```

- アンインストール（**旧モジュール**）

  ```powershell
  Uninstall-Module Azure
  Uninstall-Module AzureRM
  ```

- **Az**（現行）

  ```powershell
  Install-Module -Name Az -AllowClobber
  Update-Module  -Name Az
  Import-Module  -Name Az
  ```

- **AzureAD**

  ```powershell
  Install-Module -Name AzureAD
  Update-Module  -Name AzureAD
  Import-Module  -Name AzureAD
  ```

> **移行メモ（最新化：モジュールの世代交代）**: 本ページの記述は\
> **`Az` への移行期**のもので、現在はさらに整理されている。
>
> | モジュール | 状態 |
> | --- | --- |
> | `Azure`（クラシック / ASM） | **廃止** |
> | `AzureRM` | **2024年2月に廃止**。`Az` へ移行済み |
> | **`Az`** | **現行**。ARM モデル |
> | `AzureAD` / `MSOnline` | **2025年3月末で廃止**。後継は **`Microsoft.Graph`** |
>
> 特に後者は見落とされやすい。\
> [Microsoft Entra ID](MS_AzureActiveDirectory)（旧 Azure AD）の操作は、\
> 現在 **Microsoft Graph PowerShell SDK** に移行する必要がある。
>
> ```powershell
> Install-Module Microsoft.Graph -Scope CurrentUser
> Connect-MgGraph -Scopes "User.Read.All"
> Get-MgUser -All      # 旧: Get-AzureADUser
> ```
>
> なお `AzureRM` → `Az` の読み替えは、原則\
> **コマンド名から `Rm` を落とすだけ**である\
> （`Get-AzureRmVM` → `Get-AzVM`）。\
> 互換エイリアスを有効にする `Enable-AzureRmAlias` もあるが、\
> 移行期の一時措置と考えたい。

#### ポリシー変更

- 変更（管理者権限が必要）

  ```powershell
  Set-ExecutionPolicy RemoteSigned
  ```

- 確認

  ```powershell
  Get-ExecutionPolicy
  # RemoteSigned
  ```

> **補足（実行ポリシーはセキュリティ境界ではない）**: `ExecutionPolicy` は\
> **「うっかり実行」を防ぐための仕組み**であり、\
> Microsoft 自身が「セキュリティ境界ではない」と明言している\
> （`powershell -ExecutionPolicy Bypass` で簡単に迂回できる）。
>
> 組織で本当に制御したい場合は、\
> **AppLocker / WDAC** と **PowerShell の言語モード（Constrained Language Mode）**、\
> **スクリプト ブロック ログ**を組み合わせる。

### ログイン

```powershell
Connect-AzAccount
```

別名が多数ある（いずれも旧世代の名残）。

```powershell
Login-AzAccount
Login-AzureRmAccount
Add-AzureRmAccount
Connect-AzureRmAccount
```

- **Windows 端末**: OAuth 2.0 for Native Apps の\
  Loopback Interface Redirection（[OAuth 2.0 for Native Apps](MS_OAuthForNativeApps)）
- **[SSH](MS_SSH)端末**: OAuth 2.0 Device Authorization Grant\
  （[OAuth 2.0 Device Authorization Grant](MS_DeviceAuthorizationGrant)）

  ```powershell
  Connect-AzAccount -UseDeviceAuthentication
  ```

### サブスクリプション切替

```powershell
# 一覧
Get-AzSubscription
# 選択
Set-AzContext -SubscriptionId "yyyyyyyy-yyyy-yyyy-yyyy-yyyyyyyyyyyy"
```

### プロキシ設定

[PowerShell](MS_PowerShell)のプロキシ設定を参照。

> **補足（[Azure CLI](MS_AzureCLI) との使い分け）**: 機能の差はほぼ無いため、\
> **出力の扱いやすさ**で選ぶ。
>
> | | Azure PowerShell | [Azure CLI](MS_AzureCLI) |
> | --- | --- | --- |
> | 戻り値 | **.NET オブジェクト** | **JSON 文字列** |
> | 絞り込み | `Where-Object` / `Select-Object` | `--query`（JMESPath） |
> | 向く場面 | Windows 管理、既存の PowerShell 資産と連携 | CI/CD、Linux、シェル スクリプト |
>
> ```powershell
> # PowerShell はオブジェクトなのでプロパティを直接扱える
> Get-AzVM | Where-Object { $_.Location -eq 'japaneast' } | Select-Object Name
> ```
>
> どちらか一方に統一する必要はなく、\
> **チームの主戦場に合わせる**のが実務的である。

## 参考

- [PowerShell](MS_PowerShell) / [Azure Cloud Shell](MS_AzureCloudShell) / [Azure CLI](MS_AzureCLI)

### Microsoft Learn

- Azure PowerShell のドキュメント\
  https://learn.microsoft.com/powershell/azure/

- Azure PowerShell のインストール\
  https://learn.microsoft.com/powershell/azure/install-azure-powershell

- AzureRM から Az への移行\
  https://learn.microsoft.com/powershell/azure/migrate-from-azurerm-to-az

- Microsoft Graph PowerShell SDK\
  https://learn.microsoft.com/powershell/microsoftgraph/

---

Tags: 移行, シェル, インフラストラクチャ, Windows, Linux, クラウド, Azure
