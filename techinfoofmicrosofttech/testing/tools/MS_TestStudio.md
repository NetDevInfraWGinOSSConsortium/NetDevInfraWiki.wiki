# Test Studio

- 戻る（[テスト](MS_Testing)）
  - Test Studio
  - [UI Automation](MS_UIAutomation)

## 概要

チョット調べたのでメモ。

- 良くなかった点。

  - 情報が英語のみで且つ少ない。解り難い。

  - API では saz ファイルを読込、機能テストが可能だが、\
    負荷テストに繋げられない（若しくはマニュアルがない）。

  - アドオンか何かで Chrome の設定が初期化されてしまった。

> **補足（`saz` とは）**: `.saz` は **Fiddler のセッション アーカイブ**\
> （キャプチャした HTTP トラフィックをまとめたファイル）である。\
> Telerik は Fiddler も擁していたため、\
> 「Fiddler で記録 → Test Studio で負荷テストに流用する」という\
> 導線を売りにしていた（参考の "Fiddler Powered Load Testing"）。\
> 元ページが「負荷テストに繋げられない」と書いているのは、\
> この導線が期待どおりに機能しなかったという評価にあたる。

> **補足（現在の状況）**: Telerik Test Studio は現在も提供されているが、\
> **Fiddler Classic は開発が終了**し（後継は Fiddler Everywhere）、\
> `.saz` を軸にした本ページの前提は変わっている。\
> また、Web の UI 自動テストは\
> **Playwright / Selenium / Cypress** といった OSS が主流で、\
> 負荷テストは **JMeter / k6 / Azure Load Testing** を組み合わせるのが\
> 一般的である（[Apache JMeter](MS_ApacheJMeter)を参照）。\
> 「記録した HTTP トラフィックを負荷シナリオに変換する」という発想自体は\
> JMeter の HTTP(S) テスト スクリプト レコーダーにも引き継がれている。

## 参考

### Telerik

- Test Studio Load Testing Tools\
  https://www.telerik.com/teststudio/load-testing

- Fiddler Powered Load Testing\
  https://www.telerik.com/campaigns/teststudio/fiddler-powered-load-testing
  - Download Trial File\
    https://www.telerik.com/download-trial-file/v2/test-studio-ultimate

- Test Studio Overview\
  https://docs.telerik.com/teststudio/
  - Import HTTP(S) Traffic\
    https://docs.telerik.com/teststudio-apis/features/record/import-http-traffic

- Test Studio Videos\
  https://www.telerik.com/videos/teststudio
  - Telerik Test Studio Videos - Load Testing\
    https://www.telerik.com/videos/teststudio/tag/load-testing

- Buy Test Studio - Automated Testing Software\
  https://www.telerik.com/purchase/teststudio

### 本 Wiki 内

- [テスト](MS_Testing)
- [UI Automation](MS_UIAutomation)

---

Tags: テスト, ツール類
