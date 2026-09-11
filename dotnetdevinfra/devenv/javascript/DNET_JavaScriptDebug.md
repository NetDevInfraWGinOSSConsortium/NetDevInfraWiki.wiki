# JavaScriptのデバッグ

- [戻る](DNET_JavaScript)

## 概要

JavaScriptのデバッグ方法

## 参考

### 例外処理

未記載（元 Wiki も見出しのみ）。

### ログ出力

未記載（元 Wiki も見出しのみ）。

### メモリ・リーク

- JavaScriptで起こるメモリリークのパターン - EagleLand\
  https://1000ch.net/posts/2017/javascript-memory-leak.html
- JavaScript の仕組み：メモリ管理+ 4つの共通のメモリリーク処理方法 - Qiita\
  https://qiita.com/tkdn/items/ea4f034e0d661def244a

### 開発者ツール（デベロッパー・ツール）

基本的に、F12で開発者ツール（デベロッパー・ツール）が開く。

- [開発者ツールによるデバッグ](DNET_DevToolsDebugging)

- Web開発の時に使うと便利なChromeやFirefoxのデベロッパーツールの使い方 | Free Style\
  https://blanche-toile.com/tools/chrome-firefox-devtools

- 初心者がブラウザーでデバッグするための基礎知識 (1/2)：無料で使えるブラウザー開発者ツール入門（1） - ＠IT\
  http://www.atmarkit.co.jp/ait/articles/1407/11/news031.html

#### IE11

- Web制作で使いこなしたいIE開発者ツールの最新機能 - Build Insider\
  https://www.buildinsider.net/web/ief12devtools/01

- マイクロソフト中の人が徹底解説！InternetExplorer 11 F12 開発者ツールの新機能 | HTML5Experts.jp\
  https://html5experts.jp/osamum_ms/1928/

- microsoft.com
  - Internet Explorer 開発者ツールを理解する\
    https://msdn.microsoft.com/ja-jp/library/dd565628.aspx
  - Windows 10 で F12 開発者ツールを使用してアドインをデバッグする\
    https://docs.microsoft.com/ja-jp/office/dev/add-ins/testing/debug-add-ins-using-f12-developer-tools-on-windows-10
  - 使ってみよう! [F12] IE9 開発者ツール – HTMLとJavaScript のデバッグ編 – monoe's blog\
    https://blogs.msdn.microsoft.com/osamum/2011/08/04/f12-ie9-htmljavascript/

#### Edge

- Microsoft、「Edge DevTools」をプレビュー公開\
  「Edge」の開発者ツールが単体動作 - 窓の杜\
  https://forest.watch.impress.co.jp/docs/news/1119515.html

- Microsoft Edge F12 開発者ツール\
  https://www.slideshare.net/yoshioms/microsoft-edge-f12

#### Chrome

- 初心者向け！Chromeの検証機能（デベロッパーツール）の使い方\
  https://saruwakakun.com/html-css/basic/chrome-dev-tool
- 知っておくとかなり便利！Chromeのデベロッパーツールであまり知られていない実用的な機能とテクニックのまとめ | コリス\
  https://coliss.com/articles/browser/chrome/mastering-chrome-developer-tools.html
- Web開発でよく使う、特に使えるChromeデベロッパー・ツールの機能 - Build Insider\
  https://www.buildinsider.net/web/chromedevtools/01

- Google Developers
  - Chrome DevTools | Tools for Web Developers\
    https://developers.google.com/web/tools/chrome-devtools/?hl=ja

#### Firefox

- Firefox同梱のWeb開発ツール\
  https://so-zou.jp/web-app/tech/browser/firefox/developer-tools/
- Firefox内蔵の開発ツール使いやすい！と思った11のポイント\
  https://nelog.jp/firefox-developer-tool

- Mozilla Developer Network
  - 開発ツール\
    https://developer.mozilla.org/ja/docs/Tools
  - キーボードショートカット一覧 - 開発ツール\
    https://developer.mozilla.org/ja/docs/Tools/Keyboard_shortcuts

> **補足**
>
> - Internet Explorer 11 は 2022 年 6 月にサポートを終了し、
>   Microsoft Edge の「IE モード」に置き換えられている。
> - Edge は 2020 年 1 月に Chromium ベースへ移行しており、
>   開発者ツールも Chrome DevTools ベースとなっている。

> **移行メモ**
>
> - 本 Wiki 内の [開発者ツールによるデバッグ](DNET_DevToolsDebugging) への
>   参照を補った。
> - 本文の無い見出し（「例外処理」「ログ出力」）は、その旨を明示した。

---

Tags: 移行, JavaScript, デバッグ, 開発者ツール, DevTools, メモリリーク, Chrome, Firefox, Edge, IE11
