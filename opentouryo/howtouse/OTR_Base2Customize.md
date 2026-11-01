# 親クラス2 のカスタマイズ

- [TOP](OTR_FrontPage) > [使い方](OTR_HowToUse) > 親クラス2 のカスタマイズ

## 概要

親クラス2（基盤の Business 層、`My*` クラス群）は、プロジェクトの方針に合わせて**纏め者**が直す層である。\
アプリ開発者は親クラス2 を触らず、その挙動を**読んで確認する**側に立つ。

| 立場 | やること | スキル |
| --- | --- | --- |
| 纏め者 | 親クラス2 をカスタマイズし、ビルドして配布する | `opentouryo-base2-customize` |
| アプリ開発者 | 「このプロジェクトではどうなっているか」を確認する | `opentouryo-project-policy` |

## 詳細

### 親クラス2 とは

- 実体は `Frameworks/Infrastructure/Business/`（`OpenTouryo.Business`）。リッチクライアント分は `OpenTouryo.Business.RichClient`。
- 親クラス1（`Framework` / `Public`。触らない）の共通フック（`UOC_*`）を override して、\
  プロジェクト共通の挙動（接続、認証、例外、ログ、画面の初期化）を注入する。

| 層 | 主なクラス |
| --- | --- |
| P 層 | `MyBaseController`（Web Forms）、`MyBaseMVController(Core)`（MVC）、`MyBaseAsyncApiController`（Web API）、`MyBaseControllerWin`（Windows Forms） |
| B 層 | `MyFcBaseLogic`、`MyFcBaseLogic2CS`（2 層 C/S）、`MyBaseAsyncFunc`（非同期） |
| 引数・戻り値 | `MyParameterValue`、`MyReturnValue` |
| D 層 | `MyBaseDao`、`CmnDao` |
| 共通 | `MyLiteral`、`MyUserInfo`、`MyCmnFunction`、例外メッセージ（`MyBusiness*ExceptionMessage`） |

クラスの全体の構造は、次のとおりである。太枠が親クラス1、灰色が親クラス2、白が開発者の実装するクラスである。

![P・B・D 層と引数・戻り値のクラス構造](OTR_Base2Customize_1.png)

親クラスから、ログ部品とデータアクセス部品を次のように使う。

![親クラスとログ部品・データアクセス部品](OTR_Base2Customize_2.png)

### 主な差し込み点

| フック | 何をする所 |
| --- | --- |
| `UOC_ConnectionOpen` | DBMS・接続の選択、分離レベル `User` の振替 |
| `UOC_PreAction` / `UOC_AfterAction` / `UOC_AfterTransaction` | 業務ロジックの前後の共通処理（認証チェック、ログ） |
| `UOC_ABEND` | 例外の振替、ログ、エラー画面 |
| `UOC_CMNFormInit` | 全画面共通の初期化（[テーブル駆動制御](OTR_TableDrivenControl)） |
| `addControlEvent` | P 層のイベント自動結線の対応コントロールを増やす |

### ビルドと配布

- 親クラス1 のビルドの後に、`3_Build_Business_net48` / `3_Build_Business_netcore100` でビルドする。
- `OpenTouryo.Business.RichClient`（2 層 C/S）は別のソリューションなので、**2 層 C/S を直したら明示的にビルドする**（しないと無言で無視される）。
- カスタマイズは「修正したファイルだけ」をオーバーレイとしてバージョン管理する。

### プロジェクトの方針を確認する（アプリ開発者）

フレームワークが決めず、親クラス2 の実装で決まる仕様がある。**既定のテンプレートの値を、そのまま「このプロジェクトの仕様」として扱わない。**

| 事項 | 既定のテンプレート |
| --- | --- |
| `MyUserInfo` の項目 | `UserName` / `IPAddress` のみ |
| メッセージの `%1` / `%2` の置換 | Web Forms のみ実装 |
| 分離レベル `User` の振替先 | `ReadCommitted` |
| `UOC_ABEND` での例外の振替 | 雛形のみ。その他の例外はリスロー |
| Web API の認証方式 | 認証なし（Bearer は JWT 検証の雛形のみ） |

- コードに無い運用ルール（`OPERATION` ログの書式など）は、纏め者に聞くしかない。「決まりが無い」は「自分で決めてよい」ではない。
- 確認できた事実は、リポジトリ直下の **`PROJECT-POLICY.md`** に記録し、次の作業で再確認を省く。\
  （`AGENTS.md` はインストーラの再実行で上書きされうる。エージェント固有のメモリは他のエージェントから見えない。）

### コーディング・エージェントに任せる場合

- アプリ開発のエージェントには、親クラス2 を直させない。挙動が分からなければ `opentouryo-project-policy` で確認させ、推測させない。
- 纏め者がエージェントで親クラス2 を直す場合は、`opentouryo-base2-customize` を使わせ、ビルドと配布まで確認する。

## 参考

- [B層（業務ロジック層）の実装](OTR_BusinessLogicLayer)
- [テーブル駆動制御](OTR_TableDrivenControl)
- [新規プロジェクトのセットアップ](OTR_ProjectSetup)

---

Tags: 再構築
