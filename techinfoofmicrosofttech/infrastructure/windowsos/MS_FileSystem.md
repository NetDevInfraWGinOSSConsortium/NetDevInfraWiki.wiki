# ファイルシステム

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows) > [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)
  - [カーネルモード・ユーザモード](MS_KernelModeUserMode)
  - [メモリ管理](MS_MemoryManagement)
  - ファイルシステム
  - [ウィンドウ・システム](MS_WindowSystem)

## 概要

Open系のOS（WindowsもLinux）の\
バイト・ストリーム系ファイル・システムについての情報を纏めている。

## ファイル・システム

### FAT

- ファイル最大容量は4GB。
- ボリューム最大容量は Windows OSの制限により32GB。
- 参考
  - [File Allocation Table - Wikipedia](https://ja.wikipedia.org/wiki/File_Allocation_Table)

> **移行メモ（補足）**: 上記の数値は **FAT32** のもの
> （ファイル最大 4GB−1、ボリュームは Windows のフォーマット UI 上の制限が 32GB。
> FAT32 の仕様自体は 2TB まで扱える）。
> FAT16 はファイル・ボリュームとも 2GB が上限。
> なお 4GB 超のファイルを扱いたい場合の後継は **exFAT**。

### NTFS

- ファイルの容量制限無し。
- ボリュームの容量制限無し。
- 参考
  - [NT File System - Wikipedia](https://ja.wikipedia.org/wiki/NT_File_System)

> **移行メモ（正誤）**: 「制限無し」は実務上そう見えるという趣旨と解されるが、
> 正確には上限がある。クラスタ サイズ 4KB の既定では
> ファイル・ボリュームとも **16TB**、64KB クラスタなら 256TB。
> Windows Server 2019 / Windows 10 以降は最大 8PB まで拡張されている。

※ このほか、Windows Server 2012 以降では耐障害性を重視した **ReFS** も選択できる
（ただし NTFS の機能をすべて備えるわけではない）。

## デフラグ

### Linuxにデフラグが無い理由

- [Geekなぺーじ Linuxにデフラグが無い理由](http://www.geekpage.jp/blog/?id=2006/8/22)
- [独学Linux Linuxでデフラグが必要のない理由](http://blog.livedoor.jp/vine_user/archives/51201150.html)
  - [Why doesn't Linux need defragmenting](http://geekblog.oneandoneis2.org/index.php/2006/08/17/why_doesn_t_linux_need_defragmenting)

理由は簡単で、Unix、Linuxでは２つのデータ・ファイルは、\
初めから離れた別の場所に格納されるためのようです。

上記から明らかですが、Windowsでは、\
更新（追記）を重ねると断片化が進んでしまいそうです。

コメント欄を確認すると、トレード・オフもありそうです。

※ SSD ではシーク時間が無く、書き込み回数の増加が寿命に響くため、
デフラグ（最適化）は行わず **TRIM** を発行する。
Windows の「ドライブのデフラグと最適化」は、SSD を自動判別して TRIM に切り替える。

### 断片化と使用領域

セクタ単位なので、断片化は使用領域（空き領域）に関係ないようです。

- [検証! デフラグで空き容量が増えるか? - Giga Speed](http://www.giga-speed.com/html/hdd/chapter_a.html)
- [ディスク デフラグ を実行したところ空き領域がおよそ10GBも減ってしまいました - マイクロソフト コミュニティ](https://answers.microsoft.com/ja-jp/windows/forum/windows_vista-performance/%E3%83%87%E3%82%A3%E3%82%B9%E3%82%AF/86e9cb5d-d468-42a5-8977-9c6e978651e2)

## 2GB、4GB制限

### Windowsの制限ではない。

Win32APIのSetFilePointer には、

- `LONG lDistanceToMove` — ポインタを移動するべきバイト数
- `PLONG lpDistanceToMoveHigh` — ポインタを移動するべきバイト数（上位）

の引数が用意されており、APIのI/F上は、\
64bitまでのファイルを扱うことが出来る。

- [SetFilePointer 関数](https://learn.microsoft.com/ja-jp/windows/win32/api/fileapi/nf-fileapi-setfilepointer)

> **移行メモ（正誤）**: 原文は「64bit（**4^32GB**）まで」と記載していたが、
> この表記は意味をなさない。`lpDistanceToMoveHigh` と併用した場合の
> オフセットは符号付き 64bit のため、実際の上限は **2^63−1 バイト（約 8EB）**。

### 4GB制限

上記APIの `lpDistanceToMoveHigh` を使用していないアプリケーションには、4GB制限がある。

- IE7にも、この4GB制限があるもよう。
- FAT32にも4GB制限があるが、こちらは\
  上記のAPIではなく、もともとの仕様に制限がある。

### 2GB制限（VB6）

VB6は、上記の `lDistanceToMove` に渡る引数が 32bit 符号付き（VB6 の Long 型）であったため、2GB制限がある。\
＃ もともと、VBがでたての頃のファイルシステムがFAT16（最大サイズ：2GB）であったため。

IE6にも、この2GB制限があるもよう。

> **移行メモ（正誤）**: 原文は「引数が、**Integer 型**であったため」としていたが、
> VB6 の Integer は **16bit**（±32,767）で 2GB にはならない。
> Win32 の `LONG`（32bit）に対応する VB6 の型は **Long** であり、
> 符号付き 32bit の上限 2^31−1 ＝ 約 2GB が制限の根拠。

## その他

### Windows的なRAWデバイス

CreateFile等のAPIを使用し、ドライブを直接Openできる。\
ただし、OSがロックしているので大概エラーになる。

- [CreateFile 関数](https://learn.microsoft.com/ja-jp/windows/win32/api/fileapi/nf-fileapi-createfilew)

### ファイル・サイズとディスク使用領域の不一致

詳しくは「[ファイル・サイズとディスク使用領域の不一致](MS_FileSizeVsDiskUsage)」を参照。

### ファイルやパスの文字列長と文字コードの問題

詳しくは「[ファイルやパスの文字列長と文字コードの問題](MS_PathLengthAndEncoding)」を参照。

## 参考

- [ファイルシステム（NTFS、exFAT、FAT32、FAT16）の違いについて - BUFFALO](https://faq.buffalo.jp/app/answers/detail/a_id/1079)

### Wikipedia

- [トラック (記録媒体)](https://ja.wikipedia.org/wiki/%E3%83%88%E3%83%A9%E3%83%83%E3%82%AF_(%E8%A8%98%E9%8C%B2%E5%AA%92%E4%BD%93))
- [クラスタ (記憶媒体)](https://ja.wikipedia.org/wiki/%E3%82%AF%E3%83%A9%E3%82%B9%E3%82%BF_(%E8%A8%98%E6%86%B6%E5%AA%92%E4%BD%93))
- [ディスクセクタ](https://ja.wikipedia.org/wiki/%E3%83%87%E3%82%A3%E3%82%B9%E3%82%AF%E3%82%BB%E3%82%AF%E3%82%BF)
- [Category:OSのファイルシステム](https://ja.wikipedia.org/wiki/Category:OS%E3%81%AE%E3%83%95%E3%82%A1%E3%82%A4%E3%83%AB%E3%82%B7%E3%82%B9%E3%83%86%E3%83%A0)

---

Tags: インフラストラクチャ, Windows
