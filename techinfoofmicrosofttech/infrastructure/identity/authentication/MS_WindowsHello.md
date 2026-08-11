# Windows Hello

- 戻る（[Windows Hello + Microsoft Passport](MS_WindowsHelloAndMicrosoftPassport)）
  - Windows Hello
  - Microsoft Passport（`MS_MicrosoftPassport.md`）
  - [生体認証](MS_BiometricAuthentication)

## 概要

- Windows 10 の起動の際に、生体認証でログインする機能。
- ユーザーの資格情報ではなく、認証プロセス用の 2 番目の要素。

> **補足（最新化）**: 現在は Windows 11 でも標準機能であり、\
> 個人向けの **Windows Hello** と、組織向けの\
> **Windows Hello for Business**（旧 Microsoft Passport）に分かれている。
>
> | | Windows Hello | Windows Hello for Business |
> | --- | --- | --- |
> | 対象 | 個人・非管理端末 | 組織で管理された端末 |
> | 鍵の裏付け | ローカルの資格情報保護 | **[TPM](MS_TPM) に格納された非対称鍵** |
> | 展開 | ユーザーが任意で設定 | [グループ ポリシー](MS_GroupPolicy)／Intune で構成 |
> | 認証先 | ローカル / Microsoft アカウント | AD ([AD DS](MS_ADDS)) / [Microsoft Entra ID](MS_AzureActiveDirectory) |
> | 位置づけ | サインインの利便性 | **パスワードレスの認証基盤** |
>
> 「Windows Hello を有効にした」だけでは組織のパスワードは残る。\
> パスワードレスを実現するのは **for Business** の方である。

## 前提

- Microsoft Passport（`MS_MicrosoftPassport.md`）の暗証番号（PIN）

- アカウント
  - Microsoft アカウント
  - [Microsoft Entra ID（Azure Active Directory）](MS_AzureActiveDirectory)アカウント

- オンボード [TPM](MS_TPM) は必須ではないが推奨。

> **補足（最新化）**: 元ページの「TPM は必須ではないが推奨」は\
> Windows 10 当時の記述である。現在は次の通り。
>
> - **Windows 11 は TPM 2.0 が必須要件**であるため、事実上必ず存在する。
> - Windows Hello for Business では、TPM が無い場合\
>   ソフトウェア保護にフォールバックできるが、\
>   **鍵の抽出に対する耐性が下がる**ため、既定では TPM を要求する構成にする。

## 詳細

Windows 10 の Windows Hello では、

- OS 標準 API の Windows Biometric Framework がサポートする、\
  Fingerprint（指紋認証）, Face（顔認証）, Iris（虹彩認証）\
  をサポートする任意の認証器（ハードウェア）を利用できる。

  - 指紋認証デバイス\
    現在 Windows 向けに提供されているすべての指紋認証デバイス
  - 顔認証対応デバイス\
    Intel RealSense（F200 以降）または IR センサーを備えた顔認証対応デバイス
  - 虹彩認証対応デバイス\
    今後 1 年以内に発表予定とされている

> **補足（最新化）**: 虹彩認証は、Windows 10 Mobile（Lumia 950 など）と\
> HoloLens 2 で実装されたが、**PC ではほとんど普及しなかった**。\
> 現在の実装は**指紋と顔認証**が中心である。
>
> また顔認証は **IR（赤外線）カメラが必須**である。\
> 通常の RGB カメラのみの機器では、写真によるなりすましを防げないため\
> Windows Hello の顔認証には対応しない。
>
> なお、**生体データはテンプレート化されて端末ローカルに保存**され、\
> クラウドへは送信されない（[生体認証](MS_BiometricAuthentication)を参照）。

## 準備

※ Microsoft Passport（`MS_MicrosoftPassport.md`）の暗証番号（PIN）の登録が必要になる。

