# VC++のメモリ・リーク

- 戻る（[メモリ・リーク](MS_MemoryLeak)、VC++（`MS_VCPlusPlus.md`））
  - VC++のメモリ・リーク
  - [COMのメモリ・リーク](MS_COMMemoryLeak)
  - [WWWブラウザのメモリ・リーク](MS_BrowserMemoryLeak)

## 概要

VC++のメモリ・リークについて。

## 詳細

> **補足**: 元 Wiki は概要と参考リンクのみ。以下は補足として追記した内容。

### 典型的な原因

| 原因 | 内容 |
| --- | --- |
| `new` / `delete`、`malloc` / `free` の不一致 | 確保と解放の対応漏れ。`new[]` には `delete[]` を使う。 |
| 例外による解放のスキップ | 途中で例外が飛び、`delete` に到達しない。 |
| 循環参照 | `std::shared_ptr` 同士が参照し合い、参照カウントが 0 にならない。 |
| ハンドル リーク | `CloseHandle` / `ReleaseDC` などの解放漏れ。メモリ以外のリソース リーク。 |
| [COM](MS_COMMemoryLeak) の参照カウント | `Release` 漏れ。 |

### 実装での予防

- **RAII** を徹底する（`std::unique_ptr` / `std::shared_ptr`、`CComPtr` など）。\
  生ポインタでの所有権管理をやめれば、上記の多くは構造的に起きなくなる。
- 循環参照になる側は `std::weak_ptr` にする。

### 検出

- **CRT デバッグ ヒープ**\
  デバッグ ビルドで `_CrtSetDbgFlag(_CRTDBG_ALLOC_MEM_DF | _CRTDBG_LEAK_CHECK_DF)` を設定すると、\
  プロセス終了時に未解放ブロックが出力ウィンドウに表示される。\
  `_CrtSetBreakAlloc(<割り当て番号>)` でその確保位置に止められる。
- **Visual Studio の診断ツール**（メモリ使用量のスナップショット比較）
- **本番環境**では[UMDH](MS_UMDH)、[WinDbg](MS_WinDbg)の `!heap` 系コマンド\
  （事前に[グローバルフラグ](MS_CrashDump)でページ ヒープ／スタックトレース DB を有効化）。

## 参考

- [メモリ・リークでのメモリ不足](MS_MemoryLeak)
- [仮想アドレス空間の確保のAPI](MS_VirtualAddressSpaceAPI)
- [障害対応に使用するツールの一覧](MS_TroubleshootingToolsList)
  - [WinDbg](MS_WinDbg) / [ADPlus](MS_ADPlus) / [UMDH](MS_UMDH)
- [CRT デバッグ ヒープの詳細 - Microsoft Learn](https://learn.microsoft.com/ja-jp/cpp/c-runtime-library/crt-debug-heap-details)

---

Tags: 障害対応, 性能, デバッグ
