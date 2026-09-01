# CodePush

- 戻る
  - [.NETとスマホ](MS_DotNetAndSmartphone)
  - [Visual Studio App Center](MS_VisualStudioAppCenter)

## 概要

- .NET ではないが、Microsoft のサービス。

- Microsoft 社が開発している
  - OTA アップデートをサポートするためのプラットフォーム
  - [Cordova](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?Cordova%20%28PhoneGap%29) と\
    [React Native](https://dotnetdevelopmentinfrastructure.osscons.jp/index.php?ReactNative)を\
    サポートしている

> **補足（OTA アップデートの意味）**: OTA（Over The Air）アップデートは、\
> **アプリ ストアの審査を通さずにアプリの中身を差し替える**仕組みである。\
> Cordova / React Native は画面と処理の大半が **JavaScript バンドル**として\
> 実装されるため、ネイティブ部分を変えない修正であれば\
> そのバンドルだけを配信して更新できる、という理屈になっている。\
> 緊急のバグ修正を即日反映できる点が最大の利点だった。

## 詳細

> **移行メモ（未記述）**: 「詳細」節は元ページでも「...。」のみで、\
> 内容が書かれていない。

> **補足（サービスは終了した）**: CodePush は\
> [Visual Studio App Center](MS_VisualStudioAppCenter)に統合されたのち、\
> **App Center 自体が 2025 年 3 月に提供終了**した。\
> 現在の移行先は次のとおり。
>
> | 用途 | 移行先 |
> | --- | --- |
> | React Native の OTA | **Expo Updates**、**Microsoft の code-push-server**（OSS として公開） |
> | 配布・クラッシュ解析 | App Center Analytics/Diagnostics → **Firebase**、**Sentry** |
> | ビルド / CI | **GitHub Actions**（[GitHub Actions](MS_GitHubActions)）、Bitrise |
>
> なお、OTA アップデートは **各ストアの規約に抵触しうる**点にも注意が要る\
> （Apple は「アプリの主目的を変えない範囲」に限って認めている）。

## 参考

- ハイブリッドアプリをリアルタイム更新できる「CodePush」の使い方 - WPJ\
  https://www.webprofessional.jp/push-code-updates-to-apps-instantly-with-codepush/

- Monaca/Cordova で CodePush を使ってみる - Qiita\
  https://qiita.com/lethe2211/items/5244a68e9bafb8ff5c22

### 本 Wiki 内

- [.NETとスマホ](MS_DotNetAndSmartphone)
- [Visual Studio App Center](MS_VisualStudioAppCenter)

---

Tags: UIサブシステム
