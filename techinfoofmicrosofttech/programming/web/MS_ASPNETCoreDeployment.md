# ASP.NET Coreのデプロイ

- 戻る（[ASP.NET Core](MS_ASPNETCore)）

## 概要

[ASP.NET Core](MS_ASPNETCore)の Web アプリの発行とデプロイ

> **補足（発行の基本）**: 配置の実体は次の 1 コマンドで、\
> あとは**出力フォルダをどう動かすか**という話になる\
> （[.NET Coreのデプロイ](MS_DotNetCoreDeployment) も参照）。
>
> ```bash
> dotnet publish -c Release -o ./publish
> ```
>
> | 方式 | 出力 | ランタイム |
> | --- | --- | --- |
> | **FDD**（既定） | 小さい | **サーバに .NET が必要** |
> | **SCD**（`-r linux-x64 --self-contained`） | 大きい | **不要**（同梱） |
> | 単一ファイル | 1 実行ファイル | 上記いずれか |
>
> Web アプリでは、**サーバ側のランタイム更新を運用で回せるなら FDD**、\
> **環境を固定したい／コンテナならどちらでも**、というのが目安になる。

## 検証

デプロイ先毎の検証と、その結果。

### on IIS

以下、手順。

- ASP.NET Core の Web アプリケーションをフォルダに発行する。

- Windows Server Hosting (ASP.NET Core Hosting Bundle) を
  - インストールする。
  - インストール後は IIS の再起動が必要。

- アプリケーション・プールを作成する。

> .Net CLR バージョン : マネージコードなし\
> ※ アプリケーション・プールは１アプリ、１プール。

> **補足（「マネージコードなし」の理由）**: IIS の\
> アプリケーション プールにおける「.NET CLR バージョン」は、\
> **IIS が w3wp.exe に .NET Framework の CLR を読み込むかどうか**の設定である。
>
> ```
> ASP.NET Core は .NET Framework の CLR を使わない
>   → IIS 側で CLR を読み込む必要が無い
>   → 「マネージ コードなし（No Managed Code）」を選ぶ
>   → 無駄な初期化が省ける
> ```
>
> **「.NET Core が使えないから」ではなく「不要だから」**という点が要点。\
> `v4.0` のままでも動くが、意味の無い CLR が載る。

#### １サイト：１アプリ

- ASP.NET Core 用に IIS サイトを作成する。

- 物理パスを WebApplication の発行先フォルダに設定。

- 必要に応じて Web サイトのポート番号を変更する。

- Web"サイト"にアクセスしてデバッグ実行する。

#### １サイト：ｎアプリ

- IIS サイトの仮想ディレクトリ以下に WebApplication を発行。

- Web"アプリ"に変換し、ASP.NET Core 用 App Pool を選択。

- Web"アプリ"にアクセスしてデバッグ実行する。

※ アプリケーション・プールは１アプリ、１プール。

> **補足（「1 アプリ 1 プール」が必須な理由）**: ASP.NET Core を\
> **インプロセス ホスティング**（既定）で動かす場合、\
> **1 つの w3wp.exe プロセスに載せられる ASP.NET Core アプリは 1 つだけ**\
> である（ネイティブ ランタイムの初期化が 1 回しかできないため）。
>
> ```
> 同じアプリ プールに 2 つの ASP.NET Core アプリを入れる
>   → 2 つ目が起動に失敗（HTTP 500.30 など）
> ```
>
> [ASP.NET Coreの構成（Webサイト・Webアプリ）](MS_ASPNETSiteVsApp) で言う\
> 「1 サイト n アプリ」構成にする場合も、\
> **アプリごとに別のアプリ プールを割り当てる**必要がある。
>
> **アウトプロセス ホスティング**（`OutOfProcess`）にすれば\
> 同居できるが、性能が落ちるため、\
> **プールを分ける方が素直**である。

#### デバッグ実行

- デバッグ・ビルドをデプロイする。

- デバッガを IIS にアタッチしてデバッグ実行可能。

- ポイントは、
  - [Visual Studio](MS_VisualStudio)を**管理者実行**する。
  - アタッチ対象のプロセスは、IIS マネージャのワーカープロセスから、\
    アプリケーション・プールのプロセス ID をキーにして確認する。
    - ~~w3wp.exe ではなく、dotnet.exe 側。~~
    - .NET5 の Hosting から、w3wp.exe に戻っている模様。
    - その他の情報\
      ・種類：マネージド (CoreCLR) コード\
      ・ユーザ名：IIS APPPOOL\.NET Core 用の APPPOOL

