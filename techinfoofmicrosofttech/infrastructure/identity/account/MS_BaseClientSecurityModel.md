# ベース クライアント セキュリティ モデル

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [リソース アクセス ストラテジ](MS_ResourceAccessStrategy)
  - [サーバ信頼セキュリティ モデル](MS_ServerTrustSecurityModel)
  - ベース クライアント セキュリティ モデル

## 概要

Microsoft の「patterns & practices」のガイドラインの中では

- 「偽装 / 委任モデル（Impersonation / Delegation Model）」

と呼ばれる、ベースクライアントを認証するセキュリティ モデル。

※ 「ベース クライアント」＝ 大元のエンド ユーザ。\
サーバはそのユーザに**成り代わって**下流リソース（DB、ファイル等）へアクセスする。

### 設定

サーバは、

- ベースクライアントを「偽装」する必要がある\
  （サービス・タスク系のアカウント問題: [サービス・タスク系のアカウント問題](MS_ServiceAndTaskAccountIssues)）。
- 「[委任](MS_Delegation)」の設定等が必要になる。

※ 偽装（Impersonation）は**自マシン内**でユーザに成り代わること、\
[委任](MS_Delegation)は**別マシンのリソース**まで成り代わりを引き継ぐこと（ダブルホップ問題の解消）。\
両者は段階が違う。

### 比較

[サーバ信頼セキュリティ モデル](MS_ServerTrustSecurityModel)との比較については、\
[リソース アクセス ストラテジ](MS_ResourceAccessStrategy)を参照。

### 長所と短所

| | 内容 |
| --- | --- |
| 長所 | 下流リソース側で**エンド ユーザ単位**のアクセス制御・監査ができる |
| 短所 | AD ドメイン環境と[ケルベロス認証](MS_KerberosAuthentication)が前提。設定が複雑 |
| 短所 | 接続がユーザ単位になるため**コネクション プーリングが効かない**（性能に影響） |
| 短所 | 下流の権限管理がユーザ数に比例して複雑化する |

> **補足（最新化）**: クラウド／SPA／モバイルを含む現在の構成では、
> 同じ課題（下流リソースにエンド ユーザとしてアクセスする）に対して
> **OAuth 2.0 の On-Behalf-Of フロー**を使うのが一般的。
> 考え方は同じで、Kerberos チケットの代わりにアクセス トークンを引き回す。

## 参考

- [Web アプリケーションのセキュリティデザイン基礎 - ＠IT](https://atmarkit.itmedia.co.jp/fdotnet/entwebapp/entwebapp07/entwebapp07_03.html)
- [ASP.NET で偽装と委任を使用する方法](https://learn.microsoft.com/ja-jp/previous-versions/msp-n-p/ff647405(v=pandp.10))

### 関連

- [SPN](MS_SPN)
- [委任](MS_Delegation)
- [ケルベロス認証](MS_KerberosAuthentication)
- [ドメイン アカウント](MS_DomainAccount)

---

Tags: アーキテクチャ, セキュリティ, 認証基盤, アカウント, Windows, Active Directory
