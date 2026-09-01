# Microsoft Forms

- 戻る（[Office 365](MS_Office365)）
  - [Microsoft Teams](MS_MicrosoftTeams)
  - Microsoft Forms
  - [Microsoft Exchange Online](MS_ExchangeOnline)
  - [Microsoft SharePoint Online](MS_SharePointOnline)
  - [Microsoft Power Automate](MS_PowerAutomate)

## 概要

自業務でよく使うのでメモ

- D&D で EUC 的に作成可能な汎用的な入力フォーム
- アンケート、申請依頼など多様な用途で利用できる。

## 詳細

- 使い方はググれば出てきます。
- 以下、簡単な機能の紹介です。

### 入力フォーム

D&D で EUC 的に汎用的な入力フォームを作成できる。

### RPA との連携

アンケートであればフォーム作成者にのみ通知が行けばよいが、\
申請依頼の場合は、メールや [Teams](MS_MicrosoftTeams)などに\
通知を送信したいケースが多い。

#### 通知の送信

この様なケースでは、RPA である\
[Microsoft Power Automate](MS_PowerAutomate)を使用して通知を送信できる。

- [Microsoft Power Automate](MS_PowerAutomate)のアプリ画面を開く

- 左メニューから「テンプレート」に遷移

- 検索窓に「Form」と入力してテンプレートを検索

- Teams で通知する場合、

  - 以下を選択する。

    ```text
    新しい回答が送信されたときにチームに通知する
    作成者: Microsoft 93193
    ```

  - 必要な設定を行えば、Teams での通知が可能。

  - 動的なコンテンツで Form の入力項目を使用できる。

- メールで通知する場合、

  - 上記の Teams テンプレートの Teams の部分を\
    メールに切り替える（もしくは追加する）。

  - 「メール」を使って「管理者データ・ポリシー違反」\
    になったら「O365 Outlook」を使うよう変更する。\
    ※ データ損失ポリシー (DLP) の機能に依るらしい。

  - 投稿者にメールを送信する場合、\
    投稿フォームを匿名ではないモードに設定し、\
    Responders Email を宛先メールアドレスに指定する。

> **補足（「メール」と「Office 365 Outlook」の違い）**: 「管理者データ・\
> ポリシー違反」で弾かれるのは、Power Automate の **DLP ポリシー**が\
> コネクタを 2 つのグループ（ビジネス / 非ビジネス）に分け、\
> **グループをまたぐフローを禁止**しているためである。
>
> | コネクタ | 送信元 | 分類 |
> | --- | --- | --- |
> | **メール（Mail）** | Microsoft の共有アドレス | 非ビジネス扱いになりやすい |
> | **Office 365 Outlook** | **自分のメールボックス** | ビジネス |
>
> Forms（ビジネス）と組み合わせるなら\
> Office 365 Outlook を使う、というのが元ページの対処の中身である。\
> なお「メール」コネクタは 1 日の送信数に上限があり、\
> 業務用途には向かない。

#### ユーザ情報取得

また、ユーザの詳細情報を取得する場合、\
「Office 365 ユーザー」コネクタの「ユーザープロファイルを取得する (V2)」\
アクションの\
「ユーザー (UPN)」欄に Responders Email を指定してユーザ詳細情報を取得できる。

#### 結果の共有

入力フォームへの入力結果を共有する方法としては以下の方法がある。

- フォームをグループで共有する。
- 「Excel Online」コネクタの「行の更新」アクションで Excel 出力を実装する。

> **補足（グループ フォームにしておく）**: 個人のアカウントで作成した\
> フォームは **その人が退職・異動するとアクセスできなくなる**。\
> 業務で継続的に使うものは、最初から\
> **グループ（チーム）のフォーム**として作成しておくのが安全である\
> （後からの所有者移管は「フォームの移動」で可能だが手間がかかる）。\
> 回答データも同様で、Excel への自動出力を組んでおくと\
> Forms 側の保持期間に依存せずに済む。

## 参考

> **移行メモ（未記述）**: 「参考」節は元ページでも見出しのみで、\
> 内容が書かれていない。

- 本 Wiki 内
  - [Office 365](MS_Office365)
  - [Microsoft Teams](MS_MicrosoftTeams) / [Microsoft Power Automate](MS_PowerAutomate)
  - [Microsoft SharePoint Online](MS_SharePointOnline)

---

Tags: クラウド, Azure, Microsoft Office
