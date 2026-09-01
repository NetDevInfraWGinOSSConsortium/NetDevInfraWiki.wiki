# ipconfigコマンド

- [TOP](MS_FrontPage) > [トラブルシュート](MS_Troubleshooting) > [ネットワークの基礎編](MS_NetworkBasics)
  - ipconfigコマンド
  - [route printコマンド](MS_RoutePrintCommand)

## 概要

「ipconfig -all」コマンドを使用すれば、設定されたIPアドレスを確認できる。

## ipconfig -allコマンドの結果

### ホスト共通の設定

```
Windows IP Configuration
  Host Name . . . . . . . . . . . . : （ホスト名）
  Primary Dns Suffix  . . . . . . . : （メインのDNSサフィックス）
  Node Type . . . . . . . . . . . . : Hybrid
  IP Routing Enabled. . . . . . . . : No
  WINS Proxy Enabled. . . . . . . . : No
  DNS Suffix Search List. . . . . . : （DNSの検索サフィックス リスト）
```

### NIC毎の設定

```
Ethernet adapter ローカル エリア接続:
  Connection-specific DNS Suffix  . : （この接続のDNSサフィックス）
  Description . . . . . . . . . . . : （NIC名）
  Physical Address. . . . . . . . . : （NICのMACアドレス）
  Dhcp Enabled. . . . . . . . . . . : Yes（DHCPクライアントとして動作するか）
  Autoconfiguration Enabled . . . . : Yes（APIPA によるIPアドレスの自動設定が有効か否か）
  IP Address. . . . . . . . . . . . : （ローカルマシンのIPv4アドレス）
  Subnet Mask . . . . . . . . . . . : （サブネットマスク）
  IP Address. . . . . . . . . . . . : （ローカルマシンのIPv6アドレス）
  Default Gateway . . . . . . . . . : xxx.xxx.xxx.xxx（デフォルト ゲートウェイ）
  DHCP Server . . . . . . . . . . . : xxx.xxx.xxx.xxx（DHCPサーバのIPアドレス）
  DNS Servers . . . . . . . . . . . : xxx.xxx.xxx.xxx（DNSサーバのIPアドレス（正））
                                      xxx.xxx.xxx.xxx（DNSサーバのIPアドレス（副））
  Primary WINS Server . . . . . . . : xxxxx
  Lease Obtained. . . . . . . . . . : xxxx年xx月xx日 xx:xx:xx（DHCPサーバからIPアドレスがリースされた日時）
  Lease Expires . . . . . . . . . . : xxxx年xx月xx日 xx:xx:xx（リースされたIPアドレスが期限切れになる日時）
```

## 名前解決に関する情報

### ホスト共通の設定

| # | 項目名 | 説明 |
| --- | --- | --- |
| 1 | Host Name | ホスト名・[NetBIOS名](MS_NetBIOS) |
| 2 | ・Host Name<br>・Primary Dns Suffix | FQDN名 |
| 3 | Node Type | [NetBIOS名](MS_NetBIOS)のノード タイプ |
| 4 | DNS Suffix Search List | [DNS](MS_DNSServer)の検索サフィックス リスト |

### ローカル エリア接続用のNICの設定

| # | 項目名 | 説明 |
| --- | --- | --- |
| 1 | Primary WINS Server | WINSサーバのIPアドレス |
| 2 | DNS Servers | [DNSサーバ](MS_DNSServer)のIPアドレス<br>・優先DNSサーバのIPアドレス<br>・代替DNSサーバのIPアドレス |

### DHCP関連

また、DHCPサーバ・DHCPクライアントに問題があり、\
APIPA機能によりDHCPクライアントが自動的にリンクローカル アドレスを使用した場合など、\
ipconfigコマンドを使ってDHCPサーバからIPアドレスを再取得する必要がある。

この場合、

```
ipconfig /release [LANアダプタ名]
ipconfig /renew   [LANアダプタ名]
```

とコマンドを実行し、一度IPアドレスを解放してから再取得すると良い。

※ APIPA（Automatic Private IP Addressing）で割り当てられるのは
`169.254.0.0/16` の範囲のアドレス。詳細は[ネットワークの基礎編](MS_NetworkBasics)を参照。

### DNS関連

- [DNS](MS_DNSServer)リゾルバ キャッシュ内のレコード情報を表示する場合には、「ipconfig /displaydns」コマンドを実行する。
- 名前解決が失敗する場合、「ipconfig /flushdns」コマンドを実行し、\
  DNSリゾルバ キャッシュをいったん消去することで事象が改善することがある。
- また、DDNSサーバへのレコードの登録には、「ipconfig /registerdns」コマンドを使用できる。

> **補足（最新化）**: PowerShell では
> `Get-NetIPConfiguration -Detailed`、`Get-DnsClientCache`、`Clear-DnsClientCache`、
> `Register-DnsClient` が同等の操作にあたる。

---

Tags: インフラストラクチャ, 通信技術, Windows, シェル
