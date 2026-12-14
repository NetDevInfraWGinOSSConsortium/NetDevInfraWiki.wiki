# バージョンアップの進め方

- [TOP](OTR_FrontPage) > [リリース](OTR_Release) > バージョンアップの進め方
  - [リリース・エンジニアリング](OTR_ReleaseEngineering)
  - [Open 棟梁のリリース情報](OTR_ReleaseInfo)

## 概要

フレームワークは、アプリケーションのライフサイクルの間、継続的にバージョンアップさせていく必要がある。\
本ページは、**Open 棟梁を使ったアプリケーション**で、次の 2 つを行う方法を整理する。

- **Open 棟梁のバージョンアップ**：新しいリリースのライブラリ・テンプレートを取り込む。
- **targetFramework のバージョンアップ**：アプリケーションの .NET のバージョンを上げる（net48 → net10.0 を含む）。

## 詳細

### 進め方

1. **机上で影響を調べる。** [リリース情報](OTR_ReleaseInfo)の「後方互換性に影響する変更」と、[詳細なリリース情報](OTR_ReleaseDetails03)を読む。
2. **バージョンアップ（とマイグレーション）を行う。**
3. **テストに問題が無ければリリースする。**

Open 棟梁は、基本的に**後方互換性を維持している**ので、アプリケーションへの影響は小さい。

- バージョンアップの影響は、**テンプレート（サンプル）のタグ間の差分**を取れば、ある程度は分かる。
- Web Forms や Windows Forms で開発した .NET Framework 版の B 層・D 層は、.NET（Core）版にほぼそのまま載せられた。

### Open 棟梁のバージョンアップ

#### ライブラリ

| 時期 | 方法 |
| --- | --- |
| 02-00 以前 | `root\programs\C#\Frameworks` 以下のライブラリを、最新のものに差し替える |
| 02-10 〜 03-00 | NuGet パッケージを更新する（テンプレートは NuGet 参照） |
| 03-10 以降 | テンプレート（OpenTouryoTemplates）が終了したため、**本体リポジトリのサンプルを基に取り込む**。ライブラリは NuGet パッケージ（`net48` / `net10.0`）でも、ソースからのビルドでもよい |

#### テンプレート側

- 必要に応じて、テンプレート（サンプル）側の修正を取り込む。
- 取り込みが難しい場合は、**最新のテンプレートに、既存の P / B / D 層のロジックを載せ替える**方が楽なことがある。

### targetFramework のバージョンアップ

#### .NET Framework 版

1. 新しい Visual Studio でソリューション・ファイル（`*.sln`）を開く（アップグレード・ウィザードが起動することがある）。
2. プロジェクトのプロパティで、targetFramework を新しいバージョンに変える。\
   `app.config`・`web.config`・`packages.config` にも変更が入るので、`*.csproj` の直接の書き換えより、プロパティ画面を使う方が安全である。\
   変更漏れは、`targetFramework` を Grep して確かめる。
3. `web.config` の `compilation` と `httpRuntime` の `targetFramework` を変える。
4. 全てのソリューションをビルドし、ワーニング（後方互換の打ち切りの予告）とエラー（API の削除）に対応する。
5. ASP.NET では、配置先のアプリケーション・プールの .NET のバージョンが変わることがある。

#### .NET（Core）版

プロジェクト・ファイル（SDK 形式）・パッケージ管理・ビルド・システムが整理され、.NET Framework 版より大分簡単になった。

- `*.csproj` の `TargetFramework` を変え、NuGet の参照を新しいランタイムに合わせて上げる。
- Open 棟梁自身は、net8.0 → net10.0 の移行を 03-20 で行った（.NET 10 のワーニングとエラーへの対応のみ）。
- 2026-11-10 に .NET 11 が出た（STS。サポートは 24 か月）。同じ日に、.NET 8（LTS）と .NET 9（STS）のサポートが終わった（報道による。Microsoft のサポート ポリシーの一次情報は未確認）。\
  .NET 8 のままのアプリは、.NET 10（LTS。2028-11 まで）へ上げる。Open 棟梁の 03-20 以降は net10.0 なので、移行先と揃う。\
  STS（.NET 11）に追従するかは、Open 棟梁では決めていない。LTS の間で上げるなら、次は .NET 12 になる。

#### net48 から .NET（Core）へ

- B 層・D 層は、ほぼそのまま載る。**P 層は載せ替え**になる（Web Forms は .NET にない。MVC は ASP.NET Core MVC へ）。
- `BinaryFormatter`（`BinarySerialize`）は .NET 9 で削除されたため、net10.0 側では使えない（03-10・03-20 で関連機能を整理した）。
- 設定は `app.config` / `web.config` から `appsettings.json` へ移る（[外部パラメタ（構成）](OTR_ConfigParameter)、[.NET版の初期化処理](OTR_DotNetCoreInitialization)）。

#### 注意点

- **サードパーティ製品の後継の有無と、インターフェイスの変更**が、工数の増加に繋がることがある。
- Open 棟梁のバージョンアップをしない場合は、単純に新しい機能が使えないだけである。

### コーディング・エージェントに任せる場合

バージョンアップは、エージェントに向いた作業である（差分の調査と機械的な置き換えが多い）。

- **先に、タグ間の差分から影響を洗い出させる。** [詳細なリリース情報](OTR_ReleaseDetails03)の「後方互換性に影響する変更」を入力にする。
- 置き換えは、**シグネチャの変更・名前空間の変更・既定値の変更**の 3 種に分けて行わせる。\
  既定値の変更（例：SAML2 の署名の既定 SHA1 → SHA256）は、コンパイルが通っても振る舞いが変わる。
- 検証は、リポジトリの `1_BuildAll.ps1` → `2_RunAllTests.ps1` → `3_SmokeTest.ps1` と同じ型を、アプリケーション側にも用意しておくとよい。
- 移行のプロンプトは、OpenTouryoCodingAgentAssets の `src/docs/prompt` を参照。

## 参考

- [Open 棟梁のリリース情報](OTR_ReleaseInfo)
- [Open棟梁のバージョン番号付与ポリシー](OTR_VersioningPolicy)
- [.NETバージョンアップ](MS_DotNetVersionUpgrade)
- [移行・マイグレーション](MS_Migration)
- OSSコンソーシアム
  - .NETがLinux上でも動作する。.NET Core移行とOpen棟梁の.NET Core対応情報（`https://www.osscons.jp/jovxsnjzb-537/`）
  - .NET Core2.0移行の移行性に関する報告（`https://www.osscons.jp/jofbwaon0-537/`）
  - 【Open棟梁】新テンプレートへの乗せ換え移行方式の手順（`https://www.osscons.jp/jo28c2iki-537/`）
  - 「Open棟梁」を .NET Core 3.0 から、.NET Core 3.1 へアップグレードしてみる。（`https://www.osscons.jp/jov00r1c7-537/`）

---

Tags: 再構築
