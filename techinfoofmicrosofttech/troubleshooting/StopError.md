# STOPエラー

- [戻る](MS_FrontPage) > [トラブルシュート](Troubleshooting) > [障害発生時の分析](FailureAnalysis)
  - STOPエラー
  - [カーネル・ダンプ](KernelDump)
  - [OSフリーズ](OSFreeze)

※ 元 Wiki の「戻る」は [Windows OSの基礎的トピック](WindowsOSBasicTopics)。

## 概要

STOPエラーは、メッセージの背景色から\
ブルースクリーン、BSoD（Blue Screen of Death）とも呼ばれる。

## 詳細

### 発生時の動作

- バグチェック関数（`KeBugCheckEx`）が呼び出され起きる。
- OSがバグチェック関数を呼び出すのは最後の手段である。
- STOPエラー発生時に[カーネル・ダンプ](KernelDump)が生成される。

> **移行メモ（誤記）**: 原文の「バクチェック関数」は **バグチェック（Bug Check）** 関数。

※ 「最後の手段」というのは、カーネル モードで整合性を保てなくなった時点で\
そのまま動作を続けるとデータ破壊が広がるため、\
**あえて即座に停止する**という設計方針を指す。

### 読み取るべき情報

| 項目 | 意味 |
| --- | --- |
| バグチェック コード（STOP コード） | 停止理由の分類（例：`0x0000007E`、`SYSTEM_THREAD_EXCEPTION_NOT_HANDLED`） |
| パラメータ 1〜4 | コードごとに意味が異なる補足情報 |
| 失敗したモジュール名 | 画面に出ることがある（例：`nvlddmkm.sys`）。ドライバ名なら第一容疑者 |

- 同じ STOP コードでも原因は多様なので、\
  **コードだけで断定せず**[カーネル・ダンプ](KernelDump)を `!analyze -v` で解析する。
- 経験上、原因の多くは**サードパーティ製ドライバ**（NIC、ストレージ、GPU、\
  アンチウイルスのフィルタ ドライバ）とハードウェア障害（メモリ／ディスク）。

### トラブルシュート手順

以下は、メッセージに対応したトラブルシュートの手順。

- [ブルースクリーンになった場合の検索方法](EfficientWebSearch)
- [カーネル・ダンプ](KernelDump)を取得して解析する。
- ドライバ／ファームウェアの更新、直近の変更（更新プログラム・ソフト導入）の切り戻し。
- ハードウェア診断（メモリ診断、ディスクの SMART 確認）。

## 参考

- [バグ チェック コード リファレンス - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows-hardware/drivers/debugger/bug-check-code-reference2)
- [ブルー スクリーン エラーのトラブルシューティング - Microsoft Learn](https://learn.microsoft.com/ja-jp/troubleshoot/windows-client/performance/stop-error-or-blue-screen-error-troubleshooting)

---

Tags: インフラストラクチャ, Windows, 障害対応, デバッグ
