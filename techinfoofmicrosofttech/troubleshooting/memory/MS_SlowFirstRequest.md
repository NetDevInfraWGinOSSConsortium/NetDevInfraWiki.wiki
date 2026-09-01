# 初回が遅い！

- [TOP](MS_FrontPage) > [トラブルシュート](MS_Troubleshooting) > [あるある](MS_CommonPitfalls)
  - 初回が遅い！

## 概要

初回が遅くなるケースの

- 事例と
- トラブルシュートの方法

についてまとめています。

## アプリケーションの起動

- [アプリケーションの起動時間](https://learn.microsoft.com/ja-jp/previous-versions/visualstudio/visual-studio-2010/cc656914(v=vs.100))

### CLRの周辺

#### ランタイムのロード

- .NET Framework 自体のロード\
  ファイルシステム・キャッシュ上に乗せるため、\
  スタートアップ・スクリプトで.NETプログラムをキックする。\
  （コールド スタート → ウォーム スタート化）
  - ウォーム スタート\
    ウォーム スタートは、主要なCLRコンポーネント用のページの殆どが、\
    既にメモリに読み込まれているときに発生し、貴重なディスク アクセス時間が節約されます。\
    このため、マネージ アプリケーションを再度実行すると、初回よりも短い時間で起動します。
- マネージ・プロセスのロード\
  DLLのロード、GCスレッドの起動などがあるため。\
  また、WPFの初期化はWindows Formsより遅い。

#### プリ・コンパイル

- IIS（ASP.NET）上のJITコンパイル運用、プリ・コンパイルで高速化可能。
  - [ASP.NET のプリコンパイルの概要](https://learn.microsoft.com/ja-jp/previous-versions/aspnet/bb398860(v=vs.100))
  - [ASP.NET Web サイトのプリコンパイルの概要](https://learn.microsoft.com/ja-jp/previous-versions/aspnet/399f057w(v=vs.100))
  - [Web サイトの内容をプリコンパイルしておく方法](https://learn.microsoft.com/ja-jp/previous-versions/aspnet/cc671425(v=vs.100))

#### JITコンパイルと、NGen

- JITコンパイル運用、NGenによるプリ・コンパイルで高速化可能。
  - [速度: NGen の強力な新機能によるアプリケーションのパフォーマンス向上 - MSDN Magazine, 2005 年 4 月](https://learn.microsoft.com/ja-jp/archive/msdn-magazine/2005/april/ngen-revs-up-your-performance-with-powerful-new-features)
- ngen化したモジュールのインストーラーによる配布について

  > NGENされたファイルを含んでいるのではなく、\
  > WiXのカスタムアクションを使って実行時にNGENしてます。
  >
  > NGENはそのマシンのリソースに合わせてJIT相当の処理を事前に行う\
  > 仕組みなので実行環境以外でNGENすることに意味をもっていません。

※ [.NET Core](MS_DotNetCore)からNGENは、[ReadyToRun + Tiered Compilation](MS_ReadyToRunAndTieredCompilation)になるらしい。

> **補足（最新化）**: 現行の .NET（.NET 5 以降）では NGen は使えず、
> ReadyToRun（AOT プリコンパイル）＋ Tiered Compilation が標準。
> 起動時間をさらに詰めたい場合は Native AOT も選択肢になる。

### プロセス起動の周辺

ミドルウェア類のプロセス起動に時間がかかっている可能性があります。

#### IIS、ASP.NET

ワーカ・プロセス起動からJITコンパイルまで、\
以下の対応で解決する可能性があります。

- IIS7 以降
  - [アプリケーション プールの自動スタートアップを構成する (IIS 7)](https://learn.microsoft.com/ja-jp/previous-versions/windows/it-pro/windows-server-2008-R2-and-2008/cc772112(v=ws.10))
  - IIS 8 以降は Application Initialization モジュールで、初回リクエストを待たずにウォームアップできる。
- IIS6 以前\
  定期的にダミーのリクエストを送信するなどの作りこみが必要。元 Wiki の添付 [`pingWebApp.vbs`](MS_SlowFirstRequest_pingWebApp.vbs) は以下の内容。

```vbscript
Set objIE = CreateObject("InternetExplorer.Application")
objIE.Visible = False
objIE.Navigate("http://www.google.com/")
WScript.Sleep(5000)
objIE.Quit()
```

> **補足**: このスクリプトは Internet Explorer の COM オートメーションを前提としており、
> IE のサポート終了（2022年6月）により現行環境では動作しない。
> 同等のことは PowerShell の `Invoke-WebRequest` や `curl` で行う。

#### DBMS

[DBMS関連](#dbms関連)を参照。

### UI初期化の周辺

#### UIコントロールの初期化、描画によるチラつき

画面上に表示されるUIコントロールが多い場合のUIコントロールの初期化\
（この問題はWPFなどでも解決していないが、描画回数は少なく抑えられる）

- 参考：WPF（元 Wiki のリンク先「新アーキテクチャ設計ガイド補足（アプリケーション・アーキテクチャ）」は 3 サイトのいずれにも存在しないリンク切れだったため、リンクを外した）
- Windows Formsでは以下の方法で描画回数を抑えることができる。
  - ダブル・バッファリング
    - [＠IT：.NET TIPS ダブル・バッファリングにより描画を行うには？](http://www.atmarkit.co.jp/fdotnet/dotnettips/197doublebuf/doublebuf.html)
  - サスペンド・レイアウト
    - [Control.SuspendLayout メソッド (System.Windows.Forms)](https://learn.microsoft.com/ja-jp/dotnet/api/system.windows.forms.control.suspendlayout)
    - [Control.ResumeLayout メソッド (System.Windows.Forms)](https://learn.microsoft.com/ja-jp/dotnet/api/system.windows.forms.control.resumelayout)

#### 初期化データ取得

- 画面表示時のデータ取得ラウンド・トリップ\
  ファサードパターンなどを取り入れておらず、\
  クライアント・サーバ間のラウンド・トリップが問題になることがある。

## DBMS関連

### キャッシュ

DBアプリケーションでは、DBMSの持つデータがキャッシュに上がるまで\
I/O処理時間がかかるため、初回起動時の性能が遅く感じられるケース。

- 分析方法としては、ディスクIOを確認する。
  - パフォーマンス [カウンタ](MS_PerformanceCounters)
  - [SQLプロファイラ（SQLトレース）](MS_SQLProfiler)
- この場合、
  - SQLのDMLを流すか、
  - UI操作をシミュレーションする類のツールのスクリプト、若しくはリクエストを流すか、

  > することで、迅速にキャッシュにデータが上がるようにします。

### 統計情報の自動作成

統計情報の自動作成によって、初回実行が遅くなることがあるようです。

- [SQLServer: クエリの初回実行だけやたらと遅いときに考えられる原因 - Qiita](https://qiita.com/emotu/items/9dd961e248113c88a1b7)
  - [SQL Server の統計情報作成について書いてみた - 都内で働くSEの技術的なひとりごと](https://ryuchan.hatenablog.com/entry/2014/03/23/184242)

## ネットワーク関連

### 通信パケットを覘く

基本的に「[つながらない！](MS_ConnectionFailure)」に記載された方法で確認する。

### HTTP

#### HTTP電文を覘く

基本的に「[つながらない！](MS_ConnectionFailure)」に記載された方法で確認する。

#### プロキシの自動検出

プロキシを自動検出している場合に遅い事例がありました。\
IEの「インターネットオプション」→「接続」タブ→「自動構成」→「設定を自動的に検出する」

- [IEの「ネットワークの設定を自動検出する」機能とは](http://www.monyo.com/technical/windows/06.html)

※ 現行の Windows では「設定 > ネットワークとインターネット > プロキシ > 設定を自動的に検出する」に相当。
WPAD による自動検出が失敗するとタイムアウト待ちが発生するのは同じ。

### SSL

SSLハンドシェークが問題になるケースがあります。

#### HTTP Keep Alive

[HTTP 遅すぎる原因はHTTPSのSSLハンドシェーク - マイナビニュース](https://news.mynavi.jp/techplus/article/20091111-013/)

この問題の解決方法にHTTP Keep Alive設定があります。\
サーバ・クライアントの双方に、HTTP Keep Alive設定が可能です。

- [HTTP キープアライブを有効にする](https://learn.microsoft.com/ja-jp/previous-versions/windows/it-pro/windows-server-2003/cc780771(v=ws.10))
- [Internet Explorer のデフォルトの Keep-Alive タイムアウト値を変更する方法](https://support.microsoft.com/ja-jp/topic/kb813827)
- [HttpWebRequest.KeepAlive プロパティ (System.Net)](https://learn.microsoft.com/ja-jp/dotnet/api/system.net.httpwebrequest.keepalive)

#### 証明書失効リスト (CRL)

証明書失効リスト [(CRL)](MS_CertificateRevocationList)にアクセスできないときに遅い場合があります。

- [同じ SSL (https) 接続の速度が証明書によって異なる](https://support.microsoft.com/ja-jp/topic/kb295070)

こちらは、SSL（HTTPS）接続に限らず、\
デジタル署名されたプログラムの検証等のタイミングでも動作します。

- FIX: A .NET Framework 2.0 managed application that has an Authenticode signature takes longer than usual to start（KB936707）
  - Exchange Server 2007 managed code services do not start after you install an update rollup for Exchange Server 2007（KB944752）
  - [基調講演のデモで発生した遅延の問題](https://learn.microsoft.com/ja-jp/archive/)
  - .NET Framework はインターネット接続が必要？

> **補足**: .NET Framework 4.x 以降では、`generatePublisherEvidence` を無効化する、
> あるいはネットワーク分離環境では CRL / OCSP のタイムアウトを短縮する運用で回避する。

### LDAP

LDAPアクセスに使用しているAPI（ADSI）は、

> ADのスキーマ更新やDC再起動後に\
> ADのスキーマキャッシュ情報が\
> クライアントにダウンロードされる仕様であり、

このトラフィックにより時間がかかることがある。

## その他

### リトライ処理

#### svnコマンド

「初回が」と言う訳では無いですが、

- SubversionクライアントのsvnコマンドをASP.NET（IIS）の\
  Network Serviceアカウントから実行すると遅くなるという現象があった。
- パケット・キャプチャを行うと、
  - svnのクライアントがコマンド入力を受けてから
  - svnのサーバに対してリクエストを投げる間

  > のsvnクライアント側で遅くなっていることを確認できた。
- このため、svn.exe内部で問題が起きていると考え、\
  ProcessMonitor（[障害対応に使用するツールの一覧](MS_TroubleshootingToolsList)）を使用してプロセス内を確認すると、

  > `C:\Documents and Settings\Default User\Application Data\Subversion`
  >
  > 以下にアクセスし、アクセス拒否＋リトライを繰り返している事が確認できた。
- 解決のため、上記のフォルダに、IIS_WPGグループの\
  アクセス許可を付与した所、速く動作するようになった。
- 参考：[サービス・タスク系のアカウント問題](MS_ServiceAndTaskAccountIssues)

---

Tags: あるある, 障害対応, 性能, デバッグ
