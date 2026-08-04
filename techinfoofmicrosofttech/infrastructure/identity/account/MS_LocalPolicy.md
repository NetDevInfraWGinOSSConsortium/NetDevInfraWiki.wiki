# ローカル・ポリシー

- [TOP](MS_FrontPage) > [インフラストラクチャ](MS_Infrastructure) > [Windows](MS_Windows) > [Windows OSの基礎的トピック](MS_WindowsOSBasicTopics)
  - [ACL・ACE](MS_ACLandACE)
  - [アカウント](MS_Account)
  - ローカル・ポリシー

## 概要

ドメインに参加しないコンピューターに[グループ・ポリシー](MS_GroupPolicy)的な機能を提供。

## 詳細

> **移行メモ**: 元 Wiki の「詳細」節は見出しのみで内容が未記載。

補足として、実務上の要点を記す。

- ローカル グループ ポリシー エディター（`gpedit.msc`）で編集する。
  - Windows の Home エディションには同梱されない。
- 「ローカル セキュリティ ポリシー」（`secpol.msc`）は、
  上記のうちセキュリティ設定に絞った管理ツール。
- ドメイン参加時は、**ドメインのグループ ポリシーが優先**される
  （適用順は ローカル → サイト → ドメイン → OU の順で、後勝ち）。

## 参考

- [グループ・ポリシー](MS_GroupPolicy)

---

Tags: セキュリティ, Windows
