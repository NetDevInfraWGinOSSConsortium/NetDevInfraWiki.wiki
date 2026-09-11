# LattePanda

- [戻る](DNET_Electronics)

## 概要

- [Raspberry Pi](DNET_RaspberryPi)＋node-serialで[Arduino](DNET_ArduinoWiringSketches)を制御していた場合、1ボードのこの環境（LattePanda）に移植可能。
- Windowsマシンでアプリケーション開発をして[Raspberry Pi](DNET_RaspberryPi)にアプリをインストールして動かしていたのを、\
  モニター/マウス/キーボードさえあれば「LattePanda 」1枚でコーディングできる。

## Raspberry PiとArduinoを組み合わせたようなシステム

[Raspberry Pi](DNET_RaspberryPi)でWebサーバーを動かしてブラウザベースで制御できるマシン。

- パソコン（プリエンプティブOSであるWindows NTなど）は"重くなる"現象が起きる。
- ロボットを制御している場合、実際はこのポイントでモーターを止めたいのに\
  CPU負荷が高くても重くてポイントがズレたりモーターを止めるのが遅れたりする。
- このため、[Raspberry Pi](DNET_RaspberryPi)で直接ハードは制御せずに[Arduino](DNET_ArduinoWiringSketches)を1枚かませた制御をよくさせる。

### ハードの制御はArduino

- [Arduino](DNET_ArduinoWiringSketches)はプログラムに沿ってシングル処理しかできない。
- 従って、負荷が上がって処理が遅くなると言う事がない。

### ユーザーインタフェースはRaspberry Pi

- タスクを沢山立ち上げることができる。
- しかし、タスクを立ち上げるほどCPUの負荷が上がり、\
  1つのタスクに対する処理スピードが遅くなる。

### Windows10とArduinoとの間

- I/Oは22ピン、20ピンは[Arduino](DNET_ArduinoWiringSketches)に割り当てられている。
- node-serialを使いシリアル通信で制御する。

## 参考

- KURA BASE - ArduinoUNO相乗りのWindows 10マイコンボード「LattePanda」\
  http://meiya.jp/?p=18180
- ラズパイか、こちらか、どっち？：\
  約8000円からのフルWindows 10マシン「LattePanda」、Kickstarterに登場 - ＠IT\
  http://www.atmarkit.co.jp/ait/articles/1512/15/news119.html

> **移行メモ**
>
> - 元 Wiki では見出しそのものにリンクが含まれていたが、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しはプレーン・テキストとし、リンクは本文に置いた。

---

Tags: 移行, LattePanda, Raspberry Pi, Arduino, Windows 10, シングルボードコンピュータ, 電子工作
