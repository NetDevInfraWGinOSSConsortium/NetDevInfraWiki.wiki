# Windows OSの設計思想

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows)
  - Windows OSの設計思想
  - [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)
  - [Windows OSの機能と役割](MS_WindowsOSFeaturesAndRoles)
  - [Windowsの系統とバージョン](MS_WindowsLineageAndVersions)

## 概要

- Windows OSの設計思想
- [Linuxと対比](#開発基盤部会-wiki)してみると面白いかも。

### GUIのクライアントOS

Windows OSのオペレーションはGUI中心であり、

- 初心者に対してフレンドリであり、
- 且つアドホックな操作に強い

と言う特性があります。

#### クライアントOS -> GUI

これは、Windows OSが元々クライアントOSとして設計されたためと考えます。

- この設計指針によって、WindowsはクライアントOSのトップシェアを獲得した。
- 故にWindows OSは、ワークステーションには向いてない（そもそもそう作られてない）（リモートデスクトップサービス（旧ターミナルサービス）: [リモートデスクトップサービス（旧ターミナルサービス）](MS_RemoteDesktopServices)）

#### サーバーOS -> CUI

逆にインタラクティブ・シェル、シェル・スクリプト的な役割を担う [CMD](MS_CMD)、[BAT](MS_BAT)の機能は弱く、

- [UNIXライクなパス操作をwindowsのcmd.exeのバッチファイルのみで実現](http://pgkiss.web.fc2.com/windows/batch-file.html)

後年、WSH（[VBScript](MS_VBS)、JScript）や [PowerShell](MS_PowerShell)、WSL（Windows Subsystem for Linux: [Windows Subsystem for Linux](MS_WSL)）、Windows [Terminal](MS_WindowsTerminal)が実装されました。

### PCサーバの普及

しかし、時代は流れ、Windows、Linux等の\
PCサーバが企業の基幹システムに食い込むようになってきました。

- Linuxは、元々企業の基幹システムで利用されていたUNIX系OS\
  （UNIXの仕様に似ている、UNIX参考にして作られた）であるため、\
  PCサーバだからと言ってインフラSEに対する大きな影響はありませんでしたが、
- Windowsは、元々クライアントOSとして設計されており、使い勝手が異なるようで、\
  Linuxをメインに扱うインフラSEやプログラマからは評判が悪いように思います。

## 各種 違い

### 機能の違い

#### Windows

エンドユーザ向け。

- オールインワンで高機能
- クライアントOS自体でサーバOSまでサポート。

#### Linux

プロ仕様。

- POSIXは、カーネルに対するC言語用のインターフェイスという感じで低レイヤ
- Linux上での開発は、必要な開発用のライブラリを自分で探してもってくる文化。

### 認証系の違い

#### Active Directory

[Active Directory](MS_ActiveDirectory)と密に連携している点が大きく異なると思います。

- [ドメイン サービス (AD DS)](MS_ADDS)
  - [ケルベロス認証](MS_KerberosAuthentication)
  - , etc.
- ADFS（[フェデレーション サービス (AD FS)](MS_ADFS)）[を使用したクレームベース認証](MS_ClaimsBasedAuthentication)

#### アカウント

上記に関連して、[アカウント](MS_Account)系が違います。

- ベース クライアント セキュリティ [モデル](MS_BaseClientSecurityModel)
- [SPN](MS_SPN)、[gMSA](MS_gMSA)

### 設定方法の違い

GUI経由の設定により、設定値が何処に反映されるかもわからないため、\
システム設定の自動化、差分確認、システムの複製、バックアップ・リストア\
などがUNIX/Linux系のOSと比べ、対応し難いと言う点が上げられます。

- UNIX/Linux系OSでのOS、サービス、アプリケーションの設定は\
  `/etc`、`/home/user/` 以下のファイルに保存され、設定の仕様も、manページに記載されている。
- これに対し、Windows OSでのOS、サービス、アプリケーションの設定は\
  基本的にレジストリに保存されるが、設定はレジストリだけとは限らないこと、\
  設定仕様のマニュアル化、レジストリ直接編集がサポートされていないケースがある。

このため、Microsoftも、

- コンソール・アプリケーション
- [WMI](MS_WMI)
- [PowerShell](MS_PowerShell)

の等のCUIを用意（整備）し続けていますが、

- 用意されていないものがあったり、
- CUIを探すのに苦労するものがあったり、

...などが、一部あるようです。

なお、Windows OSは、OSバージョンアップに伴い、\
設定仕様（保存先）も変更されることが多いですが、\
CUIのインターフェイス変更は比較的少なく安定しているようです。

> **補足（最新化）**: 現在は、Windows 側でも構成管理を宣言的に扱う仕組みが整備されている。
> - **PowerShell DSC** / **Microsoft Intune の構成プロファイル**
> - **Windows Admin Center**（GUI 操作を PowerShell に落とし込める）
> - コンテナ（Windows コンテナ）による「設定ごと持ち運ぶ」アプローチ
>
> それでもレジストリ中心という構造自体は変わっていないため、本ページの指摘は概ね有効。

### 自動パラメタ

（Windows 自動パラメタとチューニング: `MS_WindowsAutoTuning.md`）

## 設定方法の違いの影響

設定方法の違いによって、

- システム設定の自動化
- システム設定の差分確認
- システムの複製
- システムのバックアップ・リストア

に違いが生まれます。

### システム設定

- 自動化
- 差分確認

共に、CUIを使用して設定値を設定・取得する必要があります。

#### 自動化

レジストリ直接編集がサポートされていないケースがある。

#### 差分確認

過去にレジストリ・ダンプによる設定の差分確認も試みてみましたが、\
半年運用したら、レジストリDUMPのDIFFは8割程度が異なる結果となりました。

レジストリには、自動パラメタなどの情報も格納されるため、\
レジストリキーで範囲を絞らないDUMP＆DIFFによる差分確認は困難です。

### システムの複製

- Windowsでは [Sysprep](MS_Sysprep) が必要です。
- Linuxではマニュアル操作になります。

#### 参考

- [Sysprep - Wikipedia](https://ja.wikipedia.org/wiki/Sysprep)
  - コンピュータ名の再生成
  - 一意なSIDの再生成
  - カスタムドライバキャッシュデータベースの生成
  - mini-setup または OOBE (Out of Box Experience)の再実行
- [蒼の王座 » AzureのVirtual MachineでLinuxの調査と検証メモ](http://sqlazure.jp/b/windows-azure/1225/)

  > Linuxのイメージを作成するには、Windowsの Sysprep 的な処理を実行する必要があります。\
  > Linuxでは、Windows Azure Linux Agentが、その機能を提供しています。

### システムのバックアップ・リストア

レジストリ、その他のストレージに保存される設定がマニュアルに記載されていないため、\
`/etc`、`/home/user/` 以下のバックアップ・リストアで済むUNIX/Linux系OSと大きく異なります。

ただし、アプリケーションによっては、`/etc`、`/home/user/` 以下以外の\
バックアップ・リストアが必要になるケースもあると考えられるので、\
その辺りは、バックアップ対象アプリケーションの仕組みを理解した上で\
バックアップ・リストア設計を行う必要があるということに大きな違いは無いと考えます。

#### 例

- [IIS](MS_IIS)で言えば、メタベース
  - MetaBase.xml
  - IIS7からapplicationHost.configに変更
- [SQL Server](MS_SQLServer)で言えば、システム・データベース
  - master データベース
  - msdb データベース
  - model データベース
  - Resource データベース
  - tempdb データベース
- [Active Directory](MS_ActiveDirectory)で言えば
  - NTDS
  - SYSVOL
- .NETで言えば、`*.config` ファイル（.NET config: [.NET config](MS_DotNetConfig)）
  - Machine.config
  - Web.config
  - `*.exe.config`（app.config）

#### 参考

- [Windows から Linux へのロードマップ 第 8 回 バックアップと復元 - IBM developerWorks](http://www.ibm.com/developerworks/jp/linux/library/l-roadmap8/)

  > Linux はファイルベースのシステムなので、バックアップしたり復元したりするのに非常に有利です。
  > Windows システムではレジストリが非常にシステム依存になっているので、
  > 設定やソフトウェアのインストールは単純にシステム上にファイルを落とせば良いというものではありません。
  > （後略）

### サポートの考え方

- Windows OSは、[Level 200](#参考-1) の利用者をターゲットにOSをコモディティ化しているため、\
  日式メーカ企業の様な、ミッション・クリティカルなシステムに対象を絞った\
  ニッチなサポートがあれば利用可能と思われる範囲内の利用方法であっても、\
  （サポートポリシーに反するため）Microsoftからはサポートを得られないケースがあります。
- 平たく言って、

  > Microsoftのサポートポリシーに反する使い方はサポートされない。
  >
  > と言うことになります。

#### 例

- レジストリの直接編集
  - [Windows レジストリの変更方法（KB136393）](https://support.microsoft.com/ja-jp/topic/kb136393)
- NAT 経由での Active Directory の使用。
  - NAT 経由での Active Directory のサポート範囲について（KB978772）
- SID が重複した状態での使用。
  - [Windows マシン SID の重複神話](https://learn.microsoft.com/ja-jp/archive/blogs/markrussinovich/the-machine-sid-duplication-myth)
- .etc

#### 参考

- Microsoft Tech·Ed Japan 2010 - 見どころとセッション レベル
  - Level 200\
    受講いただいた方がテーマの製品やテクノロジの全貌、\
    備わった機能を把握し、提案ができるようになることを目指したレベル
  - Level 400\
    受講いただいた方がプロジェクト リーダーやテクニカル リードとしてテーマの製品やテクノロジの\
    活用の勘所をプロジェクト メンバーや部下、外部発注先に指導できることを目指したレベル
- [Sysprep](MS_Sysprep) のサポート

  > 特定のサーバーの役割が構成された Windows Server 2008 R2 インストールに対し、\
  > `/generalize` オプションを使用して sysprep コマンドを実行すると、\
  > イメージングおよび展開の後にそれらのサーバの役割が機能しなくなる可能性が\
  > あります（`/generalize` オプションにより、SID重複解消とドライバ削除が可能）。

> **移行メモ（誤記）**: 原文の「SDI重複解消」は「**SID** 重複解消」の誤記と解して整えた。

## 参考

### ＠IT

- [「Linuxの真実、Windowsの真実」は虚実。 － ＠ITクラブ Cafe](http://www.atmarkit.co.jp/bbs/phpBB/viewtopic.php?topic=15835&forum=3)
- Linuxの真実、Windowsの真実（全11回）
  - イントロダクション：LinuxとWindows。その本当のコストとリスクを評価するために
  - 第1回：ファイル／プリント・サーバの基本機能比較
  - 第2回：ネットワーク管理に不可欠なディレクトリ・サービス
  - 第3回：Linuxファイル・サーバの本当のTCO
  - 第4回：LinuxはWindowsより安全か？
  - 第5回：Office互換ソフトの実力とリスク
  - 第6回：Webサーバ・プラットフォームとしてのLinuxとWindows
  - 第7回：WebホスティングはUNIX／Linuxの独壇場か？
  - 第8回：Linux＋フリーJavaは安いのか？
  - 第9回：可用性、スケーラビリティを備えたシステム開発
  - 第10・11回：座談会：SIerから見たLinuxとWindows（前後編）

### Wikipedia

- [UNIX](https://ja.wikipedia.org/wiki/UNIX) / [Linux](https://ja.wikipedia.org/wiki/Linux)
- [POSIX](https://ja.wikipedia.org/wiki/POSIX) / [Single UNIX Specification](https://ja.wikipedia.org/wiki/Single_UNIX_Specification) / [Linux Standard Base](https://ja.wikipedia.org/wiki/Linux_Standard_Base)

### 開発基盤部会 Wiki

- [Linux OSの設計思想](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Linux%20OS%E3%81%AE%E8%A8%AD%E8%A8%88%E6%80%9D%E6%83%B3)
- [WindowsユーザがLinuxに乗り換える際に、知っておくとイイ情報集。](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Windows%E3%83%A6%E3%83%BC%E3%82%B6%E3%81%8CLinux%E3%81%AB%E4%B9%97%E3%82%8A%E6%8F%9B%E3%81%88%E3%82%8B%E9%9A%9B%E3%81%AB%E3%80%81%E7%9F%A5%E3%81%A3%E3%81%A6%E3%81%8A%E3%81%8F%E3%81%A8%E3%82%A4%E3%82%A4%E6%83%85%E5%A0%B1%E9%9B%86%E3%80%82)

---

Tags: Windows, Linux
