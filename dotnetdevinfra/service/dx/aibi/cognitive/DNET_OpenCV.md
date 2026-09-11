# OpenCV

- [戻る](DNET_ImageProcessingCV)

## 概要

画像処理とコンピュータビジョン界隈で著名なOSSライブラリ（BSDライセンス）

### 開発元

- Intel社が開発・公開（前身はPPI）。
- Willow Garage社が開発・管理を引き継ぐ。
- Itseez社が開発・管理を引き継ぐ。
- Intel社がItseez社を買収。

### できること

#### 画像処理

- 入力出力
- 変換・分離

#### コンピュータビジョン

- 形状マッチング
- パターン認識（顔認識）（[画像処理とコンピュータビジョン（AI）](DNET_ImageProcessingCVAI)の該当節を参照）
- トラッキング（物体追跡）（[画像処理とコンピュータビジョン（AI）](DNET_ImageProcessingCVAI)の該当節を参照）
- ステレオビジョンによる3D再構成

#### 汎用的なアルゴリズム

- 数学処理
- [機械学習](DNET_MachineLearning)

#### OpenCVを利用できる言語

APIが、C（レガシー）/C++で実装されているため、

- クロス・プラットフォーム（Win, Mac, Linux, iOS, Android）
- Python、Javaなどから利用可能。
- .NETからの利用も可能（C++/CLIラッパー）

## 詳細

### OpenCVラッパーライブラリ

ラッパーライブラリも多数用意されている。

#### .NET

- OpenCvSharp
- Emgu CV
- OpenCV.NET
- OpenCVLib
- OpenCV .NET Wrapper

#### Python

opencv-python（下記「[ファーストステップ](#ファーストステップ)」を参照）

### ファーストステップ

- WinのC#、PythonでOpenCVを触る。
- IoTには、Win10 IoT + C#で持っていく。

#### opencv-python

[データマイニング（DM）- Python - CNN](DNET_DataMiningPythonCNN)の該当節を参照。

#### OpenCvSharp

- OpenCvSharpを使う　その1 (準備) - schima.hatenablog.com\
  http://schima.hatenablog.com/entry/20090616/1245081217

- .NETで画像処理を試してみる OpenCVSharp編 – A certain engineer "COMPLEX"
  - [第1回](https://taktak.jp/2015/12/26/590)
  - [第2回](https://taktak.jp/2015/12/28/617)
  - [第3回](https://taktak.jp/2016/01/01/755)
  - [第4回](https://taktak.jp/2017/01/02/1726)

- schima.hatenablog.com
  - OpenCvSharpをつかう　記事一覧\
    http://schima.hatenablog.com/entry/2014/01/30/105406
  - OpenCvSharp\
    http://schima.hatenablog.com/category/OpenCvSharp

#### OpenCvSharp + Windows10 IoT Core

- ちょっと進んで OpenCV を使う - Qiita\
  http://qiita.com/moonmile/items/e3232820de5dc22ac8eb

- Windows 10ユニバーサルアプリ(Universal Windows Application)でOpenCVを使う - embeddedなブログ
  - [（その1）](http://blog.goo.ne.jp/yoossh/e/b1d23991724a2aa720ad0162c0077d59)
  - [（その2）](http://blog.goo.ne.jp/yoossh/e/63bc59daa6f6cab4d09104989ccf9cd6)
  - [（その3）](https://blog.goo.ne.jp/yoossh/e/20783d7cdaf54a04631ac0072c5622b7)

- OpenCV | Windows IoT\
  https://developer.microsoft.com/en-us/windows/iot/samples/opencv

#### OpenCvSharp + Linux

- OpenCvSharpをつかう　その14(Debian wheezyで動かす) - schima.hatenablog.com\
  http://schima.hatenablog.com/entry/2013/10/10/214513

### 主要なクラスライブラリ

#### Matクラス

- 画像データを扱う。
- depthはbit深度値ではなく定義された定数値。

| メンバ変数・関数 | 意味 |
| --- | --- |
| cols | 幅 |
| rows | 高 |
| data | データへのポインタ |
| depth() | bit深度 |
| channels() | チャンネル数 |
| type() | データ型 |
| at&lt;T&gt;(x, y) | 画素へのアクセス。<br>1チャネル：T=uchar<br>3チャネル：T=Vec3b |
| step | 一行のバイト数（cols * channels） |

#### IplImage構造体

古くはIplImage構造体を利用していた。

| メンバ変数・関数 | 意味 |
| --- | --- |
| width | 幅 |
| height | 高 |
| imageData | データへのポインタ |
| widthStep | 一行のバイト数（cols * channels） |

## 参考

- OpenCV - Wikipedia\
  https://ja.wikipedia.org/wiki/OpenCV

- OpenCV.jp\
  http://opencv.jp/

- OpenCV入門 - Build Insider\
  http://www.buildinsider.net/small/opencv

- 画像処理ライブラリ OpenCV で 出来ること・出来ないこと\
  https://www.slideshare.net/FukushimaNorishige/opencv-67214568

### opencv.org

http://opencv.org/

- OpenCV - WikiStart Redirect - OpenCV DevZone\
  http://code.opencv.org/

- OpenCV documentation index\
  http://docs.opencv.org/

- Questions - OpenCV Q&A Forum\
  http://answers.opencv.org/

### Qiita

- OpenCV\
  https://qiita.com/tags/opencv

### 書籍

- Opencvによる画像処理入門

> **移行メモ**
>
> - `Mat` クラスの表の `at<T>(x, y)` は、そのままでは HTML タグとして解釈されるため
>   実体参照（`&lt;` / `&gt;`）で記述した。
> - 「Python」のラッパーライブラリの節は元 Wiki では本文が空だったため、
>   同じページ内で言及されている opencv-python への参照を補った。
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （「opencv-python」）は、GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, OpenCV, 画像処理, コンピュータビジョン, OpenCvSharp, opencv-python, Emgu CV, Mat