> **補足（なぜ PIN が先に要るか）**: Windows Hello の生体認証は、\
> **PIN で保護された鍵を、生体で代わりに解錠する**構造になっている。\
> 生体センサーが故障した場合や、生体が認識されない場合の\
> **フォールバック手段**としても PIN が必要になるため、\
> PIN の登録が前提条件となる。

## Windows Hello for Business

- 組織で管理された端末向けの構成。
- サインイン時に [TPM](MS_TPM) 内の秘密鍵で署名し、\
  AD / [Microsoft Entra ID](MS_AzureActiveDirectory) に対して認証する。
- 展開モデルには、クラウド Kerberos 信頼 / キー信頼 / 証明書信頼がある\
  （現在の推奨はクラウド Kerberos 信頼）。

## 参考

- Webでの生体認証をヤフーさまとともに - Windows Blog for Japan\
  https://blogs.windows.com/japan/2016/12/02/yahoojapan/

- 「Windows 10」、パスワード代わりの生体認証「Windows Hello」でのログインが可能に - ITmedia NEWS\
  http://www.itmedia.co.jp/news/articles/1503/18/news060.html

- IdM実験室: [Windows10]ついにWindows Helloで顔認証！\
  http://idmlab.eidentity.jp/2015/07/windows10windowshello.html

### microsoft.com

- Windows Hello | Windows | Microsoft\
  https://www.microsoft.com/ja-jp/windows/windows-hello

- Microsoft Edge で Windows Hello を使用した\
  Web Authentication (MSCredentials object) のサンプルが公開されている模様 - Browser\
  http://browser.hatenablog.com/entry/2016/04/12/104923

#### support.microsoft.com

- Windows Hello とは\
  https://support.microsoft.com/ja-jp/help/17215/windows-10-what-is-hello
- Windows Hello の概要とセットアップ\
  https://support.microsoft.com/ja-jp/help/4028017/windows-learn-about-windows-hello-and-set-it-up

#### learn.microsoft.com

- Windows Hello 生体認証の要件\
  https://learn.microsoft.com/windows-hardware/design/device-experiences/windows-hello-biometric-requirements
- Windows Hello 顔認証\
  https://learn.microsoft.com/windows-hardware/design/device-experiences/windows-hello-face-authentication
- Windows Hello for Business\
  https://learn.microsoft.com/windows/security/identity-protection/hello-for-business/

#### blogs.msdn.microsoft.com（Tsmatz）

- Windows Hello を使った App 開発\
  https://blogs.msdn.microsoft.com/tsmatsuz/2015/07/30/windows-hello-app/

  > Windows の API（UWP の `KeyCredentialManager` API）を使用

- Web Authentication API 紹介 (Windows Hello を使った Edge 開発)\
  https://blogs.msdn.microsoft.com/tsmatsuz/2016/06/08/w3c-web-authentication-api-javascript/

  > Web アプリケーションで実現できる API（[Web Authentication API](MS_WebAuthenticationAPI)）

### Windows Hello対応機器

≒ [FIDO認証器](MS_FIDOAuthenticator)

- PC Watch
  - Windows Helloが生体認証機能つき指輪「Token」に対応\
    http://pc.watch.impress.co.jp/docs/news/1068139.html
  - ドスパラ、Windows Hello対応のUSB指紋リーダー\
    http://pc.watch.impress.co.jp/docs/news/1074025.html

- AKIBA PC Hotline!
  - Windows Hello対応のUSB指紋認証リーダーが上海問屋から\
    http://akiba-pc.watch.impress.co.jp/docs/news/news/1047750.html
  - Windows Hello対応の顔認証カメラが発売、実売5,999円\
    http://akiba-pc.watch.impress.co.jp/docs/news/news/1083709.html

- Windows Hello 対応 セキュリティデバイス\
  BTOパソコンの通販ショップ　マウスコンピューター\
  http://www.mouse-jp.co.jp/abest/windows_hello/

---

Tags: 移行, インフラストラクチャ, Windows, 認証基盤
