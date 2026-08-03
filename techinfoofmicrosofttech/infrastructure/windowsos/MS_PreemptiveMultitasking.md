# プリエンプティブ・マルチタスク

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows) > [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics) > [マルチタスク](MS_Multitasking)
  - プリエンプティブ・マルチタスク
  - [ノンプリエンプティブ・マルチタスク](MS_NonPreemptiveMultitasking)

## 概要

- マルチ・スレッド化されている。
- タイムスライス（タイムクォンタム）されたCPU時間をスレッドに割り当てる。
- 割り当てのために、優先順位レベルがあり、Windowsでは、
  - プロセスの優先順位クラスと、
  - スレッドの相対優先順位値によって、

  > 各スレッドの基本優先順位レベルが決まる。

## 参考

> **移行メモ**: 元 Wiki の「参考」節は「...」のみで内容が未記載。

- [スケジューリングの優先順位 - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows/win32/procthread/scheduling-priorities)

---

Tags: インフラストラクチャ, プログラミング, Windows
