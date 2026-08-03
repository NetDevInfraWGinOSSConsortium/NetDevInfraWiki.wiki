# ローカル アカウント

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [アカウント](MS_Account)
  - [SAM](MS_SAM)
  - ローカル アカウント
    - [ミラーアカウント](MS_MirrorAccount)
  - [ドメイン アカウント](MS_DomainAccount)

## 概要

ローカル [SAM](MS_SAM) ファイルで管理・登録されているアカウント。

## 詳細

> **補足**: 元 Wiki は概要 1 行のみ。補足すると、

- 有効範囲はそのコンピュータ内に閉じており、他のコンピュータからは別のアカウントとして扱われる。
- このため、ワークグループ環境で複数マシンにまたがってリソース共有する場合、\
  各マシンに同名・同パスワードのアカウントを作る運用が使われた。\
  [これがミラーアカウント](MS_MirrorAccount)。
- ビルトインのローカル アカウントには Administrator / Guest / DefaultAccount などがある\
  （[ビルトイン システム アカウント](MS_BuiltInSystemAccounts) も参照）。
- ドメインに参加していても、ローカル アカウントは残り、ローカル ログオンに使用できる。

---

Tags: セキュリティ, アカウント, Windows
