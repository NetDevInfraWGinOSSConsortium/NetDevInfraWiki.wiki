# Windowsの帯域制御

- 戻る（[IIS config](MS_IISConfig)、[Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)）
  - Windowsの帯域制御

## 概要

- [レジストリを使用する方法](MS_RegistrySettings)も紹介されているが、\
  サポートされない可能性があるので、一先ず避けておく。

- 以下の方法がある
  - [IIS などでの設定](#iisなどでの設定)
  - [QoS ポリシーでの設定](#qosポリシーでの設定)

> **補足（どのレイヤで制限するかを先に決める）**: 帯域制御は\
> **どこで絞るか**で選択肢と効果が変わる。本ページの 2 つは別のレイヤにある。
>
> | レイヤ | 手段 | 効く範囲 |
> | --- | --- | --- |
> | アプリケーション | [IIS](MS_IIS) のサイト単位の制限 | そのサイトの応答のみ |
> | OS（送信） | QoS ポリシー（[グループ・ポリシー](MS_GroupPolicy)） | アウトバウンドのみ |
> | ネットワーク機器 | ルータ／スイッチの QoS・シェーピング | 双方向・拠点全体 |
>
> 本ページが「QoS ポリシーはアウトバウンドしか制限できない」と\
> 指摘しているとおり、**受信側を絞りたい場合は OS 単体では完結しない**。\
> [WSUS](MS_WSUS) の配信のようにダウンロードを抑えたい場合は、\
> 送信側（サーバ側）で絞るか、ネットワーク機器側で行うことになる。

## 詳細

### IISなどでの設定

- 要するにミドルウェア毎に設定方法を探す必要がある。
- ココでは、[IIS](MS_IIS) の設定例について言及する（その他、個別に調べて）。

#### GUI

「IIS マネージャ」を使用する。

- ネットワーク負荷を考慮し帯域制限を掛けたいと考えていますが、Unifierでは可能ですか？ | Unifier | よくあるご質問\
  https://www.yrl.com/fwp_support/faq/a1hrbt0000000qtq.html

#### CMD

恐らく、[コチラ](MS_IISConfig)を使用する。

#### PowerShell

- [コチラ](MS_IISConfig)を使用する。

- 例\
  https://github.com/DeploymentResearch/DRFiles/blob/master/Scripts/Invoke-WSUSConfiguration.ps1#L5

```powershell
# WSUS Administration MaxBandwidth should be unlimited
Import-Module webadministration ; (get-itemproperty IIS:\Sites\'WSUS Administration' -name limits.maxbandwidth.Value)
Import-Module webadministration ; set-Itemproperty IIS:\Sites\'WSUS Administration' -Name limits.maxBandwidth -Value 4294967295
```

> **補足（この例が示していること）**: 上記は\
> [PowerShell プロバイダとドライブ](MS_PowerShellProvider)で説明した\
> **`IIS:` ドライブ**を使った操作の実例になっている。\
> `webadministration` モジュールを読み込むと\
> [IIS](MS_IIS) の構成がドライブとして見え、\
> `Get-ItemProperty` / `Set-ItemProperty` という\
> **ファイル操作と同じコマンドレット**で設定を読み書きできる。
>
> なお、`4294967295`（= 2^32 - 1）は\
> `maxBandwidth` の最大値で、実質「無制限」を意味する。

### QoSポリシーでの設定

- 「ポリシーベースの QoS」を使用して設定可能。
- ただし、アウトバウンドしか制限できない。

#### GUI

「ローカルグループ ポリシー エディター」を使用する。

- Windowsで帯域制限をかける方法 - Qiita\
  https://qiita.com/nkojima/items/7030c1aad23f9b84cc35
- Windows Server 2012 R2でアウトバウンド帯域幅を制限する ｜ Developers.IO\
  https://dev.classmethod.jp/server-side/shaping_outbound_traffic_from_windows/
- WindowsServer2016でアウトバウンドの帯域制御 – サーバーワークスエンジニアブログ\
  http://blog.serverworks.co.jp/tech/2017/01/20/win2016-bandwidth-control/

> **補足（ポリシーベースの QoS の適用条件）**: この機能は、
>
> - **アプリケーション名**（実行ファイル名）
> - **URL**（HTTP の場合）
> - **送信元／宛先の IP アドレス、ポート、プロトコル**
>
> で対象を絞り込み、**スロットル レート**（帯域上限）や\
> **DSCP 値**（機器側で優先制御するためのマーキング）を設定できる。\
> DSCP のマーキングは**それ自体では帯域を制限せず**、\
> ネットワーク機器側がそれを解釈して初めて効く点に注意。\
> 「Windows 側で完結する制限」はスロットル レートの方である。

#### CMD

ローカルポリシーのインポート・エクスポートで可能らしい。

- [Windows 7 でのサービス品質 (QoS) ポリシーの構成のサイレントインストール方法について](https://social.technet.microsoft.com/Forums/ja-JP/b6d9de90-73e7-4580-b1dd-d0302b051ae7/windows-7-1239112398124691254012499124732169736074-qos?forum=w7itprogeneralja)
- [secedit コマンドによるローカルセキュリティポリシーの操作 | 俺的備忘録 〜なんかいろいろ〜](https://orebibou.com/2013/09/secedit-%E3%82%B3%E3%83%9E%E3%83%B3%E3%83%89%E3%81%AB%E3%82%88%E3%82%8B%E3%83%AD%E3%83%BC%E3%82%AB%E3%83%AB%E3%82%BB%E3%82%AD%E3%83%A5%E3%83%AA%E3%83%86%E3%82%A3%E3%83%9D%E3%83%AA%E3%82%B7%E3%83%BC/)

#### PowerShell

？？

> **補足（`NetQos` モジュールがある）**: 元ページが「？？」としている部分を補う。\
> Windows Server では **`NetQosPolicy`** 系のコマンドレットで\
> QoS ポリシーを PowerShell から操作できる。
>
> ```powershell
> # 一覧
> Get-NetQosPolicy
>
> # アプリケーション単位でスロットル（例: 10 Mbps）
> New-NetQosPolicy -Name "LimitApp" -AppPathNameMatchCondition "app.exe" `
>   -ThrottleRateActionBitsPerSecond 10MB
>
> # 削除
> Remove-NetQosPolicy -Name "LimitApp"
> ```
>
> `-PolicyStore ActiveStore` を指定すると一時的な適用にもできる。\
> [グループ・ポリシー](MS_GroupPolicy)で配布する場合は、\
> GPO 側の QoS ポリシーとして定義する。

### その他のツール

サーバ用として使えそうなモノは無さそう。

#### NEGiES

Windows 7 / Vista 以降、使用不可能。

#### TCP Monitor Plus

https://dns-plus.net/#trafficcon

Windows 用の TCP/IP ネットワークモニター

#### Traffic Management Controller

https://dns-plus.net/#tcpmon

- トラフィック量によってシャットダウンするツール
- 帯域制限機能によって転送量を調整することも可能

> **移行メモ**: 元ページでは「TCP Monitor Plus」に `#trafficcon`、\
> 「Traffic Management Controller」に `#tcpmon` という\
> **入れ替わったと思われるアンカー**が記載されていた。\
> リンク先の同一ドメイン内のアンカーであり、\
> どちらが正しいか確認できないため、元の記載のまま残す。

#### 参考

- NEGiES - Wikipedia\
  https://ja.wikipedia.org/wiki/NEGiES

- OGA's Web Page\
  https://dns-plus.net/

- ネットの通信速度や転送量を制限できるツール - ぼくんちのTV 別館\
  https://freesoft.tvbok.com/freesoft/news_and_other/traffic_management_controller.html

## 参考

- Windows10でネットワークの使用帯域（アウトバウンド）を制限する方法 | 4thsight.xyz\
  https://4thsight.xyz/15839

### 本 Wiki 内

- [IIS config](MS_IISConfig)
- [IIS](MS_IIS)
- [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)
- [グループ・ポリシー](MS_GroupPolicy)
- [レジストリの設定方法](MS_RegistrySettings)
- [WSUS](MS_WSUS)

---

Tags: Windows, IIS
