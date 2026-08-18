# GitLab

- 戻る（OSSホスティング・サービス（`MS_OSSHostingServices.md`））
  - GitLab
  - GitHub（`MS_GitHub.md`） / GitBucket（`MS_GitBucket.md`）

## 概要

GitLab（`DNET_GitLab.md`）を参照。

> **移行メモ（元ページの状態）**: 元ページは、開発基盤部会 Wiki の\
> 「GitLab」ページへの外部リンク 1 行のみで構成されていた。\
> 当該サイトも移行対象であるため、リンク先を予約ファイル名\
> `DNET_GitLab.md` に置き換えたうえで、\
> 単独で読んでも位置付けが分かる程度の補記を追加した。

## 詳細

> **補足（3つのサービスの比較）**: 戻り先に並ぶ 3 つは、\
> いずれも Git リポジトリのホスティングだが性格が異なる。
>
> | | GitLab | GitHub | GitBucket |
> |---|---|---|---|
> | 提供形態 | SaaS / **自己ホスト（Community Edition は OSS）** | SaaS / GitHub Enterprise Server | **自己ホストのみ**（OSS） |
> | 実装 | Ruby on Rails / Go | （非公開） | **Scala（Java VM 上で動作）** |
> | CI/CD | **GitLab CI/CD を内蔵** | GitHub Actions | 外部の [Jenkins](MS_Jenkins) 等と連携 |
> | 特徴 | 課題管理・CI・レジストリ・セキュリティ検査まで一体 | エコシステムが最大 | 軽量。WAR を置くだけで動く |
>
> **閉域網の SI 案件**では、自己ホストできる GitLab または GitBucket が\
> 選ばれることが多い。\
> GitLab は CI/CD（`.gitlab-ci.yml`）とコンテナ レジストリを内蔵するため、\
> [Jenkins](MS_Jenkins)を別途立てずに\
> [CI/CD パイプライン](MS_CICDPipeline)を完結できるのが利点である。

## 参考

- GitLab\
  https://about.gitlab.com/
- GitLab CI/CD\
  https://docs.gitlab.com/ee/ci/

### 関連

- [CI](MS_CI) / [CD](MS_CD) / [CI/CD パイプライン](MS_CICDPipeline)
- [SVN vs Git vs TFS](MS_SVNvsGitvsTFS)

---

Tags: 移行, .NET開発, 構成管理ツール, CI, IaC
