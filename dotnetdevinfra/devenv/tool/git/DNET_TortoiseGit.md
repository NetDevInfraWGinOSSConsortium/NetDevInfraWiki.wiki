# TortoiseGit

- [戻る](DNET_GitGUITools)
  - TortoiseGit
  - [Git GUI](DNET_GitGui)
  - [SourceTree](DNET_SourceTree)
  - [GitHub Desktop](DNET_GitHubDesktop)

## 概要

- Windows版しか存在しない。
- TortoiseSVNから流れてきた人も多いハズ。

## 詳細

...と言うか、個別に調査した事。

### インストール

- Download – TortoiseGit – Windows Shell Interface to Git\
  https://tortoisegit.org/download/

### 使い方

TortoiseSVN風に使える。

### トピック

#### オレオレ証明書

- [Git](DNET_Git)の機能としては存在する（[Git](DNET_Git)の「オレオレ証明書」の該当節を参照）。

- 必要に応じて、サイトURL毎の設定として設定を行う。

#### コミット時間の変更

- [Git](DNET_Git)の機能としては存在する（[Git](DNET_Git)の「コミット時間の変更」の該当節を参照）。

- コミット時に表示されるダイアログの\
  「著述時間を設定する」欄に、日時を設定すれば良い。

### トラブルシュート

#### オーバーレイ・アイコン

- オーバーレイ・アイコン周りのトラブル・シュート

  - regeditで以下に移動する。

    > HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\ShellIconOverlayIdentifiers

  - 先頭スペースによって優先順位を上げるか、不要なものを削除\
    （OneDriveは状態列があるので、オーバーレイは削除しても良いかも）
    - OneDrive1 – ErrorOverlayHandler Class
    - OneDrive2 – SharedOverlayHandler Class
    - OneDrive3 – UpToDateCloudOverlayHandler Class
    - OneDrive4 – UpToDatePinnedOverlayHandler Class
    - OneDrive5 – SyncingOverlayHandler Class
    - OneDrive6 – ReadOnlyOverlayHandler Class
    - OneDrive7 – UpToDateUnpinnedOverlayHandler Class

- 参考

  - TortoiseGitが重いときの対処法\
    http://scriptlife.hacca.jp/contents/programming/2016/01/16/post-1388/
    - TortoiseGitでエクスプローラーの右クリックが\
      応答なしになるときの対応メモ。 – ５丁目通信（仮称）\
      http://www.5cho-me.com/archives/143620

  - オーバーレイ・アイコンが表示されない場合。

    - タスク・マネージャーからExplorerを再起動する。

    - Windows10にインストールしたTortoiseSVN、TortoiseGitのアイコンが\
      表示されなくなった場合の対処方法 - システムエンジニアの技術LOG\
      https://ko-log.net/tech-log/archives/tortoise-iconoverlay.html

    - TortoiseGitとかのアイコンオーバーレイの霊圧が…消えた……？ - Qiita\
      https://qiita.com/zaki-lknr/items/3ff79ea452dcf91d87d0

#### プロキシ設定

設定 → ネットワーク → プロキシの設定

#### 資格情報マネージャー関連

[資格情報マネージャー](MS_CredentialManager)

- GitLabなどの認証情報を資格情報マネージャに保存する場合がある。

- Windowsの資格情報マネージャーを使用するケースで、\
  パスワード定期変更等でこの資格情報が古くなっていると認証でハマる。

- この対処方法としては、資格情報をクリアする。

- 参考
  - git - GitLab remote: HTTP Basic: Access denied and fatal Authentication - Stack Overflow\
    https://stackoverflow.com/questions/47860772/gitlab-remote-http-basic-access-denied-and-fatal-authentication

## 参考

- Gitのインストール【チュートリアル1 Gitの基本】 | サルでもわかるGit入門\
  〜バージョン管理を使いこなそう〜 | どこでもプロジェクト管理バックログ\
  http://www.backlog.jp/git-guide/intro/intro2_1.html

  > ここではオープンソースのGitクライアント、TortoiseGitを紹介します。

> **移行メモ**
>
> - 元 Wiki の「戻る」の並びで TortoiseGit が HTML 実体参照（`&#84;ortoiseGit`）で
>   書かれていたが、PukiWiki のページ内リンク自動生成を避けるための記法と
>   思われるため、通常の文字列に戻した。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [資格情報マネージャー](MS_CredentialManager) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, Git, TortoiseGit, Windows, GUIツール, オーバーレイアイコン, 資格情報マネージャー, プロキシ
