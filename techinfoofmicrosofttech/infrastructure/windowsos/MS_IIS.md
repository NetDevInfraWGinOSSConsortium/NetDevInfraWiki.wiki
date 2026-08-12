# IIS

- 戻る（[Windows OSの機能とロール](MS_WindowsOSFeaturesAndRoles)）
  - IIS
  - [ASP.NET](MS_ASPNET) / [ASP.NET Core](MS_ASPNETCore)

## 概要

IIS（**Internet Information Services**）は、Windows 標準の Web サーバーである。

- Windows Server では「Web サーバー (IIS)」というサーバー ロール、\
  クライアント OS では「Windows の機能」として追加する。
- [ASP.NET](MS_ASPNET) / [ASP.NET Core](MS_ASPNETCore)のホストとして使われる。

### 主要トピック

- IISの動作モデル（`MS_IISOperationModel.md`）
- IIS config（`MS_IISConfig.md`）
- [IISのログ](MS_IISLog)

> **補足（最低限おさえたい構造）**: 元ページはリンク集の形なので、\
> ここで IIS の骨格だけ補っておく。トラブルシュートの起点になる。
>
> | 概念 | 役割 |
> | --- | --- |
> | **サイト** | バインド（IP / ポート / [ホストヘッダー](#詳細)）で識別される単位 |
> | **アプリケーション** | サイト配下の仮想パス。1 つの**アプリケーション プール**に属する |
> | **アプリケーション プール** | ワーカー プロセス `w3wp.exe` の単位。**プロセス分離**と**実行 ID** の境界 |
> | **仮想ディレクトリ** | 物理パスへの別名。認証情報を持てる |
>
> 「別サイトの不具合が波及した」「片方だけ再起動したい」といった話は、\
> ほぼ**アプリケーション プールをどう分けたか**で決まる。
>
> 実行アカウントの既定は IIS 7.5 以降 **ApplicationPoolIdentity**（[仮想アカウント](MS_VirtualAccount)）で、\
> 詳細は[サービス・タスク系のアカウント問題](MS_ServiceAndTaskAccountIssues)を参照。

## 詳細

- [IISのSSL設定](MS_IISSSLSettings)
- ホストヘッダー（`MS_HostHeader.md`）
- ISAPI、HttpPlatformHandler（`MS_ISAPIandHttpPlatformHandler.md`）
- IISバージョンアップ（ASP移行）（[IISバージョンアップ(ASP移行)](MS_IISUpgradeASPMigration)）

> **補足（ASP.NET Core のホスティング モデル）**: [ASP.NET Core](MS_ASPNETCore)は\
> IIS 上で動く際、従来の [ASP.NET](MS_ASPNET) とは**構造が異なる**。
>
> | モデル | 動作 |
> | --- | --- |
> | **In-Process**（既定） | `w3wp.exe` の中で Kestrel 相当を動かす。速い |
> | **Out-of-Process** | IIS はリバース プロキシとして働き、別プロセスの Kestrel に転送する |
>
> どちらも **ASP.NET Core Module (ANCM)** というネイティブ モジュールが仲介する。\
> ANCM は HttpPlatformHandler の後継にあたる。\
> 「IIS に配置したのに 500.19 / 500.30 が出る」という定番のトラブルは、\
> ほぼ ANCM の未インストール（Hosting Bundle 未適用）が原因である。

## 参考

- [IIS Express](MS_IISExpress)
- [IISのパフォーマンス カウンタ](MS_IISPerformanceCounters)

- インターネット インフォメーション サービス - Wikipedia\
  https://ja.wikipedia.org/wiki/Internet_Information_Services

### microsoft.com

- IIS のドキュメント\
  https://learn.microsoft.com/iis/

- IIS を使用した Windows での ASP.NET Core のホスト\
  https://learn.microsoft.com/aspnet/core/host-and-deploy/iis/

### Web/DB プログラミング徹底解説

- IIS 徹底解説\
  http://keicode.com/iis/

### Qiita

- IISのアーキテクチャ基礎
  - （前編）https://qiita.com/matarillo/items/2d713603f23b0ac165f3
  - （後編）https://qiita.com/matarillo/items/c7ec64ae8e3b9a65f5ea

---

Tags: 移行, Windows, IIS
