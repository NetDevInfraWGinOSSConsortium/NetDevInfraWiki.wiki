# JavaScriptの比較処理

- [戻る](DNET_JavaScript)

## 概要

JavaScriptの比較処理、良く解って無くても取り敢えず動くから良いんですが、\
レビュー回答等で詰まることもあり、チョット気になったので調べてみました。

## 比較演算子

「==」・「!=」と「===」・「!==」、がある。\
（Visual Studioのwarningで初めて気がついたりした。）

### 「==」・「!=」

- 抽象的な比較
- 型を変換して比較（例えば、null と undefinedが等しくなる）

### 「===」・「!==」

- 厳密な比較
- 型を変換せずに比較（型が違ったら等しくない）

### 参考（比較演算子）

- 比較演算子 - JavaScript | MDN\
  https://developer.mozilla.org/ja/docs/Web/JavaScript/Reference/Operators/Comparison_Operators

## nullチェック

### null的な値

- 以下のものがあるもよう。
  - null
  - undefined
  - The empty string ''
  - The number 0
  - The number NaN

- なおコレ等は、真・偽の判定でfalseになるもよう。

#### 参考（null的な値）

- JavaScript | MDN
  - null\
    https://developer.mozilla.org/ja/docs/Web/JavaScript/Reference/Global_Objects/null
  - undefined\
    https://developer.mozilla.org/ja/docs/Web/JavaScript/Reference/Global_Objects/undefined
  - NaN\
    https://developer.mozilla.org/ja/docs/Web/JavaScript/Reference/Global_Objects/NaN

### IsNullOrEmpty

従って、string.IsNullOrEmpty()のような処理は、以下のように書けるもよう。

```javascript
if(!theString) {
 alert("the string is null or empty");
}
```

#### 参考（IsNullOrEmpty）

- JavascriptにIsNullOrEmptyは必要ない - フロントサイドエンジニアという選択肢\
  http://jmqys.hatenablog.com/entry/2015/06/21/223005
- jquery - C# String.IsNullOrEmpty Javascript equivalent - Stack Overflow\
  https://stackoverflow.com/questions/5746947/c-sharp-string-isnullorempty-javascript-equivalent

> **移行メモ**
>
> - 同名の見出し（「参考」）が複数あり GitHub Wiki でアンカが衝突するため、
>   括弧で文脈を補って一意にした。
> - 元 Wiki では見出しレベルが `**` を飛ばして `***` になっていた箇所があるが、
>   節の構造に合わせて見出しレベルを整えた。

---

Tags: 移行, JavaScript, 比較演算子, 厳密等価, null, undefined, NaN, IsNullOrEmpty
