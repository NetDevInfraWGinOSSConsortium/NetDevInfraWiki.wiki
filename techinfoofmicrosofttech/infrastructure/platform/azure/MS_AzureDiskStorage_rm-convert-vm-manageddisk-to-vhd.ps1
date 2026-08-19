<#
  VM の Managed Disk をvhd に変換して、VM再作成。

  ※VM Scale Set は感知しません。VM Scale Set にあるVMには使用しないでください。
  ※ディスクの暗号化 は感知しません。Storage Account, 管理ディスク を暗号化している場合は使用しないでください。
  ※VMに接続されたデータディスク は無視します。別途、エクスポートして、取り付けてください。
    (事前に、Azureポータルでデータディスクの名前を控えておいてください。
     vhdへの変換は、function export-managedisk-to-vhd 参照してください。
     取り付けは、Azureポータルの仮想マシン、ディスクから、データディスクの追加。)

  参考:
  ・https://blogs.technet.microsoft.com/jpaztech/2017/08/17/export-managed-disks-to-vhd/
    管理ディスク (Managed Disks) のサブスクリプション間やリソース グループ間の移行について
  ・https://blogs.technet.microsoft.com/jpaztech/2017/09/15/deploymenterror_vmmarketplaceinvalidinput/
    仮想マシンのデプロイ時にエラーが発生する（VMMarketplaceInvalidInput）
#>

param(
  [parameter(Mandatory=$true)]
  [string] $ResourceGroupName,

  [parameter(Mandatory=$true)]
  [string] $vmname
)

BEGIN{
  $ErrorActionPreference = 'stop'

  function export-managedisk-to-vhd {
    <#
       Managed Disk をエクスポートして、新しい Storage Accountに vhd を作成。
       例:
         $mngdisk = Get-AzureRmDisk -ResourceGroupName rg001 -Name disk001
         $vhdurl = export-managedisk-to-vhd -mngdisk $mngdisk -blobname "test-disk001.vhd"
    #>
    param(
      [parameter(Mandatory=$true)]
      [object] $mngdisk,

      [string] $storagename = "storage{0:yyyyMMddHHmmss}",
      [string] $container = "vhds",

      [parameter(Mandatory=$true)]
      [ValidatePattern("\.vhd$")]
      [string] $blobname
    )

    $ErrorActionPreference = 'stop'

    write-host -foregroundcolor green "Managed Disk をエクスポートしてvhdにコピーします。"
    write-host -foregroundcolor green (" ResourceGroupName: {0}" -f $mngdisk.ResourceGroupName )
    write-host -foregroundcolor green (" Disk: {0}" -f $mngdisk.Name )
    write-host -foregroundcolor green ""

    # 作成する Storage Account の Sku は $mngdisk の Sku を引用
    $storage_type = $mngdisk.AccountType
    if ( $mngdisk.Sku.Name.ToString() ) {    # Azure PowerShell 5.0.0,  CloudShell では enum らしい。
      $storage_type = $mngdisk.Sku.Name.ToString()
    }
    $storage_type = $storage_type -replace '(Standard|Premium)(_|)(\w+)', '$1_$3'

    # $mngdisk と同じリージョン に Storage Account を作成
    $storage = New-AzureRmStorageAccount -ResourceGroupName $mngdisk.ResourceGroupName `
                           -Name ($storagename -f (get-date)) `
                           -SkuName $storage_type -Location $mngdisk.Location 

    # Container を作成
    New-AzureStorageContainer -Context $storage.Context -Name $container | out-null

    # Managed Disk をエクスポートして vhd の url を取得
    $mngdiskURL = Grant-AzureRmDiskAccess -ResourceGroupName $mngdisk.ResourceGroupName -DiskName $mngdisk.Name -Access Read -DurationInSecond 3600

    write-host -foregroundcolor green "エクスポートしたUrl:"
    write-host -foregroundcolor green $mngdiskURL.AccessSAS
    write-host -foregroundcolor green ""

    # コピー先の vhd url
    $osvhd = "{0}{1}/{2}" -f $storage.Context.BlobEndPoint, $container, $blobname

    # Storage にコピー
    write-host -foregroundcolor green "コピー先のUrl:"
    write-host -foregroundcolor green $osvhd
    write-host -foregroundcolor green ""

    $job = Start-AzureStorageBlobCopy -AbsoluteUri $mngdiskURL.AccessSAS -DestBlob $blobname -DestContainer $container -DestContext $storage.Context
    $job | Get-AzureStorageBlobCopyState -WaitForComplete | out-null

    # Managed Disk のエクスポートを終了
    Revoke-AzureRmDiskAccess -ResourceGroupName $mngdisk.ResourceGroupName -DiskName $mngdisk.Name | out-null

    # コピー先のurlを返す
    $osvhd
  }
}

