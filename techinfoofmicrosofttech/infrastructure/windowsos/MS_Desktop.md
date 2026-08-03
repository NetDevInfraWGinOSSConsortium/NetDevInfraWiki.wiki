# デスクトップ

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows) > [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)
  - [（ログオン）セッション](MS_LogonSession)
  - [ウィンドウステーション](MS_WindowStation)
  - デスクトップ

## 概要

- ここでのデスクトップとは、Windows NT系のOSにおいて[セッション](MS_LogonSession)毎に作られる環境を指す。
- 通常、各セッションは完全に独立しているため、セッション毎の操作が互いに影響を与えることはない。

※ 正確には、デスクトップは[ウィンドウステーション](MS_WindowStation)に属するオブジェクトで、
1 つのウィンドウステーションが複数のデスクトップを持つ
（対話型ウィンドウステーション `Winsta0` には `Default` / `Winlogon` / `ScreenSaver` がある）。
[デスクトップごとにデスクトップ・ヒープ](MS_DesktopHeap)が割り当てられる。

## 関連

- [（ログオン）セッション](MS_LogonSession)
- [ウィンドウステーション](MS_WindowStation)
- [デスクトップ・ヒープ](MS_DesktopHeap)

---

Tags: インフラストラクチャ, Windows
