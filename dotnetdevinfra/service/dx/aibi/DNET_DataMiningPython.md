# データマイニング（DM）- Python

- [戻る](DNET_BIAI)
  - [CRISP-DM](DNET_DataMiningCRISPDM)
  - [Excel](DNET_DataMiningExcel)
  - [KNIME](DNET_DataMiningKNIME)
  - Python
  - [Python - DL](DNET_DataMiningPythonDL)
  - [DataSet](DNET_DataMiningDataSet)

## 概要

[Python](DNET_Python) と [scikit-learn](DNET_ScikitLearn) を中心とした OSS のライブラリ群で
データマイニングを行う。

- [Jupyter Notebook](DNET_JupyterNotebook) / [JupyterLab](DNET_JupyterLab) 上で、
  データの取得・加工から、モデリング・評価までを対話的に実行できる。
- [NumPy](DNET_NumPy)、[Pandas](DNET_Pandas)、[Matplotlib](DNET_Matplotlib) と
  組み合わせて使用する。
- 本ページは [CRISP-DM](DNET_DataMiningCRISPDM)の流れに沿って、
  各手法のコードを整理したもの。

## 詳細

### インストレーション

機械学習・深層学習（[人工知能（AI）](DNET_ArtificialIntelligence)）の特性上、インタラクティブな環境の方が習得が捗る。

- [Jupyter Notebook](DNET_JupyterNotebook)
- [JupyterLab](DNET_JupyterLab)

### 基本操作

#### 起動

- [Jupyter Notebook](DNET_JupyterNotebook)
- [JupyterLab](DNET_JupyterLab)

#### 初期化

- インストール

  - データ分析

    - scikit-learn

      ```
      !pip install scikit-learn
      ```

    - Excel読込用

      ```
      !pip install openpyxl
      ```

    - 散布図表示用

      ```
      !pip install seaborn
      ```

    - 分類可視化用

      ```
      !pip install mlxtend
      ```

    - 教材的ライブラリ

      ```
      !pip install mglearn
      ```

  - 自然言語処理

    - 自然言語ツールキット

      ```
      !pip install nltk -q
      ```

    - 日本語形態素解析

      ```
      !pip install janome
      ```

- 警告の非表示

  ```python
  import warnings
  warnings.filterwarnings('ignore')
  ```

- インポート

  - 基本的なライブラリ\
    [NumPy](DNET_NumPy), [Pandas](DNET_Pandas), [Matplotlib](DNET_Matplotlib), mglearn

    ```python
    import io
    import requests

    import pandas as pd
    import numpy as np
    import mglearn
    import matplotlib.pyplot as plt
    %matplotlib inline
    ```

  - [scikit-learn](DNET_ScikitLearn)

    - 前処理

      ```python
      from sklearn.preprocessing import StandardScaler            # 標準化
      from sklearn.model_selection import train_test_split        # データ分割
      ```

    - モデル

      ```python
      from sklearn.linear_model import LinearRegression           # 線形回帰
      from sklearn.preprocessing import PolynomialFeatures        # 多項式回帰の変数変換
      from sklearn.linear_model import Ridge                      # 多項式回帰のRidge回帰
      from sklearn.linear_model import Lasso                      # 多項式回帰のLASSO回帰
      from sklearn.linear_model import ElasticNet                 # 多項式回帰のElastic Net回帰
      from sklearn.linear_model import Perceptron                 # 単純パーセプトロン線形分類器
      from sklearn.linear_model import LogisticRegression         # ロジスティク回帰
      from sklearn.svm import SVC                                 # サポートベクターマシン（SVM）分類器
      from sklearn.tree import DecisionTreeClassifier             # 決定木（分類木）
      from sklearn.ensemble import RandomForestClassifier         # ランダムフォレスト（分類木）
      from sklearn.ensemble import GradientBoostingClassifier     # 勾配ブースティング木（分類木）
      from sklearn.decomposition import PCA                       # 主成分分析
      from sklearn.cluster import KMeans                          # k-means法 クラスタ分析
      from sklearn.feature_extraction.text import CountVectorizer # 自然言語処理ベクトル化
      from sklearn.feature_extraction.text import TfidfTransformer # 自然言語ベクトルのTF-IDF計算
      from sklearn.decomposition import LatentDirichletAllocation # 自然言語ベクトルからLDAトピック抽出
      ```

    - 精度評価

      ```python
      from sklearn import metrics                                 # モデル評価
      from sklearn.metrics import confusion_matrix                # 混同行列
      from sklearn.metrics import mean_squared_error as mse       # 精度評価（mse）
      from sklearn.metrics import silhouette_samples              # シルエット係数
      from sklearn.model_selection import cross_val_score         # 交差検証法
      from sklearn.model_selection import KFold                   # k分割交差検証法
      from sklearn.model_selection import StratifiedKFold         # 層化交差検証法
      from sklearn.model_selection import GridSearchCV            # グリッドサーチ
      ```

    - データセット生成

      ```python
      from sklearn.datasets import make_regression                # 回帰データセット
      from sklearn.datasets import make_blobs                     # 分類データセット
      ```

  - その他

    - 可視化

      ```python
      import seaborn as sns                                       # matplotlibラッパ
      from mlxtend.plotting import plot_decision_regions          # 決定領域表示関数
      from matplotlib import cm                                   # カラーマップ処理
      ```

    - その他

      ```python
      from numpy import linalg as LA # 線形代数ライブラリ
      ```

#### データ読込

- Sample [DataSet](DNET_DataMiningDataSet)

- CSV、Excelファイル読込（[Pandas](DNET_Pandas)の該当節を参照）

- NP ⇔ DF型変換（[Pandas](DNET_Pandas)の該当節を参照）

#### 特徴量の選択とエンジニアリング

特徴量の選択とエンジニアリングについては[機械学習（machine learning）](DNET_MachineLearning)の該当節を参照。

