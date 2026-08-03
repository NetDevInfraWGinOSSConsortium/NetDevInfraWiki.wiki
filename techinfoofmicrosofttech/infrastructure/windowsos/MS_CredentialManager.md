# 資格情報マネージャー

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)
  - 資格情報マネージャー

## 概要

[Web 資格情報] または [Windows 資格情報] がある。

| 種別 | 用途 |
| --- | --- |
| Web 資格情報 | Edge / IE などブラウザや一部アプリが保存した Web サイトの資格情報 |
| Windows 資格情報 | ファイル共有（SMB）、リモート デスクトップ、Git などが使う汎用資格情報 |

※ 実体は **Credential Manager（資格情報マネージャー）** で、\
資格情報は DPAPI によりユーザ プロファイル配下（`%APPDATA%\Microsoft\Credentials` 等）に\
暗号化して保存される。ユーザ アカウントに紐づくため、他ユーザからは復号できない。

## 操作

### GUIからのアクセス

- GUIから起動する\
  コントロールパネル → 資格情報マネージャー
- CUIから起動する

```
>control.exe /name Microsoft.CredentialManager
```

### CUIからのアクセス

`cmdkey` コマンドが利用できる。

```
cmdkey /list                                   一覧表示
cmdkey /add:target /user:ユーザ /pass:パスワード  追加
cmdkey /delete:target                          削除
```

※ `cmdkey` が扱えるのは **Windows 資格情報**（汎用／ドメイン）で、\
Web 資格情報は対象外（GUI または API から扱う）。

### プログラムからのアクセス

Win32 の Credential Management API（`CredRead` / `CredWrite` / `CredDelete`、`advapi32.dll`）を\
P/Invoke するのが基本。

- 参考
  - [Credentials Management - Microsoft Learn](https://learn.microsoft.com/ja-jp/windows/win32/secauthn/credentials-management)
  - [【C#】Windows資格情報を操作する - Tumbling Dice](https://outofmem.hatenablog.com/entry/2014/07/03/065349)
  - [How to store and retrieve credentials on Windows using C# - Stack Overflow](https://stackoverflow.com/questions/32548714/how-to-store-and-retrieve-credentials-on-windows-using-c-sharp)

> **補足**: 開発の文脈では、Git for Windows の
> **Git Credential Manager** がこの仕組みに資格情報を保存する。
> `cmdkey /list` に `git:https://github.com` のようなエントリが出るのはそのため。
> 認証がうまくいかなくなったときは、該当エントリの削除が有効な切り分けになる。

## 参考

- [資格情報マネージャーにアクセスする - Microsoft サポート](https://support.microsoft.com/ja-jp/windows/1b5c916a-6a16-889f-8581-fc16e8165ac0)

---

Tags: Windows
