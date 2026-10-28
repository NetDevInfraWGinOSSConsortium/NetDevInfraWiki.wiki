# リリース・エンジニアリング

- [TOP](OTR_FrontPage) > [リリース](OTR_Release) > リリース・エンジニアリング
  - [Open 棟梁のリリース情報](OTR_ReleaseInfo)
  - [汎用認証サイトのリリース情報](OTR_MPASReleaseInfo)
  - [バージョンアップの進め方](OTR_VersionUpgrade)

## 概要

OpenTouryoProject で、リリースするまでの流れを整理する。

- OpenTouryo リポジトリは、**検証を 3 本のスクリプトに機械化**し、**どこまでをエージェントが行い、どこからを人が行うか**を決めている
  （リポジトリの `root/programs/RELEASE.md` が一次情報）。
- MultiPurposeAuthSite（汎用認証サイト）リポジトリは、**OpenTouryo のタグを参照してビルドする**ため、OpenTouryo の後にリリースする。
- リリース情報は、**利用者向けのリリース情報**と、**タグ間の差分から作る詳細なリリース情報**の 2 段で作る（本ページの「リリース情報の作成」）。

## 詳細

### 全体の流れ

| # | 段階 | OpenTouryo | MultiPurposeAuthSite |
| --- | --- | --- | --- |
| 1 | 修正・変更 | Milestone の Issue に対応する（`develop` ブランチ） | 同左。OpenTouryo のタグを参照先に設定する |
| 2 | 検証 | `1_BuildAll.ps1` → `2_RunAllTests.ps1` → `3_SmokeTest.ps1`（＋ UI 系の手作業） | `1_BuildAll.ps1` → `2_RunAllTests.ps1`（E2E を含む） |
| 3 | レビュー | `develop` → `master` の PR。**レビュー 1 名 ＋ CI（`build`）の成功が必須** | 同左 |
| 4 | タグ・Release | `master` にリリース版のタグ（`03-30` など）を打ち、GitHub の Release を作る | 同左（`02-10` など） |
| 5 | パッケージ化・公開 | タグのコミットで NuGet パッケージを作り、公開する | なし（テンプレートとして ZIP で取得して使う） |
| 6 | リリース情報 | 利用者向け → 詳細の順に作る | 同左 |

### OpenTouryo リポジトリ

#### 検証は 3 本のスクリプト

```powershell
cd root\programs
.\1_BuildAll.ps1                 # 全ビルド（クリーンから）
.\2_RunAllTests.ps1 -Linux       # 単体テスト（Linux の回を含む。docker が要る）
.\2_RunAllTests.ps1 -Coverage -LocalServicesDir <LocalServicesOnDocker のフォルダ>  # クロス DB とカバレッジ
.\3_SmokeTest.ps1                # サンプルの疎通（30 件）
```

- **順序を守る。** `1_BuildAll.ps1` がテストとサンプルの参照先のアセンブリを更新するため、逆順では古いアセンブリを見ることになる。
- **`-SkipClean` は使わない。** 前回の成果物が残っていると、通ったように見える。
- `1_BuildAll.ps1` は既知の 1 件（ClickOnce の署名エラー `MSB3482`。証明書の無い環境で出る）で終了コードが 1 になる。\
  **終了コードではなく、エラー一覧がその 1 件だけであることを目で確かめる。**
- `2_RunAllTests.ps1` は結果ファイル（`Result*.txt`）を書き換えるが、生の diff は実行日時で全行が変わる。\
  **判定はスクリプトが出す「正規化後の差分」で行う。**
- VB 版は `.\0_RunAll.ps1 -Lang VB` で別に回す。リリースのたびには要らないが、VB 版に手を入れたリリースでは通す。
- UI 系のサンプル（18 本）と GUI のツール（4 本）は、自動化せずに手作業で起動を確かめる\
  （UI Automation の維持費に対して、回帰を見つける力の増分が小さいため）。

#### バージョン番号の更新

```powershell
.\0_SetVersion.ps1 -Version 3.3.0-alpha1 -WhatIf   # 変更内容の確認
.\0_SetVersion.ps1 -Version 3.3.0-alpha1           # プレリリース（develop 段階）
.\0_SetVersion.ps1 -Version 3.3.0                  # 本番（master マージ＋タグの後）
```

