# プロキシの設定方法

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows) > [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)
  - [環境変数の設定方法](MS_EnvironmentVariables)
  - プロキシの設定方法

## 概要

### Windows独自

#### インターネット・オプション

- インターネット・オプションから設定する。
- インターネット・オプションは、以下から起動可能。
  - 「ネットワークとインターネット」から起動する。
    - 「コントロール・パネル」から起動する。
    - 「Windows の設定」から起動する。
  - 直接起動する。
    - IEやEdge、ChromeなどのブラウザのGUIから。
    - 「ファイル名を指定して実行」から。

      ```text
      inetcpl.cpl
      ```

#### ネットワークとインターネット > プロキシ

インターネット・オプションは非推奨の流れ。\
（IEがシステム標準でなくなるので、別途システム標準を用意した感じ）

#### 資格情報マネージャー

[GUIで設定された認証プロキシの認証情報は「資格情報マネージャー」](MS_CredentialManager)に設定される。

### Linux仕草

[Linuxの場合](#参考)と同様に環境変数の値を設定し、コレを読む。

- CUIは資格情報マネージャーが使用できないので事前に仕込む必要がある。
- 各種、クロスプラットフォーム化（Linux発CLIツールのWindows版の普及）の移植コストの観点から、このケースが増えてきている。

#### CMD

- SETコマンド
  - 認証なし

    ```text
    set http_proxy=http://<HOSTNAME>:<PORTNUMBER>
    set https_proxy=%http_proxy%
    ```
  - 認証あり

    ```text
    set http_proxy=http://<USERID>:<PASSWORD>@<HOSTNAME>:<PORTNUMBER>
    set https_proxy=%http_proxy%
    ```
  - [ポイント](MS_EnvironmentVariables)
- SETXコマンド
  - 認証なし

    ```text
    setx http_proxy http://<HOSTNAME>:<PORTNUMBER>
    setx https_proxy %http_proxy%
    ```
  - 認証あり

    ```text
    setx http_proxy http://<USERID>:<PASSWORD>@<HOSTNAME>:<PORTNUMBER>
    setx https_proxy %http_proxy%
    ```
  - [ポイント](MS_EnvironmentVariables)

> **移行メモ（誤記）**: 原文の SETX の例は `setx https_proxy=%http_proxy%` と
> `=` 付きで書かれていたが、SETX の構文は `setx 変数名 値`（`=` は不要）。
> 誤記と解して `=` を除いた。

#### PowerShell

- 基本的には、CMDと同じ
  - 認証なし

    ```powershell
    $env:http_proxy = "http://<HOSTNAME>:<PORTNUMBER>"
    $env:https_proxy = $env:http_proxy
    ```
  - 認証あり

    ```powershell
    $env:http_proxy = "http://<USERID>:<PASSWORD>@<HOSTNAME>:<PORTNUMBER>"
    $env:https_proxy = $env:http_proxy
    ```
- モノによってはプログラマブル（`http_proxy` を使用しないプロダクト）
  - System.Net.WebProxy の例

    ```powershell
    $user = "<USERID>"
    $proxyhost = "<HOSTNAME>:<PORTNUMBER>"
    $proxyaddress = "http://$($proxyhost)/"
    $creds = New-Object System.Management.Automation.PSCredential $user, $password_secure
    $proxy = New-Object System.Net.WebProxy $proxyaddress
    $proxy.Credentials = $creds
    ```

    > **移行メモ**: 原文のサンプルは `$password` を定義しながら
    > `PSCredential` には `$password_secure` を渡しており、
    > そのままでは動作しない（`PSCredential` の第2引数は SecureString）。
    > 未定義の `$password` 行を除いたうえで原文の構造は残した。
    > 実際に使う際は
    > `$password_secure = ConvertTo-SecureString "<PASSWORD>" -AsPlainText -Force`
    > 等で SecureString を用意する必要がある。
  - Get-Credential の例
    - IE proxy にプロキシの設定をする。
    - PowerShellプロンプトを起動したら、プロキシの認証情報（ユーザーIDとパスワード）を入力する。

      ```powershell
      $cre = Get-Credential
        # popup画面が開くのでプロキシの認証情報を入力する。
      [System.Net.WebRequest]::DefaultWebProxy.Credentials = $cre
        # PowerShellプロセスのDefaultWebProxyの認証情報として設定する。
      ```
    - PowerShell のプロファイル機構を使用し、前述の設定を自動化すると便利になるらしい。

### 個別のアプリ

#### Default Web Proxyを利用する。

- 裏で、以下が自動で使用される。
  - インターネット・オプション
  - ネットワークとインターネット > プロキシ
  - 資格情報マネージャー
- 参考
  - [Issue #130 · OpenTouryoProject/OpenTouryo — WebProxy.GetDefaultProxy() method is now obsolete.](https://github.com/OpenTouryoProject/OpenTouryo/issues/130)

#### 個別にプロキシ設定する。

- [TortoiseGitのGUI例 - 開発基盤部会 Wiki](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?TortoiseGit#sef692a4)
- 以下は、GitのCUI例

  ```text
  git config --global http.proxy http://<USERID>:<PASSWORD>@<HOSTNAME>:<PORTNUMBER>
  git config --global https.proxy http://<USERID>:<PASSWORD>@<HOSTNAME>:<PORTNUMBER>
  ```

> **補足（セキュリティ）**: 環境変数や `git config` に
> パスワードを平文で埋め込む方式は、プロセス一覧や設定ファイルから漏れうる。
> 可能なら統合 Windows 認証や資格情報マネージャー、
> あるいは認証不要のプロキシ経路を検討する。

## 参考

- [環境変数の設定方法](MS_EnvironmentVariables)
- [プロキシの設定方法（Linuxの場合） - 開発基盤部会 Wiki](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?%E3%83%97%E3%83%AD%E3%82%AD%E3%82%B7%E3%81%AE%E8%A8%AD%E5%AE%9A%E6%96%B9%E6%B3%95)

---

Tags: Windows
