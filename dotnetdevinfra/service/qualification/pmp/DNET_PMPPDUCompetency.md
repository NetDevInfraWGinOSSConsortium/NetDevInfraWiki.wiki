# PMP：PDU - コンピテンシー

- 戻る
  - [PMP：PDU](DNET_PMPPDU)
    - [PMセミナー](DNET_PMPPDUSeminar)
    - [PMプラクティス](DNET_PMPPDUPractice)
    - PMコンピテンシー（本ページ）
    - [アジャイル関連](DNET_PMPPDUAgile)
    - [組織的PM（OPM）](DNET_PMPOPM)

## 概要

PMのコンピテンシーって？

- [下記](#詳細)のように定義される。

- 人によって、必要となる所、不足している所は様々だが、

  - 私の場合は、「企画力・計画力」が最重要となり、\
    [以下のように](#ossc--開発基盤部会-blog)、\
    「豊かな想像力」を養うための土台の構築が最重要になると考えた。

  - 一般的なプロジェクト・マネジメントであっても、\
    プロジェクトが[不良定義問題](#不良定義問題)なので[ノウイング](#ノウイング)が重要になり、\
    これについても「豊かな想像力」が求められる。\
    （情報にリサーチする方法がどのようなものか？を想像する力）

## 詳細

### PMBOK

以下のように定義されている。

#### PMCDF

Project Manager Competency Development Framework

- 知識コンピテンシー
- 実践コンピテンシー

- 人格コンピテンシー
  - コミュニケーション能力
  - 指導力
  - マネジメント能力
  - 認識能力
  - 効果性
  - プロ意識

- その他のコンピテンシー

| 層 | 構成 |
| --- | --- |
| 上段 | 実践コンピテンシー ／ 人格コンピテンシー |
| 下段（上段の両方にまたがる土台） | 知識コンピテンシー |

#### 参考（PMCDF）

- プロジェクト・マネジャーのためのコンピテンシー入門\
  https://www.pmi-japan.org/detail/Introduction_To_Compentency_r1.pdf

### 某承

以下のように定義されている。

#### PM-CFW

- 知識と実践（的）スキルを多角的かつ多面的に支えるモノ
- 良い仕事が出来る能力、やりきる能力は、\
  外から見え難く、能力開発も難しい（勘やセンス）。

- ６クラスタある。
  - 上位（[PDCA、プロセス群](DNET_PMPCommon)（`PMP：共通` の該当節）遂行の土台）
    - 企画力・計画力
    - 組織指導力
    - 達成重視行動力
  - 下位（上位の土台）
    - 認識力・判断力
    - コミュニケーション力
    - プロ意識・倫理・多様性理解力

| 列 | 構成 |
| --- | --- |
| 左列 | 実践コンピテンシー ／ 知識コンピテンシー |
| 右列（左列の両方にまたがる） | 人格コンピテンシー |

#### 参考（PM-CFW）

- HIA−CFW\
  プロジェクト・マネジャー\
  コンピテンシー研鑽のためのフレームワーク開発\
  https://www.jstage.jst.go.jp/article/spm/2011.Autumn/0/2011.Autumn_41/_pdf

### 履歴

コンピテンシーの泉源

#### 1996-

C言語、C++、VC++ゲームプログラミング習得

#### 2000-2003

- 事業部 ホストCOBOL保守案件へ配属

- 2000/8、親会社 生産技術部へ入場し
  - 代理店システム開発のUP基盤担当、VB-COM+
  - 開発標準、開発基盤、開発運用についての知識を習得

#### 2003-

3年の実務を経て生産技術部へ移籍

#### 2003-5

- .NET習得
- 製品開発
- 技術リサーチ＆サポート

#### 2006-7

業務システム開発基盤の開発＆横展開の開始

#### 2007-

業務システム開発基盤の開発＆横展開の継続

- コレがワリと上手く行き、以降、ライフワーク化
- 大規模案件への導入やAzure（当時はPaaS）案件への導入等

#### 2011-

- 再編（対等合併）

- 分業化で新技術対応が制限されたため\
  Windowsプラットフォーム側のサポートの強化

- 開発基盤導入案件から生産性実績を調査

#### 2014

- 業務システム開発基盤の
  - OSS化（OSSC加入）
  - 開発のオフショア

- 生産性実績の調査から事例検索システムが開発される。
  - 殆どリスク要因の顕在化や、その他の変動要因によって決まる。
  - ベースはリスク要因の顕在化、その他の変動要因無しの場合の生産性
  - コーディング工程の割合は少ないので、以下のケースを除き、\
    この部分の生産性が全体の生産性に影響を与える可能性は低い。
    - 製造後の品質が品質向上で対応できないぐらい酷い（造り直しになる様な）場合
    - 最新技術などリサーチ＆プロトタイピングをしながら実装する必要がある場合

- 検証環境高速デリ\
  今はIaaS～SaaSまで、クラウド全体がIaC化されているが、\
  当時は、サポート用の検証環境のVMのIaC化を検討していた。

#### 2015

再編（会社分割）

#### 2016

- サービス開発基盤の開発を開始
- IdP/STS（OAuth2/OIDC、SAML2）

#### 2017

- サービス開発基盤
  - の開発は継続
  - v1.0のリリース
  - オフショアの終了
  - .NET Core化
    - Linux、コンテナ上で動作
    - IoTデバイス対応の検討

> ※ オフショアで解った事。
>
> - 日本人も外国人も同じ。
> - コレからは企画品質が重要になる時代。

- Deep Learning学習（PythonでMNISTを処理）
- Windows 10 IoT Core で Raspberry Piに触れる。

#### 2018

- サービス開発基盤開発
  - SPA、スマホ開発の開始
  - SPA、スマホ向け認証フローのサポート

- NiFiとの出会い → ビッグデータ系への興味

#### 2019

- PMP取得\
  コレにより、受託系PMの陳腐化に気付く。

- 開発基盤
  - サービス開発基盤の開発は継続
  - .NET Core3.0対応（デスクトップ対応）
  - プログラム・マネジメントの開始

#### 2020

- 情報処理安全確保支援士取得

- 開発基盤
  - 業務システム開発基盤の開発は\
    メンテナンスフェーズへ移行

  - サービス開発基盤の開発は継続

  - 上記の.NET 5対応、CaaS対応

  - プログラム・マネジメントの継続\
    DX系（IoT、ビッグデータ、AI）に絞ってリサーチ

#### 2021

- 開発基盤
  - サービス開発基盤の開発は\
    メンテナンスフェーズへ移行

  - DX開発基盤の開発を開始
    - データサイエンティスト領域：BI / AI
    - データエンジニア領域\
      ・Data Pipeline\
      ・Hub & メッセージ・サービス

## 参考

### ノウイング

知識やスキルの適用ではなく、\
状況から学び状況に埋め込まれた知を活用し、\
新たな適応行為を創出する。

### 良・不良定義問題

#### 良定義問題

それを解くのに必要な情報が与えられている問題のこと。

#### 不良定義問題

それを解くのに必要な情報が一部欠けている問題のこと。

### OSSC > 開発基盤部会 Blog

#### コンピテンシー

- 世の中、二元論で溢れている（≒ ヤバい人バイアス）。\
  `https://www.osscons.jp/jo7u2rmub-537/`

- 色々と渡り歩いて解ったこと。\
  `https://www.osscons.jp/jo4ioqyvg-537/`

- 企画品質が低ければ、全ての作業は無駄になる。\
  `https://www.osscons.jp/jo943d2et-537/`

- 「見えない敵」の正体は、案外、自分自身だったりする話。\
  `https://www.osscons.jp/jo784semb-537/`

- PMコンピテンシー ≒ エンジニア・コンピテンシー\
  `https://www.osscons.jp/jom4cw6ee-537/`

- 資格取得

  - PMPを取得してみて思ったこと書いてみる。\
    `https://www.osscons.jp/jol2imhyy-537/`

  - 情報処理安全確保支援士試験に合格してたので試験対策方法を書く。\
    `https://www.osscons.jp/jog4g9des-537/`

- オーナーシップ

  - 日式エッスアイはスペシャリスト育成にホント失敗しているのでは？\
    `https://www.osscons.jp/joyushls7-537/`

  - スペシャリストによるチームワークの醸成（牛舎と放牧）\
    `https://www.osscons.jp/jo9gdwgpr-537/`

  - 世代を問わず求められていることは、専門性とオーナーシップかも？\
    `https://www.osscons.jp/joz1aahtt-537/`

- EQ・共感力 → 反感力（反感耐性）

  - 共感力の低いプログラマも共感してしまう30年間のソフトウェア開発経験\
    `https://www.osscons.jp/jomj01igq-537/`

  - 感情抜きで信頼の輪を構築したいと言うニーズが伸びているのでは？\
    `https://www.osscons.jp/jo23r89kq-537/`

  - EQ・共感力とか言いますが、反感力・反感耐性が重要な時代が来たカモ。\
    `https://www.osscons.jp/joc7f662q-537/`

  - "弱み"と言うか"悪さしている事実"\
    の特定には、対峙構造の維持が必要。\
    `https://www.osscons.jp/jocehmha4-537/`

- 好きこそものの上手なれ

  - 好きこそものの上手なれで始めても、道理が解らないと徐々に厳しくなる\
    `https://www.osscons.jp/jozcc5plt-537/`

  - 「好きこそものの上手なれ」以前に、9割8分は興味が無い。と言う話。\
    `https://www.osscons.jp/jotfd4uc1-537/`

- ゲーマー、ラーメン、コンテンツ界隈

  - Punk：格ゲーの文化が違う。\
    俺も昔は共有しなかった。日本はウメハラが...\
    `https://www.osscons.jp/joy2xbn1f-537/`

  - 荒削りでもプレイを変えて自分の振り幅を増やして行く。\
    `https://www.osscons.jp/josd0hy0v-537/`

#### テクノロジ

- .NET
  - .NET Fx
    - [バージョンアップ](MS_DotNetVersionUpgrade)
  - .NET Fx → .NET Core → .NET 5
    - [移行](MS_DotNetCrossPlatform)
    - [バージョンアップ](MS_DotNetCoreUpgrade)
  - [署名・暗号化アルゴリズム](MS_DotNetCryptoAlgorithms)

- パッケージ・マネージャ
  - [NuGet](`https://opentouryo.osscons.jp/index.php?NuGet`対応)
  - [npm](DNET_npm)

- フロントエンド系

  - [マーケティング](DNET_STPMarketing)

  - Flutter
    - Flutterをヤッてみたが、Flutter、イイ感じでは？と言う感想。\
      `https://www.osscons.jp/joxe28r0g-537/`
    - 第22回 部会 Flutter step by stepの途中経過のデモ（特にflutter_appauth）\
      `https://www.osscons.jp/jofrifqku-537/`
    - 第23回 部会 Flutter step by stepの途中経過のデモ（プッシュ通知）\
      `https://www.osscons.jp/joxzt2f0o-537/`
    - 第24回 部会 Flutter step by stepの途中経過のデモ（CRUD）\
      `https://www.osscons.jp/jo11besa1-537/`

- セキュリティ系
  - [OAuth2 / OIDC](MS_OAuthOIDCProblemSolving)
  - [SameSite属性](MS_SameSiteAttribute)

- Linux対応
  - [WSL1](MS_DotNetCoreOnWSL)

  - コンテナ系
    - [コンテナ化](`https://opentouryo.osscons.jp/index.php?Docker`対応)
    - [コンテナのチェーン](MS_ContainerChain)
    - [K8S（AKS）](MS_AKSSecureDemo)

- [CI/CD](MS_CICD) > [DevOps](MS_DevOps)

- [DX系](#dx系)

#### サポート

- ITハゲ：ランタイムを提供しないサポートは必ず無責任なものになる。
  - （１）：`https://www.osscons.jp/johkzdfhv-537/`
  - （２）：`https://www.osscons.jp/jo85o2ck1-537/`

- 兼務でブラックボックスなプロダクトのサポートをする場合の話\
  `https://www.osscons.jp/jox2dwsyr-537/`

- サンプルしか書いてこなかったアーキテクトが行き詰まっている話。\
  `https://www.osscons.jp/jo8nermoy-537/`

- テクノロジ系のリスク評価や対応計画の重要性の高まり。\
  `https://www.osscons.jp/jo1mak5kk-537/`

#### 技術、生産技術系

- [技術](DNET_Technology) > [生産技術系](DNET_ProductionEngineering)

#### 開発基盤、共通基盤

- 開発基盤
  - [開発基盤とは](`https://opentouryo.osscons.jp/index.php?`開発基盤とは)
  - [評価](`https://opentouryo.osscons.jp/index.php?`評価) >
    [評価方法](`https://opentouryo.osscons.jp/index.php?`評価方法)
  - [サポートについて](`https://opentouryo.osscons.jp/index.php?`サポートについて)
  - [営業コンテンツ](`https://opentouryo.osscons.jp/index.php?`営業コンテンツ)
  - [リリース情報](`https://opentouryo.osscons.jp/index.php?`リリース情報)

- 共通基盤

  - Open PaaS系が某弊界隈で\
    微妙だった件について分析してみた。\
    `https://www.osscons.jp/joqtakc2c-537/`

  - 共通基盤の類は仕訳時？\
    となると、ラストマン戦略が有効では？\
    `https://www.osscons.jp/jobq5vsln-537/`

  - 開発基盤で起きた事が\
    共通基盤でも起きるフェーズに差し掛かった感。\
    `https://www.osscons.jp/jocq41box-537/`

  - 共通基盤、みんな一緒説。\
    `https://www.osscons.jp/jo7en5zeu-537/`

  - 案件レベルのアーキテクトを薙ぎ倒せば、共通基盤が生き残るかも。\
    `https://www.osscons.jp/jocjvrhbg-537/`

  - FgCFを読んで見えて来た、実際に必要な共通基盤はゼロトラスト型だった件\
    `https://www.osscons.jp/josv7h5zs-537/`

  - 共通基盤 → IaC化を実際に進めている現状について。\
    `https://www.osscons.jp/jofs2s5ko-537/`

  - 第27回 Azureで共通基盤的なモノの土台を作成してみる。\
    `https://www.osscons.jp/jobhy5wdr-537/`

  - [オレオレ・フレームワーク ならぬ オレオレ・プラットフォーム的な。](#オレオレ系)

#### 活動計画系

- 2019年度から検討をはじめた、新ネタの企画状況（2021年度計画）。\
  `https://www.osscons.jp/jo37qm7lr-537/`

- Open棟梁、今後のエンハンス計画を書き出してみる回。\
  `https://www.osscons.jp/joef0uxvt-537/`

- OSSコンソーシアム 開発基盤部会 2021年度 活動方針・部会紹介\
  `https://www.osscons.jp/joir4yg60-537/`

- 第25回 部会 2021年度 活動方針・部会紹介の説明（総会リハ）\
  `https://www.osscons.jp/jo190vhqf-537/`

- 新ネタの企画状況（コンセプトの段階的詳細化）。\
  `https://www.osscons.jp/jo2i1gibp-537/`

#### 情報発信系

- 「プロモーションとは、プロモーションしないこと。」みたいな話し。\
  `https://www.osscons.jp/jozy145bn-537/`

- 昨今の情報のアウトプット方式を考える回\
  `https://www.osscons.jp/joduj51oz-537/`

- オンライン・セミナー、ネットに書いておいて貰った方がエエ説からの～\
  `https://www.osscons.jp/jos7fbxi3-537/`

- 情報展開のロジックツリーをマインドマップ・ツールで書いてみた。\
  `https://www.osscons.jp/joe3yrvt6-537/`

#### オレオレ系

- [オレオレ系](DNET_OreOreFramework)

#### 宇宙飛行士系

- [宇宙飛行士系](DNET_ArchitectureAstronaut)

#### OSS系

- [OSS系](DNET_OSS)

#### DX系

- [DX系](DNET_DXPoints)

#### 予算系

- [開発基盤のKPIとKGI](`https://opentouryo.osscons.jp/index.php?`開発基盤のKPIとKGI)

- [プロジェクトを長続きさせる秘訣](`https://opentouryo.osscons.jp/index.php?`営業コンテンツ)

- [プロジェクト選定委員会系](DNET_ProjectSelectionCommittee)

- マーケティング＆プロモーション

  - マーケティング
    - [STPマーケティング](DNET_STPMarketing)
    - セグメンテーション（マーケティング）のプラクティスをしてみた。\
      `https://www.osscons.jp/joia5y22a-537/`
    - マーケティングやってて思った。\
      プロダクト開発でも超上流が大切。\
      `https://www.osscons.jp/jo9gcd1l2-537/`
    - マーケティングのレイヤから\
      見下ろしたら議題にも乗らない事\
      `https://www.osscons.jp/joh2j05vw-537/`
    - マーケットインとプロダクトアウトの折衷案\
      `https://www.osscons.jp/jo38qp8an-537/`

  - [プロモーション](#情報発信系)

- [OPM：組織的プロジェクトマネジメント](#opm関連)

#### OPM関連

- [OPM：組織的プロジェクトマネジメント](DNET_PMPOPM) > [価値](DNET_ServiceValue)

- [スタック＆コラボレーション](DNET_StackAndCollaboration)

- [開発基盤のケーススタディ](`https://opentouryo.osscons.jp/index.php?`開発基盤のプログラム・マネジメント)

#### ビジネス系

- "『食の雑学』をゆっくり解説"ってチャンネル、結構、面白い。\
  `https://www.osscons.jp/joj7d8ghr-537/`

- サプライサイド、デマンドサイド

  - OSSと「垂直統合型事業モデルのスタックしない問題」について。\
    `https://www.osscons.jp/jo04i021n-537/`

  - 改めて身近なサプライサイド・デマンドサイド対立を分析してみた。\
    `https://www.osscons.jp/jobkpa8nj-537/`

  - 新説「サプライサイド限界説」を提唱してみる。\
    `https://www.osscons.jp/joo5c8zle-537/`

  - サプライサイドとデマンドサイド以外の対立軸を分析してみる。\
    `https://www.osscons.jp/jovtqd9vo-537/`

  - 「各位、仲良く。」、「対立軸を超えて行こう。」がトレンドかも？\
    `https://www.osscons.jp/jomw35gl2-537/`

  - SI事業のプロジェクトは実は定常業務？（組織とサポートの再考）\
    `https://www.osscons.jp/jo901ojd8-537/`

  - サプライサイド戦線に異常あり。\
    `https://www.osscons.jp/joiylempn-537/`

  - 対価と生産性の不均衡で経済活動が停止する？（金が金を呼ぶ。の反対）\
    `https://www.osscons.jp/joke8e5gc-537/`

  - プラットフォーマーへの未練が起こしている諸問題。\
    `https://www.osscons.jp/jo1y0zmc4-537/`

  - サプライサイドが引き籠もれると、ガバナンスが効かず、ES低そう。\
    `https://www.osscons.jp/jods52gqa-537/`

  - （[開発支援ツール](MS_DevelopmentSupportTools)の）仲介の必要性は減っているが、\
    求められるレベルは上がっている。話。\
    `https://www.osscons.jp/jo6kw6u35-537/`

  - 非属人化と価値で考えたらイイのでは？（→ この解脱は超ムズいケド）\
    `https://www.osscons.jp/jo8cfz9tl-537/`

  - デマンドサイドのほうが適切な技術選定が可能である。と言う問題。\
    `https://www.osscons.jp/jokn58aq6-537/`

  - プロジェクトのプログラム化により淘汰されるサプライサイド\
    `https://www.osscons.jp/jo9ht61ag-537/`

  - サプライサイドは集約され、デマンドサイドが主戦場になって行く話。\
    `https://www.osscons.jp/jodrymbz0-537/`

  - 最近、案件レベルのアーキテクトみたいな人、減ってきた感がある。\
    `https://www.osscons.jp/jo9od5psk-537/`

  - デマンドサイドにシフトするインフラストラクチャ問題\
    `https://www.osscons.jp/jou5uk5u6-537/`

  - シェア・バトルから一段上がってSTPみたいな話し。\
    `https://www.osscons.jp/jowz32rkn-537/`

  - お互いデマンドサイドに寄るがハイプ・サイクル配下で差がある。\
    `https://www.osscons.jp/jomf7gg8s-537/`

  - デマンドサイド主導のDX、サプライサイドにも戦略は必要よ。\
    `https://www.osscons.jp/jo6gufsng-537/`

  - SIテンプレが難しくなってきている理由について語る。\
    `https://www.osscons.jp/jo2b6vgzy-537/`

- 現状ニーズと将来トレンドの不一致問題

  - ステークホルダーの主張の背景の見極めが重要かも。\
    `https://www.osscons.jp/jo0cml0km-537/`

  - 「意思決定問題」から見えた\
    「現状ニーズと将来トレンドの不一致問題」\
    `https://www.osscons.jp/jomll8aro-537`

  - ヒアリングしたニーズが何故、ズレるか？という話\
    `https://www.osscons.jp/jojdoe1m7-537/`

  - 「現状ニーズと将来トレンドの不一致問題」（その２）\
    `https://www.osscons.jp/jof8z9ebf-537/`

- [AS-IS > TO-BE（未来予測）](#未来系)

#### おじさん系

- 偉いおじさん

  - 認知症の"中核症状" と "BPSD（行動・心理症状）"のICT版みたいな話。\
    `https://www.osscons.jp/jo7aydb7p-537/`

  - 人はどうやって老害化するのか？みたいなメカニズムを考えてみた。\
    `https://www.osscons.jp/jo8wyto5x-537/`

- 項目移送おじさん

  - 「項目移送処理の実装」後のキャリアパスを考える。\
    `https://www.osscons.jp/jop46l7nl-537/`

  - 「項目移送おじさん」＆\
    UIサブシステム・フレームワーク\
    `https://www.osscons.jp/jofff90f9-537/`

  - 「項目移送おじさん」に続く\
    「λおじさん」が「λ」利用禁止になる理由\
    `https://www.osscons.jp/joje5km84-537/`

  - "WebForms宮なんとか"さん\
    とのショウモナイ思い出話。\
    `https://www.osscons.jp/jo3eljnbc-537/`

  - 改めて考えた「項おじ」への揶揄？の話し。\
    `https://www.osscons.jp/joon2om30-537/`

- [配管工おじさん](DNET_DXPoints)

#### 出羽守系

- こないだ、昼から友人（75歳）と酒を飲んだ話。\
  `https://www.osscons.jp/jov8aaczj-537/`

- ちょっと、日式的サラリーマンと会話してて思ったこと。\
  `https://www.osscons.jp/jokiwah2e-537/`

- 仕事っぷりから透けて見える、高(低)階層が高(低)水準な海外ベンダの件\
  `https://www.osscons.jp/jogsnrmv0-537/`

- 安心社会・信頼社会

  - 信頼の解き放ち、オープンアーキテクチャやオープンソースと似ている。\
    `https://www.osscons.jp/joow6lnm9-537/`

  - 過剰模倣による安心社会の創出と言う文化的（集合知的）進化みたいな。\
    `https://www.osscons.jp/jo58s3dq9-537/`

  - 案外、ボトムアップじゃ無い。問題が下から上に上がらない。件の要因\
    `https://www.osscons.jp/joe57ctit-537/`

  - 最近、IBM Watson Personality Insightsをやってみたんですが、\
    `https://www.osscons.jp/jov6abu2f-537/`

#### 時勢系

- 目の前の上司よりSNS。\
  参考書よりGoogle。プログラマよりGithub。\
  `https://www.osscons.jp/jo2wrzv3h-537/`

- 「技術者の職務経歴書の偽装の件」を見て思ったこと。\
  `https://www.osscons.jp/jo5vc8cry-537/`

- 「パワハラが怖い。指導か暴言か、世代間でズレ」への感想\
  `https://www.osscons.jp/jo6ikyeis-537/`

- 減少
  - 生産年齢人口減少時代の新常識\
    `https://www.osscons.jp/jolv0b6zm-537/`

  - 右肩下がり時代に見い出せる新しい価値観。\
    `https://www.osscons.jp/jopt4jbu3-537/`

  - 「減らすが勝ち」（価値）の\
    社会になる気がする今日この頃。\
    `https://www.osscons.jp/joz073qqz-537/`

- 新50問題系

  - アラウンド55のオーナーシップを考えていたら、新50代問題を発見した。\
    `https://www.osscons.jp/jovmo49tz-537/`

  - 「少年老い易く学成り難し。」の逆の時代が到来した。的な話。\
    `https://www.osscons.jp/jopp6mh1v-537/`

  - 結局、勝てば官軍、負ければ賊軍、\
    ≒ 価値観の変貌みたいなことかと。\
    `https://www.osscons.jp/jozi6i7g9-537/`

  - 新50問題の裏にアラ還問題、その裏にアラ古問題、その裏にアラ傘問題...\
    `https://www.osscons.jp/jom48n7zi-537/`

- 雇用形態系

  - 構造上の問題を取り除かないとなかなか先に進めない件について。\
    `https://www.osscons.jp/joz0suynd-537/`

  - 定常業務からプログラミングへのコンテキスト・スイッチに対応する。\
    `https://www.osscons.jp/jo2tminq3-537/`

  - 最近の若者が、「会社との距離が重要。」と言う様に...、\
    `https://www.osscons.jp/jo8rdw2qs-537/`

  - ガラガラポンも、もう限界？専門家の活用について。\
    `https://www.osscons.jp/jo2vfm0ie-537/`

  - 人事じゃないケド、アフターコロナの労使のあり方を考えてみる回\
    `https://www.osscons.jp/joecxfotf-537/`

#### 未来系

- ビジネス系

  - レガシー系

    - SI業界とプログラミング（コーディング）について。\
      `https://www.osscons.jp/joc1lc0zt-537/`
    - 御社の業務パッケージ、実はSIテンプレなんちゃうんか？的な。\
      `https://www.osscons.jp/joxyz4cca-537/`
    - オンプレSIが無理ゲーに成り行く世界観。\
      `https://www.osscons.jp/jo2qr4k3i-537/`
    - 基幹系システムのスクラッチ開発が出来なくなる時代が来る（かも）。\
      `https://www.osscons.jp/jom64y1yw-537/`
    - 最近、薄っすら、「オンプレとかマジ無理ぃ。」感が出てきたなぁ。\
      `https://www.osscons.jp/josv2ayvy-537/`
    - 「項おじ」系飽きた感（...と言うか投資対象じゃ無い感）。\
      `https://www.osscons.jp/joz9nsxz0-537/`

  - 担ぐ系

    - "issue始まりになってない集客が案外イケる問題"から見える事。\
      `https://www.osscons.jp/joowr9xx7-537/`
    - 担ぐ系のラインナップ拡充とプログラム・マネジメントの違い\
      `https://www.osscons.jp/jo2wlvo60-537/`

  - 新技術系
    - 某SaaSがWebAPIのSDKを出しとった件について。\
      `https://www.osscons.jp/jo4pjsm1q-537/`
    - 世間の「売れ筋」が、自社事業ドメインにフィットしていない場合の話。\
      `https://www.osscons.jp/joyc08e1v-537/`
    - 大手の「見せ筋」のクロスセル、将来的には内製方向に行きそう。\
      `https://www.osscons.jp/jowmit20o-537/`

  - 新＆旧

    - ラインナップを揃える＆人員を動員するダケってのは厳しい。\
      `https://www.osscons.jp/jobrl5hmc-537/`
    - 何も開発しない＆新テクノロジの仕様を覚えるダケってのも厳しい。\
      `https://www.osscons.jp/jopi3fvec-537/`
    - パッケージとSaaSで、基盤に対するオーナーシップに差がある感。\
      `https://www.osscons.jp/jolohrqmd-537/`
    - SI事業って今後どうなっていくのか？を考えてみた。\
      `https://www.osscons.jp/jo2v990s6-537/`
    - 今更、受託開発からサービス開発へのゲームチェンジの話\
      `https://www.osscons.jp/jop9sn62a-537/`
    - SES or 販社 → SIテンプレ → SES or 販社 → 配管工 or ？\
      `https://www.osscons.jp/jof0w9ii2-537/`
    - 日式メーカー系SIerは何故、垂直統合をやめられなかったのか？\
      `https://www.osscons.jp/jo7ofetxi-537/`
    - 同じことを繰り返さなくて良いスキームを組むだけで生産性は上がる。\
      `https://www.osscons.jp/johrz2o9m-537/`

- 世界情勢

  - コロナ
    - 言った/言わなかった。じゃなくて、プランA/Bだと思うケド。みたいな話。\
      `https://www.osscons.jp/jocirscwi-537/`
    - コロナ後の社会（拡大路線が地球的にヤバい。の延長上）の話。\
      `https://www.osscons.jp/jorptwure-537/`

  - アクエリアス・エイジねた：
    - [2021年以後の世界とICTみたいな話](DNET_DataAnalysisUkraine)
    - 2022年ウクロナチ戦争とは何だったのか？\
      ...2022年度中に執筆予定...

#### 漫画

（ネーム、シナリオ・ライティング）

- 在宅勤務を一ヶ月程して思った事（トレードオフについて）。\
  `https://www.osscons.jp/joksl9v04-537/`

- コンテンツ化には、漫画家の言ってる、ヤってる事が参考になるかも。\
  `https://www.osscons.jp/jo8226qpl-537/`

- 拘束時間や、手を動かす数が減ったことで、考える時間が増えた。\
  `https://www.osscons.jp/jo0lxq7kq-537/`

- なんか彼処に行ったらお金貰えるー。\
  的なリーマン生活、終了のお知らせ\
  `https://www.osscons.jp/jowu7jizi-537/`

- ネームを書く（≒ プログラム・マネジメントする）\
  `https://www.osscons.jp/jo5nh8fip-537/`

#### その他

- 核家族

  - 人類には早かった感のある。核家族と言うシステム。\
    `https://www.osscons.jp/jolia9jz5-537/`

  - 「オープン核家族」どころか、\
    世の中、既に「オープン銀行」になってた\
    `https://www.osscons.jp/jo3z0hum8-537/`

  - 美味しい、お好み焼き（広島風）の作り方。\
    `https://www.osscons.jp/jou7gz7fq-537/`

  - 最近、在宅になったので夕飯の準備をしている件\
    `https://www.osscons.jp/jocibe3ca-537/`

- 人類の限界

  - 若者のポンコツ化と、オッサン毎日グールグル。\
    `https://www.osscons.jp/joiizkg0m-537/`

> **移行メモ**
>
> - 元 Wiki で見出しそのものが他ページへのリンクになっていた箇所は、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
>   「技術 > 生産技術系」の見出しは、アンカに `>` を含めないため
>   「技術、生産技術系」とした。
> - 元 Wiki には「参考」という見出しが 3 箇所あり GitHub Wiki でアンカが衝突するため、
>   「参考（PMCDF）」「参考（PM-CFW）」と括弧で文脈を補って一意にした。
> - PMCDF / PM-CFW の図は、元 Wiki ではセル結合（`>` / `~`）を使った表で
>   階層を表現していたが、GitHub Wiki ではセル結合を再現できないため、
>   結合していた内容を展開したフラットな表にした。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みのページへのリンクに張り替えた。
>   Open棟梁 Wiki（opentouryo.osscons.jp）は未移行のため URL のまま残した。
> - 元 Wiki の「情報にリチーチする方法」は「リサーチ」の誤記と判断し修正した。
>   「（OSSC加入」「（反感耐性」等の閉じ括弧を補い、
>   末尾に `~` が付いていた URL（`jomll8aro-537`）を正した。
> - 本ページは元 Wiki の著者の経歴・意見の記述であり、内容はそのまま移行した。

---

Tags: 移行, 資格, PMP, PDU, コンピテンシー, PMCDF, PM-CFW, キャリア, 開発基盤, 共通基盤, ブログ
