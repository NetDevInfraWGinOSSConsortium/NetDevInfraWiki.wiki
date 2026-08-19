# Azure上に素早く環境を構築する

- 戻る（[Azure](MS_Azure)、[Microsoft Azure Active Directory](MS_AzureActiveDirectory)）
  - [Azureの評価環境を入手する](MS_AzureTrialEnvironment)
  - [AzureのPoC環境を契約する](MS_AzurePoCContract)
  - [AzureのPoC環境を構築する](MS_AzurePoCSetup)
  - Azure上に素早く環境を構築する
  - [AzADのテナント作成方法](MS_AzureADTenantCreation)
  - [Azure Subscriptionの管理@エンプラ](MS_AzureSubscriptionMgmt)\
    ＞ [Azure Subscriptionの管理手順@エンプラ](MS_AzureSubscriptionMgmtSteps)
    - [Azureによる基盤開発法](MS_AzureInfraDevelopment)
    - [Azureの高可用性設計](MS_AzureHighAvailability)
    - [Azureの監視と管理](MS_AzureMonitoring)
    - [Azureのアクセス制御と権限](MS_AzureAccessControl)

## 概要

Azure 上に素早く環境を構築する系のトピックを列挙。

- VHD を退避して（ディスク）、VM 作成に使用する的な。
- [Sysprep](MS_Sysprep)による iso（イメージ）作成も可能。

> **補足（本ページを貫く「イメージ」と「ディスク」の対比）**: 本ページは\
> 全体を通じて**2 つの方式**を対比している。混同しやすいので先に整理する。
>
> | | **イメージ**（マイ・イメージ） | **ディスク**（マイ・ディスク） |
> |---|---|---|
> | 元になるもの | **Sysprep 済み**の VM | **稼働していた VM そのまま** |
> | 呼び方 | **汎用化（generalized）** | **特殊化（specialized）** |
> | コンピュータ名・SID | **展開時に再生成される** | **元のまま** |
> | 用途 | **同じ構成を N 台量産する** | **1 台を退避・復元・移設する** |
> | 例えるなら | **金型** | **バックアップ** |
>
> つまり、
>
> - **「10 台同じ開発環境を配る」** → イメージ
> - **「この VM を別サブスクリプションへ移す」「壊す前に取っておく」** → ディスク
>
> 判断を誤ると、**同じ SID・同じコンピュータ名の VM が\
> ドメインに複数参加する**といった事故になる\
> （Sysprep が必要な理由がこれである）。

## ギャラリー

- Microsoft Azure に用意されたギャラリーから OS イメージを選択して作成できる。
  - 新規作成した仮想マシンには新しい NIC が取付けられ、MAC アドレス、TCP/IP 設定は引継がれない。
  - このため、ネットワーク関連の設定は、新規仮想マシンの作成後に設定を行う。
- 参考
  - Microsoft Azure Marketplace - Virtual Machines\
    http://azure.microsoft.com/ja-jp/marketplace/virtual-machines/

### 既定のOSイメージ

既定の OS イメージには、Windows や Linux などの OS が用意されている。

- この既定の OS イメージをコピーして、新しい仮想マシンを作成することで、\
  OS インストールの時間をかけずに、迅速に仮想マシンを作成できる。
- ただし、用意されている既定の OS イメージは、すべて英語版。

#### 利用時の動作

- Azure 仮想マシンを新規作成する際に、ギャラリーから既定の OS イメージを選択する。
- 利用者の Azure 環境（具体的には利用者の Azure Storage の BLOB）へコピーされる。
- 仮想マシンのシステム ドライブに取り付けられ、仮想マシンが起動する。

#### 問題点

