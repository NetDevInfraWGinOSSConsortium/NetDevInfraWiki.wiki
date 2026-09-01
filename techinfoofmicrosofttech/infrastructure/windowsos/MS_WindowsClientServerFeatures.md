# Windowsクライアントのサーバー機能

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows) > [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics) > [Windowsのライセンス](MS_WindowsLicense)
  - Windowsクライアントのサーバー機能
  - [CAL](MS_CAL)
  - [サーバ・ライセンス](MS_ServerLicense)
  - [ライセンス・プログラム](MS_LicensingProgram)

## 概要

Windows クライアントのサーバー機能を使用する場合のライセンス云々の件、

- TCP/IP 的に制限は無さそう。IIS などの一部サーバー機能には制限がある。
- 許可されている Windows サーバー機能以外、一般サーバーとしての利用は一律 NG っぽい。
- と言うのが基本と思われるが、必要に応じてマイクロソフトのライセンス担当者に確認する。

> **補足（技術的制限とライセンス的制限は別）**: この論点が分かりにくいのは、
>
> - **技術的な制限**（[IIS](MS_IIS) の同時接続数、SMB の同時接続 20 台など、\
>   製品として実装されている上限）
> - **ライセンス的な制限**（ライセンス条項が禁じている用途）
>
> の 2 つが別々に存在するためである。\
> 「技術的に動く＝ライセンス上も許される」ではない、というのが\
> 本ページの著者が「一律 NG っぽい」と書いている趣旨で、\
> 最終的にはライセンス条項と担当者への確認が拠り所になる。

> **補足（クライアント OS の代表的な上限）**:
>
> | 機能 | クライアント OS での制限 |
> | --- | --- |
> | ファイル／プリンター共有（SMB） | 同時に接続できるのは 20 デバイスまで |
> | IIS | 同時要求数が制限され、Web サーバーとしての商用利用は不可 |
> | リモート デスクトップ（受け側） | Pro 以上、かつ同時 1 セッション |
> | ドメイン コントローラー | 不可（Server エディションが必要） |
>
> これらの上限を超える用途では Windows Server と\
> [CAL](MS_CAL) が必要になる。

## 参考

### 技術的

- [Windows] ソケット数の上限と TCP ポート番号の範囲について | インフラSEの運用・構築メモ\
  http://rtaki.sakura.ne.jp/infra/?p=2096

- クライアント版Windowsに付属するIISの制限 － ＠IT\
  http://www.atmarkit.co.jp/fwin2k/win2ktips/207rest_iis_pro/rest_iis_pro.html

- Windows のサービス概要およびネットワーク ポート要件\
  https://support.microsoft.com/ja-jp/help/832017/service-overview-and-network-port-requirements-for-windows

### ライセンス的

- 一般向けWindowsはサーバー機能を提供してはダメ？ファイル共有はNG？\
  https://www.haruru29.net/blog/windows-share-files-20-devices/

- Windows TCP接続制限について\
  https://social.msdn.microsoft.com/Forums/ja-JP/f324f6ee-7716-474b-afab-3a0a73b9a881/windows-tcp

- Windows 10 Homeの同時接続数を確認する – ルブリカテックのプレリリースサイト\
  http://lubricatech.rdy.jp/2017-04-03/?p=2025

- ライセンス条項のWindowsの同時接続数の解釈について - マイクロソフト コミュニティ\
  https://answers.microsoft.com/ja-jp/windows/forum/windows_7-gaming/%E3%83%A9%E3%82%A4%E3%82%BB%E3%83%B3%E3%82%B9/317bbecd-d4ad-4e15-ab28-7b57cf3fcf31

### 本 Wiki 内

- [Windowsのライセンス](MS_WindowsLicense)
- [CAL](MS_CAL)
- [サーバ・ライセンス](MS_ServerLicense)
- [IIS](MS_IIS)

---

Tags: Windows, ライセンス
