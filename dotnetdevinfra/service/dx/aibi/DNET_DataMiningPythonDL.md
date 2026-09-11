# データマイニング（DM）- Python - DL

- [戻る](DNET_BIAI)
  - [CRISP-DM](DNET_DataMiningCRISPDM)
  - [Excel](DNET_DataMiningExcel)
  - [KNIME](DNET_DataMiningKNIME)
  - [Python](DNET_DataMiningPython)
  - Python - DL
    - [Python - DNN](DNET_DataMiningPythonDNN)
    - [Python - RNN](DNET_DataMiningPythonRNN)
    - [Python - CNN](DNET_DataMiningPythonCNN)
  - [DataSet](DNET_DataMiningDataSet)

## 概要

[TensorFlow・Keras](DNET_TensorFlowKeras)を使ったPythonでの[Deep Learning](DNET_DeepLearning)

## 詳細

### 準備

#### on Jupyter on Docker

- イメージを変えて[PySpark](DNET_PySpark)の該当節の例と同様にできる。
- 使用するイメージは、tensorflow/tensorflow:latest-jupyter

#### インストール ～ 初期化

- インストール

  ```
  !pip install --upgrade pip
  ```

  - tensorflow

    ```
    !pip install -U tensorflow
    ```

  - keras

    ```
    !pip install -U keras
    ```

  - その他\
    色々、足りてない。

    ```
    !pip install numpy
    !pip install pandas
    !pip install seaborn
    !pip install statsmodels
    !pip install scikit-learn
    !pip install opencv-python
    ```

- 警告の非表示

  ```python
  import warnings
  warnings.filterwarnings('ignore')
  ```

- インポート

  - 基本的なライブラリ\
    [NumPy](DNET_NumPy), [Pandas](DNET_Pandas), [Matplotlib](DNET_Matplotlib)

    ```python
    import pandas as pd
    import numpy as np
    import matplotlib.pyplot as plt
    %matplotlib inline
    ```

  - TensorFlow

    ```python
    import tensorflow as tf
    from tensorflow.keras.layers import BatchNormalization
    print(tf.__version__)
    ```

  - Keras

    ```python
    import keras
    print(keras.__version__)
    # モデル定義
    from keras.models import Model, Sequential, model_from_json
    from keras.layers import Dense, Input, Activation, Flatten, Dropout, LSTM
    from keras.layers.convolutional import Conv2D
    from keras.layers.pooling import MaxPool2D
    from keras.callbacks import EarlyStopping, ModelCheckpoint
    from keras import optimizers
    from keras.optimizers import SGD, Adam
    # その他
    from keras.applications.vgg16 import VGG16
    from keras.utils import np_utils
    ```

  - [scikit-learn](DNET_ScikitLearn)

    ```python
    from sklearn import metrics
    from sklearn.metrics import confusion_matrix as cm
    from sklearn.model_selection import train_test_split
    ```

  - opencv-python

    - import

      ```python
      import cv2 # OpenCV
      ```

    - 以下のエラーになる場合、\
      「cannot open shared object file: No such file or directory」\
      以下のコマンドを Terminal（[Jupyter Notebook](DNET_JupyterNotebook)の該当節を参照）から実行する。

      ```
      apt-get update && apt-get upgrade -y
      apt-get install -y libgl1-mesa-dev
      apt-get install -y libopencv-dev
      ```

  - その他

    ```python
    from statsmodels.tsa.seasonal import seasonal_decompose
    ```

### 共通

#### 勾配降下法アルゴリズムの選択

勾配降下法については[ニューラルネットワーク（学習）](DNET_NeuralNetworkTraining)の該当節を参照。

- SGD\
  lr：学習率（0以上のfloat）

  ```python
  optimizer = optimizers.SGD(lr=0.01)
  ```

- MomentumSGD\
  SGDのコードに「momentum」（慣性項の係数（0以上のfloat））を追加。

  ```python
  optimizer = optimizers.SGD(lr=0.01, momentum=0.9)
  ```

- NesterovAG\
  （Nesterov Accelerated Gradient）\
  MomentumSGDのコードに「nesterov=True」を追加。

  ```python
  optimizer = optimizers.SGD(lr=0.01, momentum=0.9, nesterov=True)
  ```

- AdaGrad\
  デフォルト・パラメタが推奨
  - lr     ：学習率（0以上のfloat）
  - epsilon：分母の最小値（0以上のfloat）
  - decay  ：学習率減衰（0以上のfloat）

  ```python
  optimizer = optimizers.Adagrad(lr=0.01, epsilon=None, decay=0.0)
  ```

- RMSprop\
  （Root Mean Square Propagation）
  - AdaGradのコードに「rho」（指数移動平均）を追加。
  - 学習率以外はデフォルト・パラメタが推奨

  ```python
  optimizer = optimizers.RMSprop(lr=0.001, rho=0.9, epsilon=None, decay=0.0)
  ```

