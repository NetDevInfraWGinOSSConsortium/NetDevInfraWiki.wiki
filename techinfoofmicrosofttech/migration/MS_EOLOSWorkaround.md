# サポート切れOSの延命処置

- [TOP](MS_FrontPage) > [移行・マイグレーション](MS_Migration) > [各種、技術毎の移行性](MS_MigratabilityByTechnology)
  - サポート切れOSの延命処置

## 概要

最近、Windows XP, Server 2003 のサポート終了で色々あるようですのでサマリしました。

> **移行メモ（記述時点）**: 本ページの「最近」は、\
> Windows XP（2014 年 4 月）／ Windows Server 2003（2015 年 7 月）の\
> サポート終了を指している。以降の EOL（Windows 7 = 2020 年 1 月、\
> Windows Server 2012 / 2012 R2 = 2023 年 10 月、Windows 10 = 2025 年 10 月）でも\
> **同じ構図が繰り返されている**ため、以下の整理は現在も通用する。

- 参考
  - Windows Server 2003のサポート終了に伴う注意喚起：IPA 独立行政法人 情報処理推進機構\
    http://www.ipa.go.jp/security/announce/win2003_eos.html
  - ITpro
    - 日経コンピュータReport - 2014年もWindows XPは延命可能？\
      http://itpro.nikkeibp.co.jp/article/COLUMN/20130510/476133/
    - NOW - 延命か、移行か、Windows Server 2003サポート終了サービスが始まる\
      http://itpro.nikkeibp.co.jp/atcl/column/14/560135/082700031/

## 移行（基本）

- サポート切れに伴いセキュリティ更新プログラムが提供されなくなるため、\
  脆弱性を悪用した攻撃に遭う可能性が高まり、情報漏洩やウィルス蔓延などの問題を引き起こす。

- ウィルス対策ソフト（ブラックリスト型）を適用していても、\
  未知のウィルスには効果が無いため既知の脆弱性は問題となる。

- このため、基本的には、当該 OS の利用者はサポート期間内に\
  サポートが継続している新しいバージョンの OS への移行を行う。
  - [サーバ更改（バージョン・アップ移行）](MS_ServerReplacement)

> **補足（「延命」より「移行」が原則である理由）**: 本ページの構成が示すとおり、\
> 延命はあくまで**例外**である。理由は、\
> **脆弱性は時間とともに増える一方だが、延命策の効果は増えない**ため。\
> パッチが出なくなった OS では、公開された脆弱性がそのまま残り続けるので、\
> 延命期間が延びるほどリスクは単調に上昇する。\
> 延命を選ぶ場合は、必ず**移行完了の期限**とセットで決めること。

## 延命（例外）

### リスク対策

以下の様なリスク対策があります。

- Microsoft のカスタムサポートの適用（非常に高額）

- セキュリティ対策製品の適用
  - ウィルス対策ソフト\
    ホワイトリスト方式が堅い模様。
    - ホワイトリスト方式\
      必要なサービス以外をロックダウンしたり実行を防止する。
    - ふるまい検知方式\
      パターンファイルではなくふるまいからウィルスを検出する。

  - 仮想パッチ\
    仮想化基盤や下位スタックで問題のある通信をブロックする。

- 社内セキュリティポリシーが適用されている社内 LAN からの切り離し。

> **補足（カスタムサポートは ESU として制度化された）**:\
> 本ページの言う「Microsoft のカスタムサポート」は、その後\
> **ESU（Extended Security Updates、拡張セキュリティ更新プログラム）** として\
> 制度化されている。特徴は次のとおり。
>
> - **年単位の有償契約**で、通常は**年を追うごとに価格が上がる**\
>   （長く延命するほど割高になる設計で、移行を促す意図がある）
> - **最長 3 年**が上限（Windows 7 / Server 2008 など）
> - 提供されるのは **「緊急」「重要」の修正のみ**で、\
>   機能追加・新規ハードウェア対応・仕様変更の要望は対象外
> - Azure 上で稼働させる場合は追加費用なしで提供される、といった例外がある
>
> なお Windows 10 では、**個人向けにも ESU が提供された**点が従来と異なる。\
> いずれにせよ「有償で猶予を買う」性格は変わらないため、\
> 上記の**期限とセットで決める**という原則が効く。

> **補足（ネットワーク分離は効くが万能ではない）**: 「社内 LAN からの切り離し」は\
> 延命策の中で最も費用対効果が高いが、\
> **USB メモリ経由・保守端末経由の感染**は防げない。\
> 分離した端末ほど更新もウィルス対策定義の配布も止まりがちなので、\
> 「分離したから安全」ではなく、**持ち込み媒体の統制**まで含めて設計すること。

### 製品・ソリューション

Web で検索した情報の列挙。

> **移行メモ**: 以下は元ページ記述時点（2015 年前後）に収集された\
> リンク集であり、**現在はリンク切れ・提供終了のものが多い**。\
> 当時どのような延命ソリューションが提供されていたかの記録として残す。

#### 製品

- Symantec Endpoint Protection (SEP) 企業向けセキュリティソフト\
  http://www.symantec-smb-solutions.com/jp/sep-security/top

- どうしても移行できないWindows Server 2003を使い続けるために\
  サポート終了後のサーバセキュリティ対策 トレンドマイクロ\
  http://www.trendmicro.co.jp/jp/business/products/win2003-eos/index.html

- WindowsXPを延命し、継続利用する方法｜ITトレンド\
  http://it-trend.jp/sp/xp-extend

- どうする？ Windows XP 延長サポート終了後のセキュリティ対策\
  http://www.ffri.jp/special/win_xp.htm

#### ソリューション

- ITpro
  - ニュース - ［ITpro EXPO 2014］日本MSがWindows Server 2003からの移行策を展示\
    http://itpro.nikkeibp.co.jp/atcl/news/14/101501399/?k3
  - ニュース - 日立システムズ、Windows Server 2003の脆弱性対策を目的とした仮想サーバー環境\
    http://itpro.nikkeibp.co.jp/atcl/news/14/071400016/
  - ニュース - 最短2日でWindows Server 2003を移行、富士ソフトがサービスを開始\
    http://itpro.nikkeibp.co.jp/atcl/news/14/082500548/

- 日立
  - サポート終了OSソリューション for Windows\
    http://www.hitachi-solutions.co.jp/lifesupport/
  - 「Microsoft® Window® XP」延命対策：セキュリティ：株式会社日立システムズ\
    http://www.hitachi-systems.com/solution/s105/yarai/xp/

- NEC
  - Windows XPシステム延命サービス Windows Embeddedソリューション\
    http://jpn.nec.com/embedded/products/xpprolong/
  - Windows Server 2003の延命 Trend Micro Deep Security\
    http://jpn.nec.com/soft/trendmicro/tmds/solution.html
  - OS延命ソリューション - e-NAVIGATOR\
    http://www.enavigator.jp/welovekyushu/wp-content/uploads/2014/03/ca40da0f81858c3308403de83fb375e9.pdf

- XP 延命ソリューション 概要 - 特徴 NTT-AT\
  http://www.ntt-at.co.jp/product/slp-yarai_xp/

## 参考

- 本 Wiki 内
  - [各種、技術毎の移行性](MS_MigratabilityByTechnology)
  - [サーバ更改（バージョン・アップ移行）](MS_ServerReplacement)
  - [OSバージョンアップ時のプロダクトの対応](MS_OSUpgradeProductSupport)
  - [P2V](MS_P2V)

---

Tags: Windows, 移行
