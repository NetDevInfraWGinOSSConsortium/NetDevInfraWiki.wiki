# WWWブラウザのセッション等を別にする。

- [戻る](DNET_WWWBrowser)

## 概要

ブラウザの設定や、ログイン・セッション、セッション・ステートなど、別のユーザとして使用したいときがある。

昨今、パスワード・マネージャーを利用しているのにもかかわらず、アカウント管理が煩雑になってきており、\
別プロファイルの「Azure（などのSaaSサービス）へのPJ用ログイン・ショートカット」を用意したかったなどの動機。

## 詳細

### 起動オプション

#### IE（起動オプション）

以下の起動オプションを使用（[参考](MS_IEUpgradeInfo)（の該当節））。

```
iexplore.exe -nomerge
iexplore.exe -noframemerging
```

※ ただし、Windows 10 + IE 11で無効化されているもよう。

#### Edge（起動オプション）

不明（モダンブラウザではサポートされていない可能性が高い）

#### Chrome（起動オプション）

不明（モダンブラウザではサポートされていない可能性が高い）

#### Firefox（起動オプション）

不明（モダンブラウザではサポートされていない可能性が高い）

### プロファイルの分割

Windowsに別のユーザを用意してもイイが、\
同一ログインで、別のプロファイルを使用することもできる。

#### IE（プロファイルの分割）

MS的には、Windowsにログインしたアカウントのユーザ・プロファイルとなる。

#### Edge（プロファイルの分割）

MS的には、Windowsにログインしたアカウントのユーザ・プロファイルとなる。

#### Chrome（プロファイルの分割）

- 別の設定データを持つChromeを起動する方法 - buzzword update\
  http://buzzwordjp.blogspot.jp/2011/09/chrome.html

#### Firefox（プロファイルの分割）

- 「Firefox」を複数のプロファイルを切り替えて使う : 雑記帳\
  http://bzizi.exblog.jp/15480627/
- プロファイルマネージャーを使用して、Firefox のプロファイルを作成または削除する | Firefox ヘルプ\
  https://support.mozilla.org/ja/kb/profile-manager-create-and-remove-firefox-profiles

### プライベート ブラウジング

履歴を残さずに、共用環境を一時利用する機能（MS的にはInPrivateブラウズ）。

#### IE（プライベート ブラウジング）

- Internet Explorer 11でInPrivateブラウズを有効にする方法を教えてほしい。 | 会員サポート ＞ Q&A（よくあるご質問） : @nifty\
  http://qa.nifty.com/cs/catalog/faq_nqa/qid_14586/1.htm?ost=0&kqa=Windows8&keyword=Windows8&csq=1&cstc=0

#### Edge（プライベート ブラウジング）

- Microsoft Edge で InPrivate ブラウズを使う\
  https://support.microsoft.com/ja-jp/help/4026200/windows-browse-inprivate-in-microsoft-edge

#### Chrome（プライベート ブラウジング）

- プライベート ブラウジング - パソコン - Google Chrome ヘルプ\
  https://support.google.com/chrome/answer/95464?co=GENIE.Platform%3DDesktop&hl=ja

#### Firefox（プライベート ブラウジング）

- プライベートブラウジング - 履歴を残さずに Firefox を使用する | Firefox ヘルプ\
  https://support.mozilla.org/ja/kb/private-browsing-use-firefox-without-history

> **正誤**
>
> - 「不明（モダンブラウザではサポートされていない可能性が高い」（3 箇所）は、
>   閉じ括弧が欠落していたため補った。

> **補足**：現在の Chrome / Edge は、ブラウザ内の「プロファイル」機能で
> Cookie やログイン・セッションを分離できる（起動オプションではなく
> プロファイル切り替えで実現する）。

> **移行メモ**
>
> - 同名の見出し（「IE」「Edge」「Chrome」「Firefox」）が 3 つの節に
>   重複して現れ GitHub Wiki でアンカが衝突するため、括弧で文脈を補って一意にした。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [IEバージョンアップ情報](MS_IEUpgradeInfo) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   「（の該当節）」を添える形に置き換えた。
> - 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
>   フェンス付きコードブロックにした。

---

Tags: 移行, WWWブラウザ, プロファイル, セッション分離, InPrivate, シークレット, IE, Edge, Chrome, Firefox
