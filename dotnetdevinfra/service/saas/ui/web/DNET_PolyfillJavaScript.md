# Polyfill (JavaScript)

- [戻る](DNET_JavaScript)

## 概要

[FIDO2](MS_FIDO)の[Web Authentication APIライブラリ](MS_WebAuthenticationAPI)を調査していて発見した。

- モダンブラウザで普通に出来て、レガシーブラウザで出来ない機能を、
  - 既存の技術で（あるいはそれらの組み合わせで）同等のものを提供する手法
  - その機能をサポートしていないWebブラウザで機能を実装するコード
  - HTML5 Web標準を実装するJavaScriptライブラリ

### ライブラリ

#### es5.js

[ECMAScript](DNET_ECMAScript)5 (ES5) と見比べて、不足している実装

#### web.js

Web標準バンドル

- HTML
- DOM
- Fetch
- URL
- XMLHttpRequest
- CSS Object Model
- Timing Events

#### polyfill.js

es5.js と web.js の組み合わせで出来ている。

#### typedarray.js

バイナリデータ（映像、音声など）を効率良く扱うための Typed Arrayの実装。

## 参考

- Polyfill - Wikipedia\
  https://en.wikipedia.org/wiki/Polyfill

- Polyfill - 用語集 | MDN\
  https://developer.mozilla.org/ja/docs/Glossary/Polyfill

- HTML5 Cross Browser Polyfills · Modernizr/Modernizr Wiki\
  https://github.com/Modernizr/Modernizr/wiki/HTML5-Cross-browser-Polyfills

- inexorabletash/polyfill: JavaScript Polyfills, Shims and More\
  https://github.com/inexorabletash/polyfill

- jQuery から卒業するための第1歩を\
  polyfills から学ぼう - ばうあーろぐ\
  http://girigiribauer.com/archives/1233/

> **移行メモ**
>
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [FIDO](MS_FIDO) /
>   [Web Authentication API](MS_WebAuthenticationAPI) に張り替えた。

---

Tags: 移行, Polyfill, JavaScript, ECMAScript, レガシーブラウザ, Modernizr, HTML5
