# Java

- [TOP](DNET_FrontPage)
- 戻る（[FrontPage](DNET_FrontPage)）

## 概要

- **所謂一つのJava**
- **30億のデバイスで走るJava**
- ココのスコープはOracleのJavaの範囲内
- ソレ以外のスコープは[Java有償化について調べてみた。](DNET_JavaLicensing)を参照

## 詳細

### コンポーネント

#### パッケージ（規約）

##### Java SE

**標準パッケージ**（バージョン2から5までの表記は、J2SE）

- **JavaBeans**
  - Javaで書かれた再利用可能なソフトウェアコンポーネントまたはその技術仕様

- **Java Database Connectivity (JDBC)**
  - Java とRDBMS の接続のためのAPI

##### Java EE

**サーバ用パッケージ**（バージョン2から5までの表記は、J2EE）

- **Java Servlet**
  - Javaで作成されたCGIプログラム及びその仕様
  - Java EEの一機能という位置付け

- **JavaServer Pages (JSP)**
  - Java Servletに同梱された機能
  - HTML内にJavaのコードを埋め込んでおき、Webサーバで動的にWebページを生成してクライアントに返す技術

- **Enterprise JavaBeans**
  - JavaBeans仕様と同様のものを、サーバサイドのネットワーク分散型ビジネスアプリケーションで実現した仕様

##### Java ME

**組込み用パッケージ**（バージョン2から5までの表記は、J2ME）

#### JDK/JRE

Java SE等は規約でそれを実装したのがJDK/JRE

- **JDK**：Java開発キット(環境)。Javaでプログラムを作るとき必要（JREを同梱）
- **JRE**：Java実行環境。Javaで作られたプログラムを実行するとき必要（JVMを同梱）
- **JVM**：Java言語で作られたプログラムを実行するためのソフトウェア

### リリース

#### Java SE 8 (2014年3月18日)

- 2014年3月4日に仕様が規定
- JDK 8 は2014年3月18日にリリースされた
- Java ME 8 は2014年4月30日にリリースされた
- **長期サポート（LTS）版**として広く採用

#### Java SE 9 (2017年9月21日)

- Java SE 9 は 2017年9月21日にリリースされた

**リリースモデル変更：**
- タイムベースのリリースモデルへと移行
  - 新機能の完成を待ってメジャーバージョンアップから、
  - **毎年3月と9月の年2回メジャーバージョンアップ**へ変更
  - アップデート・リリースは1月、4月、7月、10月

**サポートサイクル：**
- サポート期間は、次のメジャーバージョンが出るまでの間（≒non-LTS）

#### Java SE 10 (2018年3月20日)

- 新リリースモデルによる初リリース
- 無償で入手可能な最後のメジャーバージョン

#### Java SE 11 (2018年9月25日)

- リリースモデル変更後の初LTSリリース
- **Oracle JDKが有償化**（商用利用時）
- OpenJDKが主流に

#### Java SE 12〜16

- 半年ごとのリリース
- Non-LTSバージョン

#### Java SE 17 (2021年9月14日)

- **LTS版**
- 多くの企業がJava 8/11から移行

#### Java SE 18〜20

- Non-LTSバージョン

#### Java SE 21 (2023年9月19日)

- **最新のLTS版**
- Virtual Threads（軽量スレッド）
- Pattern Matching for switch
- Record Patterns

## 参考

### Wikipedia

- [Java](https://ja.wikipedia.org/wiki/Java)
- [Javaバージョン履歴](https://ja.wikipedia.org/wiki/Java%E3%83%90%E3%83%BC%E3%82%B8%E3%83%A7%E3%83%B3%E5%B1%A5%E6%AD%B4)
- [Java Platform, Standard Edition](https://ja.wikipedia.org/wiki/Java_Platform,_Standard_Edition)
- [Java Platform, Enterprise Edition](https://ja.wikipedia.org/wiki/Java_Platform,_Enterprise_Edition)
- [Java Platform, Micro Edition](https://ja.wikipedia.org/wiki/Java_Platform,_Micro_Edition)
- [Java Runtime Environment](https://ja.wikipedia.org/wiki/Java_Runtime_Environment)
- [Java Development Kit](https://ja.wikipedia.org/wiki/Java_Development_Kit)

### 関連ページ

- [Javaを書いてみる。](DNET_TryJava)
- [Java有償化について調べてみた。](DNET_JavaLicensing)

---

Tags: 移行, Java, JDK, JRE, プログラミング言語