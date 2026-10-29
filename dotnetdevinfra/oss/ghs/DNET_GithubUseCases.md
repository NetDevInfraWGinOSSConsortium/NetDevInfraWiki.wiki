# Github - ユースケース

- [戻る](DNET_GithubUsage)

## 概要

- 基本的には、
  - [Git](DNET_Git)が適合するシーンで利用し、
  - 且つ、OSSコミュニティの中心になる。

- ソレ以外にも、以下のような便利な使い方ができる。

## 例

### 開発

#### Issue、MilestonesやReleasesを管理する。

例えば、以下のように。

- [リリース情報 - Open 棟梁 Wiki](OTR_ReleaseInfo)

  - Milestones - OpenTouryoProject/OpenTouryo\
    https://github.com/OpenTouryoProject/OpenTouryo/milestones?state=closed
  - Releases · OpenTouryoProject/OpenTouryoTemplates\
    https://github.com/OpenTouryoProject/OpenTouryoTemplates/releases

#### Pull Requestによりレビューを実施できる。

例えば、以下のように。

https://github.com/OpenTouryoProject/OpenTouryo/pull/253

#### Releaseを管理する。

例えば、以下のように。

https://github.com/OpenTouryoProject/OpenTouryo/releases

- tagを設定すれば、tag毎にReleaseを作成できる。
- リリース・ノート作成や、ソースコードのZIPダウンロードができる。

### サポート

#### Feature branch使って差分情報を作成

- 以下のようなケースで、機能実装の取り込みの差分情報作成用にFeature branchを使える。
  - 旧バージョンに対して、特定の機能実装の取り込み差分情報作成を支援する場合。
  - テンプレート側に修正が入ると、コンポーネントの更新だけで済まなくなる。
- また、パッチなども作成できる機能もあるもよう。

- 参考
  - [IE11対応（ダイアログ表示機能）の差分取込の方法 - Open 棟梁 Wiki](https://opentouryo.osscons.jp/index.php?IE11%E5%AF%BE%E5%BF%9C%EF%BC%88%E3%83%80%E3%82%A4%E3%82%A2%E3%83%AD%E3%82%B0%E8%A1%A8%E7%A4%BA%E6%A9%9F%E8%83%BD%EF%BC%89%E3%81%AE%E5%B7%AE%E5%88%86%E5%8F%96%E8%BE%BC%E3%81%AE%E6%96%B9%E6%B3%95)（旧 Open 棟梁 Wiki。再構築の対象外）
    - https://github.com/OpenTouryoProject/OpenTouryo/compare/01-71...PartialUpgradeOfIE11Fromv01-71

#### サポートの際にコードをポイントする。

行レベルでコードをポイントできる。

https://github.com/OpenTouryoProject/OpenTouryo/blob/develop/root/programs/CS/Frameworks/Infrastructure/Public/Db/BaseDam.cs#L292

#### サポート技術情報を作成できる。

Wikiとあるが、[Markdown](DNET_GithubMarkdown)で記述する。

https://github.com/OpenTouryoProject/OpenTouryo/wiki

#### Gist（リポジトリの外）にスニペットを書く。

リポジトリの外に、公開 or 非公開のスニペットを書くことができる。

https://gist.github.com

- GitHubについてもう少し知ってみる。その5（Gistでお手軽コード管理）\
  Alpac@labo：大分県臼杵市でホームページ運営やWordPressやってます。\
  http://www.paka3.net/github05/

- Gistで遊んでみる - 日々常々\
  http://irof.hateblo.jp/entry/20120814/p1

## 参考

- Gitの基本 - 参考 - こっそり始めるGit／GitHub超入門｜＠IT\
  （[Gitの基本](DNET_GitBasics)の「＠IT」の該当節を参照）

> **移行メモ**
>
> - Open 棟梁 Wiki（opentouryo.osscons.jp）への URL リンクは、
>   移行先のファイル名（予約名）に置き換え、TODO.md に予約した。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, GitHub, ユースケース, Issue, Milestone, Release, Pull Request, Gist, Wiki