- [データの理解](#データの理解)
- [データの準備](#データの準備)

### CRISP-DM上で利用

[CRISP-DM](DNET_DataMiningCRISPDM)

#### （データの取得・加工）

（ココはCRISP-DM上に定義なし）

- 生成\
  [データ読込](#データ読込)

- 加工
  - 切出して（[Pandas](DNET_Pandas)の該当節を参照）
  - 結合して（[Pandas](DNET_Pandas)の該当節を参照）

#### データの理解

- 説明変数と目的変数の\
  表（PandasのDataFrame）を用意し、

- 基本統計量の計算と確認

  ```python
  >>>df.describe()
  ```

- 相関\
  目的変数と相関の強い説明変数を調査。

  - 相関係数行列

    - ２列のみの場合

      ```python
      df.corr()
      ```

    - 不要な列を削除して

      ```python
      df.drop('行番号列名', axis=1).corr()
      ```

    - ヒートマップに表示（[Matplotlib](DNET_Matplotlib)の該当節を参照）

  - 散布図行列（[Matplotlib](DNET_Matplotlib)の該当節を参照）\
    列数が多いとハングするので注意。

    - 通常

      ```python
      >>>sns.pairplot(df)
      >>>plt.show()
      ```

    - カテゴリ分類

      ```python
      >>>sns.pairplot(df, hue='カテゴリ列')
      >>>plt.show()
      ```

- 欠損率の計算と確認

  - 各列あたりの欠損率を出力

    ```python
    df.isnull().sum() / len(df)
    ```

- 可視化（[データ分析](DNET_DataAnalysis)の該当節を参照） -> [Matplotlib](DNET_Matplotlib)、seaborn

#### データの準備

- データのクリーニング

  - リストワイズ法（削除）\
    欠損値を含む行を削除

    - 欠損値を含む行を削除

      ```python
      df.dropna()
      ```

    - 欠損していない列数が指定した値以上の行を削除

      ```python
      df.dropna(thresh=列数)
      ```

  - ペアワイズ法（削除）\
    指定の列に欠損値を含む行を削除

    ```python
    df.dropna(subset=['列名の指定', '列名の指定'])
    ```

  - 補完値で置換

    - 代表値補完

      ```python
      # 平均
      df.fillna(df.mean())
      # 中央
      df.fillna(df.median())
      # 最頻
      df.fillna(df.mode().iloc[0])
      ```

    - 線形補完

      ```python
      df.interpolate(method='linear')
      ```

    - 任意の定数で補完\
      ・全列

      ```python
      df.fillna(定数)
      ```

      ・列指定

      ```python
      df.fillna({'列名1':定数1, '列名2':定数2, ..., '列名n':定数n})
      ```

    - 前後の値で補完\
      更に、axis、limit等も指定可能。\
      ・前の値

      ```python
      df.fillna(method='ffill')
      ```

      ・後の値

      ```python
      df.fillna(method='bfill')
      ```

    - 高度な補完（[Pandas](DNET_Pandas)の該当節を参照）

- データの構築・統合

  - 単一属性変換

    - カテゴリ → 数値

      ```python
      df['列名'] = df['列名'].map({'カテゴリ1':数値1, 'カテゴリ2':数値2, ..., 'カテゴリn':数値n})
      ```

    - 数値 → カテゴリ

      ```python
      df['列名'] = df['列名'].map({数値1:'カテゴリ1', 数値2:'カテゴリ2', ..., 数値n:'カテゴリn'})
      ```

  - One-Hotエンコーディング
    - NumPyの場合、to_categoricalを使う（[NumPy](DNET_NumPy)の該当節を参照）。
    - Pandasの場合、get_dummiesを使う（[Pandas](DNET_Pandas)の該当節を参照）。

#### （PG上ある）

（ココはCRISP-DM上に定義なし）

- X、Y分割（[CRISP-DM](DNET_DataMiningCRISPDM)の該当節を参照）（DF → NP は[Pandas](DNET_Pandas)の該当節を参照）

  - いい感じ

    ```python
    x = np.array(df2.loc[:, ['xxx']])
    y = np.array(df2.loc[:, ['yyy']])
    ```

  - DFでやる

    ```python
    df_x = df2.loc[:, ['alcohol']]
    df_y = df2.loc[:, ['quality']]
    x1 = np.array(df_x)
    y1 = np.array(df_y)
    ```

  - NPでやる

    ```python
    xy = np.array(df2)
    x2 = xy[:, 3:4]
    y2 = xy[:, 4:5]
    ```

  - チェック

    ```python
    print(np.allclose(x1, x2))
    print(np.allclose(y1, y2))
    ```

- 標準化・正規化（[CRISP-DM](DNET_DataMiningCRISPDM)の該当節を参照）

  - 標準化

    - dfで

      ```python
      x = (df.iloc[:, m:n] - df.iloc[:, m:n].mean()) / df.iloc[:, m:n].std()
      x.describe()
      ```

    - npで

      ```python
      ss = StandardScaler()
      # 引数は numpy.ndarray
      x = ss.fit_transform(x)
      y = ss.fit_transform(y)
      ```

  - 正規化（元 Wiki では未記載）

- 学習・テストデータの分割（[CRISP-DM](DNET_DataMiningCRISPDM)の該当節を参照）

  - ホールド・アウト法

    ```python
    # test_size = 0.3  train:test = 7:3 で分割。
    # random_state = 0 毎回同じサンプルに分割
    x_train, x_test, y_train, y_test = train_test_split(x, y, test_size = 0.3, random_state = 0)
    ```

  - [交差検証法](#交差検証法)

#### モデリング

- [単回帰分析](#単回帰分析)
- [重回帰分析](#重回帰分析)
- [多項式回帰分析](#多項式回帰分析)
- [正則化回帰分析](#正則化回帰分析)
- [単純パーセプトロン線形分類器](#単純パーセプトロン線形分類器)
- [サポートベクターマシン分類器](#サポートベクターマシン分類器)
- [決定木分析](#決定木分析)
- [ロジスティック回帰分析](#ロジスティック回帰分析)
- [主成分分析](#主成分分析)
- [クラスタ分析](#クラスタ分析)
- [自然言語処理](#自然言語処理)

#### 評価

[各モデルのコードを参照。](#手順モデリング)

- モデルの評価手法は、モデルのアルゴリズムに依存するので、モデルによって異なる。
- 精度の評価手法は、実行結果から評価するのでモデルに非依存（目的変数の種類によって異なる）。

#### 展開

（元 Wiki では未記載）

### 手順（モデリング）

#### 単回帰分析

単回帰分析については[統計解析](DNET_StatisticalAnalysis)の該当節を参照。

- [（データの取得・加工）](#データの取得加工)\
  線形単回帰し易そうなデータセットを持ってくる\
  （サンプル: [n_ice+vs+temp.xlsx](DNET_DataMiningPython_n_ice+vs+temp.xlsx)）。

- [データの理解](#データの理解)

- [データの準備](#データの準備)

- [データの分割](#pg上ある)

  - X、Y分割\
    説明変数と目的変数の表（PandasのDataFrame）で\
    [特徴量の選択とエンジニアリング（データの理解、データの準備）](#特徴量の選択とエンジニアリング)した後、\
    再び、説明変数の表と目的変数の表に分割して numpy.ndarray に変換する（[Pandas](DNET_Pandas)の該当節を参照）。

    ```python
    # データを切出して、型を変換（DF → NP）
    x = np.array(df.loc[:, ['列名１']])
    y = np.array(df.loc[:, ['列名２']])
    # データをスライシングして確認。
    x[:5]
    y[:5]
    ```

- 実行

  - 学習

    ```python
    lr = LinearRegression()
    lr.fit(x, y)
    ```

    ※ fitは多変量に対応しているので二次元配列であること。

  - 推論

    ```python
    new_val = np.array([[説明変数の値]])
    pred_val = lr.predict(new_val)
    print(pred_val)
    ```

    ※ predictは多変量に対応しているので二次元配列であること。

- 評価

  - 回帰直線

    ```python
    # y = lr.coef_[0] * x + lr.intercept_
    print('coefficient = ', lr.coef_[0]) # 係数
    print('intercept = ', lr.intercept_) # 切片
    ```

  - 決定係数（R2乗値）

    ```python
    print('R^2')
    print('train: %.3f' % lr.score(x_train, y_train))
    print('test : %.3f' % lr.score(x_test, y_test))
    ```

    ※ 過学習などが起きていないか確認する。

  - 散布図に回帰直線を追加

    - プロットのための x を用意\
      学習データを用いてもイイが、別途、用意しても良い。

      ```python
      x = np.arange(下限, 上限, 間隔)[:, np.newaxis]
      ```

      ※ predictは多変量に対応しているので二次元配列であること。

    - 推論の結果を散布

      ```python
      plt.scatter(x, y, color = 'blue')
      plt.plot(x, lr.predict(x), color = 'red')
      plt.grid()
      plt.show()
      ```

  - 相関係数は算出済みで、相関係数の2乗が決定係数（R2乗値）（[CRISP-DM](DNET_DataMiningCRISPDM)の該当節を参照）。

#### 重回帰分析

重回帰分析については[統計解析](DNET_StatisticalAnalysis)の該当節を参照。

- [（データの取得・加工）](#データの取得加工)\
  ボストン住宅価格データセット（[DataSet](DNET_DataMiningDataSet)の該当節を参照）等

- [データの理解](#データの理解)

- [データの準備](#データの準備)

- [データの分割](#pg上ある)

  - X、Y分割\
    説明変数と目的変数の表（PandasのDataFrame）で\
    [特徴量の選択とエンジニアリング（データの理解、データの準備）](#特徴量の選択とエンジニアリング)した後、\
    再び、説明変数の表と目的変数の表に分割して numpy.ndarray に変換する（[Pandas](DNET_Pandas)の該当節を参照）。

    ```python
    # データを切出して、型を変換（DF → NP）
    x = np.array(df.loc[:, ['列名１', '列名２', ...]])
    y = np.array(df.loc[:, ['列名３']])
    # データをスライシングして確認。
    x[:5]
    y[:5]
    ```

  - データの標準化\
    **ココでは偏回帰係数による追加の特徴量エンジニアリング専用。**\
    標準化しないと、偏回帰係数で、どの説明変数が重要か判断できない。

    - 標準化\
      x, y 共に標準化。

      ```python
      ss = StandardScaler()
      # 引数は numpy.ndarray
      x = ss.fit_transform(x)
      y = ss.fit_transform(y)
      ```

    - 確認\
      ・平均が≒0

      ```python
      x.mean()
      y.mean()
      ```

      ・標準偏差が≒1

      ```python
      x.std()
      y.std()
      ```

  - 学習・テストデータの分割

    - ホールド・アウト法

      ```python
      # test_size = 0.3  train:test = 7:3 で分割。
      # random_state = 0 毎回同じサンプルに分割
      x_train, x_test, y_train, y_test = train_test_split(x, y, test_size = 0.3, random_state = 0)
      ```

    - データ分割の結果確認\
      (numpy.ndarray).shape で確認できる。

      ```python
      x_train.shape
      y_train.shape
      x_test.shape
      y_test.shape
      ```

- 実行

  - 学習\
    学習データで学習を実行する。

    ```python
    lr = LinearRegression()
    lr.fit(x_train, y_train)
    ```

  - 推論\
    i, jは説明変数の値（スカラ）

    ```python
    y_pred = lr.predict(np.array([[i, j]]))
    ```

- 評価

  - 回帰超平面

    ```python
    # y = lr.coef_[0] * x1 + lr.coef_[1] * x2 * ... + lr.intercept_
    print('coefficient = ', lr.coef_) # 偏回帰係数
    print('intercept = ', lr.intercept_) # 定数項
    ```

    - 偏回帰係数は、データの標準化を施してあれば、追加の[特徴量の選択](#特徴量の選択とエンジニアリング)で参考にできる。\
      （標準化する前は説明変数の数値1あたりの重みに差があるので、[特徴量の選択](#特徴量の選択とエンジニアリング)で参考にできない）

    - 抑制変数（相関係数が低くても予測における重要度が大きい説明変数）\
      があるので、相関係数が低い説明変数を利用した学習もさせる、\
      自由度調整済み決定係数がより大きいモデルを採用する。

  - 推論値から見た実測値の比率を算出するなど。

    ```python
    ratio = y_true / y_pred
    ```

  - trainとtestの決定係数（R2乗値）を算出する（[CRISP-DM](DNET_DataMiningCRISPDM)の該当節を参照）。\
    重回帰の場合の決定係数（R2乗値）≠ 相関係数の2乗

    - 決定係数（R2乗値）

      ```python
      print('R^2')
      print('train: %.3f' % lr.score(x_train, y_train))
      print('test : %.3f' % lr.score(x_test, y_test))
      ```

      ※ 過学習などが起きていないか確認する。

    - 自由度調整済み決定係数（R2乗値）\
      関数の定義

      ```python
      def adjusted(score, n_sample, n_explanatory_variables):
          adjusted_score = 1 - (1 - score) * ((n_sample - 1) / (n_sample - n_explanatory_variables - 1))
          return adjusted_score
      ```

      計算の実行

      ```python
      print('train: %.3f' % adjusted(lr.score(x_train, y_train), len(y_train), x_train.shape[1]))
      print('test : %.3f' % adjusted(lr.score(x_test, y_test), len(y_test), x_test.shape[1]))
      ```

  - RMSEなどを計算する（[CRISP-DM](DNET_DataMiningCRISPDM)の該当節を参照）。

    ```python
    print('train: %.3f' % (mse(y_train, lr.predict(x_train)) ** (1/2)))
    print('test : %.3f' % (mse(y_test, lr.predict(x_test)) ** (1/2)))
    ```

  - 回帰超平面の可視化（[Matplotlib](DNET_Matplotlib)の該当節を参照）
    - y, x1, x2 の３変数なので可能。４変数以上では不可能。
    - w0 - w2は、以下のように取得して計算する。

      ```python
      w0 = lr.intercept_
      w1 = lr.coef_[0, 0]
      w2 = lr.coef_[0, 1]
      y = w0 + w1*x1 + w2*x2
      ```

  - 残差プロットを行う（[CRISP-DM](DNET_DataMiningCRISPDM)の該当節を参照）。

#### 多項式回帰分析

多項式回帰分析については[統計解析](DNET_StatisticalAnalysis)の該当節を参照。

＜元データ＞\
[重回帰分析](#重回帰分析)の改善として、\
ボストン住宅価格データセット（[DataSet](DNET_DataMiningDataSet)の該当節を参照）等を利用すると良い。

- 目的変数：y_org
- 説明変数：x_org\
  上記から１説明変数だけ抜いてきたもの。
  - x1_org
  - x2_org

＜単一変数での実装と比較＞\
x1_orgのみ使う（y=x^n的なｎ次関数）。

- 準備

  - ホールド・アウト法による学習・テストデータの分割

    ```python
    x_train_lin, x_test_lin, y_train, y_test = train_test_split(x1_org, y_org, test_size = 0.3, random_state = 0)
    ```

  - 多項式基底関数で変数変換を実行\
    （与えられた変数の累乗を計算して返しているだけ）\
    ・2次関数

    ```python
    quad = PolynomialFeatures(degree=2)
    x1_quad = quad.fit_transform(x1_org)
    x_train_quad, x_test_quad, y_train, y_test = train_test_split(x1_quad, y_org, test_size = 0.3, random_state = 0)
    ```

    ・3次関数

    ```python
    cubic = PolynomialFeatures(degree=3)
    x1_cubic = cubic.fit_transform(x1_org)
    x_train_cubic, x_test_cubic, y_train, y_test = train_test_split(x1_cubic, y_org, test_size = 0.3, random_state = 0)
    ```

- 実行\
  [単回帰分析](#単回帰分析)の学習を実行

  - x_train_linで、model_linを学習

    ```python
    model_lin = LinearRegression()
    model_lin.fit(x_train_lin, y_train)
    ```

  - x_train_quadで、model_quadを学習

    ```python
    model_quad = LinearRegression()
    model_quad.fit(x_train_quad, y_train)
    ```

  - x_train_cubicで、model_cubicを学習

    ```python
    model_cubic = LinearRegression()
    model_cubic.fit(x_train_cubic, y_train)
    ```

- 推論\
  散布図に回帰式で追加。
  - model_linで回帰直線
  - model_quadで回帰曲線（2次関数）
  - model_cubicで回帰曲線（3次関数）

  ```python
  # 散布図
  plt.scatter(x_org, y_org, color='lightgray', label='data')
  # 回帰式でプロット
  x = np.arange(下限, 上限, 間隔)[:, np.newaxis] # 二次元化
  x_quad = quad.fit_transform(x) # 注意：2次関数の変数変換の実行を忘れずに。
  x_cubic = cubic.fit_transform(x) # 注意：3次関数の変数変換の実行を忘れずに。
  plt.plot(x, model_lin.predict(x), color='red', label='linear') # 回帰直線
  plt.plot(x, model_quad.predict(x_quad), color='green', label='quad') # 回帰曲線（2次関数）
  plt.plot(x, model_cubic.predict(x_cubic), color='blue', label='cubic') # 回帰曲線（3次関数）
  # グラフ表示
  plt.xlabel('説明変数')
  plt.ylabel('目的変数')
  plt.legend(loc = 'upper right')
  plt.show()
  ```

- 評価\
  model_lin、model_quad、model_cubicの
  [自由度調整済み決定係数](#重回帰分析)の比較

  - model_lin

    ```python
    print('train: %.3f' % adjusted(model_lin.score(x_train_lin, y_train), len(y_train), 1))
    print('test : %.3f' % adjusted(model_lin.score(x_test_lin, y_test), len(y_test), 1))
    ```

  - model_quad

    ```python
    print('train: %.3f' % adjusted(model_quad.score(x_train_quad, y_train), len(y_train), 2))
    print('test : %.3f' % adjusted(model_quad.score(x_test_quad, y_test), len(y_test), 2))
    ```

  - model_cubic

    ```python
    print('train: %.3f' % adjusted(model_cubic.score(x_train_cubic, y_train), len(y_train), 3))
    print('test : %.3f' % adjusted(model_cubic.score(x_test_cubic, y_test), len(y_test), 3))
    ```

＜複数変数での実装と比較＞\
x1のみ多項式で、x2_orgを追加。

- 準備

  - 説明変数の結合

    ```python
    x_org = np.hstack((x1_org, x2_org))
    x_quad = np.hstack((x1_quad, x2_org))
    x_cubic = np.hstack((x1_cubic, x2_org))
    ```

  - ホールド・アウト法による学習・テストデータの分割

    ```python
    x_train, x_test, y_train, y_test = train_test_split(x_org, y_org, test_size = 0.3, random_state = 0)
    x_train_quad, x_test_quad, y_train, y_test = train_test_split(x_quad, y_org, test_size = 0.3, random_state = 0)
    x_train_cubic, x_test_cubic, y_train, y_test = train_test_split(x_cubic, y_org, test_size = 0.3, random_state = 0)
    ```

- 実行\
  [単回帰分析](#単回帰分析)の学習を実行（同上）

- 評価\
  model_lin、model_quad、model_cubicの\
  [自由度調整済み決定係数](#重回帰分析)の比較

  - model_lin

    ```python
    print('train: %.3f' % adjusted(model_lin.score(x_train_lin, y_train), len(y_train), 2))
    print('test : %.3f' % adjusted(model_lin.score(x_test_lin, y_test), len(y_test), 2))
    ```

  - model_quad

    ```python
    print('train: %.3f' % adjusted(model_quad.score(x_train_quad, y_train), len(y_train), 3))
    print('test : %.3f' % adjusted(model_quad.score(x_test_quad, y_test), len(y_test), 3))
    ```

  - model_cubic

    ```python
    print('train: %.3f' % adjusted(model_cubic.score(x_train_cubic, y_train), len(y_train), 4))
    print('test : %.3f' % adjusted(model_cubic.score(x_test_cubic, y_test), len(y_test), 4))
    ```

＜全体を通した評価＞

- 残差プロットの比較
  - 線形回帰と回帰曲線（3次関数）での残差プロットを比較。
  - 曲線的相関を非線形性を導入して捉えると残差からも曲線の傾向が消える。

- 過学習（[機械学習（machine learning）](DNET_MachineLearning)の該当節を参照）
  - 次数を大きくすると、その柔軟さが過学習のし易さにも繋がる｡
  - テストデータを用いた[自由度調整済み決定係数](#重回帰分析)を基準に、ある程度の次数にとどめる。

#### 正則化回帰分析

正則化回帰分析については[統計解析](DNET_StatisticalAnalysis)の該当節を参照。

各種法の学習・推論・評価

- 事前に[テストデータを作成](#関数で近似できるデータセット)しておく

  ```python
  def function(x):
      y = 0.0001 * (x**3 + x**2 + x + 1)
      return y
  ```

- 通常の多項式回帰（7次関数）

  - 準備

    ```python
    pol = PolynomialFeatures(degree=7)
    ```

  - 実行

    - 学習

      ```python
      x_pol = pol.fit_transform(x) # 変数変換
      lr.fit(x_pol, y) # 学習
      ```

    - 推論

      ```python
      x_plot_pol = pol.fit_transform(x_plot) # 変数変換
      y_plot_pol = lr.predict(x_plot_pol) # 推論
      ```

  - 評価\
    結果をテストデータのグラフに追加してプロット（過学習の確認）

    ```python
    # テストデータ生成に使用した関数
    plt.plot(x_plot, y_plot, color='gray')
    # 多項式回帰の回帰式（7次関数）
    plt.plot(x_plot, y_plot_pol, color='green')
    ```

- 多項式回帰（7次関数）でRidge回帰

  - 準備\
    alpha（正則化項の係数λ）の値を変えながら繰り返し実行

    ```python
    model_ridge = Ridge(alpha=1000)
    ```

  - 実行

    - 学習

      ```python
      model_ridge.fit(x_pol, y)
      ```

    - 推論

      ```python
      y_plot_pol_ridge = model_ridge.predict(x_plot_pol)
      ```

  - 評価

    - スコアを確認

      ```python
      print('R^2: %.3f' % model_ridge.score(x_pol, y))
      print('adjusted R^2: %.3f' % adjusted(model_ridge.score(x_pol, y), len(y), 7))
      ```

    - 結果をプロット（正則化の確認）\
      （テストデータのグラフに追加）

      ```python
      # テストデータ生成に使用した関数
      plt.plot(x_plot, y_plot, color='gray')
      # 多項式回帰の回帰式（7次関数）
      plt.plot(x_plot, y_plot_pol, color='green')
      # Ridge回帰の回帰式（7次関数）
      plt.plot(x_plot, y_plot_pol_ridge, color='red')
      ```

    - 確認

      ```python
      # 重み（正則化なし）
      lr.coef_
      # 重み（Ridge回帰）
      model_ridge.coef_
      # L2ノルム（正則化なし）
      LA.norm(lr.coef_)
      # L2ノルム（Ridge回帰）
      LA.norm(model_ridge.coef_) # L2ノルムの縮小の確認
      ```

- 多項式回帰（7次関数）でLASSO回帰\
  特徴選択による次元削減を自動的に行う。\
  サンプル数に対して特徴量が多すぎるスパースなデータを分析するとき最も活かされる。

  - 準備\
    alpha（正則化項の係数λ）の値を変えながら繰り返し実行

    ```python
    model_lasso = Lasso(alpha=1000)
    ```

  - 実行

    - 学習

      ```python
      model_lasso.fit(x_pol, y)
      ```

    - 推論

      ```python
      y_plot_pol_lasso = model_lasso.predict(x_plot_pol)
      ```

  - 評価

    - スコアを確認

      ```python
      print('R^2: %.3f' % model_lasso.score(x_pol, y))
      print('adjusted R^2: %.3f' % adjusted(model_lasso.score(x_pol, y), len(y), 7))
      ```

    - 結果をプロット（正則化の確認）\
      （テストデータのグラフに追加）

      ```python
      # テストデータ生成に使用した関数
      plt.plot(x_plot, y_plot, color='gray')
      # 多項式回帰の回帰式（7次関数）
      plt.plot(x_plot, y_plot_pol, color='green')
      # LASSO回帰の回帰式（7次関数）
      plt.plot(x_plot, y_plot_pol_lasso, color='red')
      ```

    - 確認\
      特徴選択による次元削減、L1ノルムの縮小

      ```python
      # 重み（正則化なし）
      lr.coef_
      # 重み（LASSO回帰）
      model_lasso.coef_ # 次元削減の確認
      # L1ノルム（正則化なし）
      LA.norm(lr.coef_, ord=1)
      # L1ノルム（LASSO回帰）
      LA.norm(model_lasso.coef_, ord=1) # L1ノルムの縮小の確認
      ```

- 多項式回帰（7次関数）でElasticNet\
  L2ノルムとL1ノルムの中間のノルムに罰則を課すと\
  Ridge回帰より強いがLASSOより弱い次元削減が行われる。

  - 準備\
    alpha（正則化項の係数λ）とl1_ratioの値を変えながら繰り返し実行

    ```python
    model_en = ElasticNet(alpha=1000, l1_ratio=0.9)
    ```

  - 実行

    - 学習

      ```python
      model_en.fit(x_pol, y)
      ```

    - 推論

      ```python
      y_plot_pol_en = model_en.predict(x_plot_pol)
      ```

  - 評価

    - スコアを確認

      ```python
      print('R^2: %.3f' % model_en.score(x_pol, y))
      print('adjusted R^2: %.3f' % adjusted(model_en.score(x_pol, y), len(y), 7))
      ```

    - 結果をプロット（正則化の確認）\
      （テストデータのグラフに追加）

      ```python
      # テストデータ生成に使用した関数
      plt.plot(x_plot, y_plot, color='gray')
      # 多項式回帰の回帰式（7次関数）
      plt.plot(x_plot, y_plot_pol, color='green')
      # ElasticNetの回帰式（7次関数）
      plt.plot(x_plot, y_plot_pol_en, color='red')
      ```

    - 確認\
      次元削減、L1とL2ノルムの縮小

      ```python
      # 重み（正則化なし）
      lr.coef_
      # 重み（ElasticNet）
      model_en.coef_ # 次元削減の確認

      # L2ノルム（正則化なし）
      LA.norm(lr.coef_)
      # L2ノルム（ElasticNet）
      LA.norm(model_en.coef_) # L2ノルムの縮小の確認

      # L1ノルム（正則化なし）
      LA.norm(lr.coef_, ord=1)
      # L1ノルム（ElasticNet）
      LA.norm(model_en.coef_, ord=1) # L1ノルムの縮小の確認
      ```

#### 単純パーセプトロン線形分類器

- 概要
  - 単純[パーセプトロン](DNET_Perceptron)を使った線形の分類器
  - 単層[パーセプトロン](DNET_Perceptron)だから線形問題しか解けない模様。

- 準備

  - データの入力\
    アイリス・データセット（[DataSet](DNET_DataMiningDataSet)の該当節を参照）

    ```python
    df = pd.read_csv('work/iris.csv')
    ```

  - [特徴量の選択とエンジニアリング](#特徴量の選択とエンジニアリング)

    - チェック

      ```python
      df.describe()
      sns.pairplot(df, hue='Species')
      plt.show()
      ```

    - 選択

      ```python
      np_arr=np.array(df)
      # PetalLengthCm, PetalWidthCm列の選択
      x=np_arr[:100, 3:5] # 100→150で３値分類
      # Species列の選択
      y=np_arr[:100, 5:6] # 100→150で３値分類
      ```

    - 変換

      ```python
      y[y=='Iris-setosa']=0
      y[y=='Iris-versicolor']=1
      # y[y=='Iris-virginica']=2
      y=np.array(y,dtype='int64')
      ```

  - データの標準化\
    カテゴリ・データは対象外

    ```python
    ss = StandardScaler()
    ss.fit(x)
    x_std = ss.transform(x)
    ```

  - 散布図に表示\
    線形分類器で分類可能であることを確認

    ```python
    plt.scatter(x_std[:50, 0], x_std[:50,1], color="red", marker="s", label="setosa")
    plt.scatter(x_std[50:100, 0], x_std[50:100,1], color="blue", marker="x", label="versicolor")
    #plt.scatter(x_std[100:150, 0], x_std[100:150,1], color="yellow", marker="o", label="virginica")
    plt.xlabel("PetalLengthCm")
    plt.ylabel("PetalWidthCm")
    plt.legend(loc="upper left")
    plt.show()
    ```

  - ホールド・アウト法による学習・テストデータの分割

    ```python
    x_train, x_test, y_train, y_test = train_test_split(x_std, y, test_size=0.3, random_state=0)
    ```

- 実行

  - 学習

    ```python
    ppn = Perceptron(eta0=0.1) # 学習率 0.1
    ppn.fit(x_train, y_train)
    ```

  - 推論\
    ココでは分類

    ```python
    index = 10
    print('answer : %d' % y_test[index][0])
    print('predict: %d' % ppn.predict([x_test[index]])[0])
    ```

- 評価

  - データセットの正答率

    ```python
    print('train acc: %.3f' % ppn.score(x_train, y_train))
    print('test acc: %.3f' % ppn.score(x_test, y_test))
    ```

  - [混同行列](#分類の性能指標)

    ```python
    cm_ppn = confusion_matrix(y, ppn.predict(x_std))
    print(cm_ppn)
    cm_ppn = confusion_matrix(y_train, ppn.predict(x_train))
    print(cm_ppn)
    cm_ppn = confusion_matrix(y_test, ppn.predict(x_test))
    print(cm_ppn)
    ```

  - [混同行列による指標](#分類の性能指標)

    ```python
    print_metrics(y, ppn.predict(x_std))
    print_metrics(y_train, ppn.predict(x_train))
    print_metrics(y_test, ppn.predict(x_test))
    ```

  - 学習した決定境界を可視化

    ```python
    plot_decision_regions(x_std, y.flatten(), ppn)
    plt.xlabel("PetalLengthCm")
    plt.ylabel("PetalWidthCm")
    plt.legend(loc="upper left")
    plt.title('Iris')
    plt.show()
    ```

#### サポートベクターマシン分類器

サポートベクターマシンについては[機械学習（machine learning）](DNET_MachineLearning)の該当節を参照。

- 概要\
  こちらは非線形にも対応した分類器。

- 手順\
  以下、[単純パーセプトロン線形分類器](#単純パーセプトロン線形分類器)と異なる部分だけ手順を記載。

  - 学習

    - 通常

      ```python
      svc = SVC(kernel='linear')
      svc.fit(x_train, y_train)
      ```

    - スラック変数の導入（誤分類を許容）\
      C: 誤分類を調整する正則化パラメタ\
      （小は誤分類に寛大、大は誤分類に厳格）

      ```python
      svc = SVC(kernel='linear', C=1.0)
      svc.fit(x_train, y_train)
      ```

    - カーネル法の導入（非線形対応）\
      C: 誤分類への厳しさ\
      gamma: 決定曲線の複雑さ

      ```python
      svc = SVC(kernel='rbf', gamma=0.1, C=10)
      svc.fit(x_train, y_train)
      ```

  - 推論\
    ppn → svc に変更して実行

  - 評価\
    ppn → svc に変更して実行

> ※ カーネル法で以下のテストデータを使うと、\
> 　 決定境界の非線形性が顕著に可視化される。

```python
# XORのデータの作成
np.random.seed(0)
X_xor = np.random.randn(200, 2)
y_xor = np.logical_xor(X_xor[:, 0] > 0, X_xor[:, 1] > 0)
y_xor = np.where(y_xor, 1, -1)
# データの散布
plt.scatter(X_xor[y_xor == 1, 0], X_xor[y_xor == 1, 1], c='b', marker='x', label='1')
plt.scatter(X_xor[y_xor == -1, 0], X_xor[y_xor == -1, 1], c='r', marker='s', label='-1')
plt.xlim([-3, 3])
plt.ylim([-3, 3])
plt.legend(loc='best') # 右上に凡例を出力
plt.show()
```

#### 決定木分析

決定木分析については[統計解析](DNET_StatisticalAnalysis)の該当節を参照。

- 概要\
  意味解釈性が高い「ツリーベース」のアルゴリズム
  - 決定木
  - ランダムフォレスト
  - 勾配ブースティング木

- 手順\
  以下、[単純パーセプトロン線形分類器](#単純パーセプトロン線形分類器)と異なる部分だけ手順を記載。

  - 学習

    - 通常

      ```python
      tree = DecisionTreeClassifier(random_state=0)
      tree.fit(x_train, y_train)
      ```

    - 剪定\
      max_depthを指定

      ```python
      tree = DecisionTreeClassifier(random_state=0, max_depth=3)
      tree.fit(x_train, y_train)
      ```

    - ランダムフォレスト\
      n_estimatorsを指定

      ```python
      tree = RandomForestClassifier(random_state=0, n_estimators=10)
      tree.fit(x_train, y_train)
      ```

    - 勾配ブースティング木\
      learning_rateを指定。

      ```python
      tree = GradientBoostingClassifier(random_state=0, max_depth=3, learning_rate=0.1)
      tree.fit(x_train, y_train)
      ```

  - 推論\
    ppn → tree に変更して実行

  - 評価

    - ppn → tree に変更して実行

    - 予測確率を出力可能\
      ・ランダムフォレスト、勾配ブースティング木のみの機能

      ```python
      tree.predict_proba(x_test[11].reshape(1, -1))
      ```

      ・以下の出力は、0は0%, 1は100%, 2は0%の意。

      ```python
      array([[0., 1., 0.]])
      ```

> ※ 各特徴量の重要度を出力\
> 　 （ランダムフォレストの方が信頼性が高い）

- データの準備\
  [ロジスティック回帰](#ロジスティック回帰分析)の\
  乳がんデータセット（[DataSet](DNET_DataMiningDataSet)の該当節を参照）の\
  全列を使用して評価してみる。

- 学習\
  n_estimators=100に指定。

  ```python
  tree = RandomForestClassifier(random_state=0, n_estimators=100)
  ```

- 出力

  - 配列で表示

    ```python
    print(tree.feature_importances_)
    ```

  - 可視化（棒グラフ）

    ```python
    x_columns = len(df_x.columns)
    plt.figure(figsize=(12, 8))
    plt.barh(range(x_columns), tree.feature_importances_ , align='center')
    plt.yticks(np.arange(x_columns), df_x.columns)
    plt.show()
    ```

#### ロジスティック回帰分析

ロジスティック回帰分析については[統計解析](DNET_StatisticalAnalysis)の該当節を参照。

- 概要
  - こちらも、[単純パーセプトロン線形分類器](#単純パーセプトロン線形分類器)同様の線形分類器。

  - ただし、こちらは、
    - ２値分類の確率を予測する。
    - 乳がんデータセット（[DataSet](DNET_DataMiningDataSet)の該当節を参照）を使用

- 手順\
  以下、[単純パーセプトロン線形分類器](#単純パーセプトロン線形分類器)と異なる部分だけ手順を記載。

  - 準備

    - [特徴量の選択とエンジニアリング](#特徴量の選択とエンジニアリング)\
      ・チェック

      ```python
      df_pickup = df.loc[:, ['perimeter_worst', 'concave points_worst', 'radius_worst', 'concave points_mean', 'diagnosis']]
      sns.pairplot(df_pickup, hue='diagnosis')
      plt.show()
      ```

      ・選択

      ```python
      x = df.loc[:, ['perimeter_worst', 'concave points_mean']].values
      y = df.loc[:, ['diagnosis']].values
      ```

      ・変換

      ```python
      y[y=='M']=0
      y[y=='B']=1
      y=np.array(y,dtype='int64')
      ```

    - データの標準化\
      カテゴリ・データは対象外

      ```python
      ss = StandardScaler()
      ss.fit(x)
      x_std = ss.transform(x)
      ```

    - ホールド・アウト法による学習・テストデータの分割

      ```python
      x_train, x_test, y_train, y_test = train_test_split(x_std, y, test_size=0.3, random_state=0)
      ```

  - 学習

    ```python
    lr = LogisticRegression(C=1.0)
    lr.fit(x_train, y_train)
    ```

  - 推論\
    ココでは２値分類

    - 実行

      ```python
      index = 10
      print('answer : %d' % y_test[index][0])
      print('predict: %d' % lr.predict([x_test[index]])[0])
      ```

    - 確率

      ```python
      lr.predict_proba([x_test[index]])[0]
      ```

  - 評価

    - データセットの正答率

      ```python
      print('train acc: %.3f' % lr.score(x_train, y_train))
      print('test acc: %.3f' % lr.score(x_test, y_test))
      ```

    - [混同行列](#分類の性能指標)

      ```python
      cm_lr = confusion_matrix(y, lr.predict(x_std))
      print(cm_lr)
      cm_lr = confusion_matrix(y_train, lr.predict(x_train))
      print(cm_lr)
      cm_lr = confusion_matrix(y_test, lr.predict(x_test))
      print(cm_lr)
      ```

    - [混同行列による指標](#分類の性能指標)

      ```python
      print_metrics(y, lr.predict(x_std))
      print_metrics(y_train, lr.predict(x_train))
      print_metrics(y_test, lr.predict(x_test))
      ```

    - 学習した決定境界を可視化

      ```python
      plot_decision_regions(x_std, y.flatten(), lr)
      plt.xlabel("perimeter_worst")
      plt.ylabel("concave points_mean")
      plt.legend(loc="upper left")
      plt.title('cancer')
      plt.show()
      ```

#### 主成分分析

主成分分析については[統計解析](DNET_StatisticalAnalysis)の該当節を参照。

- 準備\
  [単純パーセプトロン線形分類器](#単純パーセプトロン線形分類器)と同じirisを使用。

- 学習\
  n_componentsは説明変数の数以下。\
  4を指定するなら、xに4列を残しておく。

  ```python
  pca = PCA(n_components=4) # 主成分を4つまで取得
  x_pca = pca.fit_transform(x_std)
  ```

- 結果

  - 可視化

    - 上記を第1、2主成分で散布すると\
      上手く、３値分類されていることが可視化される。

      ```python
      plt.figure()
      for target, marker, color in zip(range(3), '>ox', 'rgb'): # ３値分類
          # y==targetで、boolのnumpy.ndarrayベクトルが返るのでコレで行を指定している。
          plt.scatter(x_pca[y==target, 0], x_pca[y==target, 1], marker=marker, color=color)
      plt.xlabel('第1主成分')
      plt.ylabel('第2主成分')
      plt.show()
      ```

    - 上記を第3、4主成分で散布図にプロットすると\
      上手く、分類されていないことが可視化される。

  - 寄与率

    - 通常の寄与率

      ```python
      pca.explained_variance_ratio_
      ```

    - 累積寄与率（合計100%）

      ```python
      np.cumsum(pca.explained_variance_ratio_)
      ```

  - 因子負荷量

    ```python
    pca.components_ * np.sqrt(pca.explained_variance_)[:, np.newaxis]
    ```

    ※ 出力の行列はn行が第n+1主成分の因子負荷量を表し、\
    　 n列が当該成分の因子負荷量に対する説明変数の相関を表す。

#### クラスタ分析

クラスタ分析については[統計解析](DNET_StatisticalAnalysis)の該当節を参照。

- 準備\
  irisを使用して[主成分分析](#主成分分析)で特徴抽出したデータを使って

- 学習\
  k-means法でクラスタ分析する。

  ```python
  km = KMeans(n_clusters=3,   # クラスタの個数を指定
              init='random',  # 重心の初期値の決め方を決定
              n_init=10,      # 異なる重心の初期値を用いての実行回数
              max_iter=300,   # ひとつの重心を用いたときの最大イテレーション回数
              tol=1e-04,      # 収束と判定するための相対的な許容誤差
              random_state=0, # 重心の初期化に用いる乱数生成器の状態
             )

  y_km = km.fit_predict(x_pca[:, 0:2]) # PC1, 2のみ使用
  ```

- 結果

  - 結果を表示する。

    - 関数定義

      ```python
      def kmeans_plot(n_clusters, km, x):
          # クラスタの予測値を算出
          y_km = km.fit_predict(x)

          # クラスタ毎に散布（ZIP的に5クラスまで、要素を増やせば対応可能）
          for i, color, marker in zip(range(n_clusters), 'rgbcm', '>o+xv'):
              plt.scatter(x[y_km==i, 0],            # 横軸の値
                          x[y_km==i, 1],            # 縦軸の値
                          color=color,              # プロットの色
                          marker=marker,            # プロットの形
                          label='cluster ' + str(i) # ラベル
                         )

          # クラスタの中心を散布
          plt.scatter(km.cluster_centers_[:, 0],    # 横軸の値
                      km.cluster_centers_[:, 1],    # 縦軸の値
                      color='y',                    # プロットの色
                      marker='*',                   # プロットの形
                      label='centroids',            # ラベル
                      s=300,                        # プロットのサイズを大き目に
                     )

          plt.legend()
          plt.grid()
          plt.show()
      ```

    - 結果をプロット

      ```python
      kmeans_plot(3, km, x_pca[:, 0:2]) # PC1, 2のみ使用
      ```

  - 正解率を計算する。\
    分類データを用いてクラスタリングの正解率を計算する。

    - 関数定義

      ```python
      def kmeans_score(y_km, y):
          y=y.flatten()
          correct_ans = 0
          for i in range(len(y)):
              if y_km[i] == y[i]:
                  correct_ans += 1
          return correct_ans / len(y)
      ```

    - 結果表示

      ```python
      # ひっくり返ったラベルを戻す
      y_km[y_km==2]=3
      y_km[y_km==1]=2
      y_km[y_km==3]=1
      # スコアの表示
      kmeans_score(y_km, y)
      ```

- 弱点と対策

  - 重心の初期値次第で､最終的なクラスタが大きく変わる

    - k-means法を\
      ・n_initの値を変え繰り返し実行し\
      ・クラスタ内誤差平方和（SSE）が一番小さくなった学習器を採用する。

    - k-means++法を選択する。\
      k-means法の初期値の選択に改良を行なった方法\
      ・init='k-means++'と設定し実行する。\
      ・initの既定値は'k-means++'になっている。

  - クラスタの数を自分で決めなければならない

    - エルボー法\
      ・クラスタ数とクラスタ内誤差平方和（SSE）の関係を見る。\
      ・SSEが小さくてもクラスタ数がムダに多い時は適切でない可能性。

      ```python
      # クラスタ数とSSE
      distortions = []
      for k  in range(1,11):              # 1~10クラスタ
          km = KMeans(n_clusters=k,       # クラスタ数
                      init='random',      # 重心の初期値の決め方を決定
                      n_init=10,          # 重心の初期値を変えての繰り返し回数
                      max_iter=300,       # 一回の最適化の繰り返し回数を指定
                      random_state=0)     # 乱数の生成状態を指定
          km.fit(x_pca[:, 0:2])           # クラスタリングを実行
          distortions.append(km.inertia_) # SSEをリストに格納
          # 良く解らんが、distortion = cluster inertia = SSEらしい。

      # 結果をグラフに出力
      plt.plot(range(1,11), distortions,marker='o')
      plt.xlabel('Number of clusters')
      plt.ylabel('Distortion')
      plt.show()
      ```

      ※ 肘の部分は 2 - 4 あたりに見え、結構曖昧ではある。

    - シルエット分析

      ```python
      # シルエット係数の計算
      silhouettes = silhouette_samples(x_pca[:, 0:2], y_km, metric='euclidean')

      # シルエット係数の表示
      cluster_labels = np.unique(y_km)
      n_clusters = cluster_labels.shape[0]

      yticks = []
      y_ax_lower, y_ax_upper = 0, 0

      for i, cluster_label in enumerate(cluster_labels):
         # 当該クラスタの係数を取り出す
         cluster_silhouettes = silhouettes[y_km==cluster_label]
         # 描画の上端の値を設定
         y_ax_upper += len(cluster_silhouettes)
         # 描画時の色の値をセット
         color = cm.jet(float(i) / n_clusters)
         # クラスタを横棒グラフで描画
         cluster_silhouettes.sort()
         plt.barh(range(y_ax_lower, y_ax_upper),
                  cluster_silhouettes,
                  height=1.0,
                  edgecolor='none',
                  color=color)
         # クラスタのラベル位置を指定
         yticks.append((y_ax_lower + y_ax_upper) / 2.)
         # 次の描画のスタート位置
         y_ax_lower += len(cluster_silhouettes)

      plt.axvline(np.mean(silhouettes), color='red', linestyle='--')
      plt.yticks(yticks, cluster_labels + 1)
      plt.ylabel('Cluster')
      plt.xlabel('Silhoutte coefficient')
      plt.tight_layout()
      plt.show()
      ```

#### 自然言語処理

自然言語処理については[言語処理](DNET_LanguageProcessing)を参照。

＜[ロジスティック回帰](#ロジスティック回帰分析)分類器を使った感情分析＞\
レビューを入力として肯定的・否定的を判別する教師あり学習を行う。

- 準備

  - インポート

    - 正規表現モジュール

      ```python
      import re
      ```

    - 自然言語ツールキット

      ```python
      import nltk
      from nltk.corpus import stopwords
      nltk.download("stopwords")
      ```

  - クレンジング\
    ・HTMLタグを取り除く\
    ・", :, - などを取り除く（顔文字は残す）\
    ・すべて大文字で記述された部分を小文字に統一する\
    ・ステミング（接頭辞や接尾辞を取り除く）\
    ・"the" や "to" などのstopwordsの除去

    - 関数定義

      ```python
      def remove_html_tag(text):
          pattern = re.compile(r"<[^>]*>")
          removed = re.sub(pattern, " ", text)
          return removed

      def remove_punct(text):
          pattern = re.compile(r"(?::|;|=)(?:-)?(?:\)|\(|D|P)")
          emoticons = pattern.findall(text)
          lower = text.lower()
          removed = re.sub(r"[\W]+", " ", lower)
          emoticons = " ".join(emoticons)
          emoticons = emoticons.replace("-","")
          connected = removed + ' ' + emoticons
          return connected

      def porter_stem(text):
          stemmer = nltk.PorterStemmer()
          words = []
          for word in text.split(' '):
              try:
                  words.append(stemmer.stem(word))
              except:
                  words.append(word)
          return " ".join(words)

      def strip_stop(text):
          words = []
          stop = stopwords.words("english")
          for word in text.split(' '):
              if word not in stop:
                  words.append(word)
          return " ".join(words)
      ```

    - 処理実行

      ```python
      df["review"] = df["review"].apply(remove_html_tag)
      df["review"] = df["review"].apply(remove_punct)
      df["review"] = df["review"].apply(porter_stem)
      df["review"] = df["review"].apply(strip_stop)
      ```

  - ベクトルに変換

    ```python
    cv = CountVectorizer(max_df=0.3, min_df=5, stop_words='english')
    cv.fit(df['review'])
    feature_names = cv.get_feature_names()
    bow = cv.transform(df['review']).toarray()
    ```

  - ホールド・アウト法による学習・テストデータの分割

    ```python
    x_train, x_test, y_train, y_test = train_test_split(bow, df["sentiment"], test_size=0.3, random_state=0)
    ```

- 実行\
  [ロジスティック回帰](#ロジスティック回帰分析)

  - 学習

    ```python
    lr = LogisticRegression()
    lr.fit(x_train, y_train)
    ```

  - 推論

    ```python
    y_pred_train = lr.predict(x_train)
    ```

- 評価\
  若干 過学習 気味。

  - トレーニング・データ

    ```python
    print_metrics(y_train, lr.predict(x_train))
    ```

  - テスト・データ

    ```python
    print_metrics(y_test, lr.predict(x_test))
    ```

- TF-IDF（[言語処理（AI）](DNET_NLPAI)の該当節を参照）

  - 概要\
    単語のレア度に依って重み付けする。

    - TF（Term Frequency: 単語の出現頻度）\
      ある1つの文書の中でその単語が出現した回数
    - DF（Document Frequency: 文書頻度）\
      すべての文書のうち、その単語が出現した文書の数

  - 手順

    - 変換

      ```python
      tfidf = TfidfTransformer(sublinear_tf=True)
      x_train_tfidf = tfidf.fit_transform(x_train.astype('f')).toarray()
      x_test_tfidf = tfidf.fit_transform(x_test.astype('f')).toarray()
      ```

    - 学習

      ```python
      lr_tfidf = LogisticRegression()
      lr_tfidf.fit(x_train_tfidf, y_train)
      ```

    - 評価\
      ・過学習が若干、解消される。

      ```python
      print_metrics(y_train, lr_tfidf.predict(x_train_tfidf))
      print_metrics(y_test, lr_tfidf.predict(x_test_tfidf))
      ```

      ・重要度の高い単語を確認する。

      ```python
      mglearn.tools.visualize_coefficients(lr.coef_, feature_names, n_top_features=30)
      mglearn.tools.visualize_coefficients(lr_tfidf.coef_, feature_names, n_top_features=30)
      ```

＜LDAトピックモデル（文書のクラスタリング）＞\
話題分析、リコメンド、類似文章検索、機械翻訳などで利用できる。

- 準備\
  x_train_tfidfを使用する。

- 実行

  - 特徴的な５つのトピックを抽出

    ```python
    lda = LatentDirichletAllocation(n_components=5, learning_method='batch', random_state=0)
    document_topics = lda.fit_transform(x_train_tfidf)
    ```

- 評価

  - レビュー毎の５トピック

    ```python
    document_topics
    ```

  - ５トピック中の単語と重要度

    ```python
    lda.components_
    ```

  - 各トピックに関連する単語を強い順に５つ出力

    ```python
    mglearn.tools.print_topics(
        topics=range(5),
        feature_names=np.array(feature_names),
        sorting=np.argsort(lda.components_, axis=1)[:, ::-1],
        topics_per_chunk=5, n_words=5)
    ```

- LDAを次元削減で利用\
  LDAにより次元削減を行った後に分類（教師あり学習）を試す。

  - LDAによる次元削減\
    5000単語から25トピックに次元削減

    ```python
    lda2 = LatentDirichletAllocation(n_components=25, learning_method='batch', random_state=0)
    x_train_lda = lda2.fit_transform(x_train_tfidf)
    x_test_lda = lda2.fit_transform(x_test_tfidf)
    ```

  - 分類器にかけてみる。\
    精度は下がるが、使用するコンピュータ・リソースを削減可能

    ```python
    lr_lda = LogisticRegression()
    lr_lda.fit(x_train_lda, y_train)
    print_metrics(y_train, lr_lda.predict(x_train_lda))
    print_metrics(y_test, lr_lda.predict(x_test_lda))
    ```

> **補足（最新化）**\
> `CountVectorizer.get_feature_names()` は scikit-learn 1.0 で非推奨、
> 1.2 で削除された。現行では `get_feature_names_out()` を使用する。

#### 深層学習

[TensorFlow・Keras](DNET_TensorFlowKeras)

### 手順（分類の性能評価）

#### 分類の性能指標

- データ（共通）

  ```python
  iris = datasets.load_iris()
  df_data = pd.DataFrame(iris.data, columns=iris.feature_names)
  df_target = pd.DataFrame(iris.target, columns=['species'])
  df = pd.concat([df_data, df_target], axis=1)
  np_arr=np.array(df)
  # データの標準化
  ss = StandardScaler()
  ```

- 混同行列による指標の表示関数

  ```python
  def print_metrics(label, pred):
      print('accuracy: %.3f' % metrics.accuracy_score(label, pred)) # 正答率

      print('\nmicro') # ミクロ平均
      print('recall: %.3f' % metrics.recall_score(label, pred, average='micro')) # 再現率
      print('precision: %.3f' % metrics.precision_score(label, pred, average='micro')) # 適合率
      print('f1_score: %.3f' % metrics.f1_score(label, pred, average='micro')) # f値

      print('\nmacro') # マクロ平均
      print('recall: %.3f' % metrics.recall_score(label, pred, average='macro')) # 再現率
      print('precision: %.3f' % metrics.precision_score(label, pred, average='macro')) # 適合率
      print('f1_score: %.3f' % metrics.f1_score(label, pred, average='macro')) # f値
  ```

- 2値分類

  - データ

    ```python
    x2=np_arr[50:150, 2:4]
    y2=np.array(np_arr[50:150, 4:5],dtype=np.int64) # 要素の型をint64に変換
    ss.fit(x2)
    x2_std = ss.transform(x2)
    x2_train, x2_test, y2_train, y2_test = train_test_split(x2_std, y2,
    test_size=0.3, random_state=0)
    print(x2.shape)
    ```

  - 学習

    ```python
    svc2 = SVC(kernel='rbf', gamma=0.1, C=10)
    svc2.fit(x2_train, np.reshape(y2_train,(-1)))
    ```

  - 混同行列（[AIプロジェクトのマネジメント](DNET_AIProjectManagement)の該当節を参照）

    ```python
    cm_svc2 = confusion_matrix(y2_test, svc2.predict(x2_test))
    print(cm_svc2.dtype)
    print(cm_svc2)
    ```

  - 混同行列による指標（[CRISP-DM](DNET_DataMiningCRISPDM)の該当節を参照）

    ```python
    print_metrics(y2_test, svc2.predict(x2_test))
    ```

- 3値分類の性能指標

  - データ

    ```python
    x3=np_arr[:, 2:4]
    y3=np.array(np_arr[:, 4:5],dtype=np.int64) # 要素の型をint64に変換
    ss.fit(x3)
    x3_std = ss.transform(x3)
    x3_train, x3_test, y3_train, y3_test = train_test_split(x3_std, y3,
    test_size=0.3, random_state=0)
    print(x3.shape)
    ```

  - 学習

    ```python
    svc3 = SVC(kernel='rbf', gamma=0.1, C=10)
    svc3.fit(x3_train, np.reshape(y3_train,(-1)))
    ```

  - 混同行列（[AIプロジェクトのマネジメント](DNET_AIProjectManagement)の該当節を参照）

    ```python
    cm_svc3 = confusion_matrix(y3_test, svc3.predict(x3_test))
    print(cm_svc3.dtype)
    print(cm_svc3)
    ```

  - 混同行列による指標（[CRISP-DM](DNET_DataMiningCRISPDM)の該当節を参照）\
    ミクロ平均、マクロ平均

    ```python
    print_metrics(y3_test, svc3.predict(x3_test))
    ```

#### 交差検証法

- 回帰の場合：k分割交差検証法（k-fold Cross-Validation）\
  [重回帰分析](#重回帰分析)の例でテストすると良い。

  - 全てのデータがテストデータとして利用されるよう、\
    学習データとテストデータをkパターンに分割して性能評価する方法

  - ホールド・アウト法よりも高い信頼性評価ができる。

    ```python
    kf = KFold(n_splits=5, shuffle=True, random_state=0)
    scores = cross_val_score(lr, x, y, cv=kf)
    scores
    scores.mean() # 交差検証精度の平均
    scores.std() # 交差検証精度の標準偏差
    ```

- 分類の場合：層化k分割交差検証法（Stratified KFold Cross-Validation）\
  [サポートベクターマシン分類器](#サポートベクターマシン分類器)の例でテストすると良い。

  - 分類問題に適した交差検証の方法

  - k分割交差検証法にクラス・ラベルを等分する条件を追加

    ```python
    kf = StratifiedKFold(n_splits=5, shuffle=True, random_state=0)
    scores = cross_val_score(svc, x, y, cv=kf)
    scores
    scores.mean() # 交差検証精度の平均
    scores.std() # 交差検証精度の標準偏差
    ```

- 特徴量選択でステップワイズ法（変数増減法と変数減増法）共に使用することがある。

### 手順（チューニング）

#### グリッド・サーチ

- ハイパー・パラメタの組み合わせを格子点（Grid）の上をしらみ潰しに探索（Search）
- [サポートベクターマシン分類器](#サポートベクターマシン分類器)の例でテストすると良い。

- 手順

  - 準備

    - ホールド・アウト法による学習・テストデータの分割

      ```python
      x_train, x_test, y_train, y_test = train_test_split(x, y, test_size=0.3, random_state=0)
      ```

    - ハイパー・パラメタのグリッド\
      ココでは、SVCのハイパー・パラメタを指定。

      ```python
      param_grid = {
          'C': [0.1, 1.0, 10, 100, 1000, 10000],
          'gamma': [0.001, 0.01, 0.1, 1, 10]}
      ```

    - 層化k分割交差検証法

      ```python
      kf = StratifiedKFold(n_splits=5, shuffle=True, random_state=0)
      ```

    - グリッド・サーチのアルゴリズムを生成\
      ・SVC()\
      　・任意のアルゴリズムを指定可能。\
      　・ココでは、SVCのインスタンスを指定。\
      ・param_grid\
      　SVCのハイパー・パラメタのグリッド\
      ・cv=kf\
      　層化k分割交差検証法

      ```python
      gs_svc = GridSearchCV(SVC(), param_grid, cv=kf)
      ```

  - 学習\
    グリッド・サーチで学習

    ```python
    gs_svc.fit(x_train, y_train)
    ```

  - 評価

    - 結果の出力

      ```python
      # 精度が最も高かった組み合わせ
      gs_svc.best_params_
      # その際のスコア
      gs_svc.best_score_
      # データセットの正答率
      gs_svc.score(x_test, y_test)
      ```

    - 決定境界の出力

      ```python
      plot_decision_regions(x_std, y.flatten(), gs_svc)
      ...
      ```

#### ランダム・サーチ

- ハイパー・パラメタの組み合わせをランダムに生成して探索（Search）
- 確率分布を仮定し無駄と思われる探索を見つけ出し､その試行を避ける｡
- [サポートベクターマシン分類器](#サポートベクターマシン分類器)の例でテストすると良い。

#### 多目的ベイズ最適化

ハイパーパラメタ・チューニング

- 多目的最適化
- ベイズ最適化

#### 特徴量の選択とエンジニアリング（チューニング）

特徴量の選択とエンジニアリングについては[機械学習（machine learning）](DNET_MachineLearning)の該当節を参照。

- 特徴選択（[機械学習（machine learning）](DNET_MachineLearning)の該当節を参照）

- エンジニアリング（[機械学習（machine learning）](DNET_MachineLearning)の該当節を参照）

  - irisを使用して、

    - 特徴選択した場合と、
    - [主成分分析](#主成分分析)で特徴抽出した場合の、

    > 　　　特徴量を使用して精度を比較する。

  - アルゴリズムは[サポートベクターマシン分類器](#サポートベクターマシン分類器)を使用する。

    - x_stdを使用して学習

      ```python
      scores_std = cross_val_score(SVC(), x_std[:, [0, 2]], y, cv=5)
      print('特徴選択: {}'.format(scores_std.mean()))
      ```

    - x_pcaを使用して学習

      ```python
      scores_pca = cross_val_score(SVC(), x_pca[:, 0:2], y, cv=5)
      print('特徴抽出: {}'.format(scores_pca.mean()))
      ```

    ※ このケースは低次元なので、特徴選択した x_std の方が精度が良い。

### テストデータの作成

#### 回帰データセット

- 生成

  ```python
  x, y, coef = make_regression(random_state=12,
                         n_samples=100,   # サンプル数 100
                         n_features=4,    # 特徴量の数 4
                         n_informative=2, # 目的変数に相関の強い特徴量の数 2
                         noise=10.0,      # ノイズ 10.0
                         bias=-0.0,
                         coef=True)
  ```

- 表示

  ```python
  df_x=pd.DataFrame(x,columns=['a','b','c','d'])
  df_y=pd.DataFrame(y,columns=['y'])
  df=pd.concat([df_x, df_y],axis=1)

  sns.pairplot(df)
  plt.show()
  ```

#### 分類データセット

- 生成

  ```python
  x, y = make_blobs(random_state=8,
                    n_samples=100,   # サンプル数 100
                    n_features=2,    # 特徴量の数を 2
                    cluster_std=1.5, # 標準偏差
                    centers=3)       # 塊数を3
  ```

- 表示

  - 関数

    ```python
    def cluster_plot(n_clusters, x, y):
        plt.figure()
        for target, marker, color in zip(range(3), '>ox', 'rgb'): # ３値分類
            # y==targetで、boolのnumpy.ndarrayベクトルが返るのでコレで行を指定している。
            plt.scatter(x[y==target, 0], x[y==target, 1], marker=marker, color=color)
        plt.xlabel('x1')
        plt.ylabel('x2')
        plt.show()
    ```

  - 散布

    ```python
    cluster_plot(3, x, y)
    ```

#### 関数で近似できるデータセット

- 適当な関数を定義

  ```python
  def function(x):
      y = なんとか x
      return y
  ```

- 関数上のプロット

  ```python
  # xの範囲を指定
  x_plot = np.arange(-25, 25, 0.1)
  # yを関数で指定
  y_plot = function(x_plot)
  # 機械学習用に変換
  x_plot = x_plot.reshape(-1, 1)
  ```

- サンプルの生成

  ```python
  # 乱数生成器の状態を指定
  np.random.seed(3)
  # 正規分布に従ってX個のデータ点を生成
  x = np.random.normal(0, 10, X)
  # 対応するyを関数で生成
  y = function(x)
  # 正規分布に従うノイズを加える
  y += np.random.normal(0, 0.25, len(y))
  # 機械学習用に変換
  x = x.reshape(-1, 1)
  ```

- 関数の描画と散布図で可視化

  ```python
  # 関数を描画
  plt.plot(x_plot, y_plot, color='gray')

  # サンプルを散布
  plt.scatter(x, y)

  # グラフを表示
  plt.show()
  ```

## 参考

- [scikit-learn](DNET_ScikitLearn)
- [TensorFlow・Keras](DNET_TensorFlowKeras)
- [Kaggle - Competitions - Getting Started](DNET_KaggleGettingStarted)

> **移行メモ**
>
> - **概要が KNIME の説明（「ドイツのコンスタンツ大学で作られたOSS」「GUI、データ分析の
>   一連の流れを実行できる」「日本語版は無いため表記は英語」）になっていた。**
>   本ページは Python によるデータマイニングの解説のため、
>   ページ内容に沿った概要に書き改めた（KNIME の説明は
>   [データマイニング（DM）- KNIME](DNET_DataMiningKNIME)側の内容）。
> - `model_cubic.fit(x_train_quad, y_train)` は `x_train_cubic` の誤りのため修正した。
>   また複数変数の例の `x_cubic = np.hstack((x_cubic, x2_org))` も
>   `x1_cubic` を結合する意図のため修正した。
> - `x = np.arange(上限, 下限, 間隔)` は `np.arange(下限, 上限, 間隔)` の誤りのため修正した。
> - `ratio = y_prop / y_pred` の `y_prop` は未定義のため、
>   説明（推論値から見た実測値の比率）に合わせて `y_true` とした。
> - 主成分分析の「4を指定するなら、yに4列を残しておく」は説明変数の表の話のため
>   「xに4列」に修正した。また「累積寄与率」のコードが通常の寄与率と同じだったため
>   `np.cumsum(...)` に修正した。
> - 自然言語処理の `porter_stem()` の except 節で未定義の `stem_ls` に追加していたため
>   `words` に修正した。
> - TF-IDF の DF の説明「すべての文書の中でその単語が出現した回数」は
>   「すべての文書のうち、その単語が出現した文書の数」が正しいため修正した。
> - `ElasticNet` のコメント「多項式回帰のLASSO回帰」は `Lasso` と重複しており
>   誤りのため「多項式回帰のElastic Net回帰」に修正した。
>   また、本文で使用している `confusion_matrix` がインポート一覧に無かったため補った。
> - 2値分類のデータ準備で `print(x3.shape)` となっていたため `print(x2.shape)` に修正した。
> - 「分類機」→「分類器」、「クラスタリングを正解率を計算する」→「クラスタリングの正解率」、
>   「各トピックに関連性する単語」→「関連する単語」。
> - `print('train: %.3f' % adjusted(...)` など、閉じ括弧の欠落を補った
>   （「回帰曲線（2次関数」「（過学習の確認」「（並べない」等の日本語の括弧も同様）。
> - エルボー法の説明で「肘の部分は 2 - 4」と「肘の部分は 2 or 3」が併記されていたため、
>   前者に統一した。
> - 本文の無い見出し・箇条書き（「正規化」「展開」）には未記載である旨を明示した。
> - 添付 1 点は本文から参照されていなかったが、単回帰分析用のサンプル・データ
>   （気温とアイスの販売数）と思われるため、
>   `DNET_DataMiningPython_n_ice+vs+temp.xlsx` として取得し、当該節から参照した。
> - 同名の見出し「特徴量の選択とエンジニアリング」が 2 箇所あり GitHub Wiki で
>   アンカが衝突するため、後者を「特徴量の選択とエンジニアリング（チューニング）」とした。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, データマイニング, Python, scikit-learn, 回帰分析, 分類, クラスタ分析, 主成分分析, 自然言語処理, 交差検証, グリッドサーチ, CRISP-DM
