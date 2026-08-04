# ローカル グループ

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [グループ](MS_Group)
  - ローカル グループ
  - [ドメインのグループ](MS_DomainGroup)

## 概要

- サーバーをインストールすると、自動的に作成される。
- ローカル グループに所属すると、ローカル コンピュータ上で\
  さまざまなタスクを実行するための権利および能力が得られる。
- ローカル グループには以下を追加できる。
  - [ローカル アカウント](MS_LocalAccount)
  - [ドメイン アカウント](MS_DomainAccount)
    - ユーザー アカウント
    - コンピュータ アカウント
    - グループ アカウント

※ 「ローカル グループ」は**そのコンピュータ内でのみ**有効。\
ドメイン側の「ドメイン ローカル グループ」（[ドメインのグループ](MS_DomainGroup)）とは別物なので\
混同しないこと。

## 確認方法

```
C:\Windows\system32>net localgroup

\\xxxxx(Win7のPC) のエイリアス

-------------------------------------------------------------------------------
*Administrators
*Debugger Users
*Distributed COM Users
*Event Log Readers
*Guests
*HomeUsers
*IIS_IUSRS
*Performance Log Users
*Performance Monitor Users
*Users
コマンドは正常に終了しました。
```

※ PowerShell では `Get-LocalGroup` / `Get-LocalGroupMember` / `Add-LocalGroupMember`。

## 代表的な組み込みローカル グループ

| グループ | 用途 |
| --- | --- |
| Administrators | すべての管理操作が可能 |
| Users | 一般ユーザ。システム全体に影響する変更はできない |
| Guests | 制限されたゲスト |
| Remote Desktop Users | リモート デスクトップ接続を許可（`MS_AllowRemoteDesktop.md`） |
| Performance Monitor Users | [パフォーマンス カウンタ](MS_PerformanceCounters)の参照 |
| Performance Log Users | パフォーマンス ログの採取 |
| Event Log Readers | [イベント・ログ](MS_EventLog)の読み取り |
| IIS_IUSRS | IIS のワーカー プロセス用 |
| Distributed COM Users | DCOM の起動・アクティブ化 |

※ 権限を与える際は、Administrators に入れる前に\
**目的に合った組み込みグループ**が無いかを確認するのが定石。

## 参考

- [既定のローカル グループ - Microsoft Learn](https://learn.microsoft.com/ja-jp/previous-versions/windows/it-pro/windows-server-2003/cc785098(v=ws.10))
- [デフォルトのローカル・グループを知る － ＠IT](https://atmarkit.itmedia.co.jp/fwin2k/win2ktips/734lgroup/lgroup.html)

---

Tags: セキュリティ, アカウント, Windows
