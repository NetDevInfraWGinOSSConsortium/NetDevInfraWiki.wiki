# JupyterLab

- 戻る（[統合開発環境 (IDE)](DNET_IDE)の該当節）
  - [Jupyter Notebook](DNET_JupyterNotebook)
  - JupyterLab

## 概要

[Jupyter Notebook](DNET_JupyterNotebook)の後継で、「Jupyter Lab」ではなく「JupyterLab」なので注意。

## 詳細

### 機能

[Jupyter Notebook](DNET_JupyterNotebook)に、以下の機能が追加されている。

- 管理機能の左メニュー化
- ”Settings"で細かい設定が可能になった
- ターミナル・コンソール画面の表示を容易にできるようになった
- 複数タブを同時に開いて並列に並べて作業ができるようになった
- セルをドラッグ＆ペーストで簡単に移動できるようになった
- その他、Node.jsベースの新extensionが追加可能になった

### インストール

#### Python

[Jupyter Notebook](DNET_JupyterNotebook)の該当節を参照。

#### JupyterLab のインストール

- インストール

  ```
  >pip install jupyterlab
  ```

- pipのアップデート\
  （WARNINGが出たので）

  ```
  >pip install --upgrade pip
  ```

- アップデート

  ```
  >pip install -U jupyterlab
  ```

#### Dockerを使う

[Jupyter Notebook](DNET_JupyterNotebook)の該当節と同じ。

### 起動～終了

[Jupyter Notebook](DNET_JupyterNotebook)の該当節を参照。

#### 起動

- 基本的に[Jupyter Notebook](DNET_JupyterNotebook)と同じだが、ログイン後に以下にアクセスする。

  > http://127.0.0.1:8888/lab

- ちなみに、[Jupyter Notebook](DNET_JupyterNotebook)に戻る場合は、lab → treeに変更する。

  > http://127.0.0.1:8888/tree

#### 実行

基本的に[Jupyter Notebook](DNET_JupyterNotebook)と同じだが、以下が異なる。

- ランチャー画面で Notebook -> Python 3 (ipykernel) を選択する。
- Pythonのコンソールや、LinuxのTerminalも選択可能。

#### 終了

[Jupyter Notebook](DNET_JupyterNotebook)と同じ

### 使用例

[Jupyter Notebook](DNET_JupyterNotebook)の該当節を参照。

## 参考

### Qiita

- JupyterLabのすゝめ\
  https://qiita.com/kirikei/items/a1639954ce5ccaf7ac3c
- DockerでJupyterLab環境を作る\
  https://qiita.com/plumfield56/items/335cad3b58afe55f6529

> **移行メモ**
>
> - 「新extensionが追加かのうになった」→「追加可能になった」に修正した。
> - 「インストール」配下の見出し「JupyterLab」はページ名と重複し
>   GitHub Wiki でアンカが衝突するため、「JupyterLab のインストール」とした。
> - 元 Wiki の「戻る」の並びで JupyterLab が HTML 実体参照（`&#74;upyterLab`）で
>   書かれていたが、これは PukiWiki のページ内リンク自動生成を避けるための
>   記法と思われるため、通常の文字列に戻した。

---

Tags: 移行, JupyterLab, Jupyter Notebook, Python, ノートブック, 統合開発環境
