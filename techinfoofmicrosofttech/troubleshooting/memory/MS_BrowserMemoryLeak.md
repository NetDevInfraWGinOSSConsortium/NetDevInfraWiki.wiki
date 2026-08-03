# WWWブラウザのメモリ・リーク

- 戻る（[メモリ・リーク](MS_MemoryLeak)、IE、WWWブラウザのいろいろ（`MS_WebBrowsers.md`））
  - [VC++のメモリ・リーク](MS_VCPlusPlusMemoryLeak)
  - [COMのメモリ・リーク](MS_COMMemoryLeak)
  - WWWブラウザのメモリ・リーク

## 概要

WWWブラウザのメモリ・リークの調査。

## 詳細

- ブラウザ・タイプ別。
- 基本的に、F12 で開発者ツール（デベロッパー・ツール）が開き、\
  そこで、WWWブラウザのメモリ・リークの調査が可能。

### 調査の基本手順（共通）

1. 開発者ツールの **Memory**（メモリ）パネルでヒープ スナップショットを取得。
2. リークを疑う操作（画面遷移・開閉など）を数回繰り返す。
3. もう一度スナップショットを取得し、**2つを比較**して増え続けているオブジェクトを探す。
4. そのオブジェクトの**保持パス（Retainers / Dominators）** を辿り、参照を握っている箇所を特定する。

### JavaScript 側の典型的な原因

| 原因 | 内容 |
| --- | --- |
| イベント リスナーの解除漏れ | `addEventListener` したまま DOM を破棄。 |
| detached DOM | DOM から外したノードを JS 変数が掴んだまま。 |
| グローバル変数・キャッシュ | 追加しっぱなしの配列や Map。 |
| タイマー | `setInterval` の解除漏れ。 |
| クロージャ | 不要になった大きなオブジェクトを閉じ込めている。 |

※ 対策としては、解除処理をコンポーネントの破棄時に必ず走らせること、\
キャッシュに `WeakMap` / `WeakRef` を使うことなど。

### IE11

- [TAの日々ブログ（＋α）: IE開発者ツールの使い方（メモリリーク調査）](https://tasano2525.blogspot.jp/2016/12/ie.html)

※ 旧 IE では、**DOM（COM）と JScript エンジンの間の循環参照**が
GC で回収されないという固有のリークがあった（IE6〜8）。\
IE11 デスクトップ アプリは 2022年に提供終了。

### Edge / Chrome

Chromium ベースのため、開発者ツールの操作は共通。

- [メモリの問題の解決 - Chrome DevTools](https://developer.chrome.com/docs/devtools/memory-problems/?hl=ja)

※ 「Performance monitor」で JS ヒープ サイズ・DOM ノード数・\
イベント リスナー数を**リアルタイムに監視**でき、\
操作を繰り返して右肩上がりになるかを見るのが手早い。

### Firefox

- [Firefox の新しいメモリツール | Mozilla Developer Street](https://dev.mozilla.jp/2016/04/firefoxs-new-memory-tool/)
- [メモリー - MDN](https://developer.mozilla.org/ja/docs/Tools/Memory)
- [ドミネーター - MDN](https://developer.mozilla.org/ja/docs/Tools/Memory/Dominators)

※ `about:memory` で、より詳細なメモリ内訳レポートを取得できる。

## 参考

- [メモリ・リーク](MS_MemoryLeak)
- [JavaScriptのデバッグ - 開発基盤部会 Wiki](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?JavaScript%E3%81%AE%E3%83%87%E3%83%90%E3%83%83%E3%82%B0)

---

Tags: 障害対応, 性能, デバッグ
