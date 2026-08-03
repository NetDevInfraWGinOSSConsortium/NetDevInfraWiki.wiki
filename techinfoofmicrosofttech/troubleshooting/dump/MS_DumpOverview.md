# ダンプの概要（種類と取得）

- [TOP](MS_FrontPage) > [トラブルシュート](MS_Troubleshooting) > [障害発生時の分析](MS_FailureAnalysis)
  - ダンプの概要（種類と取得）
  - [ユーザモード・プロセス・ダンプ](MS_UserModeProcessDump)
  - [カーネル・ダンプ](MS_KernelDump)

## 概要

### 解析

ダンプの取得・参照 → 解析により問題を特定できる可能性がある。

- ソースコード提供がないミドルウェア、ツール類で問題が発生している場合
- または、デバッガの使用できない本番環境で問題が発生した場合

### 限界

- ダンプでは解析可能な範囲は限られるため、\
  デバッガを使える開発・検証環境ではデバッガを使用する。

  例えば、任意のプロセスにVSデバッガを手動でアタッチすることもできるし、\
  プロセス起動時にVSデバッガを自動的にアタッチすることもできる。

- デバッガをインストールできない本番環境ではダンプに頼る。\
  PDB（シンボル）やソースコードもあればなお良い。
  - [実行中のプロセスへのアタッチ](https://learn.microsoft.com/ja-jp/visualstudio/debugger/attach-to-running-processes-with-the-visual-studio-debugger)
  - [方法: デバッガーを自動的に起動する](https://learn.microsoft.com/ja-jp/visualstudio/debugger/how-to-launch-the-debugger-automatically)

## 種類

### モード

- [カーネル・ダンプ](MS_KernelDump)
- [ユーザモード・プロセス・ダンプ](MS_UserModeProcessDump)

### 取得タイミング

- （[ユーザモード・プロセス・ダンプ](MS_UserModeProcessDump)の）取得タイミング
- [カーネル・ダンプ](MS_KernelDump)は[クラッシュ・ダンプ](MS_CrashDump)に近い。

#### クラッシュ・ダンプ

（[クラッシュ・ダンプ](MS_CrashDump)）

クラッシュ時にプロセスにデバッガをアタッチしてダンプを取得する。

問題が起きた時刻に近い情報（メモリ＆スタック）を取得可能であるが、\
上記に問題の情報が含まれないケースや、マルチスレッド環境下などで、\
重要な情報をタイミングによって取り逃がしているケースはあり得る。

#### ハング・ダンプ

（[ハング・ダンプ](MS_HangDump)）

ハングしている状態のプロセスにデバッガをアタッチしてダンプを取得する。

ハングしているスレッドのスタックを見ることで\
ハングを起こしているプログラムコードの部位の特定が比較的容易。

#### セルフ・ダンプ

- [UMPD](MS_UMPD)や、WER(Windows Error [Report)](MS_WER)などのAPIを使用してダンプを取得可能。
- アンマネージド・コード、マネージド・コードのクラッシュダンプ取得が可能。
- アプリケーションでハンドル可能なので、より詳細なログを作成できる。

### サイズ

（[ユーザモード・プロセス・ダンプ](MS_UserModeProcessDump)の）フルダンプとミニダンプ

#### フルダンプ

- プロセスの全仮想アドレス空間のダンプ
- サポートされなくなりつつある。

#### ミニダンプ

- 細かい制御が可能で、また、フルダンプより多くの情報が含まれる。
- 取得可能な情報と、その制御方法については、以下を参照
  - [MINIDUMP_TYPE enumeration](https://learn.microsoft.com/en-us/windows/win32/api/minidumpapiset/ne-minidumpapiset-minidump_type)\
    UMPD や WER で、使用できたりできなかったりする。

> **移行メモ**: 「ミニダンプのほうがフルダンプより多くの情報が含まれる」は一見矛盾するが、
> これは **`MINIDUMP_TYPE` のフラグ次第**という意味。
> ミニダンプ形式（`.dmp`）は「何を含めるか」をフラグで選べる可変フォーマットで、
> `MiniDumpWithFullMemory` 等を組み合わせれば全メモリも含められる一方、
> ハンドル情報やスレッド情報など、旧来の「フルダンプ」（`.hdmp`/ワトソン形式）には
> 無かった情報も含められる。
> 現在は **ミニダンプ形式が標準**で、旧フルダンプ形式は事実上使われない。

## 取得

### 注意点

セキュリティを考慮し、ダンプ出力先は\
administrator などのユーザのみが参照できる位置とすること。

※ ダンプにはメモリ上の平文パスワードや個人情報が含まれうるため、\
外部へ渡す際は取り扱いに注意する。

### ダンプ取得に使用するツールの一覧

[ダンプ取得に使用するツールの一覧](MS_DumpCollectionToolsList)

## 参照・分析

### ダンプ参照・分析に使用するツールの一覧

[ダンプ取得に使用するツールの一覧](MS_DumpCollectionToolsList)を参照。

## 参考

- [ユーザーモード ダンプ ファイル - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows-hardware/drivers/debugger/user-mode-dump-files)
- [Windows アプリケーションのハング状態の防止](https://learn.microsoft.com/ja-jp/previous-versions/windows/desktop/dd744765(v=vs.85))

---

Tags: インフラストラクチャ, Windows, 障害対応, デバッグ
