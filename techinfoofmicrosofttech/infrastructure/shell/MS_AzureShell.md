# Azureのシェル

- 戻る（[Azure](MS_Azure)の[シェル](MS_Shell)）
  - [コマンド プロンプト](MS_CMD)
  - [PowerShell](MS_PowerShell)
  - [Windows Terminal](MS_WindowsTerminal)
  - Azureのシェル
  - [スクリプティング](MS_Scripting)

## 概要

最近、クロスプラットフォーム対応で、多様化が進んでいる。

## 詳細

### [Azure](MS_Azure)

#### [Azure PowerShell](MS_AzurePowerShell)

[PowerShell](MS_PowerShell)

#### [Azure Cloud Shell](MS_AzureCloudShell)

Azure ポータルから利用できるため、インストールが不要

#### [Azure CLI](MS_AzureCLI)

CLI（macOS、Linux ユーザー向け）

> **補足（使い分けの実際）**: 3 つが並ぶが、選び方は明快である。
>
> | | 実体 | 向く場面 |
> | --- | --- | --- |
> | **Azure PowerShell**（`Az` モジュール） | [PowerShell](MS_PowerShell) のコマンドレット。**オブジェクト**を返す | Windows 管理者。結果をそのままパイプで加工したい |
> | **Azure CLI**（`az`） | Python 製。**JSON** を返す | Linux / macOS。CI/CD のスクリプト。`--query`（JMESPath）で絞る |
> | **Azure Cloud Shell** | ブラウザ上の実行環境（Bash / PowerShell を選べる） | インストールしたくない。一時的な作業 |
>
> Cloud Shell は「PowerShell / CLI の**置き場所**」であって、\
> 別系統のコマンド体系ではない点に注意。\
> どちらも入っており、`bash` / `pwsh` で切り替えられる。
>
> ```bash
> az vm list --query "[].{name:name, rg:resourceGroup}" -o table
> ```
>
> ```powershell
> Get-AzVM | Select-Object Name, ResourceGroupName
> ```

> **移行メモ（最新化：AzureRM は廃止）**: [PowerShell](MS_PowerShell) 側の\
> **`AzureRM` モジュールは 2024年2月に廃止**され、\
> 後継の **`Az` モジュール**に一本化された。\
> 古い手順書で `Login-AzureRmAccount` / `Get-AzureRmVM` を使っているものは、\
> `Connect-AzAccount` / `Get-AzVM` に読み替える必要がある\
> （原則、コマンド名から `Rm` を落とすだけで対応する）。

### その他

他のクラウドも似たようなモノ。

#### AWS

- AWS CLI
- AWS Tools for Windows PowerShell

#### GCP

- gcloud CLI
- Cloud Tools for PowerShell

> **補足（構成管理という観点）**: シェルは**手続き的**であり、\
> 「同じスクリプトを 2 回流すと二重に作られる」という問題を抱える。\
> 環境構築を繰り返し行うなら、**宣言的**な手段の方が向く。
>
> | 手段 | 特徴 |
> | --- | --- |
> | **Bicep** | Azure 純正。ARM テンプレートの簡潔な記法。Azure 専用 |
> | **Terraform** | マルチクラウド。事実上の業界標準 |
> | ARM テンプレート（JSON） | 旧来。現在は Bicep が推奨 |
>
> シェル（CLI / PowerShell）は\
> **調査・一時作業・CI からの単発操作**に使い、\
> 環境そのものは Bicep / Terraform で管理する、\
> という住み分けが実務的である。

## 参考

- Azure コマンド ライン ツール | Microsoft Learn\
  https://learn.microsoft.com/cli/azure/

- Azure PowerShell のドキュメント\
  https://learn.microsoft.com/powershell/azure/

- Azure Cloud Shell の概要\
  https://learn.microsoft.com/azure/cloud-shell/overview

---

Tags: 移行, シェル, インフラストラクチャ, クラウド, Azure
