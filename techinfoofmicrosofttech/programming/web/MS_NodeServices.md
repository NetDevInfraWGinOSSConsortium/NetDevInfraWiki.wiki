# Node Services

- 戻る（[JavaScript Services](MS_JavaScriptServices)）

## 概要

- [ASP.NET Core](MS_ASPNETCore) から、[Node.js](MS_JavaScript) のモジュールを呼び出すことができる。
- Edge.js ってのもあるらしいが、メンテナンスが止まっている。

> **移行メモ（NodeServices 自体も廃止済み）**: 原文が\
> 「Edge.js はメンテナンスが止まっている」と記録しているが、\
> **`Microsoft.AspNetCore.NodeServices` も同じ道をたどった**。
>
> ```
> 【経緯】
>    2017      NodeServices / SpaServices 登場
>    2019-08   【廃止（Obsolete）が告知】（Issue #12890）
>    .NET 3.0  [Obsolete] 属性が付き、警告が出る
>    .NET 5    【パッケージの提供終了】★
> ```
>
> 詳細は [JavaScript Services](MS_JavaScriptServices) を参照。

## 詳細

...。

> **補足（何をしていたのか）**: 原文の詳細は空欄なので、\
> **仕組みと、廃止の理由**を補っておく。
>
> ```csharp
> // 当時の使い方
> public class HomeController : Controller
> {
>     private readonly INodeServices _nodeServices;
>     public HomeController(INodeServices nodeServices) => _nodeServices = nodeServices;
>
>     public async Task<IActionResult> Index()
>     {
>         var result = await _nodeServices.InvokeAsync<string>("./scripts/render", "引数");
>         return Content(result);
>     }
> }
> ```
>
> ```javascript
> // scripts/render.js（Node.js 側）
> module.exports = function (callback, arg) {
>     callback(null, `Hello from Node: ${arg}`);
> };
> ```
>
> ```
> 【仕組み】
>    ASP.NET Core プロセス
>      └─ 【Node.js を子プロセスとして起動】
>           └─ HTTP または名前付きパイプで通信
>                └─ 指定した JS モジュールを実行し、結果を返す
> ```
>
> **廃止の理由**:
>
> | 問題 | 内容 |
> | --- | --- |
> | **プロセス管理が難しい** | 落ちた Node をどう再起動するか。ゾンビ プロセス |
> | **Node.js のバージョン管理** | .NET 側の関心事になってしまう |
> | **デバッグが困難** | どちらのプロセスで落ちたか分かりにくい |
> | **性能** | プロセス間通信のオーバーヘッド。並行度の制御 |
> | **配置** | 本番サーバに Node.js が要る。**コンテナが太る** |
> | **そもそも需要が薄かった** | 「.NET から npm を呼ぶ」場面が実は少ない |

> **補足（「.NET から JavaScript を実行したい」への現在の答え）**: 要件を\
> **分解してから手段を選ぶ**のが正しい。
>
> ```
> 【要件を問い直す】
>
>  Q. なぜ Node.js の処理が必要なのか？
>     ├ その npm パッケージにしかない機能がある
>     │    → 【別サービスに切り出して HTTP で呼ぶ】★
>     ├ サーバ サイド レンダリング（SSR）がしたい
>     │    → 【Next.js / Nuxt / Angular Universal】（Node 側で完結）
>     ├ ビルド時に webpack/Vite を動かしたい
>     │    → 【ビルド時の話】。実行時に Node は要らない
>     └ 単に JS を評価したい（式の評価、テンプレート）
>          → 【Jint】（純 C# 製の JS インタープリター）
> ```
>
> | 手段 | 内容 | 評価 |
> | --- | --- | --- |
> | **別サービス + HTTP** | Node.js の Web API を立てる | **最も素直**。障害の分離もできる |
> | **Jint** | **純 C# 製の JS エンジン**。Node.js 不要 | **軽量**。Node の API は使えない |
> | **ClearScript** | V8 / ChakraCore を埋め込む | 高速だが**ネイティブ依存** |
> | **`Process` を自前で起動** | `node script.js` を叩く | NodeServices が内部でやっていたこと |
> | **`Microsoft.JSInterop`** | **Blazor 内で JS を呼ぶ** | 用途が異なる（ブラウザ側） |
>
> ```csharp
> // Jint の例（NuGet: Jint）
> var engine = new Jint.Engine();
> var result = engine.Evaluate("1 + 2 * 3").AsNumber();   // 7
> ```
>
> **`Process` を自前で起動する場合の注意**:
>
> ```
> ・呼び出しごとに Node を起動すると【起動コストが支配的】（100ms 超）
>    → 常駐させるなら、結局 NodeServices と同じ問題を抱える
> ・標準入出力の文字コード（[エンコーディング] 参照）
> ・タイムアウトとプロセスの後始末を必ず実装する
> ・入力を引数に渡す場合、【コマンド インジェクションに注意】★
> ```

## 参考

- Using Node Services in ASP.NET Core | dotnetthoughts\
  https://dotnetthoughts.net/using-node-services-in-aspnet-core/
- Asp.net core node services to execute your nodejs scripts – Dev_Or_Die\
  https://geeks.ms/clanderas/2016/10/18/asp-net-core-node-services-to-execute-your-nodejs-scripts/

### Edge.js

- Edge.jsは、Node.jsと.NETを結びつける\
  https://www.infoq.com/jp/news/2013/04/edgejs/

#### Qiita

- [C#] Edge.js を触ってみた\
  https://qiita.com/t-koyama/items/c6070c89bb5bd6f15fa7
- Node.js と .NET をつなぐ Edge.js を使う上でのつまずきポイント\
  https://qiita.com/yamachu/items/36da0b89f8ba75143643

> **補足（Edge.js との違い）**: 名前が似た技術なので整理しておく。
>
> | | **NodeServices** | **Edge.js** |
> | --- | --- | --- |
> | 方向 | **.NET → Node.js** | **双方向**（.NET ↔ Node.js） |
> | 構造 | **別プロセス**（IPC） | **同一プロセス**（CLR を Node に埋め込む） |
> | 主体 | **Microsoft** | コミュニティ（Tomasz Janczuk） |
> | 現況 | **廃止** | **メンテナンス停止**（原文の通り） |
>
> ```
> 【Edge.js の構造】
>    Node.js プロセスの中に【CLR をホストする】
>      → プロセス間通信がない＝速い
>      → ただし【ネイティブ アドオンのビルドが必要】
>        （node-gyp、Visual C++ ビルド ツール）
>      → .NET のバージョンアップに追随できず、停止した
> ```
>
> **原文が「メンテナンスが止まっている」と 2018 年頃に記録した技術と、\
> それを紹介していた NodeServices の両方が、現在は使われていない**——\
> という結果になった。
>
> **教訓としては、[JavaScript Services](MS_JavaScriptServices) の\
> 補足と同じ**で、**2 つのランタイムを 1 つのプロセス／プロジェクトに\
> 押し込む方式は、長期的に維持が難しい**ということである。\
> **境界はプロセス（あるいはサービス）で切る**方が生き残る。

### Microsoft Learn

- ASP.NET Core での SPA の開発\
  https://learn.microsoft.com/ja-jp/aspnet/core/client-side/spa/intro
- [Announcement] Obsoleting Microsoft.AspNetCore.SpaServices and Microsoft.AspNetCore.NodeServices\
  https://github.com/dotnet/AspNetCore/issues/12890

---

Tags: 移行, プログラミング, .NET開発, .NET Core, ASP.NET, ASP.NET MVC
