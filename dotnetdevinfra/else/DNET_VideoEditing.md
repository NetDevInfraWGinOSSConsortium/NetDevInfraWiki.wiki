# 動画編集

- 戻る（[動画関連](DNET_Video)）
  - [動画作成](DNET_VideoCreation)
  - 動画編集
  - [動画音声の翻訳](DNET_VideoTranslation)

## 概要

- 初心者には難しいが、エンジニアなら使えそうな、[AviUtl](#aviutl)が良さそう。

- ただ、専門でもないしやってられないと言う人には[VSDC](#vsdc)が良さそう。

- [Youtube 動画エディタ](#youtube-動画エディタ)
  - Youtubeにアップロードした動画に限定されるが、
  - サービスが利用可能であるようなら、コチラの方が使い易い。
  - ただし、処理の速度が遅い（保存に時間がかかる）。

## 詳細

### AviUtl

#### 導入

- AviUtl初心者が最初に読むべきページ【導入から使い方まで】\
  https://aviutl.info/intro/

#### 分割

基本的な事項は以下を参照。

- 【AviUtl】動画を再圧縮なし(無劣化)で編集＆エンコードする方法\
  https://aviutl.info/saiassyukunasi/

キーフレームを選択するのに再生機能が欲しい場合は以下を参照。

- 【AviUtl】本体ウィンドウの各機能の解説【全ボタン | タイトルバー意味】\
  https://aviutl.info/honntai-winndou/

#### 結合

下記、参考（別プラグイン）の「追加読み込み」\
を行った後は、[分割](#分割)と同じプラグイン・操作で結合が可能。

- 参考\
  http://cyoroq.blog.fc2.com/blog-entry-7.html

### VSDC

#### 導入

https://www.videosoftdev.com/free-video-editor/download

#### 分割

https://www.videosoftdev.com/jp/how-to-split-video-file

- VSDCを起動し「コンテントをインポートする」を選択して、

- 動画ファイルを選択してインポートする。

- 「プロジェクトのエクスポート」メニューで、\
  「マーカーの設定」ボタンをクリック

- 「切り取りと分割」ポップアップ・ウィンドウを開き、

  - 「マーカーの追加」ボタンをクリックして、\
    ファイルを分割したい場所にマーカーを配置。

  - 「変更の適用」をクリックしてポップアップを閉じる。

- 「プロジェクトのエクスポート」メニューでエクスポートする。
  - 「追加設定」タブの「マーカーで分割」チェック・ボックスをオン
  - 出力プロファイルを選択
  - 出力する範囲も指定可能。

#### 結合

https://www.videosoftdev.com/jp/how-to-merge-several-video-files

- VSDCを起動し「コンテントをインポートする」を選択して、

- １つ目の動画ファイルを選択してインポートする。

- 「編集」メニューの「シーン」タブに\
  ２つ目の動画ファイルをD&Dして２つの動画を１つのレイヤ上で結合する。

- 「プロジェクトのエクスポート」メニューでエクスポートする。
  - 出力プロファイルを選択
  - 出力する範囲も指定可能。

#### 合成

https://www.videosoftdev.com/jp/video-side-by-side-prev

#### モザイク

https://www.videosoftdev.com/jp/how-to-apply-a-video-mask-tool

- VSDCを起動し「コンテントをインポートする」を選択して、

- 動画ファイルを選択してインポートする。

- 「編集」メニューから、動画エフェクト → フィルタ → 透過性ロゴを選択。

- モザイクの位置と範囲を設定する（複数モザイクを追加可能）。

- 「プロジェクトのエクスポート」メニューでエクスポートする。
  - 出力プロファイルを選択
  - 出力する範囲も指定可能。

- 参考
  - https://media.tebiki.jp/061

### Youtube 動画エディタ

以下で、アップロードした動画を事後編集できる。

- 動画と動画設定を編集する - YouTube ヘルプ\
  https://support.google.com/youtube/topic/9257530?hl=ja

サ終（2017年に廃止）という話もあったが、\
現在、使えるようになっている模様。

#### 動画をカットする

https://support.google.com/youtube/answer/9057455?hl=ja

#### 動画にぼかしをかける

https://support.google.com/youtube/answer/9057652?hl=ja

#### 注意点

- [カット](#動画をカットする)と[ぼかし](#動画にぼかしをかける)は同時にできない。\
  （カット後に、ぼかしを追加するのが良さそう）

- 編集しても、オリジナルの動画はサーバに保持されているらしい。

- この場合、\
  [新たに保存し直す]として[元の動画を削除]をチェックすると、\
  オリジナルの動画は削除され、編集後のデータのみとなる模様。
  - ただし、[新たに保存し直す]と編集後の動画のURLは別になる。
  - 情報漏えいの懸念がある場合は、\
    コチラの機能を利用すると良いのではないだろうか？

## 参考

- AviUtlの易しい使い方 | AviUtlを中心に動画のことを解説するサイトです。\
  https://aviutl.info/

### [動画コンテンツ](DNET_VideoContent)

### Wikipedia

- AviUtl\
  https://ja.wikipedia.org/wiki/AviUtl
- VSDCフリービデオエディタ\
  https://ja.wikipedia.org/wiki/VSDCフリービデオエディタ

---

Tags: 移行, 動画, 開発基盤
