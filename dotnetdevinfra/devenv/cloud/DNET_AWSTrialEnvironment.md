# AWSの評価環境を入手する

- 戻る（[開発環境](DNET_DevelopmentEnvironment)、[Azureの場合](MS_AzureTrialEnvironment)、[Amazon EC2](DNET_AmazonEC2)）
  - AWSの評価環境を入手する
  - [AWS上に素早く環境を構築する](DNET_AWSQuickSetup)

## 概要

AWSの評価環境を入手する

## 詳細

### アカウント

Azure同様に、無料利用枠がある。

- AWS クラウド無料利用枠 | AWS\
  https://aws.amazon.com/jp/free/

サインアップし、ベーシックプランを選択。

- メアド、TEL No、住所やカード情報が必要。
- ただ、Azure同様に、VMサイズが限定される模様（t2.micro）。\
  また、無料利用枠の上限を超えると課金されるらしい（一応アラートはある）。

## 構成

### 手順

1. マネジメントコンソール
2. 仮想マシンを起動する
3. Microsoft Windows Server 2019 Baseを選択
4. インスタンスタイプの選択（t2.micro）
5. インスタンス作成の確認
6. 新しいキーペアを作成し秘密鍵をDL
7. 予想請求額の通知を受け取る。

### VMサイズ

今回は、開発用ではなく、t2.microを選択。

### その他、オプション

前述の[手順](#手順)では設定しなかった（おいおい弄るかも）。

- 可用性オプション（相当）
- スポット VM（相当）
- ディスクの種類（相当）
- ストレージ アカウントの種類（相当）
- 第 2 世代 VM（相当）

### 結果

#### 接続

- リンクを辿って接続を押下。
- WindowsのRDPは秘密鍵での接続オプションはないので、\
  管理画面から、password を秘密鍵で復号化して取得する。

#### 切断（停止・終了）

上限設定ができないので、利用終了後は[リソース全削除](#リソース全削除)

- インスタンスの停止\
  Azureで言う割当解除に相当

- インスタンスの終了\
  Azureで言うリソースの削除に相当
  - 全リソースが削除されるか？要確認
  - 暫く一覧に「終了済み」で表示されるが数日後に削除されるとのこと。

※ 停止・終了どちらでも課金は発生しないとのこと。

#### リソース全削除

- 以下を使用して削除する
  - AWS Cost Explorerを使用する。
  - Resource Groups & Tag EditorのTag Editorを使用する。

- 参考
  - 全リージョンから全リソースを一括検索する方法【タグエディター】 | Developers.IO\
    https://dev.classmethod.jp/articles/tag-editor-seach-allregion/

### 変更

オプションなどの変更を行う場合。

> **移行メモ**: 元ページでは「変更」節と「その他、オプション」の各項が\
> 見出しのみで本文が無い（書きかけ）。

## 参考

- Zipcode Japan - ZIP CODE\
  https://www.zipcode-jp.com/modules/zipcode/

- [Azureの評価環境を入手する](MS_AzureTrialEnvironment)
- [AWS上に素早く環境を構築する](DNET_AWSQuickSetup)
- [VM起動後の開発環境のセットアップ](DNET_VMSetup)

---

Tags: 移行, 開発環境, クラウド, AWS, 開発基盤
