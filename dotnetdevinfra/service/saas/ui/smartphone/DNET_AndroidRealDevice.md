# Androidの実機

- 戻る
  - [Android](DNET_Android)
  - [Androidのデプロイ](DNET_AndroidDeployment)

## 概要

- [リリース](#リリース)のデプロイ先。
- 若しくは[デバッグ](#デバッグ)のデプロイ先。

## 詳細

### リリース

#### Google Play (公式ストア)

- Google Play (公式ストア)（[Androidのデプロイ](DNET_AndroidDeployment)の該当節を参照）

#### サイドローディング（ダウンロード リンク）

- サイドローディング（ダウンロード リンク）（[Androidのデプロイ](DNET_AndroidDeployment)の該当節を参照）

### デバッグ

#### サイドローディング（ADBでインストール）

- サイドローディング（ADBでインストール）（[Androidのデプロイ](DNET_AndroidDeployment)の該当節を参照）

### 通信

[リリース](#リリース)、[デバッグ](#デバッグ)を問わず。

#### Wi-Fi、4G/LTE

Wi-Fi、4G/LTE通信は可能。

#### ホストとの通信

- 基本的にホストと通信不可の模様。
- 基本的にWi-Fi経由で通信すればイイ。

## 参考

- Windows 10 × Visual Studio 2015 で\
  Android実機デバッグ（Xamarin） - Windows系のあれこれ\
  http://shunsukekawai.hatenablog.com/entry/2015/10/13/184522

- How can I access my localhost from my Android device? - Stack Overflow\
  https://stackoverflow.com/questions/4779963/how-can-i-access-my-localhost-from-my-android-device

> **移行メモ**
>
> - 元 Wiki では見出しそのものが他ページへのリンクになっていたが、
>   GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   同一ページ内のアンカは見出しから生成されるアンカに張り替え、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。

---

Tags: 移行, Android, 実機, デプロイ, Google Play, サイドローディング, ADB, Wi-Fi
