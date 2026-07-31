# Windows OSの基礎的トピック

- [TOP](MS_FrontPage) > [インフラストラクチャ](Infrastructure) > [Windows](Windows)
  - [Windows OSの設計思想](WindowsOSDesignPhilosophy)
  - Windows OSの基礎的トピック
  - [Windows OSの機能と役割](WindowsOSFeaturesAndRoles)
  - [Windowsの系統とバージョン](WindowsLineageAndVersions)

## 概要

Windows OSの基礎的トピックを纏めていますが、\
ホントに詳しく知りたい場合、先ずは、\
Advanced Windowsでも読んだ方が良いと思います。

※ 『Advanced Windows』（Jeffrey Richter）は絶版。
後継は『Windows via C/C++』（改訂第5版）、内部構造は『Windows Internals』が定番。

## 基礎

### [ライセンス](WindowsLicense)

### システム

- [カーネルモード・ユーザモード](KernelModeUserMode)
- [メモリ管理](MemoryManagement)
- [ファイルシステム](FileSystem)
- [ウィンドウ・システム](WindowSystem)

#### [マルチタスク](Multitasking)

- [プリエンプティブ・マルチタスク](PreemptiveMultitasking)
- [ノンプリエンプティブ・マルチタスク](NonPreemptiveMultitasking)

#### マルチ セッション

- リモートデスクトップサービス（旧ターミナルサービス）（`RemoteDesktopServices.md`）
- [セッション](LogonSession) ---> [ウィンドウステーション](WindowStation) ---> [デスクトップ](Desktop)

#### サービス

- [SCM](SCM)
- サービス・タスク系のいろいろ（`ServiceAndTaskTopics.md`）

### セキュリティ

- [ACL・ACE](ACLandACE)
- [アカウント](Account)
- [ローカル・ポリシー](LocalPolicy)
- [UAC](UAC)

## 構築

- [シェル](Shell)
- [Sysprep](Sysprep), [SID](SID)
- [環境変数の設定方法](MS_EnvironmentVariables)
- [プロキシの設定方法](MS_ProxySettings)
- Windows 10のパッケージ・マネージャ（`WindowsPackageManager.md`）

## 運用

- WSUS（`WSUS.md`）
- System Center（`SystemCenter.md`）

### ログ収集いろいろ

[ログ収集いろいろ](LogCollection)

- [イベント・ログ](EventLog)
- パフォーマンス [カウンタ](PerformanceCounters)

### コンフィグ

- Windowsの帯域制御（`WindowsBandwidthControl.md`）
- [資格情報マネージャー](CredentialManager)

### 障害対応

- [STOPエラー](StopError)
- セーフモードで起動（`SafeMode.md`）

## 開発

### コンテキスト

- [実行コンテキスト](ExecutionContext)
- [カーネルモード・ユーザモード](KernelModeUserMode)
- 64bit対応（`Support64bit.md`） > [WOW64](WOW64)

### コンポーネント技術

（`ComponentTechnology.md`）

#### DLL

（`DLL.md`）

- DLL/COMユーザ（`DLLandCOMUser.md`）
- DLL作成手順（`DLLCreation.md`）

#### COM

- 通信
  - マーシャリング（`Marshaling.md`）
  - [RPC](RPC)
- STA/MTA
  - MTA（`MTA.md`）
  - STA（`STA.md`）

### [ウィンドウ・システム](WindowSystem)

#### GDI

（`GDI.md`）

#### ウィンドウ メッセージ

（`WindowMessage.md`）

- SendMessage（`SendMessage.md`）
- PostMessage（`PostMessage.md`）

#### その他

- Windowを前面に出す（`BringWindowToFront.md`）
- [UIオートメーション](UIAutomation)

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

（`WindowsGaiji.md`）

#### [Windows上で動くLinux](LinuxOnWindows)

- Linuxサブシステム（`LinuxSubsystem.md`）
- コンテナ技術（`ContainerTechnology.md`）

## 参考

- [Linux OSの基礎的トピック - 開発基盤部会 Wiki](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Linux%20OS%E3%81%AE%E5%9F%BA%E7%A4%8E%E7%9A%84%E3%83%88%E3%83%94%E3%83%83%E3%82%AF)

---

Tags: Windows, プログラミング
