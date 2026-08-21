# TinyCLR OS

- 戻る（[組み込み系のWindowsを調査](MS_EmbeddedWindows)）
  - [.NET Micro Framework](MS_DotNetMicroFramework)
  - TinyCLR OS

## 概要

- [.NET Micro Framework](MS_DotNetMicroFramework) が実質開発ストップ

- [GHI Electronics](https://www.ghielectronics.com) が分岐して\
  TinyCLR OS として整備しているもよう。

> **補足（その後：TinyCLR OS も終わり、後継は nanoFramework）**: 本ページは\
> 2017 年頃の状況を記録したものである。その後の展開を補う。
>
> ```
> 【系譜】★
>    2007  .NET Micro Framework（Microsoft）
>      ↓  2015年頃から Microsoft の投資が止まる
>      ↓  2018年 【GitHub リポジトリがアーカイブ】
>      │
>      ├─→ 【TinyCLR OS】（GHI Electronics）
>      │      ・GHI の【自社ボード専用】★
>      │        （FEZ / SITCore シリーズ）
>      │      ・商用製品としては現在も提供されているが、
>      │        汎用の .NET 組み込み基盤ではない
>      │
>      └─→ 【.NET nanoFramework】★（コミュニティ主導）
>             ・.NET Foundation 傘下
>             ・【ESP32】【STM32】【TI CC13xx】等
>               広範なマイコンに対応 ★
>             ・C# / Visual Studio でそのまま書ける
>             ・現在【最も活発】な後継
>               https://www.nanoframework.net/
> ```
>
> ```
> 【今、マイコンで C# を動かすなら】
>  ① 【.NET nanoFramework】★
>       → 数百 KB 級のマイコン（ESP32 等）で
>         C# のコードが直接動く
>       → GPIO / I2C / SPI / Wi-Fi / MQTT に対応
>  ② 【.NET IoT Libraries（System.Device.Gpio）】
>       → Raspberry Pi のような
>         【Linux が動く SBC】向け
>       → 通常の .NET アプリからピンを叩く ★
>       → nanoFramework とは対象が違う
>  ③ 【Meadow】（Wilderness Labs）
>       → 商用のフルスタック .NET IoT プラットフォーム
> ```
>
> ```
> 【区別しておくべき「Windows 側」の話】
>    ・Windows 10 IoT Core
>        → [Windows 10 IoT Core](MS_Windows10IoTCore) 参照
>        → こちらも【2023年頃までに実質終息】
>    ・Windows IoT Enterprise
>        → 現行。産業用 PC 向けのフル Windows
> ```

## 参考

- matsujirushi’s blog
  - TinyCLR OS触り始めました（途中で挫折編）\
    http://matsujirushi.hatenablog.jp/entry/2017/07/22/205449

  - TinyCLR OS 環境構築方法\
    http://matsujirushi.hatenablog.jp/entry/2017/07/23/223115

---

Tags: 移行, インフラストラクチャ, Windows, IoT
