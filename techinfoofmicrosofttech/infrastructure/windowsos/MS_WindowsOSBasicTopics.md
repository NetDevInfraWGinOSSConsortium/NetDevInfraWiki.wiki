# Windows OSの基礎的トピック

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows)
  - [Windows OSの設計思想](MS_WindowsOSDesignPhilosophy)
  - Windows OSの基礎的トピック
  - [Windows OSの機能と役割](MS_WindowsOSFeaturesAndRoles)
  - [Windowsの系統とバージョン](MS_WindowsLineageAndVersions)

## 概要

Windows OSの基礎的トピックを纏めていますが、\
ホントに詳しく知りたい場合、先ずは、\
Advanced Windowsでも読んだ方が良いと思います。

※ 『Advanced Windows』（Jeffrey Richter）は絶版。
後継は『Windows via C/C++』（改訂第5版）、内部構造は『Windows Internals』が定番。

## 基礎

### [ライセンス](MS_WindowsLicense)

### システム

- [カーネルモード・ユーザモード](MS_KernelModeUserMode)
- [メモリ管理](MS_MemoryManagement)
- [ファイルシステム](MS_FileSystem)
- [ウィンドウ・システム](MS_WindowSystem)

#### [マルチタスク](MS_Multitasking)

- [プリエンプティブ・マルチタスク](MS_PreemptiveMultitasking)
- [ノンプリエンプティブ・マルチタスク](MS_NonPreemptiveMultitasking)

#### マルチ セッション

- リモートデスクトップサービス（旧ターミナルサービス）（`MS_RemoteDesktopServices.md`）
- [セッション](MS_LogonSession) ---> [ウィンドウステーション](MS_WindowStation) ---> [デスクトップ](MS_Desktop)

#### サービス

- [SCM](MS_SCM)
- サービス・タスク系のいろいろ（`MS_ServiceAndTaskTopics.md`）

### セキュリティ

- [ACL・ACE](MS_ACLandACE)
- [アカウント](MS_Account)
- [ローカル・ポリシー](MS_LocalPolicy)
- [UAC](MS_UAC)

## 構築

- [シェル](MS_Shell)
- [Sysprep](MS_Sysprep), [SID](MS_SID)
- [環境変数の設定方法](MS_EnvironmentVariables)
- [プロキシの設定方法](MS_ProxySettings)
- Windows 10のパッケージ・マネージャ（`MS_WindowsPackageManager.md`）

## 運用

- WSUS（`MS_WSUS.md`）
- System Center（`MS_SystemCenter.md`）

### ログ収集いろいろ

[ログ収集いろいろ](MS_LogCollection)

- [イベント・ログ](MS_EventLog)
- パフォーマンス [カウンタ](MS_PerformanceCounters)

### コンフィグ

- Windowsの帯域制御（`MS_WindowsBandwidthControl.md`）
- [資格情報マネージャー](MS_CredentialManager)

### 障害対応

- [STOPエラー](MS_StopError)
- セーフモードで起動（`MS_SafeMode.md`）

## 開発

### コンテキスト

- [実行コンテキスト](MS_ExecutionContext)
- [カーネルモード・ユーザモード](MS_KernelModeUserMode)
- 64bit対応（`MS_Support64bit.md`） > [WOW64](MS_WOW64)

### コンポーネント技術

（`MS_ComponentTechnology.md`）

#### DLL

（`MS_DLL.md`）

- DLL/COMユーザ（`MS_DLLandCOMUser.md`）
- DLL作成手順（`MS_DLLCreation.md`）

#### COM

- 通信
  - マーシャリング（`MS_Marshaling.md`）
  - [RPC](MS_RPC)
- STA/MTA
  - MTA（`MS_MTA.md`）
  - STA（`MS_STA.md`）

### [ウィンドウ・システム](MS_WindowSystem)

#### GDI

（`MS_GDI.md`）

#### ウィンドウ メッセージ

（`MS_WindowMessage.md`）

- SendMessage（`MS_SendMessage.md`）
- PostMessage（`MS_PostMessage.md`）

#### その他

- Windowを前面に出す（`MS_BringWindowToFront.md`）
- [UIオートメーション](MS_UIAutomation)

### その他

#### Windowsのパス制限

- 256 文字のパス制限がある。
- Windows 10 で解除可能。
- 最長で32767文字も使用可能。
- 参考
  - [パスの最大長の制限 - Win32 apps | Microsoft Learn](https://learn.microsoft.com/ja-jp/windows/win32/fileio/maximum-file-path-limitation)

> **移行メモ（正誤）**: 従来の制限は正確には `MAX_PATH` = **260 文字**
> （ドライブ文字 + `:\` + 256 文字 + NUL 終端）。
> Windows 10 1607 以降でグループ ポリシーまたはレジストリ
> （`LongPathsEnabled`）により長いパスを有効化でき、
> 上限は約 32,767 文字になる（アプリ側のマニフェスト対応も必要）。

#### Windowsの外字

（`MS_WindowsGaiji.md`）

#### [Windows上で動くLinux](MS_LinuxOnWindows)

- Linuxサブシステム（`MS_LinuxSubsystem.md`）
- コンテナ技術（`MS_ContainerTechnology.md`）

## 参考

- [Linux OSの基礎的トピック - 開発基盤部会 Wiki](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Linux%20OS%E3%81%AE%E5%9F%BA%E7%A4%8E%E7%9A%84%E3%83%88%E3%83%94%E3%83%83%E3%82%AF)

---

Tags: Windows, プログラミング
