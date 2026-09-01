# GitBucket

- 戻る（[OSSホスティング・サービス](MS_OSSHostingService)）
  - [GitLab](MS_GitLab)
  - [GitHub](MS_GitHub)
  - GitBucket

## 概要

→ 開発基盤部会 Wiki の GitBucket\
http://dotnetdevelopmentinfrastructure.osscons.jp/index.php?GitBucket

> **移行メモ（転送用ページ）**: 元ページの本文は、\
> 開発基盤部会 Wiki（`dotnetdevelopmentinfrastructure`）への\
> リンク 1 行のみ（558 バイト）である。\
> 内容は移行先サイト側にあるため、\
> 本ページは入口として残した。\
> なお、`dotnetdevelopmentinfrastructure` は本リポジトリへの移行を\
> 一度ロールバックしており、当該ページは未移行である\
> （TODO.md に `DNET_GitBucket` として予約していない点は、\
> 元ページがリンクではなく素の URL で書かれているためである）。

> **補足（GitBucket とは）**: **Scala 製の GitHub クローン**で、\
> WAR ファイル 1 つ（または `java -jar gitbucket.war`）で動く手軽さから、\
> **オンプレミスに閉じた Git ホスティング**を立てたい場合に使われる。\
> Issue、Pull Request、Wiki、プラグイン機構を備え、\
> GitHub 互換の API も一部持つ。
>
> 同種の選択肢としては [GitLab](MS_GitLab)（機能豊富だが重い）、\
> Gitea / Forgejo（Go 製、GitBucket に近い立ち位置）、\
> [GitHub Enterprise Server](MS_GitHub)（商用）がある。

## 参考

- GitBucket - GitHub\
  https://github.com/gitbucket/gitbucket

- 本 Wiki 内
  - [OSSホスティング・サービス](MS_OSSHostingService)
  - [GitHub](MS_GitHub) / [GitLab](MS_GitLab)

---

Tags: .NET開発, 構成管理ツール, CI, IaC