- 参考

  - ssl - Debugging ASP.NET Core applications running in IIS - Stack Overflow\
    https://stackoverflow.com/questions/36296572/debugging-asp-net-core-applications-running-in-iis

  - Finding the Worker Process and PID of an Application Pool in IIS – SecureAuth Support\
    https://support.secureauth.com/hc/en-us/articles/360028718811-Finding-the-Worker-Process-and-PID-of-an-Application-Pool-in-IIS

  - Visual Studio
    - デプロイされた ASP.NET アプリケーションのデバッグ\
      https://learn.microsoft.com/ja-jp/visualstudio/debugger/debugging-deployed-web-applications
    - ASP.NET apps のデバッグを有効にする\
      https://learn.microsoft.com/ja-jp/visualstudio/debugger/how-to-enable-debugging-for-aspnet-applications
    - デバッガーを使用して実行中のプロセスにアタッチする\
      https://learn.microsoft.com/ja-jp/visualstudio/debugger/attach-to-running-processes-with-the-visual-studio-debugger

> **補足（アタッチ先が変わった理由）**: 原文が取り消し線で記録している\
> **「dotnet.exe → w3wp.exe に戻った」**という観測は、\
> **ホスティング モデルの変更**によるものである\
> （[ASP.NET CoreのWebサーバ](MS_ASPNETCoreWebServer) 参照）。
>
> | ホスティング モデル | アタッチ先 | 既定 |
> | --- | --- | --- |
> | **アウトプロセス**（〜2.1） | **`dotnet.exe`** | 当時の既定 |
> | **インプロセス**（2.2 以降） | **`w3wp.exe`** | **現在の既定** |
>
> 原文が「.NET 5 の Hosting から」としているのは、\
> 正確には **ASP.NET Core 2.2 でインプロセスが追加され、\
> 3.0 以降で既定になった**ためである\
> （.NET 5 で顕在化したという観測自体は妥当）。
>
> **どちらか分からない場合の確認**:
>
> ```powershell
> # IIS のワーカー プロセス一覧（PID とアプリ プール名）
> & "$env:windir\system32\inetsrv\appcmd.exe" list wp
> ```
>
> `.csproj` の `AspNetCoreHostingModel` を見れば、\
> どちらでビルドされているかが分かる。

> **補足（現在のトラブル シュート）**: IIS で 500 系が出た場合、\
> **まず `stdout` ログを有効にする**のが最短である。
>
> ```xml
> <!-- web.config（publish 時に自動生成される） -->
> <aspNetCore processPath="dotnet" arguments=".\MyApp.dll"
>             stdoutLogEnabled="true" stdoutLogFile=".\logs\stdout"
>             hostingModel="inprocess" />
> ```
>
> | 状態コード | よくある原因 |
> | --- | --- |
> | **500.19** | `web.config` の構文エラー／Hosting Bundle 未インストール |
> | **500.30** | **アプリの起動時例外**（`Program.cs` で落ちている） |
> | **500.31** | ランタイムが見つからない（版の不一致） |
> | 500.34 | **同一プールに 2 つの ASP.NET Core アプリ** |
> | 502.5 | アウトプロセスでプロセス起動に失敗 |
>
> **`stdoutLogEnabled` は調査時のみ有効にする**\
> （常時有効だとログが際限なく増える）。\
> 常用には **`ILogger` + ファイル/集約基盤**を使う。

#### [証明書](MS_Certificate)の設定

