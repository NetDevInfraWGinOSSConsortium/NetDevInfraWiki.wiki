# Git

- 戻る（[言語等に依存しない汎用開発支援ツール](DNET_GeneralDevTools)）

## 概要

- 初版は2005年12月。

- SIやクローズド製品を同床で開発するにはオーバースペック\
  （...でも無くなって、昨今、常識的に利用されるようになってきた）。

- 分散開発やGit / GitHubなどが前提のOSS開発に参加するEngineerに必要なもの。

## 詳細

### Gitの基本

[Gitの基本](DNET_GitBasics)

### Gitコマンド

[Gitコマンド](DNET_GitCommands)

### インストール

- Git - Gitのインストール\
  https://git-scm.com/book/ja/v2/使い始める-Gitのインストール

  - Linuxにインストール
  - Macにインストール
  - Windowsにインストール

- 動作確認\
  git clone でソースコードを取得（[Gitコマンド](DNET_GitCommands)の該当節を参照）

## 周辺ツール

### GUIツール

[GitのGUIツール](DNET_GitGUITools)

#### TortoiseGit

[GitのGUIツール](DNET_GitGUITools)の該当節を参照。

#### Git GUI

[GitのGUIツール](DNET_GitGUITools)の該当節を参照。

#### SourceTree

[GitのGUIツール](DNET_GitGUITools)の該当節を参照。

#### GitHub Desktop

[GitのGUIツール](DNET_GitGUITools)の該当節を参照。

### Diffツール

#### WinMerge

[言語等に依存しない汎用開発支援ツール](DNET_GeneralDevTools)の該当節を参照。

- TortoiseGitでWinMergeを利用 - tanaka's Programming Memo\
  http://am1tanaka.hatenablog.com/entry/2014/08/13/022250

最近は、自動的に設定される。

#### GUIツールのサブセット

[GUIツール](#guiツール)のサブセット。例えば、[TortoiseGit](#tortoisegit)には、

- TortoiseMerge
- TortoiseIDiff

などがある。

## Gitホスティング・サービス

代表的なものが、GitHubで、その他をGitHubクローンと呼ぶ。

### GitLab

### GitHub

### GitBucket

## トピック

個別に調査した事。

### フロー関連

[Github - フロー関連](DNET_GithubFlow)

### オレオレ証明書

機能としてはあるっぽい。

- 参考

  - .gitconfigのhttp設定のsslCAInfoはちゃんとサイト指定する - Qiita\
    https://qiita.com/eiryu/items/6bf8a8355a3194f2c8e3

### コミット時間の変更

機能としてはあるっぽい。

- 参考

  - Qiita

    - gitのコミット時間を変更する\
      https://qiita.com/wMETAw/items/8444bba258083bd678c8
    - gitでコミット時間を変更する\
      https://qiita.com/gunsoo/items/357a880dc86ecc33b4b1

## 参考

- git - Wikipedia\
  https://ja.wikipedia.org/wiki/Git

### OSSコンソーシアム

- OSC 2018 広島 > Open棟梁 v02-30 デモ手順（２） > 前提環境構築\
  `https://www.osscons.jp/jobf9l4ac-537/#_537`

- 在宅に適した分散型バージョン管理システム、Gitの利用方法\
  （[VM起動後の開発環境のセットアップ（Windows）](DNET_DevEnvSetupWindows)の該当節を参照）

---

Tags: 移行, Git, バージョン管理, GitHub, TortoiseGit, 開発支援ツール
