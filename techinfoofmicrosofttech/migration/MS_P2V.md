# P2V

- [TOP](MS_FrontPage) > [移行・マイグレーション](MS_Migration) > [各種、技術毎の移行性](MS_MigratabilityByTechnology)
  - P2V

## 概要

P2V は Physical to Virtual の略です。\
実機で使用している Windows 環境を、仮想環境へコピーすることを指します。

### P2Vの例

- サーバー延命、サーバー統合\
  旧マシンの Windows Server 環境を Windows OS まるごと Hyper-V 上に持ってきて、継続運用する。

- PC リプレース\
  既存 PC の Windows XP 環境を、Virtual PC の 仮想マシンへ変換（[VHD](MS_VHD) ファイルへ変換）して、\
  PC を Windows 7 へ再インストール後、既存の XP 環境を Windows Virtual PC 上で継続使用する。

> **補足（P2V は延命策であって移行ではない）**: P2V は\
> [移行・コンバージョン方式](MS_MigrationAndConversionMethods)で言えば\
> **リホスト（リフト＆シフト）**に相当し、OS もアプリもそのまま持ち込む。\
> したがって、**サポート切れ OS の問題は P2V では解決しない**\
> （→ [サポート切れOSの延命処置](MS_EOLOSWorkaround)）。\
> ハードウェア保守の切れを回避する時間稼ぎとして位置づけ、\
> その間に[サーバ更改（バージョン・アップ移行）](MS_ServerReplacement)を計画するのが本筋になる。

### SCVMM の P2V機能

Microsoft 製品では、SCVMM に P2V 機能があります。\
以下の点、検討が必要です。

- 移行作業のためだけに SCVMM を購入するのは、費用がかかります。

- 移行後も、SCVMM を継続使用して、仮想環境の管理を行うこともできます。

- 移行のためだけに、SCVMM の評価版を使用することは、ライセンス上認められていません。\
  （評価版で移行した環境は、移行中 / 移行後ともにサポート対象とされません。）

- SCVMM で P2V 出来るのは、P2V 元が Windows 2000 Server 以後です。\
  ただし、Windows 2000 Server を SCVMM で P2V する場合、\
  オフライン移行（専用のツールで起動して吸い出す）方式のみです。\
  オフライン移行の間は、そのサーバーは機能しません。

- Windows Server 2003 以後を P2V する場合、\
  オフライン移行 / オンライン移行（稼働中に VSS を使って吸い出す）の両方が可能です。

- Windows NT 4 を P2V するには、\
  Virtual Server 2005 R2 および Virtual Server 2005 R2 向けに提供されている\
  Virtual Server 移行ツールキット（VSMT、無償ダウンロード）が必要です。\
  移行ツールキットの動作要件に Windows Deployment Services（WDS）が必要です。

- Virtual Server 2005 R2 SP1\
  http://www.microsoft.com/japan/windowsserversystem/virtualserver/downloads/default.mspx\
  （リンク先の Virtual Server 移行ツールキット, よく寄せられる質問 を参照ください。）

- SCVMM による P2V\
  P2V (Physical to Virtual) 物理サーバー変換\
  http://technet.microsoft.com/ja-jp/systemcenter/vmm/hh531554

> **移行メモ（SCVMM の P2V 機能は現在は提供されない）**:\
> SCVMM の P2V 機能は **System Center 2012 R2 が最後**で、\
> **System Center 2016 以降では削除**されている。\
> 現在 Microsoft の手段で P2V 相当を行う場合は、下記の Disk2VHD か、\
> **Azure Migrate**（オンプレミス → Azure）を使うことになる。\
> 本ページのライセンス上の注意（評価版で移行した環境はサポート対象外）は、\
> 移行ツール全般に通じる考え方として有効なので、記述は残した。\
> なお、SCVMM そのものについては [System Center](MS_SystemCenter) /\
> [SCVMM 機能一覧](MS_SCVMMFeatures) を参照。

### Disk2VHD を使った P2V

- Disk2VHD（無償ダウンロード）を使って、P2V することもできます。
- このツールを使う場合、管理者サーバー側からリモートで操作することができません。
- Disk2VHD ツールを P2V 移行元環境へインストールし、手動で起動する必要があります。

- Disk2VHD P2V (Physical to Virtual) 物理サーバー変換\
  http://technet.microsoft.com/ja-jp/systemcenter/vmm/hh531554\
  （リンク先の Disk2VHD を使用してディスクを [VHD](MS_VHD) に変換するを参照ください。）

> **補足（Disk2VHD は現在も入手可能）**: Disk2VHD は Sysinternals のツールとして\
> 現在も配布されており、**VHDX 出力**にも対応している。\
> ただし、吸い出した仮想ディスクを Hyper-V で起動する際は、
>
> - 移行元の**ストレージ コントローラのドライバ**が起動時に見つからず\
>   ブルー スクリーン（`INACCESSIBLE_BOOT_DEVICE`）になる
> - 移行元ハードウェア固有の管理エージェント・ドライバが残存する
> - NIC が別デバイスとして認識され、**IP 設定が引き継がれない**
>
> といった定番の問題が起きるため、後始末を作業項目に見込んでおくこと。

## ライセンス

P2V における、ライセンスについて、ご注意ください。\
Windows のライセンスはハードウェアに紐付いています。

- このため、プレインストールされた Windows を P2V すると、\
  ハードウェアからライセンスのみ切り離すことになります。

- ライセンスの移動は、不可であるか、連続して移動するのに一定期間あける必要があるなど、\
  制限事項があるため、安易に Windows を移動するとライセンス違反になる場合があります。

- プレインストールライセンスの移動については、\
  Microsoft 社の情報をよく確認して、行ってください。

  - Windows Server OS の仮想環境への移動\
    Windows Server オペレーティング システム イメージの仮想環境への移動および実行について\
    http://www.microsoft.com/japan/windowsserver2008/licensing-image.mspx

  - ライセンス早分かりガイド\
    Windows Server 2008 R2 早分かりライセンスガイド : OEMのライセンス\
    http://www.microsoft.com/japan/windowsserver2008/r2/licenseguide/qgd0803_p04_06.mspx

> **補足（この注意は現在も有効）**: OEM（プレインストール）ライセンスが\
> **元のハードウェアに紐づき、他へ移動できない**という原則は現在も変わらない。\
> P2V を行う場合は、ボリューム ライセンスなど**移動が認められた形態**の\
> ライセンスを別途手当てするのが前提になる。\
> 詳細は ライセンス・プログラム（`MS_LicensingProgram.md`） も参照。

## 参考

- 本 Wiki 内
  - [各種、技術毎の移行性](MS_MigratabilityByTechnology)
  - [VHD](MS_VHD)
  - [ターミナルサービス系への移行](MS_MigrationToTerminalServices)
  - [サポート切れOSの延命処置](MS_EOLOSWorkaround)

---

Tags: 移行
