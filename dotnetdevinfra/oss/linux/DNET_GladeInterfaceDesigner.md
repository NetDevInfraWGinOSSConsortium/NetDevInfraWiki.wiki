# Glade Interface Designer

- [戻る](DNET_GTKPlus)

## 概要

- [GTK+](DNET_GTKPlus)用GUIビルダ
- GNOME（[Linuxのデスクトップ環境](DNET_LinuxDesktopEnv)の該当節を参照）用追加コンポーネントを含む。
- 「Gtk2」「Gtk3」（いずれも[GTK+](DNET_GTKPlus)の該当節を参照）両方に対応
- GNU General Public Licenseで配布されている。

## 詳細

- 第3版では一種のプログラミング言語となっており、
- イベントとは独立していてイベント用コードも生成しない。
- その代わりに適当なバインディングで使えるXMLファイルを生成する。

### 導入

#### Windows

- MSYS2 > pacman が必要になる。

- 以下のコマンドで

  - 導入する。

    ```
    pacman -S mingw-w64-x86_64-gtk3 mingw-w64-x86_64-glade
    ```

  - ファイルを開く

    ```
    glade XXXX.glade
    ```

- しかし、[コチラ](DNET_DevEnvSetupWindows)の環境をベースにすると、

  - Git For WindowsとMSYS2の共存が不可能。

    - Git For Windows SDKからpacmanを抜いてくる方法もあるが、\
      そもそも、GladeがGit for Windowsで動く保証無い。

    - WSLでGlade導入しようと思ったが、GladeはGUIなので使えない。

  - ...と言う事で、GUIサポート付きの[WSL2](MS_WSLToWSL2)に期待と言う事だろうか？

#### Linux

- [コチラ](DNET_DevEnvSetupLinux)の環境をベースにすると、
- 以下で導入は完了するが、

  ```
  sudo dnf install gtk3-devel glade
  ```

- 他の前提ソフトウエア（[Mono Develop](MS_MonoDevelop)の該当節を参照）も必要になる。

## 参考

- Glade Interface Designer - Wikipedia\
  https://ja.wikipedia.org/wiki/Glade_Interface_Designer

- .NET CoreとGtkSharpでGUIアプリを作ってみる[GUI作成] - 常陸国の電算オタク\
  https://geeksinhitachiprovince.hatenablog.com/entry/2019/01/21/184101

- Visual Studio 2017 + GtkSharp + Gladeによる、簡単なGTK3のウィンドウアプリの実装例。 > Gladeの使用\
  https://gist.github.com/seraphy/55e1428ef1b1b551d4730f4d4fe8eadc#glade%E3%81%AE%E4%BD%BF%E7%94%A8

- [混ぜるな危険 (msys2とCygwinとGit For Windowsを一緒に使ってはいけません) | OPCDiary](https://opcdiary.net/%E6%B7%B7%E3%81%9C%E3%82%8B%E3%81%AA%E5%8D%B1%E9%99%BA-msys2%E3%81%A8cygwin%E3%81%A8git-for-windows%E3%82%92%E4%B8%80%E7%B7%92%E3%81%AB%E4%BD%BF%E3%81%A3%E3%81%A6%E3%81%AF%E3%81%84%E3%81%91%E3%81%BE/)

> **補足**：現在の WSL2 は WSLg により GUI アプリケーションを直接実行できる。

> **移行メモ**
>
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [WSL → WSL2](MS_WSLToWSL2) /
>   [Mono Develop](MS_MonoDevelop) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
>   フェンス付きコードブロックにした。

---

Tags: 移行, Glade, GTK+, GUIビルダ, GNOME, MSYS2, WSL2, GtkSharp