[Lets's Encrypt で証明書発行](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Lets%E2%80%99s%20Encrypt)

- IP アドレスの証明書は作成できない。

- 故に、スマホからのアクセスを\
  テストする場合、[DNS も必要になる。](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Dynamic%20DO%21.jp)

> **補足（開発時の HTTPS）**: 本番の証明書とは別に、\
> **開発用の自己署名証明書**が .NET SDK に同梱されている。
>
> ```bash
> dotnet dev-certs https --trust     # 開発用証明書を信頼済みにする
> dotnet dev-certs https --clean     # 作り直す
> ```
>
> ただし**自己署名のため、スマホ等の別端末からは信頼されない**。\
> 原文の指摘通り、**実機テストには実在ドメイン + 正規の証明書**が要る。\
> 近年は **ngrok / dev tunnels**（Visual Studio 内蔵）で\
> 一時的な公開 URL を得る方法も一般的である。

### Kestrel

- 既定では、[Kestrel という AP サーバ（インプロセス HTTP サーバ）](MS_ASPNETCoreWebServer)上で動作する。

- プロジェクト・ファイルがある階層で以下のコマンドを実行する。

```
dotnet run
```

- Docker では、
  - 以下のように設定されているため、

```
ENTRYPOINT ["dotnet", "MVC_Sample.dll"]
```

  - 内部的には、以下のように起動している模様。\
    （そのままだと、wwwroot のリソースにアクセス不可能なのでコピーが必要）

```
dotnet MVC_Sample.dll
```

> **補足（wwwroot がコピーされない件）**: 原文の\
> 「そのままだと wwwroot のリソースにアクセス不可能」という観測は、\
> **Dockerfile で `dotnet publish` の出力ではなく\
> `dotnet build` の出力をコピーしている**場合に起きる。
>
> ```dockerfile
> # publish を使えば wwwroot も含めて出力される
> FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
> WORKDIR /src
> COPY . .
> RUN dotnet publish -c Release -o /app/publish
>
> FROM mcr.microsoft.com/dotnet/aspnet:8.0
> WORKDIR /app
> COPY --from=build /app/publish .
> ENTRYPOINT ["dotnet", "MVC_Sample.dll"]
> ```
>
> **`dotnet publish` は `wwwroot` を出力に含める**ため、\
> 明示的なコピーは不要である\
> （[.NET CoreのDockerコンテナ化](MS_DotNetCoreDockerization)）。
>
> **コンテナ化で別途必要になるもの**（[.NETアプリをコンテナにデプロイ](MS_DeployDotNetAppToContainer)）:
>
> ```dockerfile
> ENV ASPNETCORE_URLS=http://+:8080     # 待ち受けポート
> ENV ASPNETCORE_ENVIRONMENT=Production
> EXPOSE 8080
> ```
>
> **.NET 8 以降、既定のポートが 80 → 8080 に変更**され、\
> 既定で**非 root ユーザー**で動くようになった点にも注意する。

### [on Linux](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?ASP.NET%20Core%E3%81%AE%E3%82%A4%E3%83%B3%E3%82%B9%E3%83%88%E3%83%BC%E3%83%AB%E3%81%A8%E3%83%87%E3%83%97%E3%83%AD%E3%82%A4)

> **補足（Linux での常駐）**: Linux では **systemd のサービス**として\
> 登録するのが定石である（IIS のアプリ プールに相当）。
>
> ```ini
> # /etc/systemd/system/myapp.service
> [Unit]
> Description=MyApp
>
> [Service]
> WorkingDirectory=/var/www/myapp
> ExecStart=/usr/bin/dotnet /var/www/myapp/MyApp.dll
> Restart=always
> RestartSec=10
> User=www-data
> Environment=ASPNETCORE_ENVIRONMENT=Production
>
> [Install]
> WantedBy=multi-user.target
> ```
>
> ```bash
> sudo systemctl enable --now myapp
> journalctl -u myapp -f          # ログ確認
> ```
>
> 前段に nginx を置く場合の設定は\
> [ASP.NET CoreのWebサーバ](MS_ASPNETCoreWebServer) を参照\
> （**`UseForwardedHeaders` を忘れない**こと）。

## 参考

### [.NET Coreのデプロイ](MS_DotNetCoreDeployment)

### [ASP.NET CoreのWebサーバ](MS_ASPNETCoreWebServer)

### ツール

#### [WSL上での.NET Core開発](MS_DotNetCoreOnWSL)（[WSL](MS_WSL)）

#### [Visual Studio Tools for Docker](MS_VSToolsForDocker)

#### [Visual Studio Kubernetes Tools](MS_VSKubernetesTools)

### 開発基盤部会 Wiki

#### .NET Coreのインストールとデプロイ（`DNET_DotNetCoreInstallDeploy.md`）

- CentOS
- Ubuntu

#### ASP.NET Coreのインストールとデプロイ（`DNET_ASPNETCoreInstallDeploy.md`）

- CentOS
- Ubuntu

### Microsoft Learn

- ASP.NET Core アプリのホストと展開\
  https://learn.microsoft.com/ja-jp/aspnet/core/host-and-deploy/
- IIS に ASP.NET Core アプリを発行する\
  https://learn.microsoft.com/ja-jp/aspnet/core/tutorials/publish-to-iis
- IIS を使用した Windows での ASP.NET Core のホスト\
  https://learn.microsoft.com/ja-jp/aspnet/core/host-and-deploy/iis/
- ASP.NET Core のトラブルシューティング（IIS）\
  https://learn.microsoft.com/ja-jp/aspnet/core/test/troubleshoot-azure-iis

### Qiita

- ASP.NET Coreを動かすためのIISの構築方法\
  https://qiita.com/taiga_takahari/items/7809c78393750c42e443
- ASP.NET Coreで作成したアプリのIISへの発行方法\
  https://qiita.com/taiga_takahari/items/9485c01fb2904562e6fe

### athome-developer's blog

- ASP.NET CoreをIISで動かす\
  http://dblog.athome.co.jp/entry/2016/08/31/120000

---

Tags: 移行, .NET開発, .NET Core
