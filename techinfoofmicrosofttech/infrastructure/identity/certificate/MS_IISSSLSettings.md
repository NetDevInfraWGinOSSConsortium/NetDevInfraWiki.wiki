# IISのSSL設定

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows) > IIS（`MS_IIS.md`）
  - IISのSSL設定
  - [証明書](MS_Certificate)
  - [SSL/TLS](MS_SSLTLS)

## 概要

自己署名証明書は、随分、簡単になった。

## 詳細

### 自己署名証明書

自己署名入り証明書は、

- GUI で簡単に生成＆設定可能\
  （ただし、CN が localhost か NetBIOS 名になっている）
- [OpenSSL](MS_OpenSSL) や [PowerShell](MS_PowerShell) などのツールを使って\
  生成するケースもある。
- 開発環境であれば、IIS Express（`MS_IISExpress.md`）の証明書を使用することもできる。

> **補足**: PowerShell では 1 行で作成できる
> （Windows 8.1 / Server 2012 R2 以降）。
>
> ```powershell
> New-SelfSignedCertificate -DnsName "app.example.local", "localhost" `
>   -CertStoreLocation "Cert:\LocalMachine\My"
> ```
>
> `-DnsName` を複数指定すると **SAN が自動的に付く**ため、
> 後述の `NET::ERR_CERT_COMMON_NAME_INVALID` を回避できる。
>
> なお、この証明書をブラウザに信頼させるには
> 「信頼されたルート証明機関」への登録が必要で、管理特権を要する
> （[ローカルマシンの証明書ストアの更新処理](MS_LocalMachineCertificateStore)）。
> **開発用の手順であり、本番に持ち込まないこと。**
>
> 開発用途なら、.NET SDK 同梱の
> `dotnet dev-certs https --trust` を使うほうが簡単で安全である。

### 証明書発行要求（CSR）の生成

- CN に任意の FQDN 名を設定する（IP アドレスを設定することも可能）。
- 以下のツールで発行可能
  - IIS Manager
  - [PowerShell](MS_PowerShell)
  - [OpenSSL](MS_OpenSSL)

- 証明書発行要求を生成し、公認 CA（認証局）に送信する際、\
  CA の公開する手順などを参考にして、生成すると良い。

[OpenSSL](MS_OpenSSL) の例

```
>openssl req -out testsite.csr -key server.key -new
Country Name (2 letter code) [AU]:jp
State or Province Name (full name) [Some-State]:hoge
Locality Name (eg, city) []:hoge
Organization Name (eg, company) [Internet Widgits Pty Ltd]:open
Organizational Unit Name (eg, section) []:touryo
Common Name (e.g. server FQDN or YOUR name) []:（FQDN名）
```

> **補足（正誤・最新化）**: **CN（Common Name）はホスト名の識別に使われない**。
> RFC 2818 の時代から SAN が優先とされ、
> **Chrome 58 以降は CN を完全に無視**する。
> したがって、CSR には**必ず SAN を含める**こと。
> 公認 CA も CN 単独の証明書は発行しない。
>
> また、上記の例にある **1024 ビット RSA は現在使用できない**
> （CA/Browser Forum の要件で 2048 ビット以上）。
> `-des3` による古い暗号化も避けること。

### 証明書発行要求に応答

Chrome で `NET::ERR_CERT_COMMON_NAME_INVALID` が出る場合、\
SAN（Subject Alternative Name）フィールドを含める必要がある。

- [証明書サービス (AD CS)](MS_ADCS)\
  [Active Directory](MS_ActiveDirectory) の [証明書サービス (AD CS)](MS_ADCS) を使用する。
- [OpenSSL](MS_OpenSSL)\
  [証明書サービス (AD CS)](MS_ADCS) はサーバ OS のみなので、\
  クライアント OS の場合は [OpenSSL](MS_OpenSSL) を利用する。

[OpenSSL](MS_OpenSSL) での手順

```
# 認証局の秘密鍵を作成
>openssl genrsa -aes256 -out server.key 2048

# 証明書発行要求に応答する（SAN を含める場合は -extfile を指定）
>openssl x509 -in testsite.csr -out testsite.crt -req -signkey server.key -days 3650 -extfile san.txt

# 応答のフォーマットを crt から PKCS#12 に変換する
>openssl pkcs12 -export -in testsite.crt -inkey server.key -out testsite.pfx
```

`san.txt` の内容

```
subjectAltName = DNS:（FQDN名）
```

- IIS で「証明書の要求の完了」を行う。\
  新しい証明書の証明書ストアは「個人」を選択する。
- サイトに証明書をバインドして、\
  「信頼されたルート証明機関」に証明書をインポートする。

> **移行メモ（補足）**: 元ページには
> 「Enter Export Password:（IIS で完了するには空白に設定）」とあったが、
> **現在の IIS はパスワード付きの PKCS#12 も取り込める**
> （インポート時にパスワードを入力する）。
> 秘密鍵を含むファイルを無パスワードで扱うのは避けること。
>
> また、拡張子は `.pkcs12` より **`.pfx`** が Windows での慣例である
> （[証明書](MS_Certificate) を参照）。

### バインドとプロトコルの設定

> **補足（最新化）**: 証明書を用意するだけでは不十分で、
> **有効にするプロトコルと暗号スイート**の設定が必要である。
>
> - **SSL 2.0 / 3.0、TLS 1.0 / 1.1 は無効化する**\
>   （PCI DSS 等でも要求される。[SSL/TLS](MS_SSLTLS) を参照）
> - IIS 自体には設定 UI が無く、
>   `HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols`
>   配下の[レジストリ](MS_RegistrySettings)で制御する（要再起動）
> - 実務では **IIS Crypto** のようなツールで設定するのが一般的
>
> 複数サイトを 1 つの IP で HTTPS 公開するには **SNI**（Server Name Indication）を
> 使う（IIS 8 以降でバインド時に「サーバー名表示を要求する」を選択）。
>
> **証明書の有効期限切れ**は、IIS で最も多い障害原因の 1 つである。
> Let's Encrypt（`win-acme`）や AD CS の自動登録で更新を自動化すること。

## 参考

- [証明書](MS_Certificate)
- [SSL/TLS](MS_SSLTLS)
- [証明書サービス (AD CS)](MS_ADCS)
- [証明書で発生する問題](MS_CertificateProblems)
- [OpenSSL](MS_OpenSSL)
- [IIS で SSL/TLS を 自己署名入り証明書 で 設定 する方法 - galife](https://garafu.blogspot.com/2014/03/iis-ssltls.html)
- [SAN(Subject Alternative Name) のオレオレ証明書 - Qiita](https://qiita.com/nis_nagaid_1984/items/b8f87d41ea108d47af61)

---

Tags: インフラストラクチャ, Windows, IIS, 障害対応, 性能, デバッグ
