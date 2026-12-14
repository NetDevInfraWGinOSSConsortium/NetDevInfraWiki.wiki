# 言語等に依存しない汎用開発支援ツール

- 戻る（[開発環境](DNET_DevelopmentEnvironment)）
  - 言語等に依存しない汎用開発支援ツール

## 概要

開発言語の多様化が進み、重要性は高まってきている。

## 詳細

### 十徳ナイフ系

- [十徳ナイフ系](DNET_SwissArmyKnifeTools)
- [DevToys](DNET_DevToys) (Windows向け)
- [DevUtils](DNET_DevUtils) (macOS向け)
- [CyberChef](DNET_CyberChef) (Webベース)
- [Notepad++のプラグイン群](DNET_NotepadPlusPlugins)

### 構成管理

- [Git](DNET_Git), GitHubクローン（[Git](DNET_Git)の該当節を参照）
- [その他](MS_DevelopmentTools)（開発ツールの該当節を参照）

### テキスト処理

#### サクラエディタ

Microsoft Windowsで動作する。

- 機能

  - 日本製のWindows用テキストエディタ
  - キーワードの強調表示・アウトライン解析・補完入力等
  - また、基本的な機能として複数エンコード、マクロ、Grep等
    - Shift_JIS, ISO-2022-JP, EUC-JP, UTF-16, UTF-8, UTF-7
    - 改行コードが混在した文書を扱える
    - 最近、GrepやGrep置換が実装されて便利

- 開発の状況

  - 1998年頃から原作者はnakatani（たけ）氏により\
    「テキストエディタ」の名前で開発が進められ、\
    2000年頃からソースを公開して開発が行われるようになる。

  - 2018年5月まではSourceForge.net、同年6月に GitHub に移転。

- トピック

  - 対象ファイル・フォルダ指定のGrep

    ```text
    □検索条件  "hogehoge"
    検索対象   *.cs | *.vb | *.aspx | *.cshtml | *.master | *.config | *.json
    フォルダ   C:\OpenTouryo\root
       (サブフォルダも検索)
       (英大文字小文字を区別する)
       (文字コードセットの自動判別)
       (一致した行を出力)
    ```

  - 除外ファイル・フォルダ指定のGrep

    ```text
    □検索条件  "hogehoge"
    検索対象   *.* !*.js !*.xml !*.dll !*.pdb #bin #obj #packages
    フォルダ   C:\OpenTouryo\root
       (サブフォルダも検索)
       (英大文字小文字を区別する)
       (文字コードセットの自動判別)
       (一致した行を出力)
    ```

- 参考

  - サクラエディタ\
    https://sakura-editor.github.io/

    - ダウンロード - サクラエディタ\
      https://github.com/sakura-editor/sakura/releases

      > sakura-*-Win32-Release-Installer.zip （インストーラ版）を使うと良い。

  - サクラエディタ - Wikipedia\
    https://ja.wikipedia.org/wiki/サクラエディタ

#### WinMerge

Microsoft Windowsで動作する。

- 機能
  - マージ
  - テキスト系ファイルの差分比較
  - プラグインでOffice文書などの比較も可能。

- 開発の状況
  - 3.0が、2011年にバージョン2.xのコードベースからフォークして作成された。
  - 3.0のコードベースは、2011年以降コミットされていない。
  - 現在バージョン3.xの開発を水面下で進めている
  - VC++ Expressでビルドできるよう、ATL/MFCの依存関係が取り除かれている。
  - 日本語版フォーク
    - 開発者はSawanaka Takashi氏。
    - 本家へマージ後、本家での開発も氏が積極的に行っている。

- 参考
  - WinMerge - You will see the difference…\
    https://winmerge.org/?lang=ja
    - WinMerge のダウンロード - WinMerge\
      https://winmerge.org/downloads/?lang=ja
  - WinMerge - Wikipedia\
    https://ja.wikipedia.org/wiki/WinMerge
  - WinMergeでExcelの差分を比較しよう - ROBOT PAYMENT TECH-BLOG\
    https://tech.robotpayment.co.jp/entry/2023/03/23/070000

### Microsoft系

- [Visual Studio Code](MS_VisualStudioCode)
- [WSL(Windows Subsystem for Linux)](MS_WSL)

### フロントエンド

- [(MV*) UIフレームワーク](DNET_MVStarUIFramework)
- [クロスプラットフォーム開発ツール](DNET_CrossPlatformDevTools)

### コンテナ技術

- [Docker](DNET_Docker)
- [Docker for Windows](MS_DockerForWindows)
- [Docker Desktop for Windows](MS_DockerDesktopForWindows)

### RDBMSクライアント

- 以下のように使い分けると良いらしい。
  - 普段はA5:SQL Mk-2を使用し、
  - データ編集だけはCSEを使う。

- 参考
  - OracleのSQL開発ツールは何がいい？ | Oracle初心者でもスッキリわかる\
    https://sql-oracle.com/?p=75

#### A5:SQL Mk-2

- 参考\
  A5:SQL Mk-2 - フリーの汎用SQL開発ツール/ER図ツール .. 松原正和\
  https://a5m2.mmatsubara.com/
  - A5:SQL Mk-2 Vector版(ZIPファイル版)とMicrosoft Store版の使い分け\
    https://a5m2.mmatsubara.com/wp/?p=4221
  - A5:SQL Mk-2が無料な理由…とか？(ややとりとめのない文章)\
    https://a5m2.mmatsubara.com/wp/?p=71

#### CSE Common SQL Environment

## 参考

### OSSコンソーシアム

- 最近重宝している開発環境、ツール、ライブラリなどの紹介\
  `https://www.osscons.jp/jo0gmt3qu-537`

- クエリビルダ、SQLビルダ、クエリデザイナ、SQLデザイナ等のツール\
  `https://www.osscons.jp/jotqgw9za-537`

---

Tags: 移行, 開発環境, ツール, 開発基盤
