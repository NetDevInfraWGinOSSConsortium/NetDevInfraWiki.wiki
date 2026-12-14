# 画像処理とコンピュータビジョン（AI）

- 戻る（[画像処理とコンピュータビジョン](DNET_ImageProcessingCV)）\
  （[要素技術](DNET_ElementalTechnologies) > 非構造化データ処理 / 人工知能（AI）、\
  [データ分析](DNET_DataAnalysis) > 非構造化データ処理、\
  [深層学習（deep learning）](DNET_DeepLearning)、\
  [畳み込みニューラルネットワーク（CNN）](DNET_CNN)）
  - [言語処理（AI）](DNET_NLPAI)
  - [音声処理（AI）](DNET_SpeechProcessingAI)
  - 画像処理（AI）
    - [物体識別](DNET_ImageProcessingCVObjectID)
    - [物体検出](DNET_ImageProcessingCVObjectDetection)
    - [領域検出](DNET_ImageProcessingCVSegmentation)
    - [特定領域検出](DNET_ImageProcessingCVInstanceSeg)

## 概要

- 画像データを解析して特定のパターンを検出・抽出

- 画像認識技術の進化

  - 従来は特徴量（[機械学習](DNET_MachineLearning)の該当節を参照）を\
    設計する必要があった（特徴抽出＋分類器）。

  - 深層学習の画像認識（CNN）（[ニューラルネットワーク](DNET_NeuralNetwork)の\
    該当節を参照）では特徴量の設計が不要になった。

  - 様々な[アルゴリズム](#アルゴリズム)がある。
    - [物体識別](#物体識別)
    - [シーン識別](#シーン識別)
    - [物体検出](#物体検出)
    - [領域検出](#領域検出)
    - [特定領域検出](#特定領域検出)

## 詳細

### 体系

#### 目的軸

ステップがある

- デジタル定量化
- 認識 → 判断

#### 時間軸

- 画像
- 映像（"系列"の一貫性を保つ）

#### 次元軸

- 2D：画角の影響を受ける。
- 3D：画角の影響を受けず汎用的だが、難易度が高い。
  - [姿勢推定](#姿勢推定)
  - [トラッキング（物体追跡）](#トラッキング物体追跡)

### 手順

#### 前処理

- ノイズ除去
- 輪郭抽出

#### 対象認識

対象領域を切り出す。

#### 情報抽出

対象が何かを認識する。

#### 事前学習

対象にラベル付けして学習する。

#### 事例適用

人画像に対して適用する。

### アルゴリズム

#### 物体識別

[画像処理とコンピュータビジョン（物体識別）](DNET_ImageProcessingCVObjectID)

#### シーン識別

画像認識中のシーンに関する画像認識（≒ 分類）\
（[ニューラルネットワーク](DNET_NeuralNetwork)の該当節を参照）、シーン認識とも。

- 2015、CNN を用い「シーン」（つまり映像の意味）を認識させることに成功。
- 例えば、「この写真は、公園 / 夜景 / 遊園地」など。

#### 物体検出

[画像処理とコンピュータビジョン（物体検出）](DNET_ImageProcessingCVObjectDetection)

#### 領域検出

[画像処理とコンピュータビジョン（領域検出）](DNET_ImageProcessingCVSegmentation)

#### 特定領域検出

[画像処理とコンピュータビジョン（特定領域検出）](DNET_ImageProcessingCVInstanceSeg)

#### 姿勢推定

人や関節位置を検出し姿勢位置を出力

- 2D
  - 2Dで出力
  - ボトムアップ：関節点から人を構成
  - トップダウン：人を検出してから関節点を推定し人を構成

- 3D
  - 3Dで出力
  - 画角の影響を受けない。
  - 速度と精度が課題。

#### トラッキング（物体追跡）

深層学習の画像認識（CNN）（[深層学習（deep learning）](DNET_DeepLearning)の該当節を参照）で\
交差時も見失わなくなる。

#### ロボット・ビジョン

- 3D DNN（[ニューラルネットワーク](DNET_NeuralNetwork)の該当節を参照）

### 活用例

#### パターン認識

[物体識別](#物体識別)、[物体検出](#物体検出)、[領域検出](#領域検出)を\
専門的に（部位に特化して）行う系

- [顔認識・検出](#顔認識検出)
  - 表情認識（2D, 3D顔特徴点抽出）
  - 顔向き推定、視線推定（2D）
  - 瞬き検知（動画、眠気・集中力の検知・測定）
  - 顔認証（顔特徴点抽出と高速マッチング）
  - 感情推定（学習させるので、プロが見ても解らない事は解らない）
  - 性別・年齢推定（あくまで見た目でしかない、人種の差もある）

- 医療診断（[AIの活用例](DNET_AIUseCases)の該当節を参照）
  - がん診断
  - CTやMRIの診断
  - グラム染色による細菌の分類や同定

- 異常・不正の検出
  - 製造：不良品検知
  - 社会：メンテナンス（異常検知）

- 自動運転
  - [自動車の自動運転](#自動車の自動運転)
  - ゴミ識別AI搭載自動運転クレーン\
    （[AIプロジェクトのマネジメント](DNET_AIProjectManagement)の該当節を参照）

- , etc.

#### OCR・文書構造化

- 言語識別
- テキスト抽出
- 文字起こし
- OCR文字校正

#### エンリッチメント系

画像・映像アノテーション

- [セグメンテーション](#領域検出)
- [テキスト抽出](#ocr文書構造化)
- 分類（分類もアノテーション）

※ Googleフォトの機能など。

#### 姿勢推定（活用例）

Kinect等を使用した動作計測、解析

- 産業：危険行動検知（事故防止）
- 医療：ロコモのスクリーニング（[AIの活用例](DNET_AIUseCases)の該当節を参照）

#### 人物行動分析

- 行動不審者監視
- 禁止危険行動検知
- 店舗来場者管理

#### 自動車の自動運転

- カメラやレーダー、LIDAR、超音波センサー、GPS等で周囲の環境を認識し、\
  行き先を指定するだけで自律的に走行する。

- 磁気マーカー（磁気ネイル）の埋込方式はコストや、\
  積雪や除雪の問題から普及していない。

- 一般人が公道で走行できる（自動運転レベル4・5の）自動運転車は、\
  現在の段階では市販されていない。

- SAE J3016（自動運転レベルの定義）

  - レベル0：自動運転なし\
    ドライバーが常にすべての主制御系統（加速、操舵、制動）の操作を行う。

  - レベル1：運転支援\
    加速、操舵、制動のいずれか一つをシステムが支援的に行う状態。

  - レベル2：部分運転自動化\
    同時に複数の操作をシステムが行う状態。

  - レベル3：条件付き運転自動化\
    限定的な環境・状況で自動運転（機能限界時は、ドライバーに権限移譲）。

  - レベル4：高度自動運転\
    レベル3は権限移譲に備える必要があるが、レベル4では不要

  - レベル5：完全自動運転\
    考え得る全ての状況下及び、極限環境で無人運転。

- 実用化に向けての２つのアプローチ
  - 段階的発展のアプローチ
  - 挑戦的アプローチ（レベル3以上を目指す）

- 自動運転の盛んな都市

  - 欧州の都市：ヘルシンキ、Easymile EZ10、Whim

  - アメリカにおける「3大州」は隣り合っている
    - カリフォルニア州：有料での無人による自動運転車配車サービスを許可
    - アリゾナ州：自動運転タクシーの商用サービスをスタート
    - ネバダ州：米国初のレベル3自動運転車

> **移行メモ（正誤）**: 元ページの「磁気マーカー（磁気ネイル）を埋込方式は」は\
> 「磁気マーカー（磁気ネイル）の埋込方式は」の誤記と判断し修正した。

## 参考

- 深層学習についてのレポート（CNN編）\
  `https://www.osscons.jp/joy1y64w3-537/#_537`

- O'Reilly Japan - ゼロから作るDeep Learning\
  （[ニューラルネットワーク](DNET_NeuralNetwork)の該当節を参照）\
  （Pythonで学ぶディープラーニングの理論と実装）

### Wikipedia

- 物体検出\
  https://ja.wikipedia.org/wiki/物体検出

- 顔認識システム\
  https://ja.wikipedia.org/wiki/顔認識システム

- 自動運転車\
  https://ja.wikipedia.org/wiki/自動運転車

### ライブラリ

#### オープンソース

（元ページに記載なし）

#### プロダクト

（元ページに記載なし）

### サービス

#### 顔認識・検出

まだまだ、精度は低いもよう。

- スマホネイティブ組込\
  まだ、笑顔情報程度しか取得できないもよう。

  - Google Face API\
    正確な名称が不明だが、Google Play servicesの、\
    Face Detection とか、Face API などと呼ばれている。

    > 画像内の顔が笑顔であるかどうかを0から1の数値で取得できるもよう。

    - Google Developers Japan: Google Play サービスでの顔検出\
      https://googledevjp.blogspot.jp/2015/09/google-play_28.html \
      ・Face Detection in Google Play services | Android Developers Blog\
      　http://android-developers.blogspot.jp/2015/08/face-detection-in-google-play-services.html

    - Face APIで顔検出を試してみる - Qiita\
      http://qiita.com/droibit/items/ec0ce34a0ad5e34593e5

    - Androidの 顔検出API 笑顔判定 は「笑いながら怒る人」をどう認識するか\
      https://android.benigumo.com/20150928/

    - APIとしてはこちら。\
      ・Face | Google APIs for Android | Google Developers\
      　https://developers.google.com/android/reference/com/google/android/gms/vision/face/Face

  - Swift Core Image（iOS）\
    hasSmileプロパティで true or false のデータとして取得するもよう。

    - Swiftで笑顔認識をやってみた - Qiita\
      http://qiita.com/ken0nek/items/4504a13bf58eb78c2538

    - APIとしてはこちら。\
      ・CIFaceFeature - Core Image | Apple Developer Documentation\
      　https://developer.apple.com/reference/coreimage/cifacefeature \
      ・【iOS9】Core Image の新機能：文字認識／追加フィルタ47種 - Over&Out その後\
      　http://d.hatena.ne.jp/shu223/20150622/1434924215

  - Windows.Media.FaceAnalysis（Windows）

    - Windows.Media.FaceAnalysis Namespace - UWP app developer | Microsoft Docs\
      https://docs.microsoft.com/en-us/uwp/api/Windows.Media.FaceAnalysis

- クラウドサービス型\
  AIと連動しており、もう少々、高度なことができるもよう（年齢・性別の推定など）。

  - Microsoft Cognitive Services - Face API and Emotion API

    - Microsoft Cognitive Services（マイクロソフト認知サービスAPI）まとめ\
      | 蒼いねずみのお仕事\
      http://sonic.blue/it/633 \
      ・Microsoft Cognitive Services\
      　・Face API\
      　　https://www.microsoft.com/cognitive-services/en-us/face-api \
      　・Emotion API\
      　　https://www.microsoft.com/cognitive-services/en-us/emotion-api

    - 【LINE Bot】 bluemixとFaceAPIを使った年齢性別推定Bot - Qiita\
      http://qiita.com/shuheilocale@github/items/da6ecdeced3c00acc6f8

    - マイクロソフトの顔写真から年齢と性別を当てるサイトが話題！その精度は！？\
      | たむらんち\
      http://www.tamura.tottori.jp/2015/05/02/microsoft-azure-beta-test-face-api/

  - IBM Bluemix の AlchemyAPI Face Detection\
    IBM に統合された AlchemyAPI 社の人工知能 API が IBM Bluemix で公開されている。

    - Bluemix の AlchemyAPI Face Detection（顔認識） API を使ってみた\
      : まだプログラマーですが何か？\
      http://dotnsf.blog.jp/archives/1023357255.html

#### ...

（元ページに記載なし）

### ソリューション

#### ...

（元ページに記載なし）

---

Tags: 移行, AI, 画像処理, コンピュータビジョン, 深層学習, 開発基盤
