# .NETのメモリ・リーク

- [戻る](MS_FrontPage) > [トラブルシュート](Troubleshooting) > [メモリ・リーク](MemoryLeak)
  - .NETのメモリ・リーク

※ 元 Wiki の「戻る」は [メモリ・リーク](MemoryLeak) と
[.NET開発](DotNetDevelopment) の 2 つ。

## 概要

.NETのメモリ・リークについて、

- [GC](#gc)の動作と
- [ツール](#sosdll)の使用方法に

ついて説明する。

## GC

### マネージ・リソース

- マネージ・リソースであれば、GCで適切に解放される。
- このため、マネージ・オブジェクトでリークするものは、\
  関数スタックに積まれるローカル変数以外に保持された\
  マネージ・オブジェクトである可能性が高い。

※ 典型例は、
**static フィールド**、**イベント ハンドラの購読解除漏れ**、\
**キャッシュ／コレクションへの追加しっぱなし**、**タイマの保持**。\
いずれも「誰かが参照を握り続けている」ため GC 対象にならない。

### アンマネージ・リソース

- アンマネージ・リソースを使用するマネージコードはリソースを明示的に解放する。
- これを怠ると、マネージコード上でGCが動作していてもメモリリークが発生する。

#### Marshalクラス

`Marshal` クラスを使用してアンマネージ・メモリ確保をする場合は\
メモリの使用後に明示的な開放が必要になるので注意する。\
（アンマネージ・メモリは .NET オブジェクトと異なり GC 対象とならないため。）

> **移行メモ（誤記）**: 原文の「Marshallクラス」は **`Marshal` クラス**（l は1つ）。
> 名前空間は `System.Runtime.InteropServices`。

#### IDisposable インターフェイス

メンバにアンマネージ・リソースを持つ .NET オブジェクトには、\
`IDisposable` インターフェイスと対応する実装を施す必要がある。

- `IDisposable` が適切に実装されていれば、例外時は GC 任せで\
  （未 Dispose のオブジェクトは Finalize で Dispose される）、\
  正常時に Close 呼び出しをするだけで良い\
  （Close 内で Dispose を呼び出すのが慣例の実装のため）。
- 例外的に Close やファイナライザがあっても Dispose を明示的に呼び出す必要があるものもある\
  （例えば旧 ODP.NET、今は修正されている）が、これは `IDisposable` の実装方針に反している。
- オブジェクトの世代によっては解放タイミングが遅れるため、ファイナライザの実行タイミングも遅れる。\
  これが問題となるような場合は、ファイナライザ任せで処理を実装しないこと（Dispose を明示的に呼び出す）。

> **補足**: 現在の推奨は、**`using` ステートメント**（または `await using`）で
> 確実に `Dispose` すること。加えて、
> - **ファイナライザは原則書かない**（`SafeHandle` に任せる）。
> - ファイナライザを持つオブジェクトは Gen0 で回収されず**必ず1世代生き延びる**ため、
>   むやみに定義するとかえってメモリを圧迫する。

### LOH

LOH（Large Object Heap、85,000 バイト以上のオブジェクトが置かれる領域）の断片化により、\
Gen2 の断片化に起因するメモリリーク（実際には OutOfMemory）が発生することもある\
（.NET 3.5 までの問題）。

> **補足（最新化）**: .NET Framework 4.5.1 以降は
> `GCSettings.LargeObjectHeapCompactionMode` で **LOH の明示的なコンパクション**が可能。
> .NET Core / .NET 5 以降ではさらに GC が改善されており、
> LOH の断片化に起因する OutOfMemory は起きにくくなっている。
> ただし「大きな配列を頻繁に作り直さない」（`ArrayPool<T>` を使う）という
> 設計上の配慮は依然として有効。

#### その他、LOH関係の参考資料

- [The Dangers of the Large Object Heap - Simple Talk](https://www.red-gate.com/simple-talk/development/dotnet-development/the-dangers-of-the-large-object-heap/)
- [大きなオブジェクト ヒープ - Microsoft Learn](https://learn.microsoft.com/ja-jp/dotnet/standard/garbage-collection/large-object-heap)

## SOS.dll

### WinDbg＋SOS拡張によるマネージ・ライブ・デバッグ例

久しぶりに使ったので手順などをメモ（幾つか補足も記載）。

- 添付資料：[Book1.xlsx](DotNetMemoryLeak_Book1.xlsx)

#### 開始

- VSのイミディエイト・ウィンドウからもSOSデバッガ拡張コマンドを実行できる。
- WinDbgから利用することもできるが、VSの環境変数を使う場合は、CMDから\
  `vsvars32.bat` を実行後に `WinDbg.exe` を起動して対象プロセスにアタッチする。

※ 同様の操作をマネージ・ダンプに対して行う事もできる。

以下はSOSデバッガ拡張コマンドの実行例。

- `.load sos` コマンドを実行。

```
.load sos
マネージのみのデバッグ中は、SOS は使用できません。
SOS を読み込むには、プロジェクト プロパティのアンマネージ デバッグを有効にしてください。
```

- と表示されたら、プロジェクト プロパティのアンマネージ デバッグを有効にする。

```
拡張 C:\WINDOWS\Microsoft.NET\Framework\v2.0.50727\sos.dll は読み込まれました
```

- と表示されたら、`!DumpHeap` コマンドを実行。

```
!DumpHeap [<-stat>] [-min <size>] [-max <size>] [-thinlock]
          [-mt <Method Table address>] [-type <partial type name>] [start [end]]
```

| オプション | 意味 |
| --- | --- |
| `-stat` | 統計情報のみ。→ メモリリーク確認ではこれを使用する。 |
| `-min` | 指定サイズ**未満**のオブジェクトを無視。 |
| `-max` | 指定サイズ**超過**のオブジェクトを無視。 |
| `-thinlock` | thinlock を報告する（ロックに利用）。 |
| `-mt` | 指定した Method Table に対応するオブジェクトのみ一覧。 |
| `-type` | 指定した型名（部分文字列可）に対応するオブジェクトのみ一覧。→ 特定のクラスの確認ではこれを使用する。 |
| `start` / `end` | 指定したアドレスで一覧を開始／終了。 |

> **移行メモ（正誤）**: 原文は `-min` を「指定サイズ**以下**を無視」、
> `-max` を「指定サイズ**以上**を無視」と説明していたが、意味が逆に読める。
> 実際は `-min` が「これ以上の大きさだけ表示（＝小さいものを無視）」、
> `-max` が「これ以下の大きさだけ表示（＝大きいものを無視）」。上表のとおりに改めた。

`!DumpHeap` コマンドでは、

- ヒープのオブジェクト情報を一覧できる。
- このコマンドは、メモリリークなどの問題を確認するのに有効である。
- 本番環境で動作するメモリリークをデバッグする場合は、WinDbg などのデバッガを使用すると良い。

#### （1）オブジェクト情報の確認方法

指定したクラスのオブジェクトのみ一覧する。

```
!DumpHeap -Type Class1

 Address       MT     Size
013ac060 009e71fc       20
total 1 objects
Statistics:
      MT    Count    TotalSize Class Name
009e71fc        1           20 WindowsFormsApplication1.Class1
```

上記のオブジェクトのアドレス情報を `!DumpObj` に渡すと、オブジェクト情報が得られる。

```
!DumpObj 013ac060

Name: WindowsFormsApplication1.Class1
MethodTable: 009e71fc
EEClass: 00f01fb8
Size: 20(0x14) bytes
Fields:
      MT    Field   Offset                 Type VT     Attr    Value Name
79332d70  4000006        4         System.Int32  1 instance        9 a
79332d70  4000009       24         System.Int32  1   static        9 x
```

| 項目 | 意味 |
| --- | --- |
| Name | クラス名 |
| MethodTable | メソッド・テーブル |
| EEClass | CLRクラス定義へのポインタ |
| Size | インスタンスのサイズ |
| Fields | 各種フィールド情報 |

同様に EEClass のアドレスを `!DumpClass` に渡すとクラス情報が、\
Module のアドレスを `!DumpModule` に渡すとモジュール情報（PEFile）が得られる。\
`!DumpMT -md <Method Table address>` で Method Table 情報（JIT 状況を含む）を確認できる。

- JIT 列の意味
  - PreJIT：プリコンパイル済み。
  - JIT：JITコンパイル済み。
  - NONE：JITコンパイルが行われていない。

クラスレイアウトについて

```
インスタンス
└メソッドテーブル ┬ EEClass ─ BaseClass
                  ├ MT of BaseClass
                  └ Module ┬ Field Descriptor Map
                            └ TypeDef To Method Table Map
```

#### （2）メモリリークの確認方法

- `!DumpHeap -stat` で、マネージヒープの統計情報が出力される。

```
!DumpHeap -stat

total 10311 objects
Statistics:
      MT    Count    TotalSize Class Name
009e6c90        1           20 WindowsFormsApplication1.Class1
009e5e50        1          332 WindowsFormsApplication1.Form1
```

- `!DumpHeap -mt <Method Table address>` で、指定したクラスに対する各インスタンス情報が得られる。
- `!gcroot <Object address>` で、指定したオブジェクトに対する参照（ルート）情報が得られる。\
  **★ この参照を辿って行くことで参照を握っているルートオブジェクトを確認できる。**

```
!gcroot 013bd8f4

ebx:Root:013be34c(System.Windows.Forms.Application+ThreadContext)->
013bd8f4(WindowsFormsApplication1.Form1)
...
013dc328(Microsoft.Win32.UserPreferenceChangedEventHandler)->
013bd8f4(WindowsFormsApplication1.Form1)
```

※ この例の最後の行のように、`UserPreferenceChangedEventHandler`（static イベント）が\
Form を掴んでいるのは、**イベント購読解除漏れによるリーク**の典型パターン。

- その他、以下のコマンドを利用できる。

| コマンド | 用途 |
| --- | --- |
| `!eeheap -gc` | GC ヒープ（世代・セグメント・LOH）の情報 |
| `!objsize <addr>` | 参照先オブジェクトも含めたサイズ |
| `!finalizequeue` | ファイナライザキューにたまっているオブジェクトの一覧 |
| `~* e !clrstack` | 全マネージスレッドのスタックトレース（ファイナライザスレッドのハング確認） |
| `!Threads -special` | スレッド一覧と特殊スレッド（Finalizer 等）の確認 |

##### 実務上の進め方

1. 時間をおいて `!DumpHeap -stat` を2回取得し、**Count / TotalSize が増え続けている型**を特定。
2. その型の Method Table で `!DumpHeap -mt` → インスタンスのアドレスを取得。
3. `!gcroot` で誰が参照を握っているかを辿る。

#### 参考資料

- [SOS.dll (SOS デバッガー拡張) - Microsoft Learn](https://learn.microsoft.com/ja-jp/dotnet/framework/tools/sos-dll-sos-debugging-extension)
- [WinDbg および SOS 拡張機能を使用して ASP.NET をトラブルシューティングする](https://learn.microsoft.com/ja-jp/troubleshoot/developer/webapps/aspnet/development/troubleshoot-hangs-crashes)

> **補足（最新化）**: .NET Core 以降では、SOS は
> **`dotnet-sos`**（`dotnet tool install -g dotnet-sos` → `dotnet-sos install`）で導入する。
> さらに、WinDbg を使わずコマンドラインで完結する
> **`dotnet-dump`**（ダンプ取得＋`dotnet-dump analyze` で `dumpheap` / `gcroot` 実行）、
> **`dotnet-counters`**（GC やヒープのカウンタ監視）、
> **`dotnet-gcdump`**（GC ヒープのみを軽量に採取、Visual Studio で開ける）が使える。
> Linux コンテナ上の .NET でも同じ手順が使えるのが利点。

### Silverlightの場合

WinDbg と Silverlight をインストールしておき、ダンプファイルに対して\
Silverlight 同梱の `sos.dll` を `.load` して同様の操作を行う。

```
.load C:\Program Files\Microsoft Silverlight\<version>\sos.dll
!dumpheap -stat
!dumpheap -stat -type XXXXXXX
```

※ Silverlight 自体はサポート終了済み（2021年10月）。

## その他

### Visual Studio Enterprise Edition

Visual Studio 2015 Enterprise Edition ではマネージ メモリの分析機能が\
強化されており、`!DumpHeap` コマンドで実現できることに近い内容が確認できる。

- [メモリ使用量の分析 - Visual Studio](https://learn.microsoft.com/ja-jp/visualstudio/profiling/memory-usage)

### その他の拡張

.NET Framework アプリケーションのデバッグに有用\
（ただし、サポートは提供されておらずドキュメントや公開情報も少ない状況）

- psscor4（`.load "C:\Psscor4\x86\x86\psscor4.dll"` → `!psscor4.help`）
- mex（`.load mex.dll` → `!mex.help`）

---

Tags: 障害対応, 性能, デバッグ
