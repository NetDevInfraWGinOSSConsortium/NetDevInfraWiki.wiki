# Method Chain と Fluent Interface

- [戻る](DNET_VariousPrinciples)

## 概要

メソッドが this を返し、「.」でメソッドを繋いでいく感じのアレ。

## 詳細

### Method Chain

[概要](#概要)にも書いた、メソッドが this を返し、「.」でメソッドを繋いでいく感じのアレ。

### Fluent Interface

- [Method Chain](#method-chain)の要件に以下の要件を追加したもの。
- 要件：中断することなく流れるようにコーディングできなければいけない。
- [下記の参考](#参考)を見ると、Method Chainはザク、Fluent Interfaceはグフらしい。

## 参考

- 流れるようなインターフェース (Fluent Interface) とメソッドチェーン (Method Chain) - Murga\
  https://neos21.hatenablog.jp/entry/2017/04/18/123154

> **移行メモ**
>
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替えた。

---

Tags: 移行, Method Chain, Fluent Interface, メソッドチェーン, 原則, API設計
