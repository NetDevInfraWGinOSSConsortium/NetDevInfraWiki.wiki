# 新規プロジェクトのセットアップ

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > 新規プロジェクトのセットアップ

## 概要

Open 棟梁のサンプルを起点に、基盤 DLL を参照する標準構成のプロジェクトをゼロから立ち上げる手順。

- スキル `opentouryo-project-setup`（入口）と、その配下の 5 つのスキルで、**エージェントが全工程を実行できる**。
- net48 / net10.0 の両方に対応する。
- 基盤（Open 棟梁のフレームワーク）はバイナリ提供が前提で、ビルドした DLL を参照する。

## 詳細

### 全体の流れ

```
①② 作りたいサンプルと、取得元（固定タグ / develop）を選ぶ   → opentouryo-project-setup-selection
③  基盤 DLL をビルドして OpenTouryoAssemblies\ へ置く        → opentouryo-project-setup-build
④⑤ サンプルを取り出し、.csproj の参照（HintPath）を張り替える → opentouryo-project-setup-core
⑥⑦ resource の移設、config のパス張替、.gitignore、ビルド・実行の検証 → opentouryo-project-setup-config
（選択）ローカルの DB を Docker で用意する                     → opentouryo-project-setup-db
```

### ① 起点のサンプル

| 作りたいもの | サンプル | ランタイム |
| --- | --- | --- |
| ASP.NET MVC | `WebApp_sample\MVC_Sample`（net10.0 は `Backend\MVC_Sample`） | net48 / net10.0 |
| Web Forms | `WebApp_sample\WebForms_Sample` | net48 のみ |
| Windows Forms（2 層 C/S） | `2CS_sample\2CSClientWin_sample` | net48 / net10.0 |
| WPF（2 層 C/S） | `2CS_sample\2CSClientWPF_sample` | net48 / net10.0 |
| 3 層リッチクライアント | `WS_sample\WSClient_sample\WSClientWin_sample` ほか | net48 |
| バッチ | `Bat_sample\SimpleBatch_sample`（再実行可能な `RerunnableBatch_sample` ほか） | net48 / net10.0 |
| CLI | `CLI_sample\Simple_CLI`（認証付きの派生あり） | net10.0 のみ |

- 系列を全部提示し、さらに系列内の派生も提示して選ばせる（エージェントに勝手に決めさせない）。
- Web Forms と net48 の MVC は、Web サービス（3 層）への依存がある。必要なら取り出し後に[サンプルの変形](OTR_ProjectTransform)で切り離す。
- リッチクライアント系は、基盤の追加ビルド（`OpenTouryo.Business.RichClient`）が要る。

### ⑥ 構成

- resource（定義ファイル・SQL・ログ設定など）をプロジェクトに移し、config のパスを環境変数 `%OT_RESOURCE_ROOT%` 方式に張り替える。\
  `%変数%` は Open 棟梁が展開する（[外部パラメタ（構成）](OTR_ConfigParameter)）。
- 最後にビルドと実行で検証する。

### DB

既存の DB が無ければ、[LocalServicesOnDocker](https://github.com/NetDevInfraWGinOSSConsortium/LocalServicesOnDocker) で SQL Server などを Docker で用意する。\
コンテナはメモリを節約して 1 つずつ起動し、終わったら止める。

### 既存のプロジェクトに追加する場合

- 既存の成果（取り出し済みのサンプル、resource、config、`OpenTouryoAssemblies\`）を上書きしない。衝突しうるなら意図を確認してから進める。
- 同じランタイムなら、③の基盤ビルドは流用できる（リッチクライアント系は例外）。
- フォルダ名は固定の規則にする（net48 は元のサンプル名、net48 版もあるサンプルの net10.0 版は `_Core` を付ける）。

### コーディング・エージェントに任せる場合

- エージェントに「`opentouryo-project-setup` で新規プロジェクトを立ち上げて」と依頼し、サンプルと取得元の選択だけを人が行う。
- 親クラス2 をカスタマイズするなら、③のビルドに関わる（[親クラス2 のカスタマイズ](OTR_Base2Customize)）。

## 参考

- [コーディング・エージェント用アセットの導入](OTR_CodingAgentAssets)
- [サンプルの変形](OTR_ProjectTransform)
- [Docker対応](OTR_DockerSupport)

---

Tags: 再構築
