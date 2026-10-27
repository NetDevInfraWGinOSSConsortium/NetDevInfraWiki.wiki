# プロジェクト ポリシー
主に以下の内容を、

- https://techinfoofmicrosofttech.osscons.jp/
- https://opentouryo.osscons.jp/
- https://dotnetdevelopmentinfrastructure.osscons.jp/

当該リポジトリ（GitHub Wiki）に移行する作業を行う。

コンテンツに関しては、HTTPアクセスせず、ローカルのダンプを参照する。

>.\\_dump
> - techinfoofmicrosofttech_20260729
> - opentouryo_20260729
> - dotnetdevelopmentinfrastructure_20260729

コンテンツは其々以下のフォルダ以下に格納する。

- .\\techinfoofmicrosofttech
- .\\opentouryo
- .\\dotnetdevelopmentinfrastructure

## コンテンツ移行

### 対象物件
- https://techinfoofmicrosofttech.osscons.jp/
- https://dotnetdevelopmentinfrastructure.osscons.jp/

### 基本ルール
- 基本的に `*.md` ファイルに移行する。ファイル名は英名で付与する。
- ファイル名には、`\ / : * ? " < > |` を使用しない。また、先頭が `_` だと特殊なファイルと認識されるので、しない。
- トップページは、其々のルート・フォルダ以下の `XX_FrontPage.md` とする（`XX_` は下記のプレフィックス）。

- GitHub Wiki は同一名称のファイルを配置できないので（、重複時でなくても基本的に、）、以下のプレフィックスを付与。
  - MS_   .\\techinfoofmicrosofttech
  - DNET_ .\\dotnetdevelopmentinfrastructure

- 基本体裁は `_Template.md` に準拠し、作者の文脈（主張の核）を尊重しつつ、正誤チェック、補足、最新化などを行う。
- トップページからリンク辿っていき、１フェーズ毎に、10ファイルづつに区切って移行する。

- 添付ファイル
  - 図がある場合、`*.md` ファイルと同じフォルダに、同一ファイル名称 + _連番で出力する。
  - 図以外の添付ファイル（ZIP等）がある場合、
    - `*.md` ファイルと同じフォルダに、同一ファイル名称 + _元の添付ファイル名で出力する（連番は振らない）。
    - 同一ファイルが複数ページに添付されている場合は、1つだけ配置し他ページからは参照する。

- エージェントはフォルダ階層は作成しない。階層化は必要に応じて人手で行う。
  - 階層化の提案をエージェントに求める、結果で git mv を依頼することはある。
  - 階層化後も（、ファイル名は一意でパスは使用されないので）、リンクを張り替える必要はない。

- なお、作成済みのフォルダ階層に同列と考えられるコンテンツを配置することは許可される。

- リンク先のページが以下に該当する場合、URLを移行先のファイル名に置換する。
  - https://techinfoofmicrosofttech.osscons.jp/
  - https://dotnetdevelopmentinfrastructure.osscons.jp/

- リンク先のページがまだ存在しない場合、ファイル名を決めておき TODO.md ファイルに記録する。

- リンクを作成する際は、`.md`(拡張子） を省略して記述する(GitHub Wikiの仕様）。

- ファイル一覧は以下から取得し、
  - https://techinfoofmicrosofttech.osscons.jp/index.php?cmd=list
  - https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?cmd=list

  - 移行済みのファイルは、DONE.md に記録しておく。
  - また、更新チェックを指示された場合、日付情報から更新ファイルをチェックする。

## コンテンツ再構築

### 対象物件
- https://opentouryo.osscons.jp/

- 情報源
  - .\\_dump\\opentouryo_20260729
  - ローカルにクローンしたリポジトリの内容を読む（パスは別途コチラから指示する）。
    - OpenTouryo
    - MultiPurposeAuthSite

### 基本ルール
- プレフィックスとフォルダ：OTR_ .\\opentouryo
- 以下のフォルダ構成に従って移行を行う。

- opentouryo
  - marketing
    - index.mdには、このプロダクト（OpenTouryo）のマーケティング情報を掲載する（以下は一例）
      - コーディング・エージェントの解空間を狭めスロットを埋める作業に近づける。
      - コレは、コーディング・エージェント登場以前、人間による作業から変化していない。
    - 情報源から、任意のファイル（OTR_XXX）を移行ではなく再構築する。
  - promotion
    - index.mdには、このプロダクト（OpenTouryo）のプロモーション情報を掲載する。
    - 情報源、前述のマーケティング情報をベースに、任意のファイル（OTR_XXX）を移行ではなく再構築する。
    - プロモーションはトレンドと融合したマーケティング情報の土台が重要になる。今ならコーディング・エージェント中心になる。
  - howtouse
    - index.mdには、https://github.com/OpenTouryoProject/OpenTouryo/wiki （チュートリアル）のリンクを乗せ、ココにはAPI単体レベルの利用方法を描く。
    - 情報源から、任意のファイル（OTR_XXX）を移行ではなく再構築する。
  - mpos
    - 汎用認証サイトに関する記載。次バージョン（02-10）リリース以降に再構築を開始（開始時期はコチラから指示する）。
      - 機能一覧
      - ファーストステップ
      - ,etc.
    - 情報源から、任意のファイル（OTR_XXX）を移行ではなく再構築する。

### Git 操作は行わない（状態を変える操作をしない）

**成果物の検収は人が行う。** エージェントは作業結果をワーキング ツリーに残すところまでを担当し、
Git 操作は人が手動で行う。

したがって、指示がない限り次を実行してはならない。

- `git add` / `commit` / `push`（検収前・未レビューの変更を確定・送信しない）
- `git checkout` / `switch` / `branch` / `reset` / `restore` / `stash`（人の作業状態や未保存の作業を壊す）

**参照系は制限しない。** 何を変更したかを正確に報告するために必要なため、次は自由に実行してよい。

- `git status` / `diff`（`--cached` 含む）/ `log` / `show` / `ls-files` / `check-ignore` / `blame`

作業が完了したら**何を変更したかを報告するに留める**。コミットの要否とタイミングは人が判断する。

<!--
  補足（執筆者向け）:
  インストラクションは「文脈」であって強制力を持たない。上記は遵守されやすい書き方に
  しているが、確実に阻止したい場合は仕組み側で塞ぐ必要がある。
    - Claude Code : PreToolUse フックで Bash(git commit:*) 等を deny する
    - 各プロダクト: 同等の機構があればそれを使う
-->

