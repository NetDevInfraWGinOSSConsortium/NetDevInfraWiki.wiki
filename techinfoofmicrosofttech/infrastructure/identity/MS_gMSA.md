# gMSA

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [アカウント](MS_Account)
  - [ビルトイン システム アカウント](MS_BuiltInSystemAccounts)
  - [ドメイン アカウント](MS_DomainAccount)
  - 新しいアカウント
    - [仮想アカウント](MS_VirtualAccount)
    - gMSA

## 概要

グループの管理されたサービスアカウント\
gMSA : Group Managed Service Accounts

- ドメイン アカウントとして分離できるように設計された。
- [SPN](MS_SPN)や資格情報を手動で管理する必要がなくなる。\
  「[Active Directory](MS_ActiveDirectory)に登録されたユーザーのパスワードは変更されたけど、\
  サービスに登録されたユーザーのパスワードは変更されない」という問題を解決する。
- 複数のサーバーで利用でき、利用できるサーバーを限定できる。
- 主に、ADFS（[フェデレーション サービス (AD FS)](MS_ADFS)）や\
  NLB（`MS_NLB.md`）などのサーバファームのサービスアカウントとして便利に使用する。

  > ネットワーク負荷分散 (NLB) などを使用しているサーバー ファームにホストされたサービスに
  > クライアント コンピューターが接続するときに、サービスのすべてのインスタンスが
  > 同じプリンシパルを使用していない場合は、相互認証（[ケルベロス認証](MS_KerberosAuthentication)など）を
  > サポートする認証プロトコルを使用することはできません。
  > つまり、各サービスは同じパスワード/キーを使用して ID を証明する必要があります。

- [SPN](MS_SPN)とあるが、
  - サーバファームの相互認証（[ケルベロス認証](MS_KerberosAuthentication)など）のサポート簡素化が目的で、
  - 「[委任](MS_Delegation)」・「制約付き委任」等には関係がない模様。

※ パスワードは AD が生成・管理し、既定で **30日ごとに自動更新**される。\
長さ 240 文字相当のランダム値のため、[SPN](MS_SPN)を持つアカウントの弱点である\
Kerberoasting に対しても強い。

## MSAとgMSAの違い

### そもそもMSAとは

管理されたサービスアカウント\
MSA : Managed Service Accounts

- Windows 7 および Windows Server 2008 R2 以降でサポートされた。
  - 「[仮想アカウント](MS_VirtualAccount)」
  - 「管理されたサービスアカウント」
- アカウントを各自のドメイン アカウントとして分離できるように設計されたもので、\
  管理者にとっては、サービス プリンシパル名（[SPN](MS_SPN)）と\
  これらのアカウントの資格情報を手動で管理する必要がなくなる。

### gMSAでの拡張

| | MSA（sMSA） | gMSA |
| --- | --- | --- |
| 複数のコンピューターで共有 | できない | **できる** |
| タスクスケジューラーでの使用 | できない | **できる** |
| サポート | アプリケーションレベル | 同左 |

## 設定方法

```powershell
# 1. フォレストに KDS ルート キーを作成（初回のみ。既定では 10 時間後に有効）
Add-KdsRootKey -EffectiveImmediately

# 2. gMSA を作成し、パスワードを取得できるコンピュータ（グループ）を指定
New-ADServiceAccount -Name gmsaSvc01 -DNSHostName gmsaSvc01.contoso.com `
  -PrincipalsAllowedToRetrieveManagedPassword "WebFarmServers"

# 3. 各サーバーにインストール
Install-ADServiceAccount -Identity gmsaSvc01
Test-ADServiceAccount   -Identity gmsaSvc01
```

- サービスの実行アカウントには `CONTOSO\gmsaSvc01$` を指定し、**パスワードは空**にする。
- 必要な[SPN](MS_SPN)は `-ServicePrincipalNames` で設定できる。

※ 前提条件：ドメインの機能レベルが Windows Server 2012 以上。

## 参考

- [グループ管理サービス アカウントの概要 - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows-server/identity/ad-ds/manage/group-managed-service-accounts/group-managed-service-accounts-overview)
- [gMSA の使用開始 - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows-server/identity/ad-ds/manage/group-managed-service-accounts/getting-started-with-group-managed-service-accounts)

> **補足（最新化）**: Windows Server 2025 では、
> AD が名前とパスワードを完全に自動管理する **dMSA（Delegated Managed Service Account）** が追加され、
> 既存のサービス アカウントからの移行も想定されている。

---

Tags: セキュリティ, アカウント, Windows, Active Directory