- 版の定義は **`Directory.Build.props` の `OpenTouryoVersion`** と、**net48 の `AssemblyInfo.cs` の `AssemblyVersion`** の 2 系統に分かれている。\
  手作業では片方を忘れやすいので、スクリプトで一括して更新する。
- プレリリースのサフィックス（`-alpha1`）はパッケージの版にだけ入り、アセンブリの版には入らない。
- パッケージ化のバッチは、**net48 と net10.0 のアセンブリの版がずれていると停止する**（公開後には直せないため）。
- 番号の付け方は [Open棟梁のバージョン番号付与ポリシー](OTR_VersioningPolicy) を参照。

#### パッケージ化と公開

- **正式版は、`develop` → `master` をマージし、タグを打った後に、そのコミットでパッケージを作る。**\
  パッケージには、作った時のコミットが埋め込まれる（Source Link・シンボル）。同じ版は二度と公開できない。
- **そのコミットを push してから作る。** 未 push だと Source Link が 404 になり、公開後には直せない。
- 公開（`_NuGetPush.bat`）は **API キーを環境変数で渡す**。キーをバッチに直書きしない。公開後はキーを `Revoke` する。
- 詳細は [NuGet導入、NuGet登録](OTR_NuGetIntroduction) を参照。

#### エージェントと人の分担

| 段階 | 実施者 | 理由 |
| --- | --- | --- |
| 準備（サービスの起動、DB の初期化、版の更新） | 人（エージェントは不足を検知して報告まで） | システム設定の変更を伴う |
| 検証（3 本のスクリプト） | **エージェント可** | 失敗しても被害が無く、結果がワーキング ツリーに残るだけ |
| 検証（UI 系・ツール） | 人 | GUI 操作のため |
| パッケージ化 | エージェント可（**指示があるときだけ**） | 公開と地続きのため |
| 公開・Issue のクローズ・後始末 | **人のみ** | 外部公開で取り消しが難しく、API キーを扱う |

> エージェントに検証を任せると、**「既知の NG」で片付けてしまう**誤りが出やすい。\
> 既知として扱ってよいのは、ClickOnce の署名エラーと NuGet の脆弱性警告だけ、と決めておく（`RELEASE.md` 8 節）。

### MultiPurposeAuthSite リポジトリ

- **OpenTouryo のライブラリは、OpenTouryo のタグを ZIP で取得してビルドする**（`root/programs/3_BuildLibsAtOtherRepos.bat` の `branchName`）。\
  リリースでは、この値を**新しい OpenTouryo のタグ**に変える。開発中は `develop` を取得する版（`..InTimeOfDev.bat`）を使う。
- したがって、**OpenTouryo を先にリリースし、そのタグを参照してから** MultiPurposeAuthSite をリリースする。
- 検証は `1_BuildAll.ps1` → `2_RunAllTests.ps1`。E2E テストは DB コンテナ（SQL Server / Oracle / PostgreSQL の 3 方言）を都度起動・停止する。

### その他のリポジトリ

FrontendTemplates・ResourceServerTemplates も、基本的には MultiPurposeAuthSite と同じ流れである。\
OpenTouryoTemplates リポジトリは、03-10 で役割を終えた（Visual Studio 2017・2019 のテンプレートと、NuGet 参照のテンプレートの終了に伴う）。

### GitHub の操作

- **タグ**：各リポジトリの `master` に、リリース版に一致するタグを打つ（`03-20` の形式。`v` は付けない）。
- **Release**：タグに対応する Release を作る。本文は利用者向けのリリース情報の要約とし、本 Wiki の該当節へリンクする。
- **Milestone**：リリースごとに Milestone を切り、Issue を紐づける（03-20 は Milestone なし）。
- **セキュリティ**：Dependabot・CodeQL・Secret scanning のアラートを、リリース前に棚卸しする。\
  **利用者に影響する変更**（非推奨化、既定値の変更など）は Issue に書き、リリース情報から参照する。

### リリース情報の作成

リリース情報は、次の 2 段で作る。

| 段 | 読み手 | 書くこと | 作り方 |
| --- | --- | --- | --- |
| [利用者向け](OTR_ReleaseInfo) | アプリケーションの開発者・PM | サポート終了・追加物件・追加機能・エンハンス・**後方互換性に影響する変更** | Milestone と、下の詳細から要約する |
| [詳細](OTR_ReleaseDetails03) | リードエンジニア・纏め者・コーディング・エージェント | タグ間で、**何が・どこで・なぜ**変わったか。移行時の注意 | **Git のタグ間の差分を読んで**作る |

