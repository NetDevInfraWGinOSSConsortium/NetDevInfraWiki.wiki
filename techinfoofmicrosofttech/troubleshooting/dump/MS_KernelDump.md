# カーネル・ダンプ

- [TOP](MS_FrontPage) > [トラブルシュート](MS_Troubleshooting) > [ダンプの概要（種類と取得）](MS_DumpOverview)
  - [ユーザモード・プロセス・ダンプ](MS_UserModeProcessDump)
  - カーネル・ダンプ
  - [STOPエラー](MS_StopError)

## 概要

- ブルースクリーン（[STOPエラー](MS_StopError)）時、以下のダンプが自動的に生成される。
  - [システムのプロパティ]の[起動と回復]設定による。
- このカーネルダンプは、どちらかと言えば[クラッシュ・ダンプ](MS_CrashDump)に分類される。

## 詳細

### 種類

#### 最小メモリ・ダンプ

- ミニダンプと呼ばれる数十KBの小さいダンプ
- 例外の発生したコードやスタックの情報が書き込まれるが、メモリの情報は出力されない。
- また、以下のダンプ（カーネル メモリ ダンプ、完全メモリ ダンプ）でもミニダンプは取得される。

※ 出力先は `%SystemRoot%\Minidump\`（複数世代が残る）。

#### カーネル・メモリ・ダンプ

- カーネルモードのメモリ情報
- ブルースクリーン（[STOPエラー](MS_StopError)）時は、カーネルの問題を見る場合が多いので、\
  殆どの場合は、カーネル メモリ ダンプで事足りる。
- 一般的に数十〜数百MB程度の容量になる。

#### 完全メモリ・ダンプ

- 完全なメモリ情報
- 完全メモリダンプ以外では、ユーザ・プロセス情報が取得できない。
- 以下の条件を満たしていることが取得のための条件になる。
  - ダンプ出力先のドライブに搭載メモリ以上の空き容量
  - ページング ファイルが十分な大きさであること（システム管理サイズが無難）

※ 出力先は既定で `%SystemRoot%\MEMORY.DMP`（上書き）。

> **補足（最新化）**: Windows 8 以降には
> **自動メモリ ダンプ**（Automatic memory dump）が追加され、既定値になっている。
> 中身はカーネル メモリ ダンプと同じだが、
> OS がページング ファイルのサイズを自動管理する点が異なる。
> Windows 10 以降では **アクティブ メモリ ダンプ**（Active memory dump）もあり、
> 完全メモリ ダンプから仮想マシンのゲスト メモリ等を除いてサイズを抑えられる
> （Hyper-V ホストの調査に有用）。

### 取得

#### 仕組み

1. 物理メモリの情報が一度、ページングファイルに移動される。
2. 再起動時、`savedump.exe` によって、`memory.dmp` ファイルを作成する。

※ このため、**ページング ファイルがシステム ドライブに無い／小さすぎる**と\
ダンプが出力されない。よくある「ダンプが取れない」原因のひとつ。

#### 注意点

- 物理メモリ上にない仮想アドレスの情報は記録されない事。
- スワップ ≒ ハードページフォールトが発生しているような環境では\
  ユーザモードメモリやカーネルモードメモリ（ページプール）の\
  ダンプが上手く取れない可能性がある。

#### クラッシュ・ダンプ的

[STOPエラー](MS_StopError)が起きれば、カーネル・ダンプが取得される。

#### 意図的

[STOPエラー](MS_StopError)を意図的に起こすことでカーネル・ダンプを取得可能。

- キーボード操作\
  「右」Ctrl キーを押しながら ScrollLock キーを2回押すことにより、メモリ ダンプ ファイルを作成\
  ※ レジストリ設定（`CrashOnCtrlScroll`）が必要、未ログイン状態でも可
  - [キーボード操作でメモリ ダンプ ファイルを作成できる Windows の機能](https://learn.microsoft.com/ja-jp/troubleshoot/windows-client/performance/generate-a-kernel-or-complete-crash-dump)
- NMIスイッチ\
  OSを強制的にクラッシュさせるボタン
  - [NMI を使用して完全クラッシュ ダンプ ファイルを生成する方法](https://learn.microsoft.com/ja-jp/troubleshoot/windows-server/performance/generate-complete-crash-dump-file-or-kernel-crash-dump-file)
- StartBlueScreen\
  非常に小さなデバイス・ドライバをロードし、\
  コマンドライン中で指定するパラメータでカーネルの `KeBugCheckEx` API を呼ぶ。

```
StartBlueScreen.exe 0x10 0x1111 0x2222 0x3333 0x4444
```

※ [OSフリーズ](MS_OSFreeze)の調査でダンプを取りたい場合は、この「意図的に落とす」手段が要る\
（フリーズしているだけでは STOP エラーにならず、ダンプが出ないため）。

### 参照方法

以下は、メモリ ダンプ ファイルを参照する方法である。

#### WinDbg

[WinDbg](MS_WinDbg)

基本の流れは、シンボル パスを設定して `!analyze -v` を実行する。

```
.symfix
.reload
!analyze -v
```

#### Dumpchk

`Dumpchk.exe` は WinDbg に比べると初歩的な分析しかできない。

- メモリ ダンプ ファイルが正常に作成されたかどうかの検証に使用できるコマンド ライン ユーティリティ
- メモリ ダンプ ファイル内でエラーが検出された場合は、Dumpchk により報告される。

#### BlueScreenView

ミニ・ダンプの一覧ツール、WinDbg に比べると簡単な情報しか取得できない。

- [BlueScreenView - NirSoft](https://www.nirsoft.net/utils/blue_screen_view.html)

## 参考

- [クラッシュ ダンプ ファイルの生成 - Microsoft Learn](https://learn.microsoft.com/ja-jp/troubleshoot/windows-server/performance/generate-a-kernel-or-complete-crash-dump)
- [STOPエラー](MS_StopError)

---

Tags: インフラストラクチャ, Windows, 障害対応, デバッグ
