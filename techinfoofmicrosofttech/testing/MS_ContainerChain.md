# コンテナのチェーン

- 戻る（[CI/CD パイプライン](MS_CICDPipeline)、.NETアプリをコンテナにデプロイ（`MS_DeployDotNetAppToContainer.md`））
  - コンテナのチェーン

## 概要

### 背景

- [コンテナ技術](MS_ContainerTechnology)も進歩してきて、比較的、容易に、\
  「コンテナのチェーン」を構築できるようになってきた。
- これによって、SIでは、なかなかリーチしなかった、
  - [CI/CD パイプライン](MS_CICDPipeline)
  - DevOpsワークフロー

  > 辺りにリーチするようになってきた。

### 内容

「コンテナのチェーン」が意味する所は、

[CI/CD パイプライン](MS_CICDPipeline)（DevOpsワークフロー）に、

コンテナの

- ビルド・システム
  - プロジェクト・ファイル
  - Dockerfile
  - ビルド・スクリプト
- コンテナ・レジストリへの登録スクリプト
- IaCによるコンテナのデプロイ自動化
  - compose
  - manifest

を含め、

開発 → UT → CT → IT → ST環境のチェーンを構築する。

的な（目標）。

## 詳細

### SIが（で）、CI/CD・CI/CD パイプラインにリーチしない理由

#### そもそも、

サービスのプラクティス

- 究極的にはスクリプト言語向け。
- SIだと頻繁に更新されることがない。
- テストやリリースのシナリオが再利用率が低い。

で、[CI/CD](MS_CICD)から得られる効果が薄い。

#### どちらかと言うと

分離環境の構築比重が高い。

- SIでは、
  - UT / CT / TT / STなど環境が多段になっている。
  - このため、これらの環境構築が優先される。
  - 逆に、多段化されているので、[CI/CD](MS_CICD)がハマらない。\
    （≒ [CI/CD パイプライン](MS_CICDPipeline)が長すぎて構築できない。）
- Webでは、\
  Webサービス保守体制は、恐らく、SIのように多段になっていない。
- 実際に、\
  AKSをセキュアに利用するためのテクニカルリファレンス（`MS_AKSSecureReference.md`）の、\
  「詳細 > 構成のポイント > 開発～デプロイ」でも、
  - 「環境分離（セキュリティ境界）」の話が中心になっている。
  - 実際にやってみて、「こりゃ無理だわ。」と思ったりする所も。
  - 更なるコンテナ技術の進歩による「コンテナのチェーン」構築の簡素化が必要。

### Windowsで開発する理由（境界分離の１要素）

#### 主な理由

結局、この辺（WSL → WSL2: [WSL → WSL2](MS_WSLToWSL2)）なのかなと。

- OA環境から開発環境まで、クライアントOSに、[Windows](MS_Windows)が必要なケースは、まだ多そう。
- ビルド以降を、全て[Linux](MS_Linux)化することも可能と思うケド、まだ、ビルド～単体テスト迄は、Windows でやるケースが多そう。

#### 境界の設定

- なので、
  - Windows で開発して、
  - Linux で実行・テスト

  > みたいな境界が何処かに\
  > 必要になるのではないか？と。
- 以下の様なパターンが考えられる。
  - エディタだけ Windows、ビルド以降全て Linux
  - 単体テストだけ Windows、結合テスト以降が Linux

#### 参考

