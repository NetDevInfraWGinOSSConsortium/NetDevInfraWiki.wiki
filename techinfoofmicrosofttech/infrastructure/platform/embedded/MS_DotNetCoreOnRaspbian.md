# .NET Core On Rasbian

- 戻る（[.NET Core](MS_DotNetCore)、[.NET On Rasbian](MS_DotNetOnRaspbian)）
  - [Mono On Rasbian](MS_MonoOnRaspbian)
  - .NET Core On Rasbian

## 概要

[Mono と .NET Core の役割分担](MS_DotNetOnRaspbian)と言う事で、\
以下、[Rasbian](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Linux%E3%81%AE%E3%83%87%E3%82%A3%E3%82%B9%E3%83%88%E3%83%AA%E3%83%93%E3%83%A5%E3%83%BC%E3%82%B7%E3%83%A7%E3%83%B3#taa02e60)上で、[.NET Core](MS_DotNetCore) の開発を行う。

## 詳細

### 手順

実際にやったログ。

#### 準備

[コチラ（Windows 10 IoT Core）](MS_Windows10IoTCore)で思い出す。

#### インストール

以下を参考に、Raspberry Pi 3 MODEL B に [Rasbian](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Rasbian) をインストール。

- Rasbian をインストールする。
- Raspbian に [Docker](MS_ContainerTechnology) ＆ [Git](MS_Git) をインストールする。
  - アカウント系は開発環境でのみ設定。
  - 本番環境ではアカウントなしで Pull するのみ。

> ※ [参考：インストール手順](#開発基盤部会-wiki)（確か、NOOBS でインストールした）

#### .NET Core

以下を参考に、.NET 5 をインストール。

- 手順

  - インストール\
    （[Rasbian](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Linux%E3%81%AE%E3%83%87%E3%82%A3%E3%82%B9%E3%83%88%E3%83%AA%E3%83%93%E3%83%A5%E3%83%BC%E3%82%B7%E3%83%A7%E3%83%B3#taa02e60)は Debian 系）

    - ダウンロード

```
wget https://download.visualstudio.microsoft.com/download/pr/fada9b0c-202a-4720-817b-b8b92dddad99/fa6ace43156b7f73e5f7fb3cdfb5c302/dotnet-sdk-5.0.202-linux-arm.tar.gz
```

    - 解凍

```
mkdir -p "$HOME/dotnet" && tar zxf dotnet-sdk-5.0.202-linux-arm.tar.gz -C "$HOME/dotnet"
```

  - 環境変数を設定

    - [`~/.profile`](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?%E7%92%B0%E5%A2%83%E5%A4%89%E6%95%B0%E3%81%AE%E8%A8%AD%E5%AE%9A%E6%96%B9%E6%B3%95#ka3a7ade) を [sudo vi で開いて編集](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?vi)する。

    - vi 生の利用はハードモードなので、\
      ターミナルの機能のサポートがある\
      [VNC ではなく、SSH 経由での利用がイイ](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Rasbian#qd29bc42)。

```
sudo vi ~/.profile
```

    - 最下行に追加

```
export DOTNET_ROOT=$HOME/dotnet
export PATH=$PATH:$DOTNET_ROOT
```

  - 動作確認

    - バージョン確認

```
$ dotnet -v
Unknown option: -v
.NET SDK (5.0.202)
使用法: dotnet [runtime-options] [path-to-application] [arguments]
...
```

    - 開発実行確認

```
$ dotnet new console -o helloworld
cd helloworld
dotnet run
```

- 参考
  - 【C#】RaspberryPi 3に.NET Coreを入れてHello World！\
    https://qiita.com/logikuma/items/de8c987dc2308a96256d
  - Raspberry Pi 4 に .NET 5 SDK をインストールする - matsujirushi's blog\
    https://matsujirushi.hatenablog.jp/
  - Microsoft Docs
    - Debian に .NET をインストールする - .NET\
      https://docs.microsoft.com/ja-jp/dotnet/core/install/linux-debian
    - Ubuntu に .NET をインストールする - .NET\
      https://docs.microsoft.com/ja-jp/dotnet/core/install/linux-ubuntu

> **移行メモ（正誤）**: 元ページでは「Raspberry Pi 4 に .NET 5 SDK を\
> インストールする - matsujirushi's blog」のリンク先が、\
> 直前の Qiita 記事と同一 URL になっていた（コピー時のミスと思われる）。\
> 記事タイトルからブログのトップ URL に置き換えた。

> **補足（現在の推奨インストール手順）**: 上記は tar.gz を展開する手動インストールだが、\
> 現在は次の方法が使える。
>
> - **`dotnet-install.sh`**（Microsoft 提供のスクリプト）\
>   `curl -sSL https://dot.net/v1/dotnet-install.sh | bash -s -- --channel 8.0`
> - **APT パッケージ**（Debian / Ubuntu）\
>   Raspberry Pi OS（64bit）であれば、パッケージ フィードから導入できる。
>
> また、**.NET 5 はサポートが終了**しているため、\
> 現在は LTS（.NET 8 など）を選ぶこと\
> （→ [.NET Coreバージョンアップ](MS_DotNetCoreUpgrade)）。\
> 64bit 版の Raspberry Pi OS を使えば `linux-arm64` が選べるため、\
> 後述の armv7 制約も回避できる。

#### On Docker

（.NET Core On Docker On Rasbian）\
Rasbian 上の [.NET Core](MS_DotNetCore) の Docker コンテナで、helloworld をやってみる（た）。

- 以下、試行錯誤の上に解ったこと。\
  `dotnet/dotnet-docker` をそのまま使用して動作確認をすると、\
  `Dockerfile.debian-arm32` が Rasbian 上で動作したので切り分けができた。

  - 先ず、正規の、.NET 用の Dockerfile を探す。\
    https://github.com/dotnet/dotnet-docker/blob/main/samples/dotnetapp/

  - CPU アーキテクチャ、OS 毎に異なる Dockerfile を使用する。
    - ARM32 / 64 イメージを x64 マシンでビルド出来るが、実行は出来ないらしい。
    - [Raspberry Pi 3 は arm64 だが、Raspbian 上では、armv7 互換モードで動作する。](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Rasbian#wb820e65)

  - `*.csproj` ファイルや Dockerfile があるフォルダに、\
    `bin` や `obj` フォルダがあると原因不明のエラーが発生するので、\
    コレ等のフォルダを削除してから作業を行う必要がある。

  - 以下、ビルド ～ プッシュ作業は、\
    Windows 上で実施（Rasbian 上での作業は[コチラ](#rasbian-上でdockerビルド)）

- .NET 5 用の Dockerfile で[前述の helloworld](#net-core) を Docker ビルドしてみる。\
  https://github.com/dotnet/dotnet-docker/blob/main/samples/dotnetapp/Dockerfile

  - `helloworld` ディレクトリに移動（CD）し、
  - 初めに、`bin` や `obj` フォルダを削除する。
  - 上記の、.NET 用の Dockerfile を配置する。\
    （この際、エントリポイントのプロジェクト名のみ書き直す。）
    - 変更前: `dotnetapp`
    - 変更後: `helloworld`

  - 以下の [Docker コマンド](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Docker%E3%82%B3%E3%83%9E%E3%83%B3%E3%83%89)でビルドする。

```
docker build -t helloworld .
```

  - ビルドしたコンテナを実行してみる。

    - コンテナの確認

```
>docker images
REPOSITORY    TAG     IMAGE ID ...
helloworld    latest  XXXXXXXX ...
```

    - コンテナの実行

```
docker run helloworld
Hello World!
```

- コンテナを Docker Hub にプッシュして、Rasbian 上で実行してみる。

  - Docker Hub にプッシュ

```
>docker tag XXXXXXXX osscjpdevinfra/helloworld:latest

>docker login
Authenticating with existing credentials...
Login Succeeded

>docker push osscjpdevinfra/helloworld:latest
```

  - コンテナの実行

    - PC 上で実行（ローカルのイメージを消してから、Docker Hub から Pull して実行）

```
>docker rmi XXXXXXXX -f
...
Deleted: sha256:...

>docker run osscjpdevinfra/helloworld:latest
Unable to find image 'osscjpdevinfra/helloworld:latest' locally
latest: Pulling from osscjpdevinfra/helloworld
...
Status: Downloaded newer image for osscjpdevinfra/helloworld:latest
Hello World!
```

    - Rasbian 上で実行\
      以下のように、`exec format error` が起きる。\
      （イメージは、`linux/amd64` だが、Rasbian は `linux/arm/v7` と表示される）。

```
$ docker run osscjpdevinfra/helloworld:latest
Unable to find image 'osscjpdevinfra/helloworld:latest' locally
latest: Pulling from osscjpdevinfra/helloworld
...
Status: Downloaded newer image for osscjpdevinfra/helloworld:latest
WARNING: The requested image's platform (linux/amd64) does not match the detected host platform (linux/arm/v7) and no specific platform was requested
standard_init_linux.go:219: exec user process caused: exec format error
```

- .NET 5 用の Dockerfile を `Dockerfile.debian-arm32` に変えて、同様にやってみる。\
  https://github.com/dotnet/dotnet-docker/blob/main/samples/dotnetapp/Dockerfile.debian-arm32

  - PC 上で実行\
    動かない（イメージは、`linux/arm` だが、PC は `linux/amd64` と表示される）。

```
>docker run osscjpdevinfra/helloworld:net50-debian-arm32
WARNING: The requested image's platform (linux/arm) does not match the detected host platform (linux/amd64) and no specific platform was requested
A fatal error occurred, the folder [/usr/share/dotnet/host/fxr] does not contain any version-numbered child folders
```

  - Rasbian 上で実行（Docker Hub 経由）\
    動いた（なお、`debian-arm64` だと PC 上で動いて、Rasbian 上で動かない）。

```
$ docker run osscjpdevinfra/helloworld:net50-debian-arm32
Unable to find image 'osscjpdevinfra/helloworld:net50-debian-arm32' locally
net50-debian-arm32: Pulling from osscjpdevinfra/helloworld
...
Digest: sha256:558763682161963dfc72879e17220ae62e0767b7727261a4219de840cf3c1439
Status: Downloaded newer image for osscjpdevinfra/helloworld:net50-debian-arm32
Hello World!
```

> **補足（現在は `buildx` でマルチ アーキテクチャ ビルドができる）**: 著者が\
> 「アーキテクチャ毎に Dockerfile を使い分ける」形で解決している問題は、\
> 現在は **Docker Buildx** で一括して扱える。
>
> ```
> docker buildx build --platform linux/amd64,linux/arm/v7,linux/arm64 \
>   -t osscjpdevinfra/helloworld:latest --push .
> ```
>
> これで**マルチ アーキテクチャ イメージ（マニフェスト リスト）**が作られ、\
> `docker run` した側のアーキテクチャに応じたイメージが自動的に選ばれる。\
> 本ページで起きている `exec format error` は起こらなくなる。
>
> また、.NET 側も `--platform` を意識した書き方が推奨されており、\
> `$TARGETARCH` を使って 1 つの Dockerfile で済ませられる。\
> 本ページの試行錯誤は、**この仕組みが整う前の記録**として読むとよい。

#### Rasbian 上でDockerビルド

- 同様に、`Dockerfile.debian-arm32` を使用して Docker ビルド

```
$ docker build -t helloworld:hoge .
...
Successfully tagged helloworld:hoge
```

- Rasbian 上で実行（ローカル実行）

```
$ docker run helloworld:hoge
Hello World!
```

#### Visual Studio Code

本格的な開発のため、[Visual Studio Code](MS_VisualStudioCode) 環境を作ってみる。

- [コチラに Linux 上で構築した実績があるので](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?VM%E8%B5%B7%E5%8B%95%E5%BE%8C%E3%81%AE%E9%96%8B%E7%99%BA%E7%92%B0%E5%A2%83%E3%81%AE%E3%82%BB%E3%83%83%E3%83%88%E3%82%A2%E3%83%83%E3%83%97%EF%BC%88Linux%EF%BC%89#xa15e19f)、早速、真似てみる。

- が、ダメ。確かに、ARM32 だしね。... と言う事で、ググると以下が出てくる。
  - Raspberry Pi OS に Visual Studio Code をインストールする - Qiita\
    https://qiita.com/hikaru__m/items/09ac6b38a42e53074bbf

```
$ sudo apt update
$ sudo apt install code
```

- 無事インストールできたので、\
  [前述の helloworld](#net-core) をデバッグ実行できるようにする。

  - SSH からではなく、デスクトップか VNC からアクセスする。
  - `helloworld` フォルダを右クリックし、[Visual Studio Code](MS_VisualStudioCode) を開く。
  - エクステンションから、[CSharp for Visual Studio Code](MS_CSharpForVSCode) をインストールする。
  - ブレークポイントを設定して、［F5］実行を行ってみようと、\
    ［create a launch.json file］を押下したが、以下が出てダメ。

```
The C# extension for Visual Studio Code (powered by OmniSharp) is incompatible on linux armv7l
```

    - Feature request: support Linux ARM / ARM64 Issue #2771 · OmniSharp/omnisharp-vscode\
      https://github.com/OmniSharp/omnisharp-vscode/issues/2771

※ ... と言う事で、現時点の結論としては、[OmniSharp](MS_OmniSharp) の ARM 対応待ち。

> **移行メモ（この制約は解消された）**: 著者が「ARM 対応待ち」としていた件は、\
> その後解消している。
>
> - **C# 拡張機能が OmniSharp から C# Dev Kit / Roslyn ベースへ移行**し、\
>   **linux-arm64 がサポート対象**になった。
> - Raspberry Pi OS の **64bit 版**を使えば、\
>   VS Code 上でのデバッグ実行が可能である。
>
> ただし、**armv7（32bit）は依然としてサポート対象外**であるため、\
> 本ページの前提（32bit の Raspbian）のままでは解決しない。\
> **64bit 版の OS を選ぶ**ことが実質的な解決策になる。\
> なお、[Visual Studio Code Docker extension](MS_VSCodeDockerExtension) で触れた\
> **Dev Containers / Remote - SSH** を使い、\
> **編集は手元の PC、実行だけ Raspberry Pi 側**という構成にする手もある。

### オプション

#### リモートデバッグ（通常）

- [Visual Studio Code のローカル・インストール](#visual-studio-code)がダメだったので、リモートデバッグ。
  - [Visual Studio Code](MS_VisualStudioCode) なら `launch.json` を使う。
  - [Visual Studio](MS_VisualStudio) なら、`launch.json` を使用せずに接続可能。

- [Visual Studio](MS_VisualStudio) での手順\
  [WSL上での.NET Core開発 > Visual Studio からデバッガをアタッチする方法](MS_DotNetCoreOnWSL)を参考に。
  - Rasbian 上で、ConsoleApp を `dotnet run` しておく。\
    （必要に応じて、`Console.ReadKey` 等を仕込んでおく）
  - 上記を参考に、Windows の [Visual Studio](MS_VisualStudio) からデバッガをアタッチする。
  - デバッグ対象ファイルを開いて、ブレークポイントを指定する。
  - キーを押下し、`Console.ReadKey` を通過させてブレークする。

  - [Visual Studio](MS_VisualStudio) では、以下は不要だった。
    - PuTTY（`MS_PuTTY.md`）のインストールや設定
    - `vsdbg` のインストールや設定
    - `launch.json` の作成

- [Visual Studio Code](MS_VisualStudioCode) での手順\
  未検証（PuTTY（`MS_PuTTY.md`）入れたりするのが大変なので...）

- 参考
  - Raspberry Pi(Raspbian)上で動く .NET Core2.1アプリをリモートデバッグする - Qiita\
    https://qiita.com/HiroyukiSakoh/items/ec947802dd2f69a38e8b

#### リモートデバッグ（コンテナ）

- SSH を仕込んだベースイメージを [Docker ビルドして、Docker Hub にプッシュする。](#on-docker)
- デバッグ対象のコンテナを [Docker ビルドして、Docker Hub にプッシュする。](#on-docker)
- `2222:22` とマッピングした SSH ポートを使用してリモートデバッグする。

- 参考
  - VisualStudio2017でリモートデバッグ - Qiita\
    https://qiita.com/alicial/items/cec59bea773b8058e7ba

#### GUIサポート

GUI に関しては、

- [Mono On Rasbian](MS_MonoOnRaspbian) を参照。
- 最近は、[Gtk Sharp の .NET Core サポート](MS_GtkSharp)も出てきている。

### 実装

[Windows 10 IoT Core での実装](MS_Windows10IoTCore)を参考にして実装してみよう。

#### Lチカを実装する。

- ライブラリの名前空間が違うので、コードも少々変わる。

```csharp
using System;
using System.Device.Gpio;
using System.Threading;

namespace DotNet_LChika
{
    class Program
    {
        static void Main(string[] args)
        {
            /// GpioPin #5は青色
            /// GpioPin #6は白色
            int pin = 6;

            GpioController controller = new GpioController();
            controller.OpenPin(pin, PinMode.Output);

            int lightTimeInMilliseconds = 1000;
            int dimTimeInMilliseconds = 200;

            while (true)
            {
                Console.WriteLine($"Light for {lightTimeInMilliseconds}ms");
                controller.Write(pin, PinValue.High);
                Thread.Sleep(lightTimeInMilliseconds);
                Console.WriteLine($"Dim for {dimTimeInMilliseconds}ms");
                controller.Write(pin, PinValue.Low);
                Thread.Sleep(dimTimeInMilliseconds);
            }
        }
    }
}
```

- [Docker ビルドして、Docker Hub にプッシュする。](#on-docker)

- Rasbian 上でコンテナを実行（[Device アクセスを有効化して起動](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Docker%20On%20Rasbian#y031f6c7)）

```
docker run --device /dev/gpiomem --privileged osscjpdevinfra/dotnet_lchika:net50-debian-arm32
```

> → 無事、動作した。

- [コンテナをリモート・デバッグ](#リモートデバッグコンテナ)する場合

```
docker run -p 2222:22 --device /dev/gpiomem --privileged osscjpdevinfra/dotnet_lchika:net50-debian-arm32
```

> → 未検証...

> **補足（`--privileged` は最小権限に絞れる）**: 上記は\
> `--device /dev/gpiomem` と `--privileged` を併用しているが、\
> **`--privileged` はホストのほぼ全権限をコンテナに与える**ため、\
> 本番運用では避けたい。\
> GPIO へのアクセスだけなら、`--device /dev/gpiomem` の指定と\
> 適切なグループ（`--group-add`）で足りることが多い。\
> 切り分けの段階で `--privileged` を使い、\
> **動いたら削っていく**のが安全な進め方になる。

#### LCDに文字を表示する。

- [LCDに文字を表示する。](MS_Windows10IoTCore)

→ 未検証だが、多分動く。

#### センサーからデータを取得する。

- [センサーからデータを取得する。](MS_Windows10IoTCore)

→ 未検証だが、多分動く。

### Windows 10 IoT Core

- [Windows 10 IoT Core](MS_Windows10IoTCore)

## 参考

- 詳説 .NET 5 のIoTサポート\
  https://www.slideshare.net/TakashiMatsuoka2/net-5-iot

### Qiita

- 【C#】RaspberryPi 3に.NET Coreを入れてHello World！\
  https://qiita.com/logikuma/items/de8c987dc2308a96256d
- Raspberry Pi(Raspbian)上で動く.NET Core2.1アプリをリモートデバッグする\
  https://qiita.com/HiroyukiSakoh/items/ec947802dd2f69a38e8b
- ASP.NET Core webアプケーションを公開する\
  https://qiita.com/takmot/items/ce3b6780e4e58c17d1a4
- Raspberry Pi C#でLチカ\
  https://qiita.com/tana_/items/f24c861827179811f912
- C#でもIoTできるんだって！！ RaspberryPiとC#使ってラジコン？的なの作る。\
  https://qiita.com/Earthfreedom/items/1fd4194ccff4166782c9

### CodeZine（コードジン）

#### ラズベリーパイをつかったセンサープログラミング超入門連載一覧

https://codezine.jp/article/corner/606

- Raspberry Piで電子工作をはじめよう！～まずはRasbian（OS）のセットアップから (1/6)\
  https://codezine.jp/article/detail/9027
- オームの法則覚えてますか？ 電子工作の基礎を身につけ、Raspberry PiでLEDを光らせよう (1/3)\
  https://codezine.jp/article/detail/9128

#### C#ではじめるラズパイIoTプログラミング連載一覧

https://codezine.jp/article/corner/792

- C#でもラズパイIoTができる！ .Net Coreで環境構築しよう\
  https://codezine.jp/article/detail/11677
- C#でラズパイのGPIOを操作しよう～LEDを点灯させる\
  https://codezine.jp/article/detail/11733
- C#でラズパイに接続したディスプレイを制御してみよう\
  https://codezine.jp/article/detail/11777
- C#でラズパイに接続したOLEDディスプレイに文字を描こう\
  https://codezine.jp/article/detail/11793
- C#でラズパイに接続した温湿度センサーで計測しよう\
  https://codezine.jp/article/detail/11995

### Microsoft

#### Microsoft Docs

- .NET の IoT ライブラリのドキュメント\
  https://docs.microsoft.com/ja-jp/dotnet/iot/
- .NET IoT ライブラリを使用して IoT デバイス用のアプリを開発する\
  https://docs.microsoft.com/ja-jp/dotnet/iot/intro
- チュートリアル
  - LED を点滅させる\
    https://docs.microsoft.com/ja-jp/dotnet/iot/tutorials/blink-led
  - LCD にテキストを表示する\
    https://docs.microsoft.com/ja-jp/dotnet/iot/tutorials/lcd-display
  - センサーから環境条件を読み取る\
    https://docs.microsoft.com/ja-jp/dotnet/iot/tutorials/temp-sensor

#### GitHub

- dotnet/iot:\
  This repo includes .NET Core implementations for various IoT boards, chips, displays and PCBs.\
  https://github.com/dotnet/iot

### 開発基盤部会 Wiki

- [Rasbian](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Rasbian)
- [Docker On Rasbian](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Docker%20On%20Rasbian)

### 本 Wiki 内

- [.NET Core](MS_DotNetCore)
- [.NET On Rasbian](MS_DotNetOnRaspbian)
- [Mono On Rasbian](MS_MonoOnRaspbian)
- [Windows 10 IoT Core](MS_Windows10IoTCore)
- [.NET CoreのDockerfile](MS_DotNetCoreDockerfile)
- [WSL上での.NET Core開発](MS_DotNetCoreOnWSL)

---

Tags: インフラストラクチャ, IoT, Linux, .NET開発, .NET Core
