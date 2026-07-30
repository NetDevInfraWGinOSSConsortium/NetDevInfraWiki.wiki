# Access、Access VBA

- [戻る](MS_FrontPage) > [事務とかOfficeとかのトピック](OfficeAndClericalTopics) > [Microsoft Office](MicrosoftOffice)
  - Office 365（`Office365.md`）
  - [Excel、Excel VBA](ExcelAndExcelVBA)
  - Access、Access VBA

※ 元 Wiki の「戻る」は `Microsoft Office` と `VBA`（Visual Basic for Applications (VBA): `VBA.md`）。

## 概要

Access系のトピック纏め。

## 詳細

### 特徴

本格的なことも出来る。

- 過去にJava見積もり2.0MステップのAccessの[.NET移行](#accessバージョンアップ)をやったことある。
- （EUCで結果的に育ったケースを除いて）そう言うシステムをAccessで組むのは少々アレ。

#### EUCツール

- RDBMSを知らなくても、効率的に開発を進められるGUI開発環境。
  - VB6的なフォーム開発が必要なので、FileMakerより難易度が高い。
  - 本格的なことをやり始めると、難しい。潔く、[.NET開発](DotNetDevelopment)した方がイイ。
- ...なぜなら、
  - 競争が熾烈なオフィススイート製品ゆえ\
    下位互換打ち切りを含めた頻繁なプログラムの更新があるので
    - ADPのdiscon（Accessバージョンアップ: `AccessUpgrade.md`）
    - Access Servicesのdiscon
  - そして、VBAと異なりAccessの情報は、Web上に少ない。

#### その他、小規模向けの特徴

- もともとスタンドアロンで使われることを想定されている製品
  - クエリ、フォーム、及びレポートはデータベースの中に格納
  - アプリケーションをデータとプログラムに分割することはできる。
- ただし、データアクセスがネットワーク経由の場合には力不足
  - WebDBとしての利用を想定した設計がされていない。
  - 一応、ODBC経由でのバックエンド・データベースをホストできる。
- データベースが損傷を受ける可能性がある。
  - RDBMSの運用系機能がない（バックアップ・リストア: `SQLServerBackup.md`）。
  - 複数ユーザから使用されると損傷を受ける可能性が高まる。

### 機能

#### RDBMS

テーブル定義やクエリ・ビルダなどのツールがある。

- テーブル
- リレーションシップ (関連)
- クエリ

#### 開発

[VBA](#visual-basic-for-applications-vba)を使用する。

- GUI
  - フォーム
  - レポート
  - ページ (HTML)
- 処理
  - マクロ
  - モジュール（VBA）

※ 「ページ（データ アクセス ページ）」は Access 2010 で廃止済み。

### データアクセス

#### Engine

- Jet Database Engine
- 2007以降はAccess Connectivity Engine

#### API

VBAからのデータアクセス

- Data Access Objects (DAO)
- ActiveX Data Objects (ADO)

### *.accde ファイルと *.accdb ファイル

Accessの機能で `*.accdb` ファイルを `*.accde` ファイルに変換できる。

#### *.accdb

- Access 2007以降のAccessのデスクトップ データベース・ファイルに付く拡張子
- 内部で使うときは「.accdb」のまま配布するなど。

#### *.accde

- `.accde` ファイルとしてデータベースを保存すると、
  - 内部で以下のような処理が行われ、
    - すべてのVBAコードモジュールがコンパイルされ、
    - 編集可能なすべてのソースコードが削除され、
    - コピー先のデータベースが圧縮される。
  - 下記のような差異が生まれる。
    - VBAコードの機能を保持するが、コードを表示または編集できなくなる。
    - デスクトップ データベースは引き続き通常どおり機能する。
- 外部に配るときは「.accde」に変換するなど。

#### 参考

- [VBA コードをユーザーに表示しない - Access](https://support.microsoft.com/ja-jp/office/ce6ab610-af07-4008-91e0-1ef1b796ff18)
- [.accde ファイルの制限について - マイクロソフト コミュニティ](https://answers.microsoft.com/ja-jp/office/forum/office_365solo-access/accde/551c645e-bf11-40ba-a13a-cc2401cffe60)

## Access データ プロジェクト（ADP）

SQL Serverに直接接続して使用する機能。

- ADPは **既にdiscon** になっているので移行（Accessバージョンアップ: `AccessUpgrade.md`）が必要。
- 本項は、この移行手順を理解するために作製した項で、新規作成のタメではないので注意。

※ ADP は Access 2013 で新規作成・設計がサポート外となり、Access 2016 で完全に削除された。

### ADPへの移行

先ず、ADPは、「[アップサイジング・ウィザード](#アップサイジングウィザード)」によって、\
Accessのスタンドアロン（`*.accdb` 形式）からADP（`*.adp` ファイル）へ移行されている。

### アップサイジング・ウィザード

Accessのスタンドアロン（`*.accdb` 形式）からADP（`*.adp` ファイル）への移行を行うツール。

#### 前提

Accessのスタンドアロンのデータベースファイル（`*.accdb` 形式）が作られている前提

#### 変換

対話式でいろいろな設定していくことでADPへの移行が可能。

- 必要なオブジェクトをAccessからSQL Server側に転送
- オブジェクトをSQL Server側に転送した後の変換処理
  - 変更なし\
    テーブルをSQL Server上に移行するが、Access自体には変更を加えない。\
    結果的にSQL Server上にテーブルやその属性が生成されるだけになる。
  - SQL Serverのテーブルを既存のアプリケーションにリンクさせる\
    テーブルをSQL Server上に移行したあと、ODBC経由のリンクテーブルとしてAccess上に設定する。\
    これにより、従来のローカルテーブルに代わって、SQL Server上のテーブルのデータを扱えるようになる。
  - 新しいAccessクライアント/サーバーアプリケーションを作成する\
    ADP化して、直接的にSQL Serverデータベースを扱えるようにする。

> **補足（最新化）**: アップサイジング ウィザードも Access 2013 以降は非搭載。
> 現行で Access → SQL Server の移行を行う場合は、
> **SSMA for Access（SQL Server Migration Assistant）** を使うのが標準。

#### 参考

- [アップサイジング ウィザードを使用して Access データを SQL Server データベースに移動する - Access](https://support.microsoft.com/ja-jp/office/5d74c0df-c8cd-4867-8d07-e6e759d72924)
- [T'sWare Access Study ～Vol.18 Accessアップサイジング実例～](http://tsware.jp/study/)

  > ADP（Accessプロジェクト）形式への変更
  1. [本シリーズの概要](http://tsware.jp/study/vol18/upsize_01.htm)
  2. [アップサイジングウィザードの実行](http://tsware.jp/study/vol18/upsize_02.htm)
  3. [ビューとテーブル値関数の統合](http://tsware.jp/study/vol18/upsize_03.htm)
  4. [アクションクエリのストアドプロシージャ化](http://tsware.jp/study/vol18/upsize_04.htm)
  5. [VBAプログラムのDAOからADOへの変更](http://tsware.jp/study/vol18/upsize_05.htm)
  6. [フォーム/レポートの動作テスト（１）](http://tsware.jp/study/vol18/upsize_06.htm)
  7. [フォーム/レポートの動作テスト（２）](http://tsware.jp/study/vol18/upsize_07.htm)
  8. [複数ユーザー利用を考慮したシステム変更](http://tsware.jp/study/vol18/upsize_08.htm)

## SharePoint Access Service

AccessをWeb化する機能。

- Access Serviceは **既にdiscon** になっているので移行が必要。
- 本項は、この移行手順を理解するために作製した項で、新規作成のタメではないので注意。

※ Access Services は SharePoint Online で 2018年（Access Services 2010）/
2021年（Access Services 2013）に、SharePoint Server でも順次終了している。

### Access Serviceへの移行

- [以下](#アップロード)で、`*.accdb` をアップロードする。
- フォームのサポートはある模様だが、`*.accdb` 内のフォームが移行可能かは不明。

### アップロード

- [Webデータベースの作成（機能廃止） | Access 2010 | 初心者のためのOffice講座](https://hamachan.info/win7/access/web.html)

## 参考

- [Microsoft Access - Wikipedia](https://ja.wikipedia.org/wiki/Microsoft_Access)

### Visual Basic for Applications (VBA)

（`VBA.md`）

### Accessバージョンアップ

（`AccessUpgrade.md`）

### Microsoft

- Access デスクトップ データベース リファレンス > 概念 > 変換
  - Access における変更点
  - Access のテーブル、フォーム、およびレポートの変換
  - DAO コードを ADO に変換する
- Microsoft Office 2000/Visual Basic プログラマーズ ガイド
  - ADO または DAO を選択して Access データベースを使用する
  - リンクされたテーブルを作成する

### マイクロソフトアクセス活用法

#### 教材

- [「アクセス(Access)を無料のSQL Server 2016 Expressへ移行してみよう」](https://www.sk-access.com/sqlserver/sql_server1.html)

#### メルマガ

- [アップサイジング](https://www.sk-access.com/mailmaga/vol008.html) / [アップサイジングセミナー](https://www.sk-access.com/mailmaga/vol020.html)
- [アクセス(Access)をSQL Server Expressへ移行してみよう](https://www.sk-access.com/mailmaga/vol148.html)
- [Access2013とAccess2010の比較](https://www.sk-access.com/mailmaga/vol190.html)
- [SQL Serverとアップサイジング](https://www.sk-access.com/mailmaga/vol196.html)
- [AccessからSQL Serverに移行した時の処理スピード](https://www.sk-access.com/mailmaga/vol204.html)
- [アップサイジング](https://www.sk-access.com/mailmaga/vol232.html)
- [Access ADP](https://www.sk-access.com/mailmaga/vol255.html)
- [SQL Server Migration Assistant for Access](https://www.sk-access.com/mailmaga/vol269.html)
- [AccessからSQL Server 2016へのテーブルの移動の注意点](https://www.sk-access.com/mailmaga/vol276.html)
- [AccessからSQL Serverへの移行の手順](https://www.sk-access.com/mailmaga/vol279.html)
- [AccessからSQL Serverへのリレーションシップの移行](https://www.sk-access.com/mailmaga/vol280.html)
- [Access ADPのプログラムをどうするか](https://www.sk-access.com/mailmaga/vol287.html)

---

Tags: Microsoft Office, Access, Visual Basic, EUC
