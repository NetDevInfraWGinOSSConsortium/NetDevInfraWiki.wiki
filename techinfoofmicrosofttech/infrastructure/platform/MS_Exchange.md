# Exchange

- [TOP](MS_FrontPage) > [プロダクト](MS_Products)
  - Exchange
  - [Microsoft Exchange Online](MS_ExchangeOnline)

## 概要

- マイクロソフトのグループウェア / 電子メール製品

- Exchange の主な機能
  - 電子メール
  - 予定表 / 連絡先などの共有
  - 携帯機器やウェブからの情報アクセスサポート
  - さらにデータ格納サポート

> **補足（オンプレミス版の現況）**: 本ページが扱うオンプレミス版\
> （Exchange Server）については、
>
> - **Exchange Server 2016 / 2019 は 2025 年 10 月にサポート終了**
> - 後継は **Exchange Server Subscription Edition（SE）** で、\
>   バージョン番号を持たない継続更新型
>
> という状況にある。\
> 新規はクラウド版が前提で、[Microsoft Exchange Online](MS_ExchangeOnline) を参照。
>
> なお、オンプレミス版は**インターネットに公開される認証入口**を持つため、\
> 過去に大規模な脆弱性の悪用（ProxyLogon / ProxyShell 等）の対象になっている。\
> 運用を継続する場合は、更新プログラムの適用が\
> [サポート切れOSの延命処置](MS_EOLOSWorkaround)で述べたのと同じ理由で\
> 特に重要になる。

> **補足（ハイブリッド構成という中間形態）**: オンプレミスとクラウドの\
> どちらか一方ではなく、**両方を共存させるハイブリッド構成**も広く使われている。\
> ディレクトリ（[Active Directory](MS_ActiveDirectory)）をオンプレミスに残したまま、\
> メールボックスを段階的に Exchange Online へ移す形が典型で、\
> [ローリング・アップグレード](MS_RollingUpgrade)と同じく\
> **移行期間中に新旧が併存する**ことが前提になる。

## 参考

- Microsoft Exchange Server - Wikipedia\
  http://ja.wikipedia.org/wiki/Microsoft_Exchange_Server

### Microsoft Exchange Online

- [Microsoft Exchange Online](MS_ExchangeOnline)

### 本 Wiki 内

- [プロダクト](MS_Products)
- [Microsoft Exchange Online](MS_ExchangeOnline)
- [SharePoint](MS_SharePoint)

> **移行メモ**: 元ページには `Tags:` 行が無かったため、\
> 同じ「プロダクト」配下の [SharePoint](MS_SharePoint) に合わせて\
> `インフラストラクチャ` を付与した。

---

Tags: インフラストラクチャ