- [MosP](https://ja.wikipedia.org/wiki/MosP) も
  - Windows で開発してるらしい（Java）。
  - サポートのある実行環境はCentOSとのこと。
- twitter.com
  - https://twitter.com/pontaro_419/status/1248457239427342336
  - https://twitter.com/sakayline/status/1258227509193093121

※ とは言え、[Linux開発環境の整備](#開発基盤部会-wiki)も進めています。

### 昨今、Docker → Docker Compose → K8sの敷居が下がってきた。

...と、チェーン＆リフトして行く開発方式のサポートにより、

- SIでも[CI/CD](MS_CICD)的な事例が有効に機能するケースが増えてきたと言える。
- ただ、AKSをセキュアに利用するためのテクニカルリファレンスをやってみて、まだ、一部、バカジャネーノ？と思う所はある（難し過ぎの意）
- 以下の ①～⑤ ようなチェーンがサクッと繋がるようになってくると実践的になって行くと思う。

#### ① 全ローカル環境、

≒ 従来型の開発。

#### ② ①のプログラムだけ、Docker化、

- ① のプログラムだけDocker化。
- ローカルのサービス群に対しては、\
  10.0.75.1でブリッジ（最新の環境では変更されている）（Docker for Windowsのネットワーク設定: `MS_DockerForWindowsNetwork.md`）。
- 参考
  - [Docker→Docker Compose→K8sと、チェーン＆リフトして行く開発のサポート方式 - OSSコンソーシアム](https://www.osscons.jp/joerypz9u-537/)

#### ③ ②のサービス類だけ、Docker Compose化、

- ① のサービス類だけ、Docker ComposeでDocker化。
- 開発の対象というより、ローカル開発環境をDocker対応させるイメージ。
- Docker Composeで、ローカルと同一のポート番号でブリッジさせれば、\
  （portsの指定は、ホスト:コンテナなので、xxxx:xxxxにする）\
  このUXは、① の開発のUXと、あまり大きく変わらない。
- 参考
  - [サービス類だけ、Docker Compose化するプロジェクトが出来上がった。 - OSSコンソーシアム](https://www.osscons.jp/jor9mt8li-537/)

#### ④ ③にプログラムも加える。

- ③ で作成した、システム一式を全てDockerにリフトする。
- プログラムをコンテナ化する。
- コンテナ化したプログラムの接続文字列類を、\
  ローカル・ブリッジ経由から、コンテナ直に変更する。

#### ⑤ ④をKomposeなどでK8sに食わす。

- 最後に、④ のシステムをK8sにリフトする。
- この際、Kompose や Compose on Kubernetes（Docker Desktop for Windows: [Docker Desktop for Windows](MS_DockerDesktopForWindows)）を使用する。

※ Compose on Kubernetes は Docker Desktop から削除済み。
現行は Kompose、または Helm / Kustomize でマニフェストを管理するのが一般的。

### XKE/XKSは高価なので、IaaSのLinuxVM（コンテナ・サーバ）があると便利かも。

XKE/XKSは、CaaS、PaaSに相当。

#### ユースケース

ユースケースとしては、

- Windows の開発環境から、\
  [コンテナ・イメージ](#コンテナイメージ)を[コンテナ・レジストリ](#コンテナレジストリ)にプッシュして、
- IaaSベースの Linux コンテナ・サーバで\
  コンテナ・レジストリからコンテナ・イメージをプルして、

コンテナ・イメージを起動するみたいなイメージ。

#### 役割分担

これは、[Docker Desktop for Windows](MS_DockerDesktopForWindows)でもできるんですが、\
Nested VirtualizationをサポートするハイスペックなVMが必要になるので、

- 一般開発者は、
  - Windows 開発環境で開発・テスト。
  - 必要なら、WSL(1)（[Windows Subsystem for Linux](MS_WSL)）を使用して開発・テスト。
- SI担当者が、
  - Docker Desktop for Windows でビルドとテスト。
  - 結果をコンテナ・レジストリに登録する。
- 各種テスト環境（IaaSベースの Linux コンテナ・サーバ）で、
  - コンテナ・レジストリからコンテナ・イメージをプルして、
  - コンテナ・イメージを起動する。

## 参考

### コンテナ

#### コンテナ・イメージ

[Dockerコマンド](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Docker%E3%82%B3%E3%83%9E%E3%83%B3%E3%83%89) が記述された [Dockerファイル](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Docker%E3%83%95%E3%82%A1%E3%82%A4%E3%83%AB) で [Dockerイメージ](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Docker#vee01503) をビルドする。

#### コンテナ・レジストリ

[Dockerコマンド](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Docker%E3%82%B3%E3%83%9E%E3%83%B3%E3%83%89) で [Dockerレジストリ](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Docker%E3%83%AC%E3%82%B8%E3%82%B9%E3%83%88%E3%83%AA) に [Dockerイメージ](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Docker#vee01503) を登録する。

### テスト系

- [テスト自動化](MS_TestAutomation)
- [CI/CD パイプライン](MS_CICDPipeline)

### OSSコンソーシアム

#### 本 Wiki

- [コンテナ技術](MS_ContainerTechnology)
- [Docker for Windows](MS_DockerForWindows)
- Visual Studio Tools for Docker（`MS_VSToolsForDocker.md`）
- .NET CoreのDockerfile（`MS_DotNetCoreDockerfile.md`）

#### Open棟梁 Wiki

- [Docker対応](https://opentouryo.osscons.jp/index.php?Docker%E5%AF%BE%E5%BF%9C)

#### 開発基盤部会 Wiki

- [Dockerファイル](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Docker%E3%83%95%E3%82%A1%E3%82%A4%E3%83%AB)
- ASP.NET Coreを
  - [コンテナ化する際の設定ポリシー](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?ASP.NET%20Core%E3%82%92%E3%82%B3%E3%83%B3%E3%83%86%E3%83%8A%E5%8C%96%E3%81%99%E3%82%8B%E9%9A%9B%E3%81%AE%E8%A8%AD%E5%AE%9A%E3%83%9D%E3%83%AA%E3%82%B7%E3%83%BC)
  - [スクラッチでコンテナ化する際の手順](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?ASP.NET%20Core%E3%82%92%E3%82%B9%E3%82%AF%E3%83%A9%E3%83%83%E3%83%81%E3%81%A7%E3%82%B3%E3%83%B3%E3%83%86%E3%83%8A%E5%8C%96%E3%81%99%E3%82%8B%E9%9A%9B%E3%81%AE%E6%89%8B%E9%A0%86)
- [Github - CI / CD関連](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Github%20-%20CI%20%2F%20CD%E9%96%A2%E9%80%A3)
  - [GitHub Actions](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?GitHub%20Actions)
  - [Docker Hub](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Docker%20Hub)
- [VM起動後の開発環境のセットアップ](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?VM%E8%B5%B7%E5%8B%95%E5%BE%8C%E3%81%AE%E9%96%8B%E7%99%BA%E7%92%B0%E5%A2%83%E3%81%AE%E3%82%BB%E3%83%83%E3%83%88%E3%82%A2%E3%83%83%E3%83%97)
  - [Windows](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?VM%E8%B5%B7%E5%8B%95%E5%BE%8C%E3%81%AE%E9%96%8B%E7%99%BA%E7%92%B0%E5%A2%83%E3%81%AE%E3%82%BB%E3%83%83%E3%83%88%E3%82%A2%E3%83%83%E3%83%97%EF%BC%88Windows%EF%BC%89)
  - [Linux](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?VM%E8%B5%B7%E5%8B%95%E5%BE%8C%E3%81%AE%E9%96%8B%E7%99%BA%E7%92%B0%E5%A2%83%E3%81%AE%E3%82%BB%E3%83%83%E3%83%88%E3%82%A2%E3%83%83%E3%83%97%EF%BC%88Linux%EF%BC%89)

#### 開発基盤部会 Blog

- Docker for Windows上で Docker Compose でテストし、Open PaaSにデプロイできる
  - [(1)](https://www.osscons.jp/joweexgq6-537/)
  - [(2)](https://www.osscons.jp/jo6610sfd-537/)
- [Docker→Docker Compose→K8sと、チェーン＆リフトして行く開発のサポート方式](https://www.osscons.jp/jo7mpxy19-537/)
  - [第7回 部会 新Organization＆Repositoryのコンセプト等の説明をしてみる。](https://www.osscons.jp/joh22kyyf-537/)
  - [第9回 部会 言うなれば、Open棟梁 for Dockerと言った感じの物件のご紹介。](https://www.osscons.jp/jofvzdsx9-537/)
  - [第11回 部会 .NET開発をLinux上で行う（Open棟梁 for OAuth2 / OIDC をLinux上で）](https://www.osscons.jp/joazwac6h-537/)

---

Tags: コンテナ, テスト, デバッグ, .NET開発, ツール類, CI
