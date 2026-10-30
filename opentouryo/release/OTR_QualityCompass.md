# 品質の羅針盤（方針案）

- [TOP](OTR_FrontPage) > [リリース](OTR_Release) > 品質の羅針盤（方針案）

## 概要

コーディング・エージェントに徹底的に書かせ、人はレビュー役に徹する開発で、**人が決める「レビューの方針」**を纏める。

- 人は、個々の変更を具体的にレビューするより、**どこを・何で・どれだけ確かめるか**を決める羅針盤の役割を担う\
  （[Open 棟梁の課題と対応](OTR_CurrentChallenges)の 7）。
- 羅針盤は、**品質マップ**（機能・領域ごとに、品質特性とリスクを当て、検証の手段と重みを決める表）と同じ発想の取り組みである。\
  違いは、読み手にエージェントが加わることで、エージェントが読めて従える形（インストラクション・テストの規約・フック）に落とす。
- **本ページは方針案**である。ここで固めた後、OpenTouryo と MultiPurposeAuthSite の両方のリポジトリに起票する（末尾の「起票案」）。

> **状態**：方針案（2026-10-29）。主な方針は決定済み（下記）。**起票済み**（2026-10-29。[OpenTouryo #640](https://github.com/OpenTouryoProject/OpenTouryo/issues/640)、[MultiPurposeAuthSite #315](https://github.com/OpenTouryoProject/MultiPurposeAuthSite/issues/315)。本文は末尾の「起票案」）。汎用認証サイトへの導入は、エージェントによるレビューと修正（[#294](https://github.com/OpenTouryoProject/MultiPurposeAuthSite/issues/294)）の後になる見込み。数値は 2026-10 時点の `origin/develop`。

### 決定事項

| 論点 | 決定 |
| --- | --- |
| 置き場所 | **各リポジトリの `QUALITY.md`**。スキルにはせず、**インストラクション**にする（エージェントが常に読む） |
| 承認の記録 | Git・GitHub の操作は人が行う。**スルーできないよう、フックと CI で塞ぐ**（「3. テストの保護」） |
| 品質マップの粒度 | **名前空間** |
| レビューのモデル | **書いたモデルとは別のモデルでレビューする**ことを提案に含める（現時点で費用の問題は無い見込み） |

## 詳細

### 羅針盤の構成

| # | 要素 | 何を決めるか |
| --- | --- | --- |
| 1 | 品質マップ | 名前空間ごとのリスクと、検証の手段・重み、人が必ず見る箇所 |
| 2 | 正の定義 | テストの期待値が、何（仕様・外部の基準）に基づくか |
| 3 | テストの保護 | 期待値・テストの変更を、どう記録し、どう塞ぐか |
| 4 | レビューの観点 | 名前空間ごとに、エージェントのレビューが見るべき観点。レビューのモデル |
| 5 | フィードバックの輪 | 見つかった問題を、回帰テストと観点と品質マップに戻す流れ |
| 6 | 計測 | 羅針盤が効いているかを見る指標（[開発基盤のKPIとKGI](OTR_DevInfraKPIandKGI)の「AI 駆動開発の品質の指標」） |

### 置き場所：`QUALITY.md`（インストラクション）

- 各リポジトリのルートに `QUALITY.md` を置き、1・2・3・4・5 を書く。
- **インストラクションとして常に読ませる**：`AGENTS.md` から「変更の前に `QUALITY.md` を読む」と参照し、`CLAUDE.md` からも読み込む（`@QUALITY.md`）。\
  スキル（必要なときだけ読まれる）にしないのは、品質の方針が、どの作業にも掛かる前提だからである。
- 長くなりすぎないよう、`QUALITY.md` には方針と表だけを置き、詳しい手順は既存の `TESTING.md` などを参照する。

### 1. 品質マップ（案）

リスクは、壊れたときの影響（セキュリティ・データ・後方互換性）と、仕様の複雑さで付ける。\
**リスクの高い名前空間ほど、検証の手段を重ね、人の確認点を増やす。** リスクの低い名前空間は、エージェントに任せ、壊れたら作り直す（[コアと枝葉](OTR_CoreAndBranches)）。

**Open 棟梁**（名前空間の接頭辞 `Touryo.Infrastructure.` は省略）

| 名前空間 | リスク | 正の根拠 | 検証の手段 | 人が必ず見る箇所 |
| --- | --- | --- | --- | --- |
| `Public.Security`（`.Aead`・`.Jwt`・`.KeyExg`・`.Pwd`・`.Xml`） | 高 | RFC（JWS・JWE・JWK）、XML 署名（W3C）、NIST の推奨 | NUnit、Golden（net48・net10.0・Linux）、CodeQL | 既定値（アルゴリズム・鍵長）の変更、暗号文の互換性、署名の検証の対象 |
| `Framework.Authentication` | 高 | OAuth2 / OIDC・SAML2 の仕様 | NUnit（対象モジュールの行 94.6%）、汎用認証サイトの E2E | 検証を省く分岐、後方互換性（パラメタ・既定） |
| `Public.Db` | 中〜高 | 各 DBMS の文法（リテラル・エスケープ） | NUnit、3 方言の DB（CrossDb） | リテラル・識別子の組み立て（SQL インジェクション） |
| `Framework.Business`・`.Dao`・`.Presentation`・`.Transmission`・`.Exceptions` | 中 | 方式の設計書・`ANALYSIS.md` | 疎通（Golden のサンプル） | 方式の変更（例外・トランザクション・ログ） |
| `Business.*`（ベースクラス2） | 中 | 方式の設計書 | 疎通 | 利用者がカスタマイズする箇所の互換性 |
| `Public.Log`・`.IO`・`.Str`・`.Dto`・`.Util` ほか | 中〜低 | — | NUnit | 例外の型・既定値の変更（後方互換性） |
| `CustomControl`・`Framework.RichClient` など、UI 寄りの部品 | 低 | — | 疎通 | 原則として見ない |
| ツール・サンプル（`Frameworks/Tools`・`Samples`） | 低 | — | 疎通 | 原則として見ない（使い捨てが効く） |

**汎用認証サイト**（名前空間の接頭辞 `MultiPurposeAuthSite.` は省略）

| 名前空間 | リスク | 正の根拠 | 検証の手段 | 人が必ず見る箇所 |
| --- | --- | --- | --- | --- |
| `Extensions.Sts`・`TokenProviders`・`Util.Sts` | 高 | RFC 6749・7636（PKCE）・9449（DPoP）・8705（mTLS）、OIDC Core、FAPI | E2E（根拠付き、JWT は実装と独立に検証）、適合性テスト（D-14、導入予定） | 「観測」から「検証」への昇格、拒否すべき要求の扱い |
| `SamlProviders` | 高 | SAML 2.0 Core・Bindings | E2E（`SA-*`）、Open 棟梁の NUnit | 署名の対象と消費する要素の一致（XSW）、リプレイ、Audience、有効期限 |
| `Controllers` | 高 | OIDC・OAuth2（エンドポイント）、RFC 7591・7592（DCR） | E2E | 認可の抜け、`redirect_uri` の完全一致、管理画面へのアクセス |
| `Extensions.FIDO`・`Password` | 高 | WebAuthn、パスワードの保存の推奨 | E2E | 認証の強度、既定値 |
| `Util.IdP`（上流の IdP との連携） | 中〜高 | OIDC・SAML2 | E2E（`RT-*`） | 鍵の選び方、ロールオーバー |
| `Data`・`Entity`・`Manager`・`Co` | 中 | — | E2E（コンテナ、DB 3 方言） | 秘密の扱い（暗号化・ログへの出力）、設定キーの互換性 |
| `ViewModels`・`Resources`・`Notifications`・`Log` | 低〜中 | — | E2E（WebUI） | ログ・通知に秘密が出ないこと |

### 2. 正の定義（何を正とするか）

- **テストの期待値には、根拠を書く**。汎用認証サイトの E2E は、テストケースごとに根拠（RFC・OIDC の該当箇所）を書く形式になっている（`TESTCASES.md`）。\
  Open 棟梁の NUnit・Golden にも、リスクの高い名前空間から同じ形式を広げる。
- **「検証」と「観測」を分ける**（汎用認証サイトの既存の方式）。仕様が幅を持つ項目は観測とし、合否に混ぜない。\
  観測から検証へ上げるのは、人が根拠を確かめてから。
- **外部の基準を、最終的な正とする**：適合性テスト（D-14）、CodeQL などの静的解析。\
  同じエージェントが書いたテストとコードは、仕様の読み違いを共有しうるため。

### 3. テストの保護

エージェントは、テストを書き換えて通すことがある（ImpossibleBench。[Open 棟梁の課題と対応](OTR_CurrentChallenges)の 7）。\
Git・GitHub の操作は人が行うが、**人の注意に頼らず、仕組みでスルーできないようにする**。

#### 期待値の変更の定義

次を「**期待値の変更**」と呼ぶ。機械的に検出できるものに絞る。

| リポジトリ | 検出する変更 |
| --- | --- |
| 両方 | テストの削除（テスト属性の行の削除）、Skip・Ignore の追加 |
| Open 棟梁 | Golden の期待値（`Tests/Golden/**/Result*.txt`）の変更 |
| 汎用認証サイト | `TESTCASES.md` の「検証」の行の削除、「検証」から「観測」への移動 |

#### 承認の記録：コミットのトレーラー

- 期待値の変更を含むコミットには、トレーラーで理由を書く。

  ```text
  Expectation-Change: <何が・なぜ変わったか（仕様の該当箇所・Issue 番号）>
  ```

- コミットするのは人なので、**トレーラーを書くこと自体が、人が差分を見て承認した記録**になる。

#### 3 段で塞ぐ

| 段 | 仕組み | 何を塞ぐか |
| --- | --- | --- |
| 1. エージェント | Claude Code の **PreToolUse フック**：期待値のファイルの編集を、確認（ask）にする | エージェントが黙って期待値を書き換えること。人に、その場で見せる |
| 2. 人のコミット | Git の **commit-msg フック**：ステージした差分に期待値の変更があり、トレーラーが無ければ、コミットを拒否する | 期待値の変更を、理由無しにコミットすること |
| 3. PR | **CI のチェック**：PR のコミットに、トレーラーの無い期待値の変更があれば失敗させる。ブランチの保護で、必須のチェックにする | フックの未設定や `--no-verify` での迂回。**最終的にスルーできないのはここ** |

- フックは、リポジトリ内のフォルダ（例：`.githooks/`）に置いて版管理し、`git config core.hooksPath` で有効にする（設定は人が行う。手順を `QUALITY.md` に書く）。
- 段 1 の設定（`.claude/settings.json`）もリポジトリに置き、版管理する。
- 現状（初回の計測）：Open 棟梁の 2026-10 の期待値の変更 8 件は、すべてコードの変更と同じコミットだった。\
  典型的な改ざんではないが、承認の記録が残っていない。

### 4. レビューの観点とモデル

- 名前空間ごとの観点を、`QUALITY.md` にチェックリストとして書く（インストラクションなので、レビューのたびに読まれる）。
- 例（認証・署名）
  - SAML2：署名の対象と消費する要素の一致（XSW）、`InResponseTo`・リプレイ、`Audience`、`NotBefore` / `NotOnOrAfter`、署名と暗号のアルゴリズム。
  - OIDC / OAuth2：`state`・`nonce`、`redirect_uri` の完全一致、PKCE、認可コードの再利用、トークンの紐付け（mTLS・DPoP）、`alg` の固定。
  - 暗号：既定値、鍵長、モード（ECB を使わない）、乱数、鍵の導出。
  - DB：リテラル・識別子の組み立て、DBMS ごとのエスケープ。
- **作る役と検証する役を分ける**
  - 少なくとも、書いたセッションとは**別のセッション**（文脈を引き継がない）でレビューする。
  - さらに、**書いたモデルとは別のモデル**でレビューすることを提案する。同じモデルは、同じ読み違いをしやすいためである。\
    品質マップの「高」の名前空間に触れる変更から始める。現時点で、費用の問題は無い見込み。
  - CodeQL のような、LLM とは別系統の検査も併用する。

### 5. フィードバックの輪

見つかった問題は、次の 3 か所に戻す。

1. **回帰テスト**：Issue に紐付けて残す（汎用認証サイトの `RT-<Issue>` の形式。既に 58 件・263 ケース）。
2. **レビューの観点**：`QUALITY.md` のチェックリストに足し、次からレビューで拾えるようにする。
3. **品質マップ**：その名前空間のリスク・検証の手段・人の確認点を見直す。

例：Open 棟梁の `SignedXml2.Verify`（`Public.Security.Xml`）の XSW の修正（2026-10-19）は、\
回帰テスト（署名の付け替えを拒否する）、SAML2 の観点（署名の対象の一致）、品質マップ（`Public.Security` の「人が必ず見る箇所」）に戻す。

### 6. 計測

- [開発基盤のKPIとKGI](OTR_DevInfraKPIandKGI)の「AI 駆動開発の品質の指標」を、リリースごとに計測する。
- 羅針盤に固有のものとして、次を足す。
  - 期待値の変更のうち、トレーラー（理由）が付いたものの割合（3 段で塞げば 100% になるはず。漏れがあれば仕組みの穴）。
  - 品質マップの「高」の名前空間で、根拠付きのテストの割合。
  - 別モデルのレビューで見つかり、書いたモデルのレビューでは見つからなかった指摘の数。

### 起票案

両方のリポジトリに起票する Issue の本文（そのまま貼れる形）。**起票は人が行う。**

- 両リポジトリの仕組み（`QUALITY.md` の構成・トレーラー・フック・CI）には、今は差がある。\
  起票後の修正では、**互いの Issue を相互参照しながら差を埋めていく**（共通にできるものは揃える）。
- 起票済み：[OpenTouryo #640](https://github.com/OpenTouryoProject/OpenTouryo/issues/640)、[MultiPurposeAuthSite #315](https://github.com/OpenTouryoProject/MultiPurposeAuthSite/issues/315)（2026-10-29。互いに「関連」として参照）。

#### OpenTouryo

~~~markdown
# 品質の羅針盤（QUALITY.md・期待値の変更の承認・レビューの観点）の導入

## 背景
コーディング・エージェントに書かせ、人はレビューの方針を決める（羅針盤）進め方を取る。
方針は、品質マップ（名前空間ごとのリスク・検証の手段・人が必ず見る箇所）と同じ発想で、
エージェントが常に読むインストラクション（QUALITY.md）と、スルーできない仕組み（フック・CI）に落とす。
方針案：[NetDevInfraWiki の OTR_QualityCompass（品質の羅針盤）](https://github.com/NetDevInfraWGinOSSConsortium/NetDevInfraWiki/wiki/OTR_QualityCompass)
関連：OpenTouryoProject/MultiPurposeAuthSite#315（相互参照しながら差を埋める）

## エージェントの作業
- [ ] `QUALITY.md` を作る（リポジトリのルート）
  - 品質マップ（名前空間の単位）：`Public.Security.*`・`Framework.Authentication`・`Public.Db` を「高」〜「中〜高」とする案から始める
  - 正の定義：期待値には根拠（仕様の該当箇所・Issue）を書く。外部の基準（CodeQL）を最終的な正とする
  - 期待値の変更の定義：Golden の `Result*.txt` の変更、テストの削除、`[Ignore]`・`Assert.Ignore` などの追加
  - レビューの観点（チェックリスト）：署名・暗号、SAML2・OAuth2 / OIDC のクライアント、DB（リテラル・識別子）
  - フィードバックの輪：見つかった問題を、回帰テスト・観点・品質マップに戻す
  - 別モデルによるレビュー：品質マップの「高」の名前空間に触れる変更は、書いたモデルとは別のモデルでレビューする
- [ ] `AGENTS.md`・`CLAUDE.md` から `QUALITY.md` を読み込む（インストラクションにする）
- [ ] 期待値の変更のトレーラー `Expectation-Change: <理由>` を規約にする
- [ ] 段 1：Claude Code の PreToolUse フック（`.claude/settings.json`）で、期待値のファイルの編集を確認付きにする
- [ ] 段 2：commit-msg フック（`.githooks/`）で、トレーラーの無い期待値の変更のコミットを拒否する
- [ ] 段 3：GitHub Actions に、PR のコミットのトレーラーを検査するジョブを足す（develop・master 宛の PR）
- [ ] NUnit・Golden の期待値に根拠を書く形式を、`Public.Security`・`Framework.Authentication` から入れる

## 人の作業
- [ ] 段 3 のジョブを、ブランチ保護の必須のチェックにする
- [ ] 各自の手元で `git config core.hooksPath .githooks` を設定する（手順は QUALITY.md）
- [ ] 品質マップのリスクと「人が必ず見る箇所」を確認する

## 検討事項
- アサーションの緩和（比較を弱めるなど）を、どこまで機械的に検出するか（残りはレビューの観点にする）
- 別モデルのレビューで使うモデル（同じ提供元の別モデルか、別の提供元か）
- Claude Code 以外のエージェントでの段 1 の扱い（段 2・3 で最終的には塞がる）

## 完了条件
- QUALITY.md・フック・CI がリポジトリにあり、トレーラーの無い期待値の変更が PR を通らない
~~~

#### MultiPurposeAuthSite

~~~markdown
# 品質の羅針盤（QUALITY.md・期待値の変更の承認・レビューの観点）の導入

## 背景
OpenTouryo の同名の Issue と同じ方針を、汎用認証サイトに入れる。
方針案：[NetDevInfraWiki の OTR_QualityCompass（品質の羅針盤）](https://github.com/NetDevInfraWGinOSSConsortium/NetDevInfraWiki/wiki/OTR_QualityCompass)
関連：OpenTouryoProject/OpenTouryo#640（相互参照しながら差を埋める）

## エージェントの作業
- [ ] `QUALITY.md` を作る（リポジトリのルート）
  - 品質マップ（名前空間の単位）：`Extensions.Sts`・`TokenProviders`・`SamlProviders`・`Controllers`・`Extensions.FIDO` を「高」とする案から始める
  - 正の定義：TESTCASES.md の根拠・「検証」と「観測」の区別を正式な規約にする。適合性テスト（D-14）を最終的な正として位置付ける（導入は品質の向上の後）
  - 期待値の変更の定義：TESTCASES.md の「検証」の行の削除・「観測」への移動、テストの削除、Skip の追加
  - レビューの観点（チェックリスト）：SAML2（XSW・リプレイ・Audience・有効期限）、OIDC / OAuth2（state・nonce・redirect_uri の完全一致・PKCE・トークンの紐付け・alg の固定）
  - フィードバックの輪：見つかった問題を、回帰テスト（`RT-<Issue>`）・観点・品質マップに戻す
  - 別モデルによるレビュー：OpenTouryo と同じ
- [ ] `AGENTS.md`・`CLAUDE.md` から `QUALITY.md` を読み込む
- [ ] 期待値の変更のトレーラー `Expectation-Change: <理由>` を規約にする（OpenTouryo と共通）
- [ ] 段 1：PreToolUse フック（`.claude/settings.json`）
- [ ] 段 2：commit-msg フック（`.githooks/`）
- [ ] 段 3：GitHub Actions を新設する（このリポジトリには、まだワークフローが無い）
  - PR のコミットのトレーラーを検査するジョブ
  - テストを変えたのに TESTCASES.md が作り直されていないことを検出するジョブ（TESTCASES.md は生成物のため）

## 人の作業
- [ ] GitHub Actions の有効化と、段 3 のジョブのブランチ保護の必須のチェック化
- [ ] 各自の手元で `git config core.hooksPath .githooks` を設定する
- [ ] 品質マップのリスクと「人が必ず見る箇所」を確認する

## 検討事項
- OpenTouryo と同じ
- TESTCASES.md の作り直しを CI で行うか、検出だけにするか（E2E の実行には DB・コンテナが要る）

## 完了条件
- OpenTouryo と同じ
~~~

## 参考

- [Open 棟梁の課題と対応](OTR_CurrentChallenges)（7. AI 駆動開発の品質）
- [開発基盤のKPIとKGI](OTR_DevInfraKPIandKGI)（AI 駆動開発の品質の指標）
- [コアと枝葉](OTR_CoreAndBranches)（使い捨てが効く範囲）
- [リリース・エンジニアリング](OTR_ReleaseEngineering)
- リポジトリ内の文書：OpenTouryo の `root/programs/CS/Frameworks/Tests/COVERAGE.md`、MultiPurposeAuthSite の `root/programs/Tests/TESTCASES.md`・`root/TESTING.md`

---

Tags: 再構築
