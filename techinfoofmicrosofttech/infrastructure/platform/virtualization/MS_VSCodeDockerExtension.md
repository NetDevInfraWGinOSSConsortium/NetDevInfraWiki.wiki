# Visual Studio Code Docker extension

- 戻る（[Visual Studio Code](MS_VisualStudioCode)、[Visual Studio Tools for Docker](MS_VSToolsForDocker)、[Docker for Windows](MS_DockerForWindows)）
  - Visual Studio Code Docker extension
  - [Docker Desktop for Windows](MS_DockerDesktopForWindows)
  - [ASP.NET Coreのデプロイ](MS_ASPNETCoreDeployment)（[ASP.NET Core](MS_ASPNETCore) 内）

## 概要

- [Visual Studio Tools for Docker](MS_VSToolsForDocker) の [Visual Studio Code](MS_VisualStudioCode) 版みたいなもの。

- しかし、何が何だか解らない...。
  - Docker for Visual Studio Code
  - Visual Studio Code Docker extension x.x
  - Docker extension x.x for Visual Studio Code
  - Visual Studio [Code Remote - Containers] extension

  > どれが正式名称？其々、同じものなの違うものなの？

- と言う事で、以下の辺りを確認すると、
  - https://marketplace.visualstudio.com/VSCode
  - https://marketplace.visualstudio.com/publishers/Microsoft

- 恐らく、

  > Remote - Containers - Visual Studio Marketplace\
  > https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers

  > がソレ（題記）なのではないか？と解る。

※ 上記を確認すると[Remote Debug](MS_DotNetCoreOnWSL) 用の Extension が多く、\
　 Visual Studio Code Remote Development Extension Pack として纏まっている模様。\
　 https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.vscode-remote-extensionpack

- Remote - SSH\
  https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-ssh
- Remote - WSL\
  https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-wsl
- Remote - Containers

> **補足（著者の疑問への回答：これらは別物である）**: 名前が紛らわしいが、\
> **2 つの異なる拡張機能**が存在する。著者が「恐らくソレ」と推測した\
> Remote - Containers は、実は別の方である。
>
> | 拡張機能 | ID | 何をするもの |
> | --- | --- | --- |
> | **Docker**（現 Container Tools） | `ms-azuretools.vscode-docker` | **Docker を操作する**。Dockerfile の編集支援、イメージ／コンテナの一覧と操作、レジストリへのプッシュ |
> | **Dev Containers**（旧 Remote - Containers） | `ms-vscode-remote.remote-containers` | **コンテナの中で開発する**。VS Code 本体をコンテナ内に接続し、開発環境ごとコンテナ化する |
>
> つまり、
>
> - 「Docker for Visual Studio Code」「Visual Studio Code Docker extension 1.0」は\
>   **前者**（`ms-azuretools.vscode-docker`）を指す。\
>   本ページの[参考](#参考)に挙がっている記事はすべてこちら。
> - 「Remote - Containers」は**後者**で、現在は **Dev Containers** に改称。
>
> 前者が [Visual Studio Tools for Docker](MS_VSToolsForDocker) の VS Code 版にあたり、\
> 後者は WSL / SSH と並ぶ **Remote Development** 系列の 1 つである。\
> 著者が「Remote Debug 用の Extension が多く…」と気づいているとおり、\
> Remote - Containers は Remote Development Extension Pack に含まれる。

> **移行メモ（名称のその後）**: 上記のうち、
>
> - **Remote - Containers → Dev Containers** に改称
> - **Remote - WSL → WSL** に改称
> - **Docker 拡張 → Container Tools** に改称（Docker 以外のランタイムにも対応）
>
> となっている。

## 詳細

- [Visual Studio Tools for Docker](MS_VSToolsForDocker)、[Visual Studio Kubernetes Tools](MS_VSKubernetesTools) をやった感想として、

  - ショートカットできないので [Docker](MS_ContainerTechnology) を素で触れるようにしておいたほうが良い。
  - [Docker](MS_ContainerTechnology) を理解した上での操作簡略化という意味では、OK かと思う。

- さて、評価しようと思ったら、以下のような Blog があった。コレ見りゃエエやん！

  - DockerとRemote Containersでの開発環境が最高過ぎる - Sweet Escape\
    https://www.keisuke69.net/entry/2020/06/04/145719

> **補足（Dev Containers の要点）**: 上記 Blog が扱っている\
> Dev Containers（旧 Remote - Containers）の肝は、\
> リポジトリに **`.devcontainer/devcontainer.json`** を置くことで\
> **開発環境そのものをコードとして共有できる**点にある。
>
> - SDK やツールのバージョンがチーム全員で揃う\
>   （「自分の PC では動く」が起きにくい）
> - 新規参入者は clone してコンテナを開くだけで環境が整う
> - ホスト側を汚さずに、案件ごとに別のバージョンを共存できる
>
> これは[移行性評価作業](MS_MigratabilityAssessmentTasks)で言えば、\
> **環境構築作業そのものを再現可能にする**取り組みにあたる。\
> なお、GitHub Codespaces も同じ `devcontainer.json` を使う。

> **補足（著者の「素で触れるようにしておいたほうが良い」について）**: この指摘は\
> 現在も有効である。GUI ツールはコンテナの状態を見やすくするが、\
> **ビルドが失敗した／コンテナが起動しない**といった場面では\
> 結局 `docker build` / `docker logs` / `docker inspect` を\
> 直接叩いて切り分けることになる。

## 参考

- 「Docker for Visual Studio Code」が正式版に、Visual Studio Codeの拡張機能。\
  WSL 2環境のDockerコンテナに対応 － Publickey\
  https://www.publickey1.jp/blog/20/docker_for_visual_studio_codevisual_studio_codewsl_2docker.html

- Visual Studio Code Dockerエクステンション1.0登場 | マイナビニュース\
  https://news.mynavi.jp/article/20200318-997871/

- Microsoft、「Visual Studio Code」向け「Docker」拡張機能を正式リリース - 窓の杜\
  https://forest.watch.impress.co.jp/docs/news/1241435.html

### Microsoft

- Visual Studio Code Docker extension 1.0 - Better than Ever! | Visual Studio Blog\
  https://devblogs.microsoft.com/visualstudio/visual-studio-code-docker-extension-1-0-better-than-ever/

- Container tools extension for Visual Studio Code\
  https://code.visualstudio.com/docs/containers/overview

### Qiita

- VSCode Remote Containerが良い\
  https://qiita.com/d0ne1s/items/d2649801c6f804019db7
- VS CodeのRemote Containersを使ってコンテナ内で開発する\
  https://qiita.com/takenoco82/items/39d1d9575a1249ef8e7b

### Azure Container Instances (ACI)

- [Azure Container Instances (ACI)](MS_AzureContainerInstances)

### 本 Wiki 内

- [Visual Studio Code](MS_VisualStudioCode)
- [Visual Studio Tools for Docker](MS_VSToolsForDocker)
- [Visual Studio Kubernetes Tools](MS_VSKubernetesTools)
- [Docker for Windows](MS_DockerForWindows)
- [コンテナ技術](MS_ContainerTechnology)
- [.NET CoreのDockerfile](MS_DotNetCoreDockerfile)

---

Tags: .NET開発, .NET Core, Hyper-V, 仮想化
