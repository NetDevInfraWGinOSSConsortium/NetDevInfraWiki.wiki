# Eclipse

- 戻る
  - [Java開発](DNET_TryJava)
  - [Android開発](DNET_AndroidDevelopment)
  - [統合開発環境 (IDE)](DNET_IDE)

## 概要

IBMの共通プラットフォームの開発という基本構想の下\
開発された高機能なOSSの[統合開発環境 (IDE)](DNET_IDE)の一つ。\
現在は様々な団体や開発者を対等に扱い、Javaを中心とした、\
オープンな言語を使用した開発に対応する（プラグインをインストール）。

- [Java開発](DNET_TryJava)で使用する[統合開発環境 (IDE)](DNET_IDE)

- SIer御用達だが、昨今、陳腐化が目立って来ている。

- プラグインがかなりたくさん出回っているので、
  - Objective-C / Swift と [C#](MS_CSharp)（≒ Apple、MS言語）\
    以外なら、ほぼ全ての言語に対応できるが、
  - 昨今、Eclipseを使うか？と言えば微妙らしい。

## 詳細

### インストール

- Eclipse Downloads\
  https://www.eclipse.org/downloads/

- ここからEclipse最新版（現時点ではOxygen）\
  のインストーラーをダウンロードする。

  > eclipse-inst-win64.exe

- ダブルクリックしてデフォルトでインストールする。
  - Eclipse IDE for Java EE Developersを選択する。
  - 最後、LAUNCHを押下してEclipseを起動する。

### 日本語化

- Pleiades - Eclipse、IntelliJ などの日本語化プラグイン\
  https://mergedoc.osdn.jp/
- Eclipseを日本語化する手順 | ITSakura\
  https://itsakura.com/eclipse-pleiades

### Android開発（Eclipse）

- 「Eclipse + ADT」 or 「[Android Studio](DNET_AndroidStudio)」がメジャーだったようだが、
- 2014年12月8日に[Android Studio](DNET_AndroidStudio) 1.0 の正式版がリリースされ、

- Eclipse + ADTのサポートは、2015年末までとなって、
  - [Android Studio](DNET_AndroidStudio)がデファクトになり、
  - 「Eclipse + ADT」 → 「[Android Studio](DNET_AndroidStudio)」への移行ツールも整備されている。

## 参考

- The Eclipse Foundation\
  https://www.eclipse.org/

- Eclipse (統合開発環境) - Wikipedia\
  https://ja.wikipedia.org/wiki/Eclipse_(%E7%B5%B1%E5%90%88%E9%96%8B%E7%99%BA%E7%92%B0%E5%A2%83)

- 僕がEclipseをやめてAndroid Studioを使っている10の理由 - ナカザンドットネット\
  http://blog.nkzn.info/entry/2014/03/21/015914
- EclipseのAndroidプロジェクトをAndroid Studioに移行する\
  http://note.kurodigi.com/androidstudio-import/

### Qiita

- Android再入門 〜Eclipseのことは忘れろ〜 #nds40\
  https://qiita.com/Nkzn/items/b31829890ba83a7fd618

- EclipseからAndroidStudioへの移行手順まとめ\
  http://qiita.com/konifar/items/b86c6f2e0b0d9dc4269c

### Eclipse Theia

- [Eclipse Theia](DNET_EclipseTheia)

> **移行メモ**
>
> - 元 Wiki では自ページへの PukiWiki リンク（`Eclipse`）が本文中にあったため、
>   プレーン・テキストとした。
> - 元 Wiki では見出しそのものが他ページへのリンクになっていた箇所
>   （「Eclipse Theia」）は、GitHub Wiki では見出しからアンカが生成されるため、
>   見出しをプレーン・テキストとし、リンクは直下の本文に置いた。
> - 同名の見出し（「Android開発」）が他ページ名と重複するため、
>   括弧で文脈を補って一意にした。
> - マイクロソフト系技術情報 Wiki（techinfoofmicrosofttech.osscons.jp）への
>   URL リンクは、移行済みの [C#](MS_CSharp) に張り替えた。

---

Tags: 移行, Eclipse, IDE, Java, Android, ADT, Pleiades, OSS
