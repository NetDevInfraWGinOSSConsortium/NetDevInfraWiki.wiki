# JavaScriptのスレッド処理

- 戻る
  - [JavaScript](DNET_JavaScript)
  - [HTML5 JavaScript API](DNET_HTML5JavaScriptAPI)

## 概要

[setTimeout](#settimeout) や [setInterval](#setinterval)、最新の「[Web Workers](#web-workers-javascript)」を使用可能。

## 並行処理

### 疑似の並行処理

- もともとJavaScriptはシングルスレッドの実装しかできなかった。
- このため、メッセージループを手動でタイムスライスするような疑似の並行処理を実装できる。

#### setTimeout

指定された遅延の後に、コードの断片または関数を”一回だけ”実行する。

#### setInterval

指定された遅延の後に、コードの断片または関数を”繰り返し”実行し続ける。

### 真の並行処理

#### Web Workers (JavaScript)

- [Web Workers (JavaScript)](DNET_WebWorkersJavaScript)

前述の[setTimeout](#settimeout)や[setInterval](#setinterval)は、疑似の「並行処理」で、\
Web Workersでスレッド機能を追加し、真の「並行処理」ができるようになる。

## 非同期

- 呼び出し元（関数やUI）をブロックしない。
- 呼び出し元と、並列して処理を行う。という意味で[前述](#並行処理)と同じ。
- しかし、コチラは、イベントキュー・ベースのシングルスレッド処理。

### 非同期の実装方式

- [従来型コールバック](#従来型コールバック)
- [Promise (JavaScript)](DNET_PromiseJavaScript)
- [async/await (JavaScript)](DNET_AsyncAwaitJavaScript)

## コールバック

[並行処理](#真の並行処理)や[非同期](#非同期)で使用されるコールバック

### 従来型コールバック

以下のように、コールバック地獄に陥り易い。

```javascript
fetchSomething1(function() {
  fetchSomething2(function() {
    fetchSomething3(function() {
      fetchSomething4(doSomethingFinally);
    });
  });
});
```

### Promise (JavaScript)

- [Promise (JavaScript)](DNET_PromiseJavaScript)

Promiseではコールバックを関数に渡すかわりに、\
コールバックを付属させたPromiseオブジェクトをリターンすることで、\
[従来型コールバック](#従来型コールバック)におけるコールバック地獄を解決する。

## 参考

### setTimeout

- window.setTimeout - Web API インターフェイス | MDN\
  https://developer.mozilla.org/ja/docs/Web/API/Window/setTimeout

### setInterval

- window.setInterval - Web API インターフェイス | MDN\
  https://developer.mozilla.org/ja/docs/Web/API/Window/setInterval

### その他

- Promiseとasync/awaitでJavaScriptの非同期処理をシンプルに記述する\
  https://sbfl.net/blog/2016/07/13/simplifying-async-code-with-promise-and-async-await/

- JavaScriptによるマルチスレッドの実現‐Concurrent.Threadの裏側\
  https://www.infoq.com/jp/articles/js_multithread_2

- JavaScriptの非同期処理を並列処理と勘違いしていませんか？ - Qiita\
  https://qiita.com/klme_u6/items/ea155f82cbe44d6f5d88

> **移行メモ**
>
> - 元 Wiki の「非同期」節は、本文の無い見出し 3 つ（従来型コールバック /
>   Promise / async/await）がリンクとして並んでいるだけだったため、
>   「非同期の実装方式」の箇条書きにまとめた。
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （「Web Workers (JavaScript)」「Promise (JavaScript)」）は、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替えた。
>   なお、元 Wiki の概要にある「setTimeout」「setInterval」「Web Workers」への
>   リンクはアンカ ID が実際の見出しのものと一致しておらずリンク切れだったため、
>   正しい見出しへのリンクとした。
> - リンク先が未移行のページは、移行先のファイル名を
>   `` `DNET_○○.md` `` の形で示し TODO.md に登録した。

---

Tags: 移行, JavaScript, スレッド, 並行処理, 非同期, setTimeout, setInterval, Web Workers, Promise, async/await
