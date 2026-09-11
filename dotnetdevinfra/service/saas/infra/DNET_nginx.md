# nginx

- 戻る（[Linuxの各種 手順](DNET_LinuxProcedures)）

## 概要

nginxでは、イベントループ（[C10k problem (C10K問題)](MS_C10kProblem)の該当節を参照）というモデルにより、\
同時リクエストを多く処理することに特化することで、C10K問題に対応する。

### 実績

- Rambler（ロシアのポータルサイト）のニーズを満たすために開発された。

- 2002年にIgor Sysoev（ロシアのエンジニア）によって公開された。

- ネットクラフトの2017年2月の調査によると、\
  全アクティブサイトの中で2番目に多く使われている(19.60%)。

### 特徴

- 静的コンテンツを高速に配信するように設計されている。

- リバースプロキシの機能を持つ

  - HTTPキャッシュ
  - ソフトウェアロードバランサ
  - 背後にWebアプリケーションサーバを配置

- 非同期のイベント駆動アプローチを用いている（[C10k problem (C10K問題)](MS_C10kProblem)を参照）。\
  （高負荷下において、より予測可能なパフォーマンスを提供する）

- ホストするアプリケーションとしては、マイクロサービスが適している。

## 詳細

### インストール

[nginxのインストール](DNET_NginxInstall)

### 設定

[nginxの設定](DNET_NginxConfig)

### ASP.NET Coreをホストする

[nginxでASP.NET Coreをホストする](DNET_NginxHostASPNETCore)

## 参考

- nginx - Wikipedia\
  https://ja.wikipedia.org/wiki/Nginx

- これから始める人のためのNginx - ＠IT\
  http://www.atmarkit.co.jp/ait/series/1539/
- Nginxが早い理由について調べた（基礎） - フラミナル\
  http://gintec.hatenablog.com/entry/2015/09/13/195121
- 「nginx」導入！「HTTP/2」対応！Webサイト表示速度の大幅向上のお知らせ\
  （2017/9/20 AM8:30更新） - 2017/09/14 | レンタルサーバー【エックスサーバー】\
  https://www.xserver.ne.jp/news_detail.php?view_id=3582

### Apache vs nginx

[Apache vs nginx](DNET_ApacheVsNginx)

### Windows版もある

- Windowsにnginxをセットアップする - Qiita\
  http://qiita.com/tatuno/items/44ec8130d7544d1534f7

> 移行メモ
>
> - 元の PukiWiki では「インストール」と「設定」の２つの見出しが
>   同一のアンカ（`#zb31aab0`）を持っていたが、
>   GitHub Wiki では見出しから別々のアンカが生成される。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   リンクは、移行済みの `MS_C10kProblem` に張り替えた。

---

Tags: 移行, nginx, Webサーバ, リバースプロキシ, C10K問題, Linux