PROCESS{
  $ErrorActionPreference = 'stop'

  # 現在のVM
  $vm = Get-AzureRmVM -ResourceGroupName $ResourceGroupName -Name $vmname

  write-host -foregroundcolor green "VMのOsDiskをvhdに変換して、VM再作成します。"
  write-host -foregroundcolor green ("VM: ResourceGroupName={0} Name={1}" -f $vm.ResourceGroupName, $vm.Name)

  if ( $vm.Plan ) {
      $plan = @()
      if ( $vm.Plan.Name ) { $plan += "Name={0}" -f $vm.Plan.Name }
      if ( $vm.Plan.Product ) { $plan += "Product={0}" -f $vm.Plan.Product }
      if ( $vm.Plan.Publisher ) { $plan += "Publisher={0}" -f $vm.Plan.Publisher }
      if ( $vm.Plan.PromotionCode ) { $plan += "PromotionCode={0}" -f $vm.Plan.PromotionCode }
      write-host -foregroundcolor green ("Marketplace VM Plan: {0}" -f ($plan -join " ") )
  }

  # VMのNICを取得
  $vm.NetworkProfile.NetworkInterfaces.Id -match 'resourceGroups/([^/]+)/providers/Microsoft.Network/networkInterfaces/(.+)' | out-null
  $nic = Get-AzureRmNetworkInterface -ResourceGroupName $matches[1] -Name $matches[2]

  write-host -foregroundcolor green ("NIC: ResourceGroupName={0} Name={1}" -f $nic.ResourceGroupName, $nic.Name )

  write-host -foregroundcolor green ""

  # VMが動作していたら、エラー
  $vmstatus = (Get-AzureRmVM -ResourceGroupName $vm.ResourceGroupName -Name $vm.Name -status).Statuses | ? Code -match Power
  if ( $vmstatus.Code -notmatch "deallocate" ) {
     write-error "VMが動作中です。シャットダウン/停止してから実行してください。"
  }

  # VMのOsDisk (Managed Disk) を取得
  $vm.StorageProfile.OsDisk.ManagedDisk.Id -match 'resourceGroups/([^/]+)/providers/Microsoft.Compute/disks/(.+)' | out-null
  $osdisk = Get-AzureRmDisk -ResourceGroupName $matches[1] -Name $matches[2]

  # Managed Disk を vhd にコピー
  $osblob = "{0}-osdisk.vhd" -f $vm.Name
  $osvhd = export-managedisk-to-vhd -mngdisk $osdisk -blobname $osblob

  # 現在のVMを削除
  write-host -foregroundcolor green ("VM '{0}' を削除します..." -f $vm.Name)
  $vm | Remove-AzureRmVM -Force | out-null


  # 新しいvhdで、再作成

    # VMサイズ は、元のVMと同じ
    $vmconfig = New-AzureRmVMConfig -VMName $vm.Name -VMSize $vm.HardwareProfile.VmSize

    # NICは、元のVMで使っていたもの  (NSG, VNET が設定されたまま再利用する)
    Add-AzureRmVMNetworkInterface -VM $vmconfig -NetworkInterface $nic | out-null

    # 元のVMに Plan がある場合、同じものを設定
    #   ・https://blogs.technet.microsoft.com/jpaztech/2017/09/15/deploymenterror_vmmarketplaceinvalidinput/
    #     仮想マシンのデプロイ時にエラーが発生する（VMMarketplaceInvalidInput）
    if ( $vm.Plan ) {
      $plan = @{}
      if ( $vm.Plan.Name ) { $plan.Name = $vm.Plan.Name }
      if ( $vm.Plan.Product ) { $plan.Product = $vm.Plan.Product }
      if ( $vm.Plan.Publisher ) { $plan.Publisher = $vm.Plan.Publisher }
      if ( $vm.Plan.PromotionCode ) { $plan.PromotionCode = $vm.Plan.PromotionCode }
      Set-AzureRmVMPlan -VM $vmconfig @plan | out-null
    }

    # OS種別は元のVMと同じ。 OsDiskはコピー先のvhdを使用。
    $ostype = @{}
    $ostype.($osdisk.OsType) = $true  # -Windows or -Linux
    Set-AzureRmVMOSDisk -VM $vmconfig -Name $osblob -VhdUri $osvhd `
                        -Caching ReadWrite -CreateOption Attach @ostype | out-null

    # 仮想マシン作成
    write-host -foregroundcolor green ("VM '{0}' を再作成します..." -f $vm.Name )
    $newvm = New-AzureRmVM -Location $vm.Location `
                           -ResourceGroupName $vm.ResourceGroupName -VM $vmconfig

  # 再作成した仮想マシンの情報
    write-host -foregroundcolor green ""
    write-host -foregroundcolor green "VMを再作成しました:"
    $newvm = Get-AzureRmVM -ResourceGroupName $vm.ResourceGroupName -Name $vm.Name
    write-host -foregroundcolor green (" vmname : {0}" -f $newvm.Name )

  # 不要になった Managed Disk の案内
    write-host -foregroundcolor green ""
    write-host -foregroundcolor green "動作確認が済んだら元のManaged Diskを削除してください:"
    write-host -foregroundcolor green (" ResourceGroupName: {0}" -f $osdisk.ResourceGroupName )
    write-host -foregroundcolor green (" Disk: {0}" -f $osdisk.Name )
}
