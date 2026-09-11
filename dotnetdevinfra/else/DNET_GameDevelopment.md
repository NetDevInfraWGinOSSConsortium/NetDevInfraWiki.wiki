# ゲームの作り方

- 戻る（[子供向けトピック](DNET_KidsTopics)）
  - ゲームの作り方

## 概要

- 選択肢は色々あるケド、やりたいことによって選択肢は変わってくる。
- ただし、子供がやるなら「[ジャンル毎のソフトウェアを使う](#ジャンル毎のソフトウェアを使う)」が現実的。

## 詳細

ゲームの基本は、

- タイマー割り込みなどでフレームを作成し、

- フレームあたりの処理中で
  - 当たり判定処理
  - アクション処理

  > を行い、画面上のスプライトの動きに反映する。

- キャラクター（スプライト）の描画方法
  - マスクを使った方法
    - マスクを使ったAND操作で白抜き
    - スプライトを使ったOR操作でハメ込み。
    - 参考：https://ja.wikipedia.org/wiki/マスク_(情報工学)

  - その他の方法
    - カラーパレットに透明色を設ける方法
    - アルファチャンネルを用いる方法

### スクラッチ開発

要するに、自分でプログラミングしてビルドしてデプロイする。

- プログラム言語でスクラッチ開発、GitHubにコードが無いか探す。
- コードが有っても、ビルド＆デプロイするのにも専門知識が必要だよね。
- 当然修正を行うにはプログラム言語の知識が必要になる。

#### テトリス

https://github.com/KenKenMkIISR/picotetris

#### インベーダーゲーム

https://github.com/KenKenMkIISR/picoinvader

> **移行メモ（正誤）**: 元ページの「コードが合っても」は「コードが有っても」の\
> 誤変換と判断し修正した。

### ゲーム・エンジンを使う

GUIでのサポートが手厚い。一部、プログラミングも併用。

- ゲーム・エンジンはプログラミングはしなくてもよさそうだが、
- ゲームの仕組みは理解している必要がある。
- メジャーなものは子供向けではなさそう。

#### Unity

2Dゲームやスマートフォン向けのゲームで使用されることが多い。

- 参考
  - 小学生でもサクッとゲームが作れるって本当？Unity学習の始め方｜Tech Teacher Kids Blog\
    https://tech-teacher.jp/kids-blog/unity/

#### Unreal Engine

映画のようなリアルな描写が求められるゲームを開発する際に使用されることが多い。

#### Clickteam Fusion

- プログラミングの知識を必要とせず、本格的なゲーム制作ができる高機能ゲーム制作ツール
- 学習する際にはまず、CF2.5のヘルプからチュートリアルを一通り実践すると良い。

- 参考
  - PC, iOS ゲーム作成ソフト インディゲームクリエイター Clickteam Fusion 2.5｜Clickteam 公式サイト\
    https://www.clickteam.jp/
  - インディゲームクリエイター Clickteam Fusion 2.5 学習リンクメモ : ぴぽや 旧ブログ\
    http://blog.pipoya.net/blog-entry-576.html
  - 1日でスマホゲームアプリを制作してリリースするまでにやったことの全て\
    最速!!ノンプログラマのためのアプリ開発超入門\
    https://appmon.hatenablog.com/entry/2014/11/11/235819
  - 1日でスマホゲームアプリ作ってみた | 最速!!ノンプログラマのためのアプリ開発超入門
    - Vol.1【ブロック崩し編】\
      https://www.youtube.com/watch?v=LBJdTKPhIo8
    - Vol.2【インベーダー編】\
      https://www.youtube.com/watch?v=feyRFWTTJUU
    - Vol.3【デジタル小説編】\
      https://www.youtube.com/watch?v=1yHyzVNdVTE
    - Vol.4【アクション編】\
      https://www.youtube.com/watch?v=Ss6dPAA83nQ

### ジャンル毎のソフトウェアを使う

ツクールシリーズが有名で、\
[RPG](#rpg)、[アクション](#アクション)、[格ゲー](#格ゲー)など\
ジャンル毎にタイトルがリリースされている。

#### RPG

RPGツクールが有名（現在の正式名称はRPG Makerらしい）。

- 参考
  - RPGツクール - Wikipedia\
    https://ja.wikipedia.org/wiki/RPGツクール
  - RPGツクールMV\
    https://rpgmakerofficial.com/product/mv/index.html

#### アクション

アクションゲームツクールもあるらしい（RPG Maker/Actらしい（笑））。

- 参考
  - アクションゲームツクールMV\
    https://rpgmakerofficial.com/product/act/
  - アクションゲームツクールMV ゲーム作成ムービー - YouTube\
    https://www.youtube.com/watch?v=Btd0_qTzZgQ
  - アクションゲームツクールMV（アクツクMV）の超初心者向けチュートリアル - 静彼海\
    https://polytanq.hatenablog.com/entry/2018/07/27/144313
  - 【アクションゲームツクールMVを使用した基本的なゲーム作成の流れ〜タイムアタック〜】 - YouTube\
    https://www.youtube.com/watch?v=jPCIH3pF4M4

#### 格ゲー

2D格闘ツクール、3D格闘ツクールなどがある。

- 参考
  - 2D格闘ツクール95 - Wikipedia\
    https://ja.wikipedia.org/wiki/2D格闘ツクール95
  - 2D格闘ツクール2nd. - Wikipedia\
    https://ja.wikipedia.org/wiki/2D格闘ツクール2nd.

## 参考

### Wikipedia

- Category:コンピュータゲーム制作ソフト\
  https://ja.wikipedia.org/wiki/Category:コンピュータゲーム制作ソフト

- Category:ゲームエンジン\
  https://ja.wikipedia.org/wiki/Category:ゲームエンジン

- Category:ツクールシリーズ\
  https://ja.wikipedia.org/wiki/Category:ツクールシリーズ

---

Tags: 移行, 子供向け, ゲーム, 開発基盤