#### 詳細なリリース情報の作り方

コミット・メッセージは「fixed #NNN」が中心で、それだけでは中身が分からない。**差分そのものを読む。**

1. タグの一覧と日付を取る（`git for-each-ref --sort=creatordate refs/tags`）。
2. 区間ごとに、規模を測る（`git rev-list --count A..B`、`git diff --shortstat A B`、`git diff --dirstat=files A B`）。
3. 区間ごとに、**フレームワーク本体（`Frameworks/Infrastructure`・`Frameworks/Tools`）の追加・削除・改名**を一覧にする\
   （`git diff --name-status -M A B -- <パス>`）。API の追加・廃止はここに出る。
4. Issue 番号ごとに、変更したファイルを集める（`git log --grep="#NNN"` → `git show --name-only`）。\
   ライブラリのコードに触れた Issue は、**差分の本体**（`git show <コミット> -- <パス>`）を読み、**振る舞いの変化**を書く。
5. リポジトリ内の文書（`ANALYSIS.md`・`CONFIGURATION.md` など）で、その Issue 番号を参照している箇所を探し、**意図**を補う。
6. **後方互換性に影響する変更**（シグネチャ・既定値・例外の型・設定キー・名前空間・アセンブリ名の変更）を必ず別に挙げる。
7. 書いた内容から、利用者向けのリリース情報を要約する。

> Issue の本文は GitHub 上にあり、ローカルのクローンには無い。\
> 本 Wiki の詳細なリリース情報は、**ローカルのクローンだけで再現できる**ように、差分とリポジトリ内の文書から作っている。

#### コーディング・エージェントに任せる場合

詳細なリリース情報の下書きは、エージェントに向いている（量が多く、手順が決まっている）。

- **参照系の Git コマンドだけを使わせる**（`log` / `diff` / `show` / `tag`）。
- 区間ごとに「規模 → 構造の変化 → Issue ごとの差分 → 後方互換性」の順で書かせる。
- **コミット・メッセージだけで要約させない。** 差分を読まずに書くと、Issue の題名からの推測になる。
- 人が見るべき点は、**後方互換性に影響する変更の漏れ**と、**未リリース区間（最新のタグ〜`develop`）の扱い**（確定ではないことの明記）。

### 旧手順（廃止）

| 手順 | 時期 | 廃止の理由 |
| --- | --- | --- |
| OpenTouryoTemplates リポジトリへのマージと、WinMerge による差分の突き合わせ | 〜03-00 | 03-10 でテンプレート リポジトリが役割を終えた |
| `packages.config` の版の Grep 置換 | 〜03-00 | 03-10 で `PackageReference` に移行した |
| `*.nuspec` の版と `dependency` の手作業の更新 | 〜03-20 | `$version$` トークンと `0_SetVersion.ps1` に置き換えた（#531） |
| `z_Common.bat` の `DEBUG_TYPE` の書き換えと revert | 〜03-20 | パッケージ化のバッチが指定するようにした（#531） |

> プレリリース版（`-preview1` など）を使う考え方は、旧手順から引き継いでいる。\
> リリースで間違えると、版が `n.n.1` → `n.n.2` と上がっていってしまうためである。

## 参考

- OpenTouryo リポジトリ（`root/programs/`）
  - `RELEASE.md`（リリース チェックリスト）・`BUILDING.md`・`TESTING.md`・`SMOKETEST.md`
  - `CS/NuGet/README.md`（NuGet パッケージの作成と公開）
  - `GitHubUsage.md`（GitHub の機能の使い方）
- [GitHub上の成果物](OTR_GitHubRepositories)
- [GitHub - Security関連](DNET_GithubSecurity)
- 旧 Open 棟梁 Wiki
  - [リリース・エンジニアリング](https://opentouryo.osscons.jp/index.php?%E3%83%AA%E3%83%AA%E3%83%BC%E3%82%B9%E3%83%BB%E3%82%A8%E3%83%B3%E3%82%B8%E3%83%8B%E3%82%A2%E3%83%AA%E3%83%B3%E3%82%B0)

---

Tags: 再構築
