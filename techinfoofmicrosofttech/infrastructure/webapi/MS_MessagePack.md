# MessagePack

- 戻る（[WebAPI](MS_WebAPI)、その他、開発の色々（`MS_MiscDevelopmentTopics.md`））
  - [XML](MS_XML)
  - [JSON](MS_JSON)
  - MessagePack
  - [Protocol Buffers](MS_ProtocolBuffers)
  - [CBOR](MS_CBOR)

## 概要

- バイナリエンコード手法の一つ
  - ビッグデータ業界とゲーム業界でよく使われているらしい。
  - メジャーなプログラミング言語で MessagePack が実装されている。
  - Google が公開した [Protocol Buffers](MS_ProtocolBuffers) 対抗（こちらは IDL が必要）

- 互換ライブラリが揃っているため、\
  多くの言語でクロスプラットフォームで利用できる。

> **補足**: [JSON](MS_JSON) との関係で言うと、
> MessagePack は「**JSON と同じデータモデルを、スキーマ無しでバイナリにする**」
> 位置付けである。
>
> | | スキーマ | 形式 | 代表 |
> | --- | --- | --- | --- |
> | スキーマあり | IDL が必要 | バイナリ | [Protocol Buffers](MS_ProtocolBuffers) |
> | スキーマなし | 不要 | バイナリ | MessagePack、[CBOR](MS_CBOR) |
> | スキーマなし | 不要 | テキスト | [JSON](MS_JSON) |
>
> スキーマが無いぶん導入は容易だが、
> フィールド名が毎回電文に乗るため、
> [Protocol Buffers](MS_ProtocolBuffers) ほど小さくはならない。

## 詳細

- 業務系ではあまり使われなかった
  - DataTable などの複雑なオブジェクト送受信などを行うので。
  - これには、オブジェクトのバイナリ・シリアライズを使用していた。

- 標準に乗らなかった。
  - [汎用データフォーマット「MessagePack」、IETFでの標準化でゴタゴタが発生中 | スラド](https://opensource.srad.jp/story/13/02/27/0631227/)
    - 後方互換のため現開発者が改良案に反対を表明
    - 問題とされているのは文字列とバイナリの扱い
  - 後継は、[CBOR](MS_CBOR) と言われている。

> **補足**: 「文字列とバイナリの扱い」の争点を補足しておく。
> 初期の MessagePack には **raw 型しか無く、
> UTF-8 文字列とバイナリを区別できなかった**。
> 型なし言語では困らないが、
> 文字列とバイト列を区別する言語（C#、Java 等）では
> デシリアライズ時に判別できない。
> 2013 年の仕様改訂で `str` 型と `bin` 型が分離されたが、
> この非互換な変更が「ゴタゴタ」の中身である。
> 現行の実装は str/bin 分離後の仕様に対応している。

### .NETでの利用

> **補足（最新化）**: .NET では **MessagePack for C#**（neuecc 氏）が
> 事実上の標準実装である。
> 属性でキーを指定でき、コード生成により高速に動作する。
>
> ```csharp
> [MessagePackObject]
> public class Person
> {
>     [Key(0)] public int Id { get; set; }
>     [Key(1)] public string Name { get; set; }
> }
> ```
>
> `[Key(0)]` のように**整数キー**を使うと、
> フィールド名が電文に乗らないため大幅に小さくなる
> （ただしフィールドの順序が契約になるため、
> 互換性の管理が [Protocol Buffers](MS_ProtocolBuffers) 的になる）。
>
> なお、[ASP.NET SignalR](MS_ASPNETSignalR) の後継である
> ASP.NET Core SignalR では、
> MessagePack をハブ プロトコルとして選択できる。

> **補足（セキュリティ）**: MessagePack に限らず、
> **型情報を電文に含めるシリアライザ**
> （MessagePack for C# の `TypelessContractlessStandardResolver`、
> Json.NET の `TypeNameHandling`、`BinaryFormatter` など）は、
> 信頼できないデータを受け取ると
> **デシリアライズ時の任意コード実行**につながる。
> 外部から受け取る電文では、必ず型を固定して受けること。

## 参考

- [WebAPI](MS_WebAPI)
- [Protocol Buffers](MS_ProtocolBuffers)
- [CBOR](MS_CBOR)
- [MessagePack: JSONをもっと速く、小さく。](https://msgpack.org/ja.html)
- [MessagePack - Wikipedia](https://en.wikipedia.org/wiki/MessagePack)
- [MessagePack for C# - GitHub](https://github.com/MessagePack-CSharp/MessagePack-CSharp)
- [バイナリシリアライズ形式「MessagePack」 - Blog by Sadayuki Furuhashi](https://frsyuki.hatenablog.com/entry/20080816/p1)

---

Tags: IT国際標準, プログラミング, 通信技術, .NET開発, .NET Core, ASP.NET, ASP.NET Web API
