# ACL・ACE

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows) > [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)
  - ACL・ACE
  - [アカウント](MS_Account)
  - [ローカル・ポリシー](MS_LocalPolicy)

## 概要

### アクセス制御リスト

ACL：Access Control List

オブジェクトへの一連のアクセス制御情報（セキュリティ記述子）のこと。\
ACLは個々のACEのセットで、オブジェクトへのアクセス権を制御する。

### アクセス制御エントリ

ACE：Access Control Entry

ユーザーまたはグループへのアクセス許可の個別の割り当て。

※ ACL には、アクセス許可を制御する **DACL**（随意アクセス制御リスト）と、
監査を制御する **SACL**（システム アクセス制御リスト）の 2 種類がある。
セキュリティ記述子は、所有者 SID / プライマリ グループ SID / DACL / SACL から成る。

## 参考

- [アクセス制御リストの概要 - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows/win32/secauthz/access-control-lists)
- [アクセス制御リスト - Wikipedia](https://ja.wikipedia.org/wiki/%E3%82%A2%E3%82%AF%E3%82%BB%E3%82%B9%E5%88%B6%E5%BE%A1%E3%83%AA%E3%82%B9%E3%83%88)
- [アクセス制御リストACLとは？ － ＠IT](http://www.atmarkit.co.jp/fwin2k/win2ktips/700whatisacl/whatisacl.html)
- [Windows OS入門：第2回　アクセス制御リストACL - ＠IT](http://www.atmarkit.co.jp/ait/articles/1407/17/news130.html)
- 鉄飛テクノロジー
  - [Windowsアクセス権設定（ACL）の基礎知識](http://www.teppi.com/solution/file_mgmt/006_filing_win_acl01.htm)
  - [Windowsアクセス制御エントリ（ACE）の適用先](http://www.teppi.com/solution/file_mgmt/007_filing_win_acl02.htm)
- [ACLから20年！Windows Server 8で追加の新アクセス制御とは？ - ASCII.jp](http://ascii.jp/elem/000/000/685/685204/)

---

Tags: セキュリティ, アカウント, Windows
