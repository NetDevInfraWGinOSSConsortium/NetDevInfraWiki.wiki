# パススルー認証

- 戻る（[クレームベース認証](MS_ClaimsBasedAuthentication)）
  - パススルー認証
  - [フェデレーション サービス (AD FS)](MS_ADFS)
  - [WS-Federation](MS_WSFederation)

## 概要

- Deployment Active Directory1 NT ドメインから Active Directory ドメインへの移行\
  Active Directory の下位互換性\
  http://www.itmedia.co.jp/help/howto/win/win2000/0007special/tokusyu/2000_03/02.html

  > Active Directory では、ドメインコントローラのパススルー認証によって、\
  > フォレスト内のドメインにアクセスすることはできる。

- IBM Knowledge Center - パススルー認証\
  http://www-01.ibm.com/support/knowledgecenter/SSVJJU_6.3.0/com.ibm.IBMDS.doc/admin_gd211.htm%23passthru?lang=ja

  > クライアントがディレクトリー・サーバーにバインドしようとしたときに、\
  > ユーザー信任状がローカルで使用可能ではなかった場合に、\
  > クライアントに代わってサーバーが、\
  > 別の外部ディレクトリー・サーバーまたはパススルー・サーバーからの\
  > 信任状の検証を試みるために使用されるメカニズム。\
  > ユーザー信任状を保持するパススルー・サーバーは、\
  > Active Directory または LDAP V3 に対応したディレクトリ。

[AD FS](MS_ADFS)のパススルーは、\
[要求規則のパススルー](MS_WSFederation)なのでパススルー認証とは異なる。

> **補足（3 つの「パススルー」を区別する）**: 本ページの主眼は\
> **同じ「パススルー」という語が別の意味で使われている**という\
> 注意喚起にある。整理すると次の 3 つになる。
>
> | 用語 | 何を「通す」か | 文脈 |
> | --- | --- | --- |
> | **パススルー認証**（本ページ） | **資格情報の検証**を別のサーバーに委ねる | AD のドメイン間、LDAP サーバー間 |
> | **要求規則のパススルー** | 受け取った**クレームをそのまま**下流に渡す | [AD FS](MS_ADFS)の Claim Rule |
> | **パススルー認証（PTA）** | クラウドからオンプレの AD へ**パスワード検証を転送**する | Microsoft Entra ID（旧 Azure AD） |
>
> 3 つ目は本ページ執筆後に登場したもので、\
> **Microsoft Entra ID のハイブリッド ID 方式**の 1 つである\
> （他の選択肢はパスワード ハッシュ同期、\
> [AD FS](MS_ADFS)によるフェデレーション）。\
> 「クラウドで認証するが、パスワードはオンプレに置いたままにしたい」\
> という要件で選ばれ、オンプレに軽量エージェントを常駐させて\
> 検証だけを中継する。\
> 概念としては本ページの「パススルー認証」の直系にあたる。

## 参考

- 本 Wiki 内
  - [クレームベース認証](MS_ClaimsBasedAuthentication)
  - [フェデレーション サービス (AD FS)](MS_ADFS) / [WS-Federation](MS_WSFederation)
  - [Active Directory](MS_ActiveDirectory)
  - [Microsoft Azure Active Directory](MS_AzureActiveDirectory)

---

Tags: 認証基盤