- 既定の OS イメージは、すべて英語版。
  - 日本語環境の手順やメッセージを確認するためには、[日本語化](#vm起動後の開発環境のセットアップ)する必要がある。
  - 日本語化の作業に 1〜2 時間かかるため、必要な都度、日本語化していては効率が悪い。
- 既定の OS イメージは、時々 Windows Update が当てられ更新される。
  - 例えば半年経過した頃に、同じ OS イメージから仮想マシンを再度作成した場合、\
    Windows Update が当てられ更新されている可能性がある。
  - 更新モジュールを固定することができない。

> **補足（最新化：日本語版イメージは提供されている）**: 「すべて英語版」という\
> 記述は当時のもので、現在は Marketplace に\
> **日本語版の Windows Server イメージ**\
> （例: "Windows Server 2022 Datacenter - Japanese"）が提供されている。\
> 言語パックの適用に 1〜2 時間かける必要は無くなった。
>
> なお、「更新モジュールを固定できない」という指摘は\
> **今も有効**である。ギャラリーのイメージは随時更新されるため、\
> **再現性が要る場合はマイ・イメージ（後述）で固定する**か、\
> **イメージのバージョンを明示指定する**必要がある。
>
> ```
> # 特定バージョンを指定する例
> az vm create ... --image MicrosoftWindowsServer:WindowsServer:2022-datacenter-azure-edition:20348.2402.240607
>
> # 利用可能なバージョンの一覧
> az vm image list --publisher MicrosoftWindowsServer --offer WindowsServer --all --output table
> ```
>
> `latest` を指定すると、実行時期によって中身が変わる。\
> IaC で環境を再現したい場合、これは**バージョン固定漏れ**と同じ問題になる。

### マイ・イメージ

- テンプレートになる自作の OS イメージを予めマイ・イメージとして登録
- テンプレートから多数の仮想マシンを作成する場合に適している。

#### 機能概要

- 予め、OS イメージ化対象の VM を Azure IaaS 上に構築しておく必要がある。
- OS イメージを利用者の Azure 環境（具体的には利用者の Azure Storage の BLOB）へコピー
- [Sysprep](MS_Sysprep)済の OS イメージを登録することもできるので、\
  Sysprep 対応のアプリケーションをインストールした状態での展開が可能。
- ギャラリーの既定の OS イメージと異なり、Windows Update が適用されない。

#### 用途

後から再利用しそうな OS イメージについて、\
あらかじめ[日本語化](#vm起動後の開発環境のセットアップ)し、マイ・イメージにキープしておくとよい。

> **補足（最新化：Azure Compute Gallery）**: 「マイ・イメージ」（Managed Image）は\
> 現在も使えるが、**Azure Compute Gallery**（旧 Shared Image Gallery）が\
> 後継として推奨されている。違いは次のとおり。
>
> | | マイ・イメージ | **Azure Compute Gallery** |
> |---|---|---|
> | **バージョン管理** | 無い（別イメージとして作り直す） | **ある**（`1.0.0`, `1.0.1`…） |
> | 複数リージョンへの複製 | 手動 | **自動レプリケーション** |
> | スケール | 同時展開数に限界 | **大量展開に対応**（レプリカ数を指定） |
> | 共有 | サブスクリプション内 | **サブスクリプション／テナントを越えて共有可** |
>
> 本文が別項で扱っている\
> 「サブスクリプション間でマイ・イメージを移動」という手間は、\
> **Compute Gallery を使えば共有設定だけで済む**。
>
> さらに、イメージの作成自体を自動化する\
> **Azure VM Image Builder**（Packer ベース）もあり、\
> 「元 VM を手で作って Sysprep して取り込む」という\
> 手作業を無くせる（[クラウド・インフラ自動化](MS_CloudInfraAutomation)）。

## ストレージ

### 既定のディスク

そんなものはない

### マイ・ディスク

#### 機能概要

- ギャラリー上の OS イメージではなく既存 VM の VHD を、新 VM にアタッチする。
- この、既存 VM の VHD を、「特殊化された VHD」と言う。
- なお、NIC などのコンフィグはリセットされるので、そこはイメージと変わらない。

> **移行メモ（体裁）**: 原典の「既存VMのVHDをを、」は\
> 「を」が重複していたため修正した。

#### 用途

- 既存 VM の VHD を（個人 PC、業務 PC、業務サーバ等）のバックアップ・リストアなど。
- 若しくは、既存 VM をサブスクリプション間で移動する場合など。
- スナップ・ショットを使用して、ベース・イメージとすることもできる。

> **移行メモ（体裁）**: 原典の「-若しくは、-既存VMを」は\
> 箇条書き記号が重複していたため整理した。

## 手順

### マイ・イメージ

#### シェルでマイ・イメージを作成

- https://learn.microsoft.com/ja-jp/azure/virtual-machines/linux/tutorial-custom-images
- https://learn.microsoft.com/ja-jp/azure/virtual-machines/windows/tutorial-custom-images

#### サブスクリプション間でマイ・イメージを移動

...

### マイ・ディスク

#### ポータルでスナップショットして別VMを作成

- 管理ディスクをコピーする\
  管理ディスクからスナップショットを作成し、\
  そのスナップショットから管理ディスクを作成。
  - 管理ディスクを選択し上のメニューから［スナップショットの作成］を選択。
    - ［名前］を入力、［リソース グループ］を選択。
    - ［スナップショットの種類］で［フル］を選択。
    - ［アカウントの種類］で［Standard (HDD)］を選択。
    - ［作成］を選択してスナップショットを作成。
  - ［リソースの作成］か、［すべてのリソース］から［追加］を選択し、\
    検索窓に「Managed Disks」と入力し、表示された管理ディスクの［作成］を押下
    - ［名前］を入力、［リソース グループ］を選択。
    - ［ソースの種類］で、［スナップショット］を選択。
    - それ以外は、コピー元の管理ディスクに合わせる。
    - ［作成］を選択して管理ディスクを作成。
- 管理ディスクからの VM 作成\
  管理ディスクが作成されたら、ポータルを使用して VM を作成できる。
  - 使用する管理ディスクを選択し［概要］ページで、\
    ［DISK STATE］（ディスクの状態）が［未接続］であることを確認。
  - ページの一番上にあるメニューで、［VM の作成］を選択。
  - VM サイズ等を選択して、［確認および作成］を選択。\
    その他は既定値の状態（管理ディスクは作成済みのため）
  - VM 構成が検証に合格したら、［作成］を選択してデプロイを開始。
- 作成した VM の起動と実行の確認\
  作成した VM が、起動し、RDP などで接続できることを確認する。

> **補足（［未接続］の確認が要点）**: 手順中の\
> 「［DISK STATE］が［未接続］であることを確認」は読み飛ばしやすいが、\
> **管理ディスクは同時に 1 台の VM にしか接続できない**ため必須の確認である\
> （共有ディスクを有効にした場合を除く）。
>
> 元の VM が動いたままだと、そのディスクは `Attached` のままで\
> 新 VM の作成に使えない。\
> **スナップショットから新しい管理ディスクを作る**という\
> 本手順の遠回りに見える段取りは、
>
> - **元 VM を止めずに済む**（スナップショットは稼働中でも取れる）、
> - コピーなので**元ディスクに影響しない**
>
> という 2 点を満たすためのものである。
>
> なお、スナップショットの種類で\
> **［フル］**を選んでいる点にも意味がある。
>
> | 種類 | 内容 |
> |---|---|
> | **フル** | 完全なコピー。**単独で復元でき、元を消しても残る** |
> | 増分 | 前回からの差分のみ。安価だが**元ディスクと同一リージョンに依存** |
>
> 「別 VM を作る」目的では**フル**が扱いやすい。

#### サブスクリプション間でマイ・ディスクを移動

- 一方のサブスクリプションから、\
  [招待](MS_AzureActiveDirectory)＆共同管理者に設定（[Azure Subscriptionの管理手順@エンプラ](MS_AzureSubscriptionMgmtSteps)）してもらう。
- [Azure CLI](MS_AzureCLI)でログイン

  ```
  az login
  ```

- [SASトークン](MS_Token)を取得。\
  オプションに `--subscription` の指定が必要になることがある。\
  名称が重複しているなどの場合、サブスクリプションを識別できない模様

  ```
  az disk grant-access --duration-in-seconds 3600 --name <ディスク名> --resource-group <リソースグループ名>
  {
    "accessSas": "accessSas の URL"
  }
  ```

- サブスクリプション間コピー
  - コピー先[ストレージ・アカウント](MS_AzureStorage)、コンテナは予め作成しておく。
  - なお、パブリック・ネットワークからのアクセスを許可しておく必要がある。
  - 同様に、`--subscription` の指定が必要になることがある。

  ```
  az storage blob copy start --account-name <コピー先ストレージ アカウント名> --account-key <コピー先ストレージのアクセス キー> --destination-container <コピー先のコンテナー名> --destination-blob <コピー後の VHD 名>.vhd --source-uri "生成した accessSas の URL"
  ```

- コピー状況の確認
  - 何気に、結構長い時間がかかる（リージョンを跨ぐ等）。
  - ステータス取得には、PowerShell が必要なので、\
    Azure Cloud Shell 辺りを使用して以下のように行う。

    ```powershell
    $storageContext = New-AzureStorageContext -StorageAccountName 'aaaa' -StorageAccountKey 'bbbb'
    Get-AzureStorageBlobCopyState -Context $storageContext -Container "xxxx" -Blob "yyyy"
    ```

  - ...と思ったら、コピー先のポータルから操作すれば確認できるもよう。\
    進捗は確認できないが、最終更新日付、コピー状態、完了時間で完了しているかどうか解る。

  > ※ Status : Pending のまま、BytesCopied が TotalBytes まで増えていく。

> **補足（この手順が長い理由と、現在の近道）**: 「SAS トークンを発行して\
> BLOB としてコピーする」という段取りが必要なのは、\
> **管理ディスクは直接 URL でアクセスできない**（マネージド リソースである）ためで、\
> `grant-access` で一時的に読み取り用の SAS URL を露出させている。
>
> 現在は、より簡単な手段がいくつかある。
>
> | 手段 | 内容 |
> |---|---|
> | **`az disk copy`**（拡張機能） | ディスクのリージョン／サブスクリプション間コピーを 1 コマンドで |
> | **AzCopy** | `az storage blob copy` より**格段に速い**。大容量 VHD ではこちらを推奨 |
> | **Azure Compute Gallery** | イメージなら**共有設定だけ**で他サブスクリプションから使える |
> | リソースの移動 | 同一テナント内なら**ディスクごと移動**できる（後掲の参考） |
>
> なお、コマンド例の `New-AzureStorageContext` / `Get-AzureStorageBlobCopyState` は\
> **旧 AzureRM モジュール**のもので、現在は `Az` モジュールの\
> `New-AzStorageContext` / `Get-AzStorageBlobCopyState` を使う\
> （[Azure PowerShell](MS_AzurePowerShell)）。
>
> また、`--account-key` をコマンドラインに書くのは\
> **履歴に残る**ため望ましくない。\
> 可能なら `--auth-mode login`（Microsoft Entra ID 認証）を使う。

#### ページBlobのVHDから復元する。

※ VHD は、[Hyper-V](MS_HyperV)を使用し、1MB * N のサイズの VHD として作成しておく。\
　（後々、リサイズ等をしたら、動かなくなることがあったので。127GB が良いのか？）

- ページ Blob の VHD より管理ディスクを作成
  - VHD のフル URL は、[SASトークン](MS_Token)ではないので注意。
  - 作成元の管理ディスクに合わせて以下を設定
    - `--hyper-v-generation "V1 or V2"`
    - `--sku "Premium_LRS or StandardSSD_LRS or Standard_LRS or UltraSSD_LRS"`
  - 私の場合、`--subscription` と `--location` の指定が必要だった。
    - location に指定する値は、[az account list-locations](https://docs.microsoft.com/en-us/cli/azure/account?view=azure-cli-latest#az-account-list-locations)で出力。
    - ただし、Docs などの HP の方が見易い。`--output table` を付けるとマシになる。

  ```
  az disk create --resource-group <リソース グループ名> --name <作成する管理ディスク名> --source <VHD のフル URL> --sku "Premium_LRS or StandardSSD_LRS or Standard_LRS or UltraSSD_LRS" --hyper-v-generation "V1 or V2"
  ```

- 管理ディスクより VM を作成
  - ポータルから実行しようとしたら、\
    VM 作成ボタンが非活性だったため CLI で実行。
  - ここでも、念の為、`--subscription` と `--location` を指定。
  - インバウンドを開けない場合は「[--public-ip-address ""](MS_AzureBastion)」を指定。
  - VM のサイズは、`--size` に指定するが、
    - 指定する値は、[az vm list-sizes](https://docs.microsoft.com/en-us/cli/azure/vm?view=azure-cli-latest#az-vm-list-sizes)で出力。
    - ただし、Docs などの HP の方が見易い。`--output table` を付けるとマシになる。
    - また、サイズによっては、Premium_LRS をサポートしていないことがある。

  ```
  az vm create --name <VM 名> --resource-group <リソース グループ名> --attach-os-disk <管理ディスク名> --size "VM のサイズ" --os-type "Windows or Linux"
  ```

  - 参考：[Azureの仮想マシン](MS_AzureVirtualMachine) > IaC 化

- 起動しない場合は、ブート診断
  - 私の場合、ココまでやって、始め OS が起動せず（以下の切り分けでクリアした）。
  - ポータルから[スナップショット](#ポータルでスナップショットして別vmを作成)をソースにして、作成した管理ディスクに、\
    「[az vm create](https://docs.microsoft.com/en-us/cli/azure/vm?view=azure-cli-latest#az-vm-create)」コマンドを実行した場合は上手く動作した。
  - ポータルから BLOB をソースにして、作成した管理ディスクに、\
    「az vm create」コマンドを実行した所、同様に上手く動作した。

    > ...ポータルには、「Gen2」と指定する部位があったため、\
    > CLI の「[az disk create](https://docs.microsoft.com/en-us/cli/azure/disk?view=azure-cli-latest#az-disk-create)」でも「Gen2」を指定する必要があるものと思われる。

  - 参考
    - Azure での VM のブート診断 | Microsoft Docs\
      https://docs.microsoft.com/ja-jp/azure/virtual-machines/troubleshooting/boot-diagnostics

> **補足（この節の教訓は「Gen1/Gen2 の取り違え」）**: 末尾の推測\
> 「`az disk create` でも Gen2 を指定する必要があるものと思われる」は\
> **正しい**。`--hyper-v-generation` の既定値は **V1** であり、\
> Gen2（UEFI ブート）の VHD を V1 として取り込むと、
>
> - ブート方式が BIOS になるため **UEFI パーティションを読めず**、
> - 結果として**起動しない**（画面に何も出ない）
>
> という症状になる。まさに本文の「始め OS が起動せず」である。
>
> 切り分けの要点をまとめておく。
>
> | 症状 | 疑うもの |
> |---|---|
> | **ブート診断のスクリーンショットが真っ黒／何も出ない** | **Gen の不一致**、ブート パーティション破損 |
> | OS のロゴは出るが進まない | ドライバ、ディスク署名の衝突 |
> | INACCESSIBLE_BOOT_DEVICE | ストレージ コントローラ ドライバ |
> | ログイン画面までは来るが RDP できない | NSG、RDP サービス、ファイアウォール |
>
> **ブート診断は最初に有効化しておく**こと\
> （[Azureの評価環境を入手する](MS_AzureTrialEnvironment)の構成例でも「オン」になっている）。\
> スクリーンショットとシリアル コンソールが使えるかどうかで、\
> 切り分けの手数がまったく変わる。
>
> また、冒頭の「1MB * N のサイズの VHD として作成しておく」も重要である。\
> **Azure のページ BLOB は 1MiB の倍数**である必要があり、\
> 端数があるとアップロード時に弾かれる。\
> ツールでリサイズすると端数が出ることがあるため、\
> **固定サイズ VHD（VHDX ではなく VHD）**で作るのが安全である。

## 参考

- Azure なう: ［マイ ディスク］と［マイ イメージ］、違い\
  http://taleofazure.blogspot.com/2014/12/blog-post.html

### [Azureの評価環境を入手する](MS_AzureTrialEnvironment)

### VM起動後の開発環境のセットアップ

- [VM起動後の開発環境のセットアップ（.NET開発基盤部会 Wiki）](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?VM%E8%B5%B7%E5%8B%95%E5%BE%8C%E3%81%AE%E9%96%8B%E7%99%BA%E7%92%B0%E5%A2%83%E3%81%AE%E3%82%BB%E3%83%83%E3%83%88%E3%82%A2%E3%83%83%E3%83%97)

### [クラウド・インフラ自動化](MS_CloudInfraAutomation)

### Microsoft Docs

#### マイ・イメージ

- 「イメージ」リソースをサブスクリプション・リージョン間でコピーする
  - サブスクリプション間で「イメージ」リソースをコピーする\
    https://docs.microsoft.com/ja-jp/archive/blogs/jpaztech/howtocopyimagebetweensubscriptions
  - Azure 共有イメージ ギャラリーを作成する
    - ポータルを使用して\
      https://docs.microsoft.com/ja-jp/azure/virtual-machines/windows/shared-images-portal
    - Azure PowerShell を使用して\
      https://docs.microsoft.com/ja-jp/azure/virtual-machines/windows/shared-images
    - Azure CLI を使用して\
      https://docs.microsoft.com/ja-jp/azure/virtual-machines/linux/shared-images

#### マイ・ディスク

- VHD から Windows VM を作成する\
  （管理ディスク → スナップ・ショット → 管理ディスク）
  - Azure Portal で特殊化された VHD から\
    https://docs.microsoft.com/ja-jp/azure/virtual-machines/windows/create-vm-specialized-portal
  - Azure PowerShell で特殊化された VHD から\
    https://docs.microsoft.com/ja-jp/azure/virtual-machines/windows/create-vm-specialized
- VHD から Linux VM を作成する
  - Azure CLI を使用した Linux VM のコピー\
    https://docs.microsoft.com/ja-jp/azure/virtual-machines/linux/copy-vm
- VHD のダウンロードとアップロード
  - Azure から Windows VHD をダウンロードする\
    https://docs.microsoft.com/ja-jp/azure/virtual-machines/windows/download-vhd
  - アップロードした汎用化 VHD から VM を作成する\
    https://docs.microsoft.com/ja-jp/azure/virtual-machines/windows/upload-generalized-managed
- 管理ディスク → VHD → 管理ディスク
  - 管理ディスク (Managed Disks) のサブスクリプション間やリソース グループ間の移行について\
    https://docs.microsoft.com/ja-jp/archive/blogs/jpaztech/export-managed-disks-to-vhd
  - 同じサブスクリプションのストレージ アカウントに\
    VHD ファイルから管理ディスクを作成する - CLI サンプル\
    https://docs.microsoft.com/ja-jp/azure/virtual-machines/scripts/virtual-machines-linux-cli-sample-create-managed-disk-from-vhd
  - 管理ディスク (Managed Disks) の "イメージ" リソースを使用し、仮想マシンを複数台展開する\
    https://docs.microsoft.com/ja-jp/archive/blogs/jpaztech/deployvmsfrommanagedimage

#### リソースの移動

- リソースを新しいサブスクリプションまたはリソース グループに移動する\
  https://docs.microsoft.com/ja-jp/azure/azure-resource-manager/management/move-resource-group-and-subscription

> **補足（移動は「できるもの」と「できないもの」がある）**: リソースの移動には\
> サービスごとに可否があり、**移動できないものが少なくない**。
>
> | 例 | 可否 |
> |---|---|
> | 管理ディスク、スナップショット、VM | 概ね可（条件あり） |
> | **パブリック IP（Standard SKU）** | **不可**（Basic は可） |
> | **Azure Bastion** | **不可** |
> | VNET | 可（ただし依存リソースを全て一緒に動かす必要がある） |
>
> したがって、実務では
>
> - **移動より、IaC で作り直す方が早い**ことが多い、
> - 移動中は**対象リソース グループがロックされる**（他の操作ができない）
>
> という前提で計画するとよい。\
> ここでも、[クラウド・インフラ自動化](MS_CloudInfraAutomation)の\
> 「再現可能にしておく」という方針が効いてくる。

---

Tags: 移行, インフラストラクチャ, クラウド, Azure
