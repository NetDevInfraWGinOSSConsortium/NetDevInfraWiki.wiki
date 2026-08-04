# Active Directory（正常性の確認）

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [ドメイン サービス (AD DS)](MS_ADDS)
  - Active Directory（正常性の確認）
  - [Active Directory（レプリケーション）](MS_ActiveDirectoryReplication)

## 概要

- 正常性の確認
  - 正常時のデータはベース・ラインとなる。
  - [イベント ログ](MS_EventLog)のエラーと警告
  - `Dcdiag.exe` を使用して DC の健全性を調査
  - `Repadmin.exe` を使用して複製の健全性を調査
  - AD を使用するシステム、アプリ、サービスに問題が無いか確認。

## 詳細

### イベント ログ

過去 1 カ月に遡り、警告含め致命的なものが発生していないかを確認する。

> **補足**: 確認対象は、システム／アプリケーションに加えて
> AD DS 固有のログ（`Directory Service`、`DNS Server`、
> `File Replication Service` / `DFS Replication`）である。

### ドメイン コントローラ診断

ドメイン コントローラ診断ツール（`Dcdiag.exe`）を使用する。

```
dcdiag /v /c /e
```

> **移行メモ（正誤）**: 元 Wiki には「DCDiag と NetDiag」とだけ記載されていた。
> `NetDiag.exe` は Windows Server 2003 のサポート ツールに含まれていたもので、
> **Windows Server 2008 以降では提供されていない**。
> 現在は `dcdiag`（`/test:DNS` を含む）や、PowerShell の
> `Test-NetConnection` / `Get-NetAdapter` などで代替する。

### レプリケーション

レプリケーションの問題検出と訂正に `repadmin /kcc` コマンドを使用する。

> **移行メモ（正誤）**: `repadmin /kcc` は KCC（Knowledge Consistency Checker）に
> **レプリケーション トポロジの再計算を即時実行させる**コマンドであり、
> 問題の「検出」を行うものではない。
> 状態の確認には `repadmin /replsummary`、`repadmin /showrepl`、
> `repadmin /showutdvec` を使用する。

| コマンド | 用途 |
| --- | --- |
| `repadmin /replsummary` | 全 DC のレプリケーション成否をサマリ表示 |
| `repadmin /showrepl` | 対象 DC の複製元と最終成功／失敗時刻を表示 |
| `repadmin /syncall /AdeP` | 全パーティションを強制的に同期 |
| `repadmin /kcc` | レプリケーション トポロジの再計算を実行 |

## 参考

- [dcdiag - Microsoft Learn](https://learn.microsoft.com/ja-jp/previous-versions/windows/it-pro/windows-server-2012-R2-and-2012/cc731968(v=ws.11))
- [repadmin - Microsoft Learn](https://learn.microsoft.com/ja-jp/previous-versions/windows/it-pro/windows-server-2012-R2-and-2012/cc770963(v=ws.11))
- [Active Directory レプリケーションの監視とトラブルシューティング - Microsoft Learn](https://learn.microsoft.com/ja-jp/troubleshoot/windows-server/active-directory/troubleshoot-replication-errors)

---

Tags: Active Directory
