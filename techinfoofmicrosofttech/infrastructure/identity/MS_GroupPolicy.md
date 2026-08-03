# グループ・ポリシー

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [ドメイン サービス (AD DS)](MS_ADDS)
  - グループ・ポリシー
  - [ローカル・ポリシー](MS_LocalPolicy)

## 概要

- GPOなどと略記される。
- Active Directory 環境内でのコンピュータ群やリモートユーザ群の\
  集中管理とコンフィギュレーションの機能
- グループ・ポリシーによってできること。
  - デスクトップ環境の一元管理
  - アプリ配布の効率化（セキュリティパッチ）
  - 一貫したセキュリティ・ポリシー
  - .etc
- これにより、ウィルス・アタックによる情報漏えいを未然に回避するなどが可能。
- プロダクトによっては、[ローカル・ポリシー](MS_LocalPolicy)もサポートする。

※ 厳密には、GPO（グループ ポリシー オブジェクト）が設定の実体で、\
それをサイト／ドメイン／OU に**リンク**して適用する、という二段構えになっている。

### 作成

[グループ・ポリシー定義](#グループポリシー定義方法)

### 適用

[リンクさせてフィルタを設定](#ディレクトリのノードにgpoをリンク)

### 運用

グループポリシーのクライアントは「プル型」モデルで運用する。\
（90分から120分のランダムな間隔、ただし変更可能）

※ ドメイン コントローラだけは 5 分間隔。\
また、ログオン／起動時にも適用される。

## GPOの作成

### OU階層の設計ガイドライン

#### 管理構造の実現

- 管理方針、ビジネス構造に合わせる。
- 組織構造に合わせた階層で設計しない。\
  （組織構造はビジネス構造に関係なく頻繁に変わるため）

#### OU構造の例

- 第一階層 … 地理的要素
- 第二階層以下 … ビジネス役割
  - 役割の例
    - ユーザ：管理職、一般職、技術職、ITスタッフ .etc
    - コンピュータ：ファイル、プリントサーバ、Webサーバ、Exchangeサーバ、デスクトップ、ノート
    - ドメイン・コントローラ：Domain Controllers OU の子

### GPOを適用するOU階層の例

#### 役割

- 一般PC、ユーザ
- キオスク用PC、ユーザ
- 特定アプリケーション用PC、ユーザ
- 複数ユーザ共有用PC、ユーザ
- モバイル用PC、ユーザ

#### Common Scenarios

```
├[Computers]
│├[Highly Managed]
││├[AppStation]
││├[Kiosk]
││├[Multi-User]
││└[TaskStation]
│└[Lightly Managed]
│ └[Mobile]
│
└[Users]
 ├[Highly Managed]
 │├[AppStation]
 │├[Kiosk]
 │├[Multi-User]
 │└[TaskStation]
 └[Lightly Managed]
  └[Mobile]
```

### グループ・ポリシー定義方法

- GPOを作成する。\
  グループポリシー管理コンソール（GPMC）
- GPOを編集する。\
  グループポリシー・オブジェクトエディタ（GPEdit）

## GPOの適用

GPOは、ドメイン、サイト、OUにリンクさせて使用する。

### GPOの適用先

ディレクトリなので…。

- ノード
  - サイト
  - ドメイン
  - OU
- リーフ・ノード
  - コンピュータの構成（コンピュータに適用）
  - ユーザの構成（ユーザに適用）

### 適用ルール

#### 適用順

**ローカル → サイト → ドメイン → OU** の順に適用\
（ただし、パスワード・ポリシーはドメイン・レベルで設定）

> **移行メモ**: 原文は「サイト → ドメイン → OU」だったが、
> 適用順の起点は**ローカル グループ ポリシー**（LSDOU の L）。
> 頭文字をとって **LSDOU** と呼ばれる。
>
> なお「パスワード・ポリシーはドメイン・レベル」は原文どおり正しいが、
> Windows Server 2008 以降は **PSO（きめ細かなパスワード ポリシー）** により
> ユーザ／グループ単位で別のパスワード ポリシーを適用できる。

#### 優先順

後勝ち方式。

- 競合する場合は、後から適用される設定が優先される（上書き）。
- 強制を設定していると、上書きされなくなるように制御可能。

※ 「強制（Enforced）」を設定したリンクは後勝ちの例外となり、\
下位でも上書きされない。逆に「継承のブロック」で上位の継承を止められるが、\
「強制」はブロックも貫通する。

### ディレクトリのノードの作成

- サイト、ドメイン
  - Active Directory ユーザーとコンピューター（DSA）
- OU
  - Active Directory ユーザーとコンピューター（DSA）
  - グループポリシー管理コンソール（GPMC）

> **移行メモ**: サイトの作成に使うのは「Active Directory ユーザーとコンピューター」ではなく
> **「Active Directory サイトとサービス」**（dssite.msc）。
> ドメインの作成は昇格（dcpromo / `Install-ADDSDomain`）で行う。
> 原文の記述はいずれも OU の作成手順に引きずられたものと解される。

### 対象が含まれるか確認する

「Active Directory ユーザーとコンピューター」を使用して確認する。

- サイト、ドメイン … サイトや、ドメイン全体のコンピュータ、ユーザに適用される。
- OU … OUに含まれるコンピュータ、ユーザに適用される。

### ディレクトリのノードにGPOをリンク

GPOをリンクする（グループポリシー管理コンソール（GPMC））。

#### リンク

GPOをOUにD&Dすればイイ。

#### セキュリティ・フィルタ

セキュリティ・フィルタ設定を行う。

- アカウントを追加
  - コンピューターなら Domain Computers を追加
  - ユーザなら Authenticated Users を追加
- 権限を追加する。
  - 読み取り　許可
  - グループポリシーの適用　許可

> **補足**: MS16-072（2016年6月）以降、
> ユーザ ポリシーの読み取りも**コンピュータのコンテキスト**で行われるようになった。
> このため、セキュリティ フィルタから Authenticated Users を外して
> 特定ユーザ グループだけにした GPO は適用されなくなる。
> 少なくとも Authenticated Users または Domain Computers に
> **「読み取り」だけ**は残す必要がある。

### GPOの設定を反映して確認

#### プル

クライアントからプルする。

```
gpupdate /force
```

#### 確認

- サーバーの設定値を確認する。\
  グループポリシー管理コンソール（GPMC）を使用する。
- クライアント毎の適用結果を確認する。

```
gpresult /v                    ユーザのGPO
gpresult /v /scope computer    コンピュータのGPO
gpresult /h report.html        HTML レポートを出力（Vista 以降）
```

## 管理テンプレート

### ソフトウェア毎

管理テンプレートはアプリケーション・ベンダーからも提供されており、\
「テンプレートファイル」（拡張子 .admx ファイルとその関連ファイル / フォルダ群）を\
DCの「PolicyDefinitions」フォルダに配置することで、GPOの設定項目を拡張できる。

- Internet Explorer
  - [管理用テンプレートと Internet Explorer 11](https://learn.microsoft.com/ja-jp/internet-explorer/ie11-deploy-guide/administrative-templates-and-ie11)
- Office
  - [Administrative Template files (ADMX/ADML) and Office Customization Tool](https://www.microsoft.com/en-us/download/details.aspx?id=49030)
- Google Chrome
  - [Chrome Enterprise policy templates](https://chromeenterprise.google/browser/download/)
- Adobe Reader
- その他\
  「SoftwareName Administrative Template」でググるとイイ。

> **補足（最新化）**: Internet Explorer 11 デスクトップ アプリは 2022年に提供終了し、
> Microsoft Edge の IE モードに置き換えられている（Edge 用の ADMX を使う）。

### 管理

管理テンプレートの管理

- [Windows でグループ ポリシー管理用テンプレート用のセントラル ストアを作成および管理する方法](https://learn.microsoft.com/ja-jp/troubleshoot/windows-client/group-policy/create-and-manage-central-store)

※ セントラル ストア（`\\<domain>\SYSVOL\<domain>\Policies\PolicyDefinitions`）に\
ADMX を置くと、管理端末ごとにコピーする必要がなくなる。

### 参考

- [基礎から分かるグループポリシー再入門（19） - ＠IT](https://atmarkit.itmedia.co.jp/ait/articles/1605/12/news025.html)

## 参考

- [グループポリシー - Wikipedia](https://ja.wikipedia.org/wiki/グループポリシー)
- [＠IT > システム設定とシステム・ポリシー](https://atmarkit.itmedia.co.jp/fwin2k/tutor/gpolicy01/gpolicy01_01.html)

### 関連

- [ローカル・ポリシー](MS_LocalPolicy)
- [グループポリシー設定リスト](MS_GroupPolicySettingsList)

### 応用

- GPOによるプログラムの配付（プログラムの配付技術: `MS_SoftwareDeploymentTechnology.md`）
- 更新プログラムの配信の最適化の構成
  - [Windows 更新プログラムの配信の最適化の構成](https://learn.microsoft.com/ja-jp/windows/deployment/do/waas-delivery-optimization)

> **補足（最新化）**: クラウド管理端末では、GPO ではなく
> **Microsoft Intune の構成プロファイル / 設定カタログ**（ADMX 取り込み）で
> 同等の設定を配布するのが標準になりつつある。

---

Tags: セキュリティ, Active Directory
