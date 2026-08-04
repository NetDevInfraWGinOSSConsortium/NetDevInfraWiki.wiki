# ドメインのグループ

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [グループ](MS_Group)
  - [ローカル グループ](MS_LocalGroup)
  - ドメインのグループ

## 概要

[Active Directory](MS_ActiveDirectory)（[ドメイン サービス (AD DS)](MS_ADDS)）で管理されるグループ。

### グループの種類

#### セキュリティ・グループ

- ユニバーサル・グループ
- グローバル・グループ
- ドメインローカル・グループ

などがある（後述）。

#### 配布グループ

- 配布グループは、電子メール アプリケーション（Exchange など）でのみ使用。
- このグループを使用してユーザーの集合に電子メールを送信。
- 配布グループは、セキュリティ対応ではない（[ACL・ACE](MS_ACLandACE)に指定できない）。

### セキュリティ・グループのスコープ

> **補足**: 元 Wiki はリンクのみだったため、スコープの違いを補う。

| スコープ | メンバーにできるもの | 使える範囲（アクセス許可を与えられる範囲） |
| --- | --- | --- |
| グローバル | 同一ドメインのアカウント・グローバル グループ | フォレスト内のどのドメインでも |
| ドメイン ローカル | フォレスト内・信頼するドメインのアカウント、グローバル／ユニバーサル グループ | 同一ドメイン内のみ |
| ユニバーサル | フォレスト内のアカウント、グローバル／ユニバーサル グループ | フォレスト内のどのドメインでも |

#### AGDLP

Microsoft が推奨する設計指針。

```
Account → Global group → Domain Local group → Permission
（アカウントをグローバル グループにまとめ、
  それをドメイン ローカル グループに入れ、
  ドメイン ローカル グループに ACL でアクセス許可を与える）
```

- こうしておくと、**人事異動はグローバル グループのメンバー変更だけ**で済み、\
  リソース側の ACL を触らずに運用できる。
- ユニバーサル グループは[グローバル カタログ](MS_ActiveDirectoryOverview)に複製されるため、\
  メンバー変更が多いものに使うとレプリケーション負荷が上がる点に注意。

## 関連

- [UPN](MS_UPN)
- [ドメイン アカウント](MS_DomainAccount)

## 参考

- [Windows におけるグループの種類とスコープの用途](https://learn.microsoft.com/ja-jp/troubleshoot/windows-server/identity/group-types-and-scopes)
- [Active Directory セキュリティ グループ - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows-server/identity/ad-ds/manage/understand-security-groups)
- [グループ・アカウントの種類を知る － ＠IT](https://atmarkit.itmedia.co.jp/fwin2k/win2ktips/737groups/groups.html)

---

Tags: セキュリティ, アカウント, Windows, Active Directory
