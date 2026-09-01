# Azure Sphere

- 戻る
  - [IoT](MS_IoT) > [Microsoft Azure IoT](MS_AzureIoT)
  - [組み込み系のLinuxを調査](MS_EmbeddedLinux)
  - [組み込み系のWindowsを調査](MS_EmbeddedWindows)

## 概要

- 安全性が高い接続済み

  > マイクロコントローラー (MCU) デバイス ≒ マイコン

  > を作成するためのソリューション

- IoT デバイスを安全にインターネットへ\
  接続できるようにする製品／サービス群

> **補足（3 つの構成要素）**: Azure Sphere が「製品／サービス群」と\
> 書かれているとおり、次の 3 つが一体で提供されるのが特徴である。
>
> | 要素 | 内容 |
> | --- | --- |
> | **認定 MCU** | Microsoft が設計した Pluton セキュリティ サブシステムを内蔵したチップ（MediaTek MT3620 など） |
> | **Azure Sphere OS** | カスタム Linux ベースの OS。Microsoft がセキュリティ更新を配信する |
> | **Azure Sphere Security Service** | デバイス認証、更新配信、障害レポートを担うクラウド側 |
>
> 「Microsoft が Linux ベースの OS を自社製品として出した」点が\
> 発表当時に大きく話題になった\
> （[組み込み系のLinuxを調査](MS_EmbeddedLinux)を参照）。

> **補足（提供終了が告知された）**: Azure Sphere は\
> **2027 年 9 月にサービス終了**が告知されている。\
> 新規に IoT デバイスのセキュリティ基盤を設計する場合は、\
> [Azure IoT Hub](MS_AzureIoTHub) の\
> [DPS](MS_AzureIoTHubDPS)＋ TPM / HSM による証明書ベースの\
> プロビジョニングや、Edge 側は\
> [Azure IoT Edge](MS_AzureIoTEdge)を検討することになる。

## 参考

- Linux を採用、\
  Microsoft が発表した「Azure Sphere」とは：\
  チップ、OS、クラウドで構成 - ＠IT\
  https://www.atmarkit.co.jp/ait/articles/1804/17/news054.html

- Azure Sphere - Wikipedia\
  https://ja.wikipedia.org/wiki/Azure_Sphere

### Microsoft Azure

- Azure Sphere\
  https://azure.microsoft.com/ja-jp/services/azure-sphere/
- Azure Sphere の使用開始\
  https://azure.microsoft.com/ja-jp/services/azure-sphere/get-started/

### Qiita

- Azure Sphere の開発用ボード\
  https://qiita.com/motoriderse/items/78bbf6bc9edd78c431bb
- Azure Sphere の開発用ボード買いました\
  https://qiita.com/motoriderse/items/0805bcc53c0498a44dff
- Azure Sphere を 3 年間見て思うこと\
  https://qiita.com/matsujirushi/items/2b609c591272579d9a49

### 本 Wiki 内

- [IoT](MS_IoT) / [Microsoft Azure IoT](MS_AzureIoT)
- [組み込み系のLinuxを調査](MS_EmbeddedLinux)
- [Windows 10 IoT](MS_Windows10IoT)

---

Tags: インフラストラクチャ, IoT
