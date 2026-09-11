# Dynamic DO!.jp

- [戻る](DNET_SaaSDesignPoints)

## 概要

- テスト用（[ASP.NET Coreのデプロイ](MS_ASPNETCoreDeployment)の該当節を参照）で使うことにした。
- 昔、自宅サーバを、Dynamic DO!.jp＋DiCEで運用してたなぁ...。と言う思い出。

## 詳細

### 無料 ddo.jp サブドメイン DDNS

- http://ddo.jp/ にアクセスする。

- 「ddo.jp サブドメイン DDNS無料登録」で、
  - サブドメインを登録（xxxxx.ddo.jp）。
  - 続いて、パスワードとメアドを入力して登録。
  - コンファーメーションがメアドに送られてくる。
  - メール中のリンクをクリックしてGETを送ると検証完了。

- ”無料サービスのIP更新”（http://ddo.jp/?free=on）から、IPアドレスを設定。

- テスト用にプライベートIPを入力してみたが、無事、設定可能だった。

- 登録した内容を、nslookup コマンドで確認してみる。

  ```
  >nslookup xxxxx.ddo.jp
  サーバー:  UnKnown
  Address:  xxxx::xxxx:xxxx:xxxx:xxxx

  権限のない回答:
  名前:    xxxxx.ddo.jp
  Address:  xxx.xxx.xxx.xxx
  ```

- プライベートIPだと[Lets’s Encrypt](DNET_LetsEncrypt)でNGなので、

  - [自己署名証明書を発行する。](MS_IISSSLSettings)

  - NATしてみるのも手\
    （キャリアグレードNAT方式だと、できないかも）。

    - ポートマッピング機能（NAPT）で、インバウンド開放。

      > ポートマッピング機能｜Aterm®WG1800HP4 ユーザーズマニュアル\
      > https://www.aterm.jp/function/wg1800hp4/guide/portmapping.html

    - 以下（のようなサービス）で、IPアドレスを確認・登録

      > アクセス情報【使用中のIPアドレス確認】\
      > https://www.cman.jp/network/support/go_access.cgi

### 有料 ddo.jp サブドメイン DDNS

...

### フルドメインDDNS

...

## 参考

- Dynamic DO!.jp - サービス案内 -\
  http://ddo.jp/services.php

- Dynamic DO!.jpで無料ドメインを取得しよう - Qiita\
  https://qiita.com/mimuro_syunya/items/bdeced280428ed56a5a4

- DiCE DynamicDNS Client (自宅でインターネットサーバー)\
  http://www.hi-ho.ne.jp/yoshihiro_e/dice/

> **移行メモ**
>
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [ASP.NET Coreのデプロイ](MS_ASPNETCoreDeployment) /
>   [IISのSSL設定](MS_IISSSLSettings) に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
>   フェンス付きコードブロックにした。

---

Tags: 移行, Dynamic DO!.jp, DDNS, ddo.jp, DiCE, 自宅サーバ, NAT, ポートマッピング
