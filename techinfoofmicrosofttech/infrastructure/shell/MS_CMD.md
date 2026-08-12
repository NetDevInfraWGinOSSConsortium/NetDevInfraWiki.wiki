# CMD

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [シェル](MS_Shell)
  - CMD
  - [PowerShell](MS_PowerShell)
  - [Windows Terminal](MS_WindowsTerminal)
  - [Azureのシェル](MS_AzureShell)
  - [スクリプティング](MS_Scripting)

## 概要

- コマンドプロンプト、コマンド シェルと呼ばれる。
- Windowsの端末ウィンドウ兼コマンドラインシェル

## 詳細

### COMMANDとCMD

コマンドプロンプトと呼ばれるコマンドライン・インタプリタ（コマンド・シェル）

#### COMMAND.COM

- MS-DOS互換環境のシェルで、Windows 95〜Meの標準としていた。
- 32ビット版のWindows NTでは、互換性のために付属していた。

#### cmd.exe

- OS/2やWindows NT、CEの標準
- cmd.exeはCOMMAND.COMと比べ、相当に機能向上が図られている。

※ 64bit Windows には COMMAND.COM は含まれない\
（16bit 実行環境の NTVDM が無いため。[WOW64](MS_WOW64) を参照）。

### よく使うやつ

#### ヘルプ参照

- CMDの中で、以下の様にすると、ヘルプを参照できる。
  - `help`
  - `call /?` / `exit /?` / `for /?` / `if /?` / `set /?` / `setlocal /?` / `shift /?`
- また、CMDそのものは、以下の様にするとヘルプを参照できる。
  - `cmd.exe /?`

#### クリア

以下コマンドでクリア可能。

```
cls
```

#### 作業パス切詰

以下コマンドで切詰可能。

```
PROMPT $N$G
```

※ PROMPTコマンドで色々変更可能。

#### コマンドの実行結果を環境変数に代入

- for を使って書く（BAT中では `%` → `%%`）

```
>for /f "usebackq delims=" %A in (`hostname`) do set HOGE=%A
>set HOGE
>echo %HOGE%
```

- Tmpファイルを使って書く

```
>hostname > d:\temp_cmd_result.txt
>set /p HOGE= 0<d:\temp_cmd_result.txt
>del d:\temp_cmd_result.txt
>echo %HOGE%
```

### CMD ⇔ Bash

例えば `az` コマンド（Azure CLI: [Azure CLI](MS_AzureCLI)）はどちらでも実行できるので、\
CMD ⇔ Bashを知っているとスニペット利用時に役立つ。

#### 改行

- CMD : `^`
- Bash : `\`

#### 環境変数

- CMD
  - 設定：`set 変数名=値`
  - 参照：`echo %変数名%`
- Bash
  - 設定：`変数名=値`
  - 参照：`echo $変数名`

#### コマンドの実行結果を環境変数に代入

- CMD : [コチラ](#コマンドの実行結果を環境変数に代入)が参考になる。
- Bash : `変数名=$(標準出力を返すコマンド)`

#### 参考

- [【学習メモ】Bashとコマンドプロンプトの対応表 - Qiita](https://qiita.com/Hige-Moja/items/f559cc05b65ec4ea24d5)
- [cmd.exeとbashのコマンド比較表 | 晴耕雨読](https://tex2e.github.io/blog/windowsbatch/batch-vs-bash)

## 参考

- [コマンド シェルの概要 - Microsoft Learn](https://learn.microsoft.com/ja-jp/previous-versions/windows/it-pro/windows-server-2012-r2-and-2012/cc737438(v=ws.11))
- [BAT](MS_BAT)
- [cmd.exe - Wikipedia](https://ja.wikipedia.org/wiki/Cmd.exe)
- [COMMAND.COM - Wikipedia](https://ja.wikipedia.org/wiki/COMMAND.COM)
- [汝、コマンドプロンプトを愛せよ - Qiita](https://qiita.com/mima_ita/items/90f709cad32ca4e7413d)
- [絶対に知っておきたい、コマンドプロンプトのクイックエディットモードによるコピー＆ペースト方法](https://www.keicode.com/windows/quick-edit-in-command-prompt.php)
- [意外と知られていないけど、知っていると便利な FOR コマンド](https://www.keicode.com/windows/for-command.php)

> **補足（最新化）**: Windows 11 では既定のターミナル ホストが
> [Windows Terminal](MS_WindowsTerminal) になり、`cmd.exe` はその中のプロファイルとして動く
> （コンソール ホスト `conhost.exe` は互換のため残る）。
> cmd.exe 自体は互換性維持のため機能追加が凍結されており、
> 新規のスクリプティングは [PowerShell](MS_PowerShell) が推奨。

---

Tags: シェル, インフラストラクチャ, Windows
