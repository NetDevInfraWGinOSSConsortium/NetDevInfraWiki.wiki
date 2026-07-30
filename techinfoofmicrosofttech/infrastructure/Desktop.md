# デスクトップ

- [戻る](MS_FrontPage) > [インフラストラクチャ](Infrastructure) > [Windows](Windows) > [Windows OSの基礎的トピック](WindowsOSBasicTopics)
  - [（ログオン）セッション](LogonSession)
  - [ウィンドウステーション](WindowStation)
  - デスクトップ

## 概要

- ここでのデスクトップとは、Windows NT系のOSにおいて[セッション](LogonSession)毎に作られる環境を指す。
- 通常、各セッションは完全に独立しているため、セッション毎の操作が互いに影響を与えることはない。

※ 正確には、デスクトップは[ウィンドウステーション](WindowStation)に属するオブジェクトで、
1 つのウィンドウステーションが複数のデスクトップを持つ
（対話型ウィンドウステーション `Winsta0` には `Default` / `Winlogon` / `ScreenSaver` がある）。
デスクトップごとにデスクトップ・ヒープ（`DesktopHeap.md`）が割り当てられる。

## 関連

- [（ログオン）セッション](LogonSession)
- [ウィンドウステーション](WindowStation)
- デスクトップ・ヒープ（`DesktopHeap.md`）

---

Tags: インフラストラクチャ, Windows
