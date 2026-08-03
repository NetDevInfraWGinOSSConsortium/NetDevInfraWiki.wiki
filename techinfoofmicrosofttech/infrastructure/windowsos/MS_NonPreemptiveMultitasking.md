# ノンプリエンプティブ・マルチタスク

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows) > [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics) > [マルチタスク](MS_Multitasking)
  - [プリエンプティブ・マルチタスク](MS_PreemptiveMultitasking)
  - ノンプリエンプティブ・マルチタスク

## 概要

ノン プリエンプティブ・マルチタスク（non-preemptive multitasking）、\
協調型マルチタスク（cooperative multitasking）と呼ばれるマルチタスク方式。

Windows 3.xのマルチタスク システムは、メッセージ システムによって実現された。

## 参考

- [プリエンプティブ・マルチタスク](MS_PreemptiveMultitasking)
- [特集：Windows 9x or Windows 2000？　コラム：Windows 3.xのマルチタスク システム](http://www.atmarkit.co.jp/fwin2k/special/win9xorwin2k/column_winmultitask.html)
  - 全てのプログラムが、善い行いでないと、\
    どこかでメッセージループが回らなくなって全体が止まります。
  - GetMessageを呼ぶと、他のプロセスのGetMessageからreturnする。
- [スレッド モデル](https://learn.microsoft.com/ja-jp/dotnet/desktop/wpf/advanced/threading-model)
  - `Control.BeginInvoke` を使っていてUIスレッドが空いた時間にバックグラウンドで処理を行うプログラム

> **移行メモ（誤記）**: 原文の「control.begininvoke を使っていて UIスレッドが空いた時間に
> バックグラウンドで**校正**処理を行うプログラム」の「校正」は
> 文脈から「後続の処理」を指すと解されるが特定できないため、
> 「処理」とだけ記した。

---

Tags: インフラストラクチャ, プログラミング, Windows
