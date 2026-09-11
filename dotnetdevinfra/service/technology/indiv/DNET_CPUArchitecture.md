# CPUアーキテクチャ

- [戻る](DNET_IoT)

## 概要

## アーキテクチャ

### 一般

一般的な使われ方

#### x86（一般）

32bitのCPU

#### x64（一般）

64bitのCPU

#### x86-64（一般）

64bitのCPU

### 定義

MPUの命令セットアーキテクチャ

#### x86（定義）

- 16～64bitのCPUの総称
- 広義には[x86](#x86一般)に[x64](#x64一般)を含む場合がある。
  - [Intel 8086](#intel-8086)（16bitCPU）
  - およびその後方互換性（32-64bitCPU）

#### x64（定義）

[x86](#x86定義)アーキテクチャを64bitに拡張したもの。

- [x86](#x86定義)命令セットと互換性を持つ。
- 故に、広義には[x86](#x86定義)を含む。
- 各社のAMD64互換命令セットの総称
- [AMD 64](#amd-64)命令セット＋[Intel 64](#intel-64)命令セット

#### x86-16

[x86](#x86定義)（広義）のうち、16bitのもの。

#### x86-32

[x86](#x86定義)（広義）のうち、32bitのもの。

#### x86-64（定義）

[x86](#x86定義)（広義）のうち、64bitのもの。

#### IA-32

- Intelの32bitCPU
- [IA-64](#ia-64)発表の際のレトロニム

#### IA-64

- Intelの64bitCPU
- [IA-32](#ia-32)（[x86](#x86定義)）との互換性を無しにした

#### AMD 64

- AMDの64bitCPU
- [IA-64](#ia-64)と異なり、[IA-32](#ia-32)（[x86](#x86定義)）と互換性を維持した。

#### Intel 64

- Intelの64bitCPU
- [AMD 64](#amd-64)に習い、[IA-32](#ia-32)（[x86](#x86定義)）と互換性を維持した。

## CUP

### Intel

#### Intel 8086

最初の[x86](#x86定義)
- 8bitの8080を16bitに拡張した
- 乗除算などの命令を強化したCPU

#### i386

- 16bitの[x86](#x86定義)を32bitに拡張
- [Intel 8086](#intel-8086)（[IA-32](#ia-32)）と互換性のあるマシンで動作

#### i486/i568/i686

i386の後継の32bitCPU

#### Itanium

- [IA-64](#ia-64)を採用した。
- x64の普及もあり、2019年1月に（2021年のItanium）製造終了予定を発表

### AMD

#### AMD K6

32bit、intel互換の廉価版CPU

#### Ryzen

- Intel Core i シリーズへの対抗馬

### ARM

#### Cortex-A

省電力で高性能
- スマホ
- 高性能のモバイル機器
- 車載機器
- デジタル家電
- サーバー機器

#### ...

## 各OSでの名称

### Windows

- 上記（[アーキテクチャ](#アーキテクチャ)、[CUP](#cup)）を、そのまま利用。

- 以下のコマンドで表示される。

  ```
  >echo %PROCESSOR_ARCHITECTURE%
  ```

### Linux

- LinuxディストリビューターによるCPUアーキテクチャの種別
  - Intel/AMD系のCPUアーキテクチャ：i386、amd64など
  - ARM系のCPUアーキテクチャ：armel、arm64など

- 以下のコマンドで表示される。

  ```
  $uname -a
  ```

- gccコンパイラの命令セット・サポートを表す意味合いもある。

#### Debian での名称

i386、
amd64、
armel、
arm64、
mips、
mips64el、
mipsel、
ppc64el、
s390x

- 2.1. サポートするハードウェア\
  https://www.debian.org/releases/stable/armhf/ch02s01.ja.html

#### ... での名称

## 参考

- Linux - armv7とarm64とarmhfの違い｜teratail\
  https://teratail.com/questions/190228

- CPUのアーキテクチャの違いまとめ\
  （x86/x64/x86_64/AMD64/i386/i686とはなんなのか？） - フラミナル\
  https://blog.framinal.life/entry/2020/04/22/041548

### Wikipedia

- CPU年表\
  https://ja.wikipedia.org/wiki/CPU%E5%B9%B4%E8%A1%A8

#### 命令セットアーキテクチャ

  - x86\
    https://ja.wikipedia.org/wiki/X86
  - x64\
    https://ja.wikipedia.org/wiki/X64
  - IA-32\
    https://ja.wikipedia.org/wiki/IA-32
  - IA-64\
    https://ja.wikipedia.org/wiki/IA-64

#### Intel

- インテル > マイクロプロセッサー\
  https://ja.wikipedia.org/wiki/%E3%82%A4%E3%83%B3%E3%83%86%E3%83%AB#%E3%83%9E%E3%82%A4%E3%82%AF%E3%83%AD%E3%83%97%E3%83%AD%E3%82%BB%E3%83%83%E3%82%B5%E3%83%BC
  - Intel 8086\
    https://ja.wikipedia.org/wiki/Intel_8086
  - Intel 80386\
    https://ja.wikipedia.org/wiki/Intel_80386
  - P6マイクロアーキテクチャ（i0686）\
    https://ja.wikipedia.org/wiki/P6%E3%83%9E%E3%82%A4%E3%82%AF%E3%83%AD%E3%82%A2%E3%83%BC%E3%82%AD%E3%83%86%E3%82%AF%E3%83%81%E3%83%A3

#### AMD

- アドバンスト・マイクロ・デバイセズ > マイクロプロセッサ\
  https://ja.wikipedia.org/wiki/%E3%82%A2%E3%83%89%E3%83%90%E3%83%B3%E3%82%B9%E3%83%88%E3%83%BB%E3%83%9E%E3%82%A4%E3%82%AF%E3%83%AD%E3%83%BB%E3%83%87%E3%83%90%E3%82%A4%E3%82%BB%E3%82%BA#%E3%83%9E%E3%82%A4%E3%82%AF%E3%83%AD%E3%83%97%E3%83%AD%E3%82%BB%E3%83%83%E3%82%B5

#### ARM

- ARMアーキテクチャ\
  https://ja.wikipedia.org/wiki/ARM%E3%82%A2%E3%83%BC%E3%82%AD%E3%83%86%E3%82%AF%E3%83%81%E3%83%A3

> **移行メモ**
>
> - 「戻る」の並びにある自ページは、その旨を補ってプレーン・テキストとした。
> - 元 Wiki で見出しそのものが他ページ・同ページ内へのリンクになっていた箇所は、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
>   フェンス付きコードブロックにした。
> - 同名の見出し（「x86」「x64」「x86-64」）が「一般」「定義」の節に
>   重複するため、括弧で文脈を補って一意にした。

---

Tags: 移行, CPUアーキテクチャ, x86, x64, x86-64, IA-32, ARM, Intel, AMD, 命令セット