- AdaDelta
  - AdaGradのコードに「rho」（指数移動平均）を追加。
  - デフォルト・パラメタが推奨

  ```python
  optimizer = optimizers.Adadelta(lr=1.0, rho=0.95, epsilon=None, decay=0.0)
  ```

- Adam\
  （ADAptive Moment estimation）
  - beta_1 ：MomentumSGDのmomentum
  - beta_2 ：RMSpropのrho
  - amsgrad：AMSGradを適用するかどうか。

  ```python
  optimizer = optimizers.Adam(lr=0.001, beta_1=0.9, beta_2=0.999, epsilon=None, decay=0.0, amsgrad=False)
  ```

> **補足（最新化）**\
> 上記の `lr=` は現行の Keras では非推奨で、`learning_rate=` を使用する
> （`decay=` も廃止され、学習率スケジューラで代替する）。

#### 過学習を抑止する手法

過学習を抑止する手法については[深層学習のテクニック](DNET_DeepLearningTechniques)の該当節を参照。

- データ正規化（[データマイニング（DM）- CRISP-DM](DNET_DataMiningCRISPDM)の該当節を参照）

- 重みの初期化

- 早期終了（early stopping）

  - EarlyStoppingクラス
    - monitor ：監視する値
    - patience：指定エポック数（[ニューラルネットワーク（学習）](DNET_NeuralNetworkTraining)の該当節を参照）の間、改善がない場合、学習を停止
    - mode    ：収束判定（auto: 自動, min: 最小時, max: 最大時）
    - verbose ：標準出力で通知をするか否か

    ```python
    es = EarlyStopping(monitor='val_loss', patience=5, mode='min', verbose=0)
    hist = model.fit(x_train_std , y_train,
                     validation_data=(x_test_std, y_test),
                     batch_size=batch_size,
                     epochs=n_epoch,
                     verbose=1,
                     callbacks=[es]) # EarlyStoppingを適用
    ```

  - ModelCheckpointクラス\
    検証誤差が最も低い状態のモデルを保存
    - monitor       ：監視する値（デフォルト: val_loss）
    - mode          ：収束判定（auto: 自動, min: 最小時, max: 最大時）
    - verbose       ：標準出力で通知をするか否か
    - filepath      ：モデルを保存するファイルパス
    - save_best_only：最良の状態のモデルのみを保存するかどうか（bool）

    ```python
    mc = ModelCheckpoint(monitor='val_loss', mode='min', verbose=1, filepath='./dl4', save_best_only=True)
    hist = model.fit(x_train_std , y_train,
                     validation_data=(x_test_std, y_test),
                     batch_size=batch_size,
                     epochs=n_epoch,
                     verbose=1,
                     callbacks=[mc]) # ModelCheckpointを適用
    ```

- バッチ正規化（Batch Normalization）

  ```python
  model.add(BatchNormalization())
  ```

- ドロップアウト（Dropout）\
  最終層より前に以下を追加。

  ```python
  # 無効化比率0.5のDropout
  model.add(Dropout(rate=0.5))
  ```

- CNNの場合（[データマイニング（DM）- Python - CNN](DNET_DataMiningPythonCNN)の該当節を参照）、
  - データ拡張（data augmentation）
  - バッチ正規化（Batch Normalization）

#### モデルの保存と復元

- モデルの保存

  ```python
  # モデルはjson形式
  json_string = model.to_json()
  with open('mnist.model', 'w') as f:
      f.write(json_string)
  # パラメータはhdf5形式
  model.save_weights('param.hdf5')
  ```

- モデルの復元\
  復元後、再度コンパイルが必要になる。

  ```python
  # モデルはjson形式
  with open('mnist.model', 'r') as f:
      json_string = f.read()
  model = model_from_json(json_string)
  # パラメータはhdf5形式
  model.load_weights('param.hdf5')
  ```

### 次のステップ

- [Python - DNN](DNET_DataMiningPythonDNN)
- [Python - RNN](DNET_DataMiningPythonRNN)
- [Python - CNN](DNET_DataMiningPythonCNN)
- [Azure Machine Learningチュートリアル](MS_AzureMachineLearningTutorial)

## 参考

- [scikit-learn](DNET_ScikitLearn)
- [TensorFlow・Keras](DNET_TensorFlowKeras)

> **移行メモ**
>
> - Adam の `beta_2` の説明が「AdaGradのrho」となっていたが、AdaGrad に rho は無く、
>   指数移動平均の係数は RMSprop で導入されたものなので「RMSpropのrho」に修正した。
> - 「（0以上のfloat」「（0以上のF」など閉じ括弧の欠落を補い、表記を float に統一した。
> - `keras.layers.convolutional` / `keras.layers.pooling` / `keras.utils.np_utils` は
>   現行の Keras では廃止・移動しているが、元 Wiki の記述をそのまま残した。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [Azure Machine Learningチュートリアル](MS_AzureMachineLearningTutorial)
>   に張り替えた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, データマイニング, 深層学習, Python, Keras, TensorFlow, 勾配降下法, 過学習, Dropout
