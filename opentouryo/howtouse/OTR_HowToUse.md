# 使い方

- [TOP](OTR_FrontPage) > 使い方
  - [マーケティング](OTR_Marketing)
  - [プロモーション](OTR_Promotion)
  - [リリース](OTR_Release)

## 概要

Open 棟梁の使い方を整理する。

- アプリケーションの作り方（テンプレートの使い方）は、チュートリアルを参照する。
  - [Home · OpenTouryoProject/OpenTouryo Wiki](https://github.com/OpenTouryoProject/OpenTouryo/wiki)
  - [日本語 Home](https://github.com/OpenTouryoProject/OpenTouryo/wiki/Home.ja)
- 本カテゴリでは、チュートリアルで扱わない **API 単体レベルの利用方法**（部品・機能ごとの使い方）を扱う。

## 詳細

各ページには、コーディング・エージェントに任せる場合に使わせるスキル（[OpenTouryoCodingAgentAssets](https://github.com/OpenTouryoProject/OpenTouryoCodingAgentAssets)）と、\
レビューで確認すべき点も記載している。

### FAQ

- [FAQ](OTR_FAQ)（P 層・B 層・D 層・その他・大規模案件導入・コーディング・エージェント）

### はじめに（エージェントとの開発）

- [コーディング・エージェント用アセットの導入](OTR_CodingAgentAssets)
- [仕様駆動の開発（spec → plan → 実装）](OTR_SpecDrivenDevelopment)
  - [テスト先行の開発（テスト仕様 → Red → Green）](OTR_TestFirstDevelopment)
- [新規プロジェクトのセットアップ](OTR_ProjectSetup)
  - [サンプルの変形](OTR_ProjectTransform)
- [親クラス2 のカスタマイズ](OTR_Base2Customize)（纏め者向け・プロジェクト方針の確認）
  - [テーブル駆動制御（権限・状態・閉塞・多言語化）](OTR_TableDrivenControl)

### 設計の地図

- [処理シーケンス](OTR_ProcessingSequence)（UOC がどの順で呼ばれるか）
- [画面の構成](OTR_ScreenComposition)
- [データアクセス設計](OTR_DataAccessDesign)
- [タイムアウト値の設計](OTR_TimeoutValues)
- [同時実行性のチューニング](OTR_ConcurrencyTuning)
- [文字コード・エンコーディング](OTR_CharacterEncoding)
- [コメント規約](OTR_CommentConvention)

### B 層・D 層

- [B層（業務ロジック層）の実装](OTR_BusinessLogicLayer)
  - [トランザクション制御](OTR_TransactionControl)
- [D層（データアクセス層）の実装](OTR_DataAccessLayer)
  - [静的パラメタライズド・クエリ](OTR_StaticParameterizedQuery)
  - [動的パラメタライズド・クエリ](OTR_DynamicParameterizedQuery)
  - [D層自動生成ツール](OTR_DaoGenerator)

### 処理方式

- [例外処理方式](OTR_ExceptionHandling)
- [ログ出力方式 (log4net)](OTR_LoggingLog4net)
  - [ログ出力方式 (NLog)](OTR_LoggingNLog)
- [メッセージ定義](OTR_MessageDefinition)
- [外部パラメタ（構成）](OTR_ConfigParameter)
- [入力値のチェック](OTR_InputValidation)
- [認証とユーザ情報](OTR_Authentication)
- [国際化（多言語化）](OTR_Internationalization)
- [キャッシュ制御](OTR_CacheControl)
- [一覧ページ制御方式](OTR_ListPaging)

### 性能・運用

- [性能設計](OTR_PerformanceDesign)
- [ログ分析](OTR_LogAnalysis)
- [動的パラメタライズド・クエリ分析ツール](OTR_DPQueryTool)

### 共通部品

- [共通部品](OTR_CommonParts)

### P 層

- [P層（ASP.NET Web Forms）の実装](OTR_PLayerWebForms)
  - [画面遷移制御](OTR_ScreenTransition)
  - [不正操作防止](OTR_IllegalOperationPrevention)
  - [ダイアログ表示機能（Web Forms）](OTR_WebFormsDialog)
- [CRUD 画面（テーブル・メンテナンス）](OTR_CrudScreens)
- [P層（ASP.NET MVC）の実装](OTR_PLayerMVC)
- [P層（Windows Forms）の実装](OTR_PLayerWinForms)
  - [リッチクライアントの非同期呼び出し](OTR_RichClientAsync)
- [状態管理](OTR_StateManagement)
- [ファイルのアップロード](OTR_FileUpload)
- [ファイルのダウンロード](OTR_FileDownload)

### バッチ

- [バッチ処理方式](OTR_BatchProcessing)
- [DataTable によるバッチ更新](OTR_BatchUpdate)

### 連携

- [OAuth2 / OIDC クライアント](OTR_OAuth2Client)
- [Web API（リソースサーバとクライアント）](OTR_WebAPI)
- [通信制御（サービス・インターフェイス）](OTR_ServiceInterface)

### セキュリティ

- [脆弱性対策のポイント](OTR_VulnerabilityCountermeasurePoints)
- [区間偽装のサンプル](OTR_IntervalImpersonationSample)

### .NET・コンテナ

- [.NET版の初期化処理](OTR_DotNetCoreInitialization)
- [Docker対応](OTR_DockerSupport)

### パッケージ・リリース

- [NuGet導入、NuGet登録](OTR_NuGetIntroduction)
- [Open棟梁のバージョン番号付与ポリシー](OTR_VersioningPolicy)
- リリース情報・リリース手順・バージョンアップは、[リリース](OTR_Release)を参照

## 参考

- [OpenTouryoProject/OpenTouryo - GitHub](https://github.com/OpenTouryoProject/OpenTouryo)
- [NuGet Gallery | Packages matching OpenTouryo](https://www.nuget.org/packages?q=OpenTouryo)

---

Tags: 再構築
