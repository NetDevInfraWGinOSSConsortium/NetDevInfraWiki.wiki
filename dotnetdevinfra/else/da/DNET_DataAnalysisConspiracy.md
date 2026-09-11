# データ分析例 - 陰謀論の仕組み

- 戻る（[各種データ分析の例](DNET_DataAnalysisExamples)）
  - ビジネス
    - [マーケティング](DNET_DataAnalysisMarketing)
    - [施策の傾向](DNET_DataAnalysisPolicy)
  - 情勢分析
    - [宇露戦争](DNET_DataAnalysisUkraine)
    - [コロワク系](DNET_DataAnalysisCovidVaccine)
    - [お金の話](DNET_DataAnalysisMoney)
    - 陰謀論の仕組み
  - [GO/NOGO判定用事例データベース](DNET_GoNoGoCaseDatabase)

## 概要

2022/02/24以降、フェイクニュースの雨霰（[宇露戦争](DNET_DataAnalysisUkraine)の該当節を参照）\
と言う事で、陰謀論≒フェイクニュースってコンテキスト、そろそろ止めて良いのかな？と。

- ヨーゼフ・ゲッベルス：「嘘も百回言えば真実となる。」
- アドルフ・ヒトラー：「大衆は小さな嘘より大きな嘘の犠牲になりやすい。とりわけそれが何度も繰り返されたならば。」
- イーロン・マスク（2022/12/25）：「率直に言って、人々がTwitterについて抱いていた陰謀論のほぼすべてが真実であることが判明しました。」

| | | | |
|---|---|---|---|
| ![イメージ](DNET_DataAnalysisConspiracy_1.png) | ![イメージ](DNET_DataAnalysisConspiracy_2.jpg) | ![イメージ](DNET_DataAnalysisConspiracy_3.jpg) | ![イメージ](DNET_DataAnalysisConspiracy_4.jpg) |

- 批判的思考者は、新しい情報に基づいて自分の立場を変える。\
  洗脳された思想家は新しい情報を無視し、それを検閲しようとし、\
  その情報を伝えた人に対して激怒するだろう。
- 私たちが狂った陰謀論者とみなされていた時代が懐かしい。陰謀論者というのは、\
  実際には、繋がりを見抜くことのできる、優れた識別力を持つ人々に過ぎない。

> **移行メモ**: 本ページは元Wikiの著者による情勢分析メモであり、\
> 記載されている見解・主張は著者個人のもの。ここでは内容を変更せず移行している。\
> なお、冒頭の画像はPukiWikiの表組み（１行４セル）で並べられていたため、\
> ヘッダのない４列テーブルとして再現した。

## 詳細

### 「陰謀論」の概念を作ったのはCIAか？

AI（Grok）は以下のように回答

> 「陰謀論」という概念そのものをCIAが作ったという証拠はありません。\
> ただし、CIAが1960年代に「陰謀論」という言葉を広め、\
> 特定の疑惑を貶めるために利用した可能性を示唆する議論が存在します。\
> 特に、JFK暗殺に関する疑惑を抑えるため、CIAがメディアや公的議論で\
> 「陰謀論」というレッテルを使って批判を軽視する戦略を取ったとされる文書\
> （例：CIAの1976年文書「Countering Criticism of the Warren Report」）が\
> 一部で指摘されています。この文書では、ケネディ暗殺に関する公式報告\
> （ウォーレン委員会）に疑問を投げかける人々を「陰謀論者」と呼び、\
> 信頼性を下げる手法が提案されたと解釈されています。\
> しかし、「陰謀論」という言葉自体はそれ以前から存在し、\
> 19世紀後半から20世紀初頭の文献でも使われていました。\
> CIAがこの言葉を「発明」したというよりは、\
> 特定の文脈でその使用を戦略的に強化した可能性が高いと考えられます。\
> 明確な証拠が限られているため、CIAが「陰謀論」の概念をゼロから作ったと\
> 断定するのは難しいですが、特定の陰謀論を抑えるために\
> この言葉を効果的に利用した歴史的背景は存在すると言えます。

### 「ワ」と「ウ」が陰謀論と言われる理由

端的に言えば、

- 「ワ」は効かない割に副反応酷い。
- 「ウ」は単なる代理戦争で米帝の噛ませ犬。

ってダケなんだけど、

先日USAIDが両方のプロジェクトに金を出していたのがバレましたね。

と言うことで、「ワ」も「ウ」も、同じ勢力が意図して作り出したものと言えます♨

### 流布する動機

#### 虚偽を陰謀論として流布する動機

（そもそも虚偽を陰謀論として流布する動機は）殆どない\
（ので、少なくともプロパガンダ目的ではない）

- 仮にその陰謀論が虚偽であった場合、

  - 相手の信用を失墜させる「程度で」役立つ\
    （可能性はあるが誰もその用途で言及していない）。

  - また、実際にその用途で言及したとしても、相手の信用が規模が自分より大きい場合、

    - ほとんど意味が無い。

    - 力関係によっては、反対に、自身の信用が失墜する事もある。\
      （陰謀論は権力側の陰謀に言及するケースが多いので\
      信用失墜のリスクが高いケースが多い）

- 陰謀論ではないが、DeNAの医療情報サイトWELQなど、医療、健康等の分野では\
  フェイク情報に集客力があるケースがあるため悪用されるケースはある\
  （が集客のためで陰謀論でもなんでもない）。

#### 事実としての陰謀を流布する動機

- 従って「[虚偽を陰謀論として流布する動機](#虚偽を陰謀論として流布する動機)」はない\
  （ただし認知（真偽）の問題は別にある）

- 何故、自身の信用が失墜する事があるのに事実としての陰謀論を流布するのか？

  - オーソドックスに、謀議が遂行された際に発生するデメリットを防ぐため。

  - 例えば、ウクライナの戦争であれば、特に台湾有事を憂慮する識者が多い。

  - 「出回っていない情報」と言う意味では情報商材的な利用はされている\
    （と考えるが本筋ではない）。

### 印象操作の方法

#### MSMにフェイク・ニュースを流させる方法

　米国国家安全保障局 (NSA) の内部告発者であるエドワード・スノーデン氏は、\
CIA / NSA がどのように米国の主流新聞（MSM）を使って偽情報を広めたかを詳述した\
元CIA 職員フランク・スネップ氏のインタビュー（1983年）は、\
今でも「今年最も重要なビデオ」であると述べています。

> 　私はいくつかの仕事をしていました。そのうちの1つは分析官でした。尋問官でもありましたし、ある問題についてCIAが偽情報を流したいときには報道機関にブリーフィングを行いました。この情報は必ずしも嘘ではなく、半分だけ真実かもしれません。ジャーナリストを選び、私がブリーフィングを行い、そのジャーナリストが情報を活字にしてくれることを期待するのですが、その成功率は何％だったでしょうか。例えば、北ベトナムが南ベトナムの構造物を建設中であることをアメリカ国民に伝えようとした場合。ジャーナリストのところに行き、"過去6ヵ月間に、ラオス南部を通るホーチミン・ルートから、北ベトナム軍が何人やってきたか"を伝えるのです。その情報をジャーナリストが確認できるわけがない。それは無線傍受の空撮スパイから得たデータなのだから。その情報に従うか従わないか、普通ならジャーナリストは従うでしょう。それはある種の独占情報だからです。その種の報道を計画する割合は、70〜80％だったと思います。ニューヨーカー誌のロバート・チャップリン、ロサンゼルス・タイムズ紙のキース・ビーチ、シカゴ・デイリー・ニュース紙のメリック、USニュース＆ワールド・レポート誌のマルコム・ブラウン、ニューズウィーク誌のメイナード・パーカー、サイゴンで最も尊敬されるジャーナリストをターゲットにした。私たちはこうした紳士たちを追いかけ、キャラベルホテルやコンチネンタルホテルで彼と一緒に過ごして社交的になり、ゆっくりと、しかし確実に、真実の有効な情報を垂れ流して信頼を得るように指示されました。例えば、私たちはニューヨーカー誌に1973年に北ベトナムが南ベトナムの国境沿いに飛行場を建設しようとしているという内容を掲載できた。この情報を仕込んだのは、サイゴンは今後も多くの援助を受けるべきであり、北ベトナムは停戦協定の主要な違反者であると、アメリカ議会を説得するためでした。記者に情報を仕込んだのです。私は通常、彼がその情報をチェックできないような環境を作ろうとします。私は英国大使のところへ行き、偽情報についてブリーフィングしました。記者が何を確認したいのか、イギリス大使やニュージーランド大使に伝えるのです。フランクが私に話したことが本当だったという証拠を掴んだと言うのに、実際には、私が最初にイギリス大使や他の友好的な外交関係者から聞いたことをそのまま伝えただけだったのです。フランクは逆効果だった。私は元CIA捜査官として、自分が関与した偽情報活動には反対です。それは認めます。私は関与していました。そして、アメリカ国民や議会に対してCIAの道徳性を宣伝することは有益な目的ではなかったと思います。

- 参考

  - Snowden highlights 'most important video of the year' — RT World News\
    https://www.rt.com/news/566147-snowden-cia-disinformation-media/

    - https://twitter.com/Snowden/status/1589606899569377282

#### 真実に陰謀論のレッテルを貼る動機

信用を失墜させることができるため。

- 権威による陰謀論のレッテル貼りで信用を失墜させることができる。

- 最近は、フェイク・ニュースやファクト・チェックなどの用語が使用される。

- ハンター・バイデンのラップトップでも、このメソッドが使用されている。\
  （[データ分析例 - 宇露戦争 - The Twitter Files](DNET_DataAnalysisUkraineTwitterFiles)を参照）

- 2022/12/25、イーロン・マスクは、
  - 「率直に言って、人々がTwitterについて抱いていた陰謀論のほぼすべてが\
    真実であることが判明しました。」と発言。
  - 陰謀論のほぼすべてが真実であった理由は、
    - 陰謀論は都合の悪い真実の情報の信用を失墜させるためのレッテルだからと言える。
    - 虚偽の情報であれば、正攻法で否定すれば良いので、レッテル貼りは不要。

- 2023/6/7、ロバート F. ケネディ Jr.は、「UFOはまさに "陰謀論 "そのものだった」と発言。
  - 陰謀論を口にした人々は嘲笑され、キャリアを潰された。私たちの政府もそうだった。
  - 私を陰謀論者と呼ぶこれらの反応が、この項目が多数のMSMで報道されていることを\
    無視しているのはおかしい。
  - もし私が陰謀論者なら、Newsweek + thedailybeast + Debriefmedia + NYMag +\
    その他大勢も同様に陰謀論者だ。
  - 情報は海軍機動部隊所属の諜報機関の高官からもたらされた。\
    他の元情報機関職員も彼の言うことを裏付けている。
  - 陰謀論は、情報をそれ自体の長所から見ようとしない怠惰な反応である。

#### 陰謀論は荒唐無稽なモノであると言う印象操作

- 例えばウクライナはアメリカの代理戦争を行なっている。と言う主張が陰謀論とされる事がある。

- ただ、コレは、Extending Russia: Competing from Advantageous Ground | RAND\
  （[データ分析例 - 宇露戦争 - Extending Russia | RAND](DNET_DataAnalysisUkraineExtendingRussia)）にも書いてある情報であり、\
  荒唐無稽ではない（陰謀論と言うより単なる事実だがMSMの情報統制により一般化されていない）。

- しかし、「[陰謀論の一覧 - Wikipedia](https://ja.wikipedia.org/wiki/陰謀論の一覧)」には\
  タイトルだけでは一見して荒唐無稽と思える陰謀論が並んでいる。\
  （ただ、「諜報機関陰謀説」など、冷静に説明されると（、全然）、荒唐無稽ではないモノも多い。）

- 「ヒト型爬虫類陰謀論」（レプティリアン）などは、\
  陰謀論は荒唐無稽なモノであると言う印象操作に利用され易い傾向がある。

![イメージ](DNET_DataAnalysisConspiracy_5.png)

#### 大衆心理誘導プログラムの研究の歴史

- 自民の平井卓也「我々、相当消し込みには行ってますからね」（2025/7）
- 小泉陣営ニコ動ステマ・コメント工作（2025/9）
- 高市解散総選挙YouTubeポジティブ急増（2026/1）

- 参考
  - IIA(interactive internet activity)、CIAの最恐スパイ手法。\
    https://www.youtube.com/watch?v=Vf8TYE9Rkm0
  - 工作員の概念を覆す「IIA」についてわかりやすく解説！\
    https://readyfor.jp/projects/ttbj/announcements/233598
  - 「QAnon現象」に関わった重要人物たちのリスト\
    https://kazzhirock.hatenablog.jp/entry/20210302/1614675600

  - Wikipedia

    - Project CHATTER\
      https://en.wikipedia.org/wiki/Project_CHATTER
    - Project ARTICHOKE\
      https://en.wikipedia.org/wiki/Project_ARTICHOKE
    - MKUltra\
      https://en.wikipedia.org/wiki/MKUltra
    - MKOFTEN\
      https://en.wikipedia.org/wiki/MKOFTEN
    - MKCHICKWIT\
      https://en.wikipedia.org/wiki/MKCHICKWIT
    - Frank Olson\
      https://en.wikipedia.org/wiki/Frank_Olson
    - Donald Ewen Cameron\
      https://en.wikipedia.org/wiki/Donald_Ewen_Cameron

    - MKウルトラ計画\
      https://ja.wikipedia.org/wiki/MKウルトラ計画
    - [タビストック人間関係研究所](https://ja.wikipedia.org/wiki/タビストック人間関係研究所)
    - [自民党ネットサポーターズクラブ](https://ja.wikipedia.org/wiki/自民党ネットサポーターズクラブ)
    - Dappi\
      https://ja.wikipedia.org/wiki/Dappi

### データ・サイエンス

#### 鳥海不二夫のSNSにおけるデマ情報拡散の研究

陰謀論者ステレオタイプになる問題

- 内容は「SNSにおけるデマ情報拡散」の研究らしいが、\
  興味の対象は事実か否かではなく、人間関係的なモノじゃないだろうか？

- 事実か否かは関係ないなら「デマの拡散の問題」と言うより\
  「人々の興味の対象と伝言ゲームの問題」と言うベキなのでは？

- ネオナチ問題

  - [宇露戦争](DNET_DataAnalysisUkraine) > 詳細 > 問題 > ネオナチ

  - ツイッター上でウクライナ政府をネオナチ政権だ\
    と拡散しているのは誰か（鳥海不二夫） - 個人 - Yahoo!ニュース\
    https://news.yahoo.co.jp/byline/toriumifujio/20220307-00285312

- まぁ、[The Twitter Files](DNET_DataAnalysisUkraineTwitterFiles)が\
  注目されてる中で、今更、この鳥海不二夫とか言う男は何を言うのだろうか？と思ったりする。

#### ファクト・チェックとデータ・サイエンス

- 情報は説明変数の塊だとして、学習の際に、

  - 教師あり学習を選択するか？
  - 教師なし学習を選択するか？

> について、個人的には、教師なし学習のクラスタリングを行い、\
> OSINTで特定の分野で事実に近い（≒確度の高い）情報を発信している\
> クラスタの発信情報群をファクトと考えれば良いと考える。

- 正しいとは限らないMSMやファクト・チェックの結果を\
  説明・目的変数として使用し学習した結果が「陰謀論者がー。」🧠なのでは？

- そもそも、データ・サイエンスなら、
  - ファクト・チェックの0、1ではなく
  - リスク（≒ 不確実性）を確率的にOSINTするベキ

> なンじゃないか？と。

> **移行メモ（正誤）**: 元ページの「リクス」は「リスク」の誤記と判断し修正した。

- 最近話題の[ChatGPT](DNET_ChatGPT)は生成モデルの確率的オウム。\
  ワリと間違いも多いケド、MSMしか聞いてないアホなパンピーよりマトモなことを言う（笑）\
  https://twitter.com/elonmusk/status/1640493438490537984

### 公開情報のみで辿る古典的な陰謀論

- 古典的な陰謀論に頻出する事件の公開情報
- 陰謀論はデマ？いや、全部、公開情報のみで辿れるケド？
- 生成AIの提案で、以前はより「陰謀論」とされていたものも追加。
  - https://grok.com/share/c2hhcmQtMi1jb3B5_79716349-4039-4e4a-989e-e71863641ec7

#### 原始、古代

文明が起こる。

- 旧約\
  https://ja.wikipedia.org/wiki/旧約聖書

  - 大国

    - 古代エジプト\
      https://ja.wikipedia.org/wiki/古代エジプト
    - アッシリア（前934-前609）\
      https://ja.wikipedia.org/wiki/アッシリア
    - バビロン（前609-前539）\
      https://ja.wikipedia.org/wiki/バビロン
    - アケメネス朝ペルシア（前550-前330）\
      https://ja.wikipedia.org/wiki/アケメネス朝

  - ユダヤ国家の系譜
    - 族長時代（アブラハム → イサク → ヤコブ）
    - ヤコブの子ヨセフのエジプト滞在と出エジプト
    - 士師時代（ヨシュアによるカナン征服後、各部族が自律的に生活）
    - 統一王国時代（サウル → ダビデ → ソロモン）
    - 分裂王国時代（北王国イスラエル、南王国ユダ）
    - 亡国と捕囚（北イスラエル→アッシリア、南ユダ→バビロン「バビロン捕囚」）
    - ペルシャ時代（ペルシャ王キュロスの勅令により、ユダヤ人が帰還）

> **移行メモ（正誤）**: 元ページの「アケメネス朝ルシア」は「アケメネス朝ペルシア」の\
> 誤記と判断し修正した。

- 新約\
  https://ja.wikipedia.org/wiki/新約聖書

  - 大国

    - ヘレニズム（ギリシャ（前336-前323））\
      https://ja.wikipedia.org/wiki/ヘレニズム
    - ローマ帝国（前27-1453）\
      https://ja.wikipedia.org/wiki/ローマ帝国

  - ユダヤ国家の系譜
    - ローマ帝国の属州
    - イエス・キリストの出現
    - ユダヤ戦争と国家の終焉

- ローマ帝国

  - 地中海世界へのシティ拡張
    - ガリア（現フランス）：ルテティア（パリ）、アレシア
    - ブリタニア（現イギリス）：ルンディニウム（ロンドン）
    - アフリカ属州：カルタゴ、レプティス・マグナ

  - 三つのシティ説
    - バチカン市国：宗教的権威（カトリック教会、教皇庁（聖座））
    - シティ・オブ・ロンドン：金融支配（英国銀行、ロンドン証券取引所）\
      （[ちなみに、スイスはシティではないが、シティ・オブ・ロンドンの金庫番](https://chatgpt.com/s/t_6895609ad4588191afc16698e4817294)）
    - ワシントンD.C.：軍事・政治支配（米国政府、ペンタゴン、議会）

- ユダヤ戦争（66-73）\
  https://ja.wikipedia.org/wiki/ユダヤ戦争
- 第二次ユダヤ戦争（132-135）\
  https://ja.wikipedia.org/wiki/バル・コクバの乱
- ミシュナー（-200）\
  https://ja.wikipedia.org/wiki/口伝律法
- 第1ニカイア公会議（325）\
  https://ja.wikipedia.org/wiki/第1ニカイア公会議
- タルムード（-500）\
  https://ja.wikipedia.org/wiki/タルムード
- 第13氏族（800前後）\
  https://ja.wikipedia.org/wiki/ハザール

#### 中世

混沌としている。

- イスラム世界における繁栄（7〜11世紀）

- 第一～第九次、十字軍（1095–1291）

  - 第四次十字軍とコンスタンティノープル略奪（1204）
    - https://ja.wikipedia.org/wiki/第4回十字軍
    - https://ja.wikipedia.org/wiki/コンスタンティノープル包囲戦_(1204年)

  - アルビジョア十字軍（1209-1229）\
    https://ja.wikipedia.org/wiki/アルビジョア十字軍

  - 秘密結社、テンプル騎士団の設立と解散 ≒ 在野の金貸しの粛清（1119-1314）\
    https://ja.wikipedia.org/wiki/テンプル騎士団

- モンゴル帝国（1206-1635）\
  https://ja.wikipedia.org/wiki/モンゴル帝国

- マグナ・カルタの制定（1215）\
  https://ja.wikipedia.org/wiki/マグナ・カルタ

- 第一次男爵戦争（1215–1217）\
  https://ja.wikipedia.org/wiki/第一次バロン戦争

- オックスフォード条項（1258）\
  https://ja.wikipedia.org/wiki/オックスフォード条項

- 第二次バロン戦争（1264–1267）\
  https://ja.wikipedia.org/wiki/第二次バロン戦争

- イングランド・エドワード1世によるユダヤ人追放令（1290）\
  https://ja.wikipedia.org/wiki/ユダヤ人

- アシュケナジムとセファルディムの分化（12〜15世紀）

- 黒死病時のユダヤ人迫害（1348-1351）\
  https://ja.wikipedia.org/wiki/黒死病#迫害

- コート・ジュー（ルネッサンス、1300-1500）主にアシュケナジム
  - https://ja.wikipedia.org/wiki/宮廷ユダヤ人
  - https://ja.wikipedia.org/wiki/ルネサンス

- 大航海時代（1450-1650）\
  https://ja.wikipedia.org/wiki/大航海時代

- アメリカ大陸の発見（1492）\
  https://ja.wikipedia.org/wiki/アメリカ大陸の発見

- 開発された金融技術
  - 国家借款（公債・王室融資）
  - 徴税請負（タクスファーミング）
  - 商業信用・手形制度の発展
  - 両替と為替操作
  - 国際金融ネットワークの構築
  - 限定的な金融技術イノベーション（複式簿記、信用保証や共同出資制度）

- ジャック・アタリの「1492」では「世界征服に出発する巨人」と言われている。

- 迫害と不安、カバラ的終末論、メシア待望の高まり（両者は対立しつつも鏡像）

- 英西戦争 (1585-1604)\
  https://ja.wikipedia.org/wiki/英西戦争_(1585年-1604年)

- アルマダの海戦（1588）\
  https://ja.wikipedia.org/wiki/アルマダの海戦

- シャブタイ派（シャブタイ・ツヴィのメシア宣言で1626-1676に誕生）\
  https://ja.wikipedia.org/wiki/シャブタイ派

- イングランド銀行設立（1694）\
  https://ja.wikipedia.org/wiki/イングランド銀行

#### 近世

- フリーメイソン・ロンドン大ロッジ設立（1717）\
  https://ja.wikipedia.org/wiki/フリーメイソン

- 第一次・金融戦争、七年戦争（1756-1763）\
  https://ja.wikipedia.org/wiki/七年戦争

- 産業革命（1760-1830）\
  https://ja.wikipedia.org/wiki/産業革命

- ブルジョア・プロレタリア革命（1775-1871）\
  https://ja.wikipedia.org/wiki/プロレタリア革命

- イルミナティ設立（1776）\
  https://ja.wikipedia.org/wiki/イルミナティ

- 市民革命\
  https://ja.wikipedia.org/wiki/市民革命

- アメリカ独立戦争（1775-1783）\
  https://ja.wikipedia.org/wiki/アメリカ独立戦争

- フランス革命（1789-1795）\
  https://ja.wikipedia.org/wiki/フランス革命

- 第二次・金融戦争、ナポレオン戦争（1803-1815）\
  https://ja.wikipedia.org/wiki/ナポレオン戦争

- ワーテルローの戦い（1815）\
  https://ja.wikipedia.org/wiki/ワーテルローの戦い

#### 近代

グローバリスト、国際金融資本が如何にしてワンワールド戦艦を入手したか？

- 南北戦争（1861-1865）\
  https://ja.wikipedia.org/wiki/南北戦争

- リンカーン大統領暗殺（1865）\
  https://ja.wikipedia.org/wiki/リンカーン大統領暗殺事件

- グレート・ゲーム（1840-）\
  https://ja.wikipedia.org/wiki/グレート・ゲーム

- レオ・シュトラウス、シュトラウス学派（1899-1973）\
  https://ja.wikipedia.org/wiki/レオ・シュトラウス

- シオン賢者の議定書の初出（1903年ロシア）\
  https://ja.wikipedia.org/wiki/シオン賢者の議定書

- ロシア革命（1905-1917）
  - https://ja.wikipedia.org/wiki/ロシア第一革命
  - https://ja.wikipedia.org/wiki/2月革命_(1917年)

- タイタニック号沈没事故（1912）\
  https://ja.wikipedia.org/wiki/タイタニック号沈没事故

- ウッドロウ・ウィルソン（1913-1921）\
  https://ja.wikipedia.org/wiki/ウッドロウ・ウィルソン

  - FRB（1913）\
    https://ja.wikipedia.org/wiki/連邦準備制度

  - ルシタニア号事件（1915）\
    https://ja.wikipedia.org/wiki/ルシタニア号事件

  - WWI（1914-1918）\
    https://ja.wikipedia.org/wiki/第一次世界大戦

  - 最高裁判事\
    https://ja.wikipedia.org/wiki/ルイス・ブランダイス

  - バルフォア宣言（1917）\
    https://ja.wikipedia.org/wiki/バルフォア宣言

  - 広報委員会設立（1917）\
    https://ja.wikipedia.org/wiki/広報委員会

  - 外交問題評議会（CFR）設立（1921）\
    https://ja.wikipedia.org/wiki/外交問題評議会

- ナチス台頭と資金提供（1920-30年代）
  - ナチ党の権力掌握：https://ja.wikipedia.org/wiki/ナチ党の権力掌握
  - ナチス・ドイツの経済：https://ja.wikipedia.org/wiki/ナチス・ドイツの経済

- ドイツ国会議事堂放火事件（1933）\
  https://ja.wikipedia.org/wiki/ドイツ国会議事堂放火事件

- 世界恐慌（1930年代）\
  https://ja.wikipedia.org/wiki/世界恐慌

- WWII（1939-1945）\
  https://ja.wikipedia.org/wiki/第二次世界大戦

- ブレトン・ウッズ体制（1945）\
  https://ja.wikipedia.org/wiki/ブレトン・ウッズ協定

- 国連設立（1945）\
  https://ja.wikipedia.org/wiki/国際連合

- タビストック人間関係研究所（1947）\
  https://ja.wikipedia.org/wiki/タビストック人間関係研究所

- イスラエル建国（1948）\
  https://ja.wikipedia.org/wiki/イスラエル独立宣言

- ビルダーバーグ会議（1954初回）\
  https://ja.wikipedia.org/wiki/ビルダーバーグ会議

- 朝鮮戦争（1948）\
  https://ja.wikipedia.org/wiki/朝鮮戦争

- MKウルトラ計画（1953-1973）\
  https://ja.wikipedia.org/wiki/MKウルトラ

- ベトナム戦争（1955-1975）\
  https://ja.wikipedia.org/wiki/ベトナム戦争

- キューバ危機（1962）\
  https://ja.wikipedia.org/wiki/キューバ危機

- ケネディ暗殺（1963）\
  https://ja.wikipedia.org/wiki/ケネディ大統領暗殺事件

- トンキン湾事件（1964）\
  https://ja.wikipedia.org/wiki/トンキン湾事件

- 変動相場制（1971）\
  https://ja.wikipedia.org/wiki/変動相場制

- ニクソン・ショック（1971-）\
  https://ja.wikipedia.org/wiki/ニクソン・ショック

- ウォーターゲート（1972）\
  https://ja.wikipedia.org/wiki/ウォーターゲート事件

- 三極委員会、トライラテラル・コミッション設立（1973）\
  https://ja.wikipedia.org/wiki/三極委員会

- アフガニスタン（1978-）\
  https://ja.wikipedia.org/wiki/アフガニスタン紛争_(1978年-1989年)

- ジョージア・ガイドストーン建立（1980）\
  https://ja.wikipedia.org/wiki/ジョージア・ガイドストーン

- レーガン暗殺未遂（1981）\
  https://ja.wikipedia.org/wiki/レーガン大統領暗殺未遂事件

- ソビエト崩壊（1988-1991）\
  https://ja.wikipedia.org/wiki/ソビエト連邦の崩壊

- ベルリンの壁崩壊（1989）\
  https://ja.wikipedia.org/wiki/ベルリンの壁崩壊

- 欧州連合の起源（1951 ECSC → 1993 EU）
  - https://ja.wikipedia.org/wiki/欧州石炭鉄鋼共同体
  - https://ja.wikipedia.org/wiki/欧州連合

#### 現代

ワンワールド戦艦が2018年にミュンヘンで撃沈されるまでの栄枯盛衰

- NATO東方拡大（1990-）\
  https://ja.wikipedia.org/wiki/NATOの拡大

- ユーゴスラビア（1991-2001）\
  https://ja.wikipedia.org/wiki/ユーゴスラビア紛争

- 湾岸戦争（1990-1991）\
  https://ja.wikipedia.org/wiki/湾岸戦争

- オクラホマシティ連邦政府ビル爆破事件（1995）\
  https://ja.wikipedia.org/wiki/オクラホマシティ連邦政府ビル爆破事件

- ユーゴスラビア紛争（1991-2001）\
  https://ja.wikipedia.org/wiki/ユーゴスラビア紛争
  - コソボ紛争（1998-1999）\
    https://ja.wikipedia.org/wiki/コソボ紛争

- カラー革命、民主化ドミノ（2000-）
  - https://ja.wikipedia.org/wiki/色の革命
  - https://ja.wikipedia.org/wiki/ドミノ理論

- 9.11 米同時多発テロ（2001）\
  https://ja.wikipedia.org/wiki/アメリカ同時多発テロ事件

- 対テロ戦争（2001-）\
  https://ja.wikipedia.org/wiki/対テロ戦争

- イラク戦争（2003-2010）\
  https://ja.wikipedia.org/wiki/イラク戦争

- ミアシャイマーとウォルトの「イスラエル・ロビーとアメリカの外交政策」論文（2006）\
  https://ja.wikipedia.org/wiki/ジョン・ミアシャイマー

- エプスタイン、最初の逮捕・裁判（2006-2009）\
  https://ja.wikipedia.org/wiki/ジェフリー・エプスタイン

- サブプライム住宅ローン危機（2007-2009）\
  https://ja.wikipedia.org/wiki/サブプライム住宅ローン危機

- 2010年欧州ソブリン危機（2010）\
  https://ja.wikipedia.org/wiki/2010年欧州ソブリン危機

- リビア内戦（2011, 2014）
  - https://ja.wikipedia.org/wiki/2011年リビア内戦
  - https://ja.wikipedia.org/wiki/2014年リビア内戦

- シリア内戦（2011-）\
  https://ja.wikipedia.org/wiki/シリア内戦

- 2014年クリミア[危機](https://ja.wikipedia.org/wiki/2014年クリミア危機)・[併合](https://ja.wikipedia.org/wiki/ロシアによるクリミアの併合)（2014）

- ユーロ・マイダン革命（2014）\
  https://ja.wikipedia.org/wiki/尊厳の革命

- ドンバス戦争（2014-）\
  https://ja.wikipedia.org/wiki/ドンバス戦争

- ドナルド・トランプ（2017-2021）\
  https://ja.wikipedia.org/wiki/トランプ政権

- Qアノン（2017-）\
  https://ja.wikipedia.org/wiki/Qアノン

- 2018 Russia–United States summit\
  https://en.wikipedia.org/wiki/2018_Russia%E2%80%93United_States_summit

- エプスタイン、第2の刑事事件・死去（2019）\
  https://ja.wikipedia.org/wiki/ジェフリー・エプスタイン

- 2020大統領選と議事堂侵入（2020-2021）
  - https://ja.wikipedia.org/wiki/2020年アメリカ合衆国大統領選挙
  - https://ja.wikipedia.org/wiki/2021年アメリカ合衆国議会議事堂襲撃事件

- ウクライナ侵攻（2022-）\
  https://ja.wikipedia.org/wiki/2022年ロシアのウクライナ侵攻

- パレスチナ・イスラエル戦争（2023-）\
  https://ja.wikipedia.org/wiki/2023年パレスチナ・イスラエル戦争

- ライシ大統領ヘリ墜落死（2024）\
  https://ja.wikipedia.org/wiki/東アーザルバーイジャーン州ヘリコプター墜落事故

- シリア・アサド政権崩壊（2024）\
  https://ja.wikipedia.org/wiki/シリア内戦

- トランプ暗殺未遂（2024）\
  https://ja.wikipedia.org/wiki/ドナルド・トランプ暗殺未遂事件

- 2024年イラン＝イスラエル紛争\
  https://ja.wikipedia.org/wiki/2024年イラン＝イスラエル紛争

- 2024トランプ再選
  - https://ja.wikipedia.org/wiki/第2次トランプ政権
  - https://ja.wikipedia.org/wiki/2024年アメリカ合衆国大統領選挙

- 2025 Russia–United States summit\
  https://en.wikipedia.org/wiki/2025_Russia%E2%80%93United_States_summit

- 2026年
  - アメリカによるベネズエラ攻撃\
    https://ja.wikipedia.org/wiki/2026年アメリカ合衆国によるベネズエラ攻撃
  - アメリカ司法省によるエプスタイン・ファイルの公開\
    https://ja.wikipedia.org/wiki/エプスタイン・ファイル
  - イスラエル・アメリカによるイラン攻撃\
    https://ja.wikipedia.org/wiki/2026年イスラエルとアメリカ合衆国によるイラン攻撃

> **移行メモ（正誤）**: 元ページの「エプシタイン・ファイル」は\
> 「エプスタイン・ファイル」の誤記と判断し修正した。

#### 日本

今のJAPランドは、明治朝と満州人脈の逆コース♨️

- 黒船来航（1853）\
  https://ja.wikipedia.org/wiki/黒船来航

- [トーマス・ブレーク・グラバー](https://ja.wikipedia.org/wiki/トーマス・ブレーク・グラバー)

- 明治維新（1868）\
  https://ja.wikipedia.org/wiki/明治維新

- 日清戦争（1894）\
  https://ja.wikipedia.org/wiki/日清戦争

- ジェイコブ・シフの戦時国債引受（1904）\
  https://ja.wikipedia.org/wiki/ジェイコブ・シフ

- 日露戦争（1904）\
  https://ja.wikipedia.org/wiki/日露戦争

- 桂・ハリマン協定の破棄（1905）\
  https://ja.wikipedia.org/wiki/桂・ハリマン協定

- 南満洲鉄道株式会社（満鉄）設立・運営開始（1906-1907）\
  https://ja.wikipedia.org/wiki/南満洲鉄道の歴史

- 辛亥革命（1911）\
  https://ja.wikipedia.org/wiki/辛亥革命

- 張作霖傀儡路線

- シベリア出兵（1918-1922）\
  https://ja.wikipedia.org/wiki/シベリア出兵

- 張作霖爆殺事件（1928）\
  https://ja.wikipedia.org/wiki/張作霖爆殺事件

- 満洲事変（1931-1933）\
  https://ja.wikipedia.org/wiki/満洲事変

- 第一次上海事変（1932/1-3）\
  https://ja.wikipedia.org/wiki/第一次上海事変

- 国内テロ連鎖

  - 血盟団事件（1932/2-3）\
    https://ja.wikipedia.org/wiki/血盟団事件

  - 五・一五事件（1932/5）\
    https://ja.wikipedia.org/wiki/五・一五事件

  - 十月事件（1931/10）\
    https://ja.wikipedia.org/wiki/十月事件

- 相沢事件（1935）\
  https://ja.wikipedia.org/wiki/相沢事件

- 天皇機関説事件・国体明徴声明（1935）
  - https://ja.wikipedia.org/wiki/天皇機関説事件
  - https://ja.wikipedia.org/wiki/国体明徴声明

- 日本の国際連盟脱退（1935）\
  https://ja.wikipedia.org/wiki/国際連盟

- 二・二六事件（1936）\
  https://ja.wikipedia.org/wiki/二・二六事件

- 盧溝橋事件（1937）\
  https://ja.wikipedia.org/wiki/盧溝橋事件
  - 第二次上海事変（1937/8-11）\
    https://ja.wikipedia.org/wiki/第二次上海事変
  - 国家総動員法（1938/4）\
    https://ja.wikipedia.org/wiki/国家総動員法
  - 張鼓峰事件（1938/7-8）\
    https://ja.wikipedia.org/wiki/張鼓峰事件

- ノモンハン事件（1939）\
  https://ja.wikipedia.org/wiki/ノモンハン事件
  - 北進論：https://ja.wikipedia.org/wiki/北進論
  - 南進論：https://ja.wikipedia.org/wiki/南進論

- 日独伊三国同盟（1940）\
  https://ja.wikipedia.org/wiki/日独伊三国同盟

- 真珠湾攻撃（1941）\
  https://ja.wikipedia.org/wiki/真珠湾攻撃

- 日本の降伏（1945/8/15）\
  https://ja.wikipedia.org/wiki/日本の降伏
  - 宮城事件、八・一五事件\
    https://ja.wikipedia.org/wiki/宮城事件
  - 終戦の日\
    https://ja.wikipedia.org/wiki/終戦の日
  - 玉音放送\
    https://ja.wikipedia.org/wiki/玉音放送
  - 愛宕山事件\
    https://ja.wikipedia.org/wiki/愛宕山事件

- 巣鴨プリズン、極東国際軍事裁判（1946-1948）
  - https://ja.wikipedia.org/wiki/巣鴨拘置所
  - https://ja.wikipedia.org/wiki/極東国際軍事裁判

- 逆コース（1951-）\
  https://ja.wikipedia.org/wiki/逆コース

  - 連合国軍占領下の日本（1945-1952）\
    https://ja.wikipedia.org/wiki/連合国軍占領下の日本

  - 戦犯の公職追放（1945）
    - https://ja.wikipedia.org/wiki/A級戦犯
    - https://ja.wikipedia.org/wiki/公職追放

  - 731部隊と米軍免責（1945-1948）\
    https://ja.wikipedia.org/wiki/731部隊

  - 二・一ゼネスト中止命令（1947年2月）\
    https://ja.wikipedia.org/wiki/二・一ゼネスト

  - レッドパージ（1949-50）\
    https://ja.wikipedia.org/wiki/レッドパージ

  - 警察予備隊創設（1950年8月）\
    https://ja.wikipedia.org/wiki/警察予備隊

  - A級戦犯釈放（1948-1949）\
    https://ja.wikipedia.org/wiki/A級戦犯

  - 国鉄三大ミステリー事件（1949）\
    https://ja.wikipedia.org/wiki/国鉄三大ミステリー事件

  - サンフランシスコ講和条約・日米安保条約（1951-52）
    - https://ja.wikipedia.org/wiki/日本国との平和条約
    - https://ja.wikipedia.org/wiki/日本国とアメリカ合衆国との間の相互協力及び安全保障条約

  - 55年体制（1955-）\
    https://ja.wikipedia.org/wiki/55年体制

- 高度経済成長（1955-73）\
  https://ja.wikipedia.org/wiki/高度経済成長

- 安保闘争（1960-1970年代）\
  https://ja.wikipedia.org/wiki/安保闘争

- オイルショック（1973）\
  https://ja.wikipedia.org/wiki/オイルショック

- 円高不況（1970年代-）\
  https://ja.wikipedia.org/wiki/円高不況

- 双子の赤字（1980年代）\
  https://ja.wikipedia.org/wiki/双子の赤字

- バブル景気（1980-1990年代）\
  https://ja.wikipedia.org/wiki/バブル景気

- プラザ合意（1985）\
  https://ja.wikipedia.org/wiki/プラザ合意

- バブル崩壊（1990年代）\
  https://ja.wikipedia.org/wiki/バブル崩壊

- 小泉構造改革（2001）\
  https://ja.wikipedia.org/wiki/聖域なき構造改革

- アベノミクス（2012-2020）\
  https://ja.wikipedia.org/wiki/アベノミクス

- 安倍晋三銃撃事件（2022）（何故か暗殺事件ではなく銃撃事件）\
  https://ja.wikipedia.org/wiki/安倍晋三銃撃事件

- 和製ロシアゲート：2025年10月の自民総裁選における小泉進次郎陣営のネット工作疑惑
- 高市早苗🏺自民党が2026衆院解散総選挙で圧勝も大規模なネット工作や不正選挙が囁かれた。
- 米DOJのエプスタイン・ファイル公開で伊藤穰一が再注目され、\
  和製ロシアゲート、笹川財団との関係が再確認される。

> **移行メモ（正誤）**: 元ページの安倍晋三銃撃事件の年が「1922」となっていたが、\
> 「2022」の誤記と判断し修正した。

## 参考

- "Conspiracy theory": The case for being critically receptive\
  Hayward - 2022 - Journal of Social Philosophy - Wiley Online Library\
  https://onlinelibrary.wiley.com/doi/full/10.1111/josp.12432

---

Tags: 移行, データ分析, 情勢分析, 開発基盤
