# 営業コンテンツ

- [TOP](OTR_FrontPage) > [プロモーション](OTR_Promotion) > 営業コンテンツ

## 概要

当 Wiki の内容は技術寄りなので、エンドユーザ向けの PR 情報をここに纏める。

- Open 棟梁の説明 → [コンセプト](OTR_Concept)、[訴求メッセージ](OTR_KeyMessages)
- 適合するかどうか → [ターゲット](OTR_TargetSegments)、[導入前の御相談](OTR_PreAdoptionFAQ)

## 詳細

### エコシステム

#### コミュニティ

- [OSSコンソーシアム](https://www.osscons.jp/)
  - [開発基盤部会 - OSSコンソーシアム](https://www.osscons.jp/dotNetDevelopmentInfrastructure/)
- GitHub 上の Organization：[OpenTouryoProject](https://github.com/OpenTouryoProject)（[GitHub上の成果物](OTR_GitHubRepositories)）

#### オンライン・サポート情報

- Wiki：Open 棟梁 Wiki（当 Wiki）、[マイクロソフト系技術情報 Wiki](MS_FrontPage)、[開発基盤部会 Wiki](DNET_FrontPage)
- チュートリアル：[OpenTouryo Wiki（GitHub）](https://github.com/OpenTouryoProject/OpenTouryo/wiki/Home.ja)
- 利用ガイド：[OpenTouryoDocuments > 1_User_Guide](https://github.com/OpenTouryoProject/OpenTouryoDocuments/tree/master/documents/1_User_Guide)
- エージェント向け：[OpenTouryoCodingAgentAssets](https://github.com/OpenTouryoProject/OpenTouryoCodingAgentAssets)（処理方式ごとのスキル）
- 掲示板：[OpenTouryoProject - Google グループ](https://groups.google.com/forum/#!forum/opentouryoproject)

詳しくは[サポートについて](OTR_Support)を参照。

#### オンライン・コンテンツ

| 種類 | リンク | 備考 |
| --- | --- | --- |
| 部会ブログ | [開発基盤部会 Blog - OSSコンソーシアム](https://www.osscons.jp/dotNetDevelopmentInfrastructure/Blog/) | |
| NuGet | [NuGet Gallery - OpenTouryo](https://www.nuget.org/packages?q=OpenTouryo) | 2017 年 10 月から登録。ダウンロード件数から開発のアクティビティを観測できる |
| SlideShare | [Presentations on SlideShare](https://www.slideshare.net/daisukenishino/presentations) | 概要説明・機能紹介・コンセプト資料 |
| YouTube | [Open棟梁 - YouTube](https://www.youtube.com/playlist?list=PLBLCf3w5hsJcniuqCDE1U_p7_SHmWnHV5) | [動画コンテンツ](OTR_VideoContents) |

- NuGet により、パッケージ・マネージャーを使った迅速な環境作成ができる。\
  大規模開発などでは、ローカルのパッケージ・ソースに切り替えたり、パッケージ・マネージャーを外したりすることもできる。

#### メール問い合わせ

ws-dotNetDevInfra-contact@osscons.jp

### メリット／デメリット

#### メリット

- **OSS であること**
  - 企業として DISCON（中断）になっても、OSS は継続できる。
  - 将来のマイグレーション時に、最新バージョンを適用できる。
  - Apache License 2.0：製作物の商用利用が可能、改修が可能（コピーレフトではない）、ライセンス・フィーは無償。
  - 透明性が高い：ソースコード、サポート技術文書、ロードマップ、バグ情報などがインターネット上で共有される。
- **セルフ・サポートが可能**：オンライン・サポート情報とオンライン・コンテンツを使う（[サポートについて](OTR_Support)）。
- **SIer のノウハウを流用できる**：SIer の治工具として開発されており、内製化にも適合する。
- **コーディング・エージェントと相性が良い**：方式が先に決まっていて、エージェント向けの文書・スキルもある（[訴求メッセージ](OTR_KeyMessages)）。

#### デメリット

自セグメントに適合しない場合、デメリットになる。[ターゲット](OTR_TargetSegments)を確認すること。

### 習得について

- リードエンジニア（立上げ・テンプレート化を行う）には、Visual Studio と .NET の一般的な知識が必要。
- リードエンジニアのファーストステップは、チュートリアル・利用ガイドを使って 3 日程度。
- リードエンジニアがプロジェクト・テンプレートを作成した後は、画面と DBMS の間の項目移送を実装するレベルのスキルで開発できる。
- コーディング・エージェントを使う場合も、この分担は同じである。\
  テンプレートを作り方式を決めるのはリードエンジニアで、エージェントはテンプレートの中を埋める。

### 保守・改修のイメージ

- 本開発基盤は、リポジトリなどからの自動生成を主体としていない。
- そのため、新規開発時も保守・改修時も開発ツールの使い方は大きく変わらず、IDE（Visual Studio）標準のエクスペリエンスで開発できる。

### ニュース・リリース

- [.NETアプリケーション開発用フレームワークをOSSとして公開 - 日立ソリューションズ（2014-04-23）](https://www.hitachi-solutions.co.jp/company/press/news/2014/0423.html)
- [大林組の営業情報システムを再構築し、情報共有と業務効率向上を実現 - 日立ソリューションズ（2017-03-30）](http://www.hitachi-solutions.co.jp/company/press/news/2017/0330_2.html)

## 参考

- [評価](OTR_Evaluation)
- [提案のポイント](OTR_ProposalPoints)
- [適用効果](OTR_ApplicationEffects)

---

Tags: 再構築
