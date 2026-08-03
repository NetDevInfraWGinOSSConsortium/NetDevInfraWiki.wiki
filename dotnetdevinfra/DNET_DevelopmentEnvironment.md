# 開発環境

- [TOP](DNET_FrontPage)
- 戻る（[FrontPage](DNET_FrontPage)）

## 概要

開発環境の構築と各種ツールについて

## 詳細

### [クラウド](DNET_Cloud)環境

#### Azure

- [Azureの評価環境を入手する](MS_AzureTrialEnvironment)
- [Azure上に素早く環境を構築する](MS_AzureQuickSetup)

#### AWS

- [AWSの評価環境を入手する](DNET_AWSTrialEnvironment)
- [AWS上に素早く環境を構築する](DNET_AWSQuickSetup)

#### その他

- [VM起動後の開発環境のセットアップ](DNET_VMSetup)
- [GCEのSSDインスタンスで開発環境を作ってみた。](DNET_GCEDevEnvironment)

### ツール

#### 統合開発環境 (IDE)

- [統合開発環境 (IDE)](DNET_IDE)

**主要IDE：**
- Visual Studio
- Visual Studio Code
- IntelliJ IDEA
- Eclipse

#### 汎用開発支援ツール

- [汎用開発支援ツール](DNET_GeneralDevTools)（言語等に依存しない汎用開発支援ツール）

**カテゴリ：**
- バージョン管理：Git, GitHub, GitLab
- コンテナ：[Docker](DNET_Docker), [Kubernetes](DNET_Kubernetes)
- CI/CD：[GitHub Actions](MS_GitHubActions), Jenkins, GitLab CI/CD
- API開発：Postman, Swagger
- データベースツール：各種DBクライアント

#### テスト・ツール類の歴史

- [テスト・ツール類の歴史](DNET_TestToolHistory)

**テストの種類：**
- 単体テスト
- 統合テスト
- E2Eテスト
- パフォーマンステスト
- セキュリティテスト

#### クロスプラットフォーム開発ツール

- [クロスプラットフォーム開発ツール](DNET_CrossPlatformTools)

**対象プラットフォーム：**
- Windows / macOS / Linux
- Web / モバイル（iOS / Android）
- デスクトップ / サーバー

**主要技術：**
- Electron（デスクトップアプリ）
- [.NET Core / .NET](MS_DotNetCore)（クロスプラットフォーム対応）
- Flutter（モバイルアプリ）
- React Native（モバイルアプリ）

#### クラウド・インフラ自動化ツール

- [クラウド・インフラ自動化ツール](DNET_CloudInfraAutomation)

**Infrastructure as Code (IaC)：**
- Terraform
- Ansible
- Chef / Puppet
- [ARM テンプレート](MS_ARMTemplate)
- CloudFormation（AWS）

#### セキュリティ脆弱性対策ツール

- [セキュリティ脆弱性対策ツール](DNET_OSSSecurityTools)

**主要ツール：**
- [Dependabot](DNET_GitHubDependabot)：依存関係の脆弱性検出
- [CodeQL](DNET_GitHubCodeScanning)：静的コード解析
- OWASP Dependency-Check
- Snyk
- Trivy（コンテナスキャン）

## 開発環境のベストプラクティス

### 環境の分離

- **開発環境（Development）**：開発者の手元
- **テスト環境（Testing/Staging）**：統合テスト
- **本番環境（Production）**：エンドユーザー向け

### 環境の同一性

- コンテナ化（[Docker](DNET_Docker)）による環境の統一
- Infrastructure as Codeによる再現性
- クラウド環境の活用

### 自動化

- CI/CDパイプラインの構築
- 自動テストの実施
- 自動デプロイメント

### セキュリティ

- 脆弱性スキャンの自動化
- シークレット管理
- アクセス制御

## 開発フロー

### 典型的な開発フロー

1. **ローカル開発**
   - IDE / エディタでコード作成
   - ローカルでビルド・テスト

2. **バージョン管理**
   - Gitでコミット
   - GitHubへプッシュ
   - Pull Request作成

3. **CI/CD**
   - 自動ビルド
   - 自動テスト
   - コードレビュー

4. **デプロイ**
   - ステージング環境へデプロイ
   - 確認後、本番環境へデプロイ

### 最新の開発スタイル

- **DevOps**：開発と運用の融合
- **GitOps**：Gitを信頼できる唯一の情報源とする
- **クラウドネイティブ**：クラウドの特性を活かした設計
- **マイクロサービス**：小さなサービスの組み合わせ

## 参考

- [クラウド](DNET_Cloud)
- [Docker](DNET_Docker)
- [GitHub](DNET_GitHub)
- [Azure開発環境](MS_AzureDevEnvironment)

---

Tags: 移行, 開発環境, ツール, IDE