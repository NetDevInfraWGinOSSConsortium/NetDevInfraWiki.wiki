# Dynamics AX

- [TOP](MS_FrontPage) > [ビジネス・アプリケーション](MS_BusinessApplications) > [Dynamics](MS_Dynamics)
  - [Dynamics CRM](MS_DynamicsCRM)
  - Dynamics AX

## 概要

- [Dynamics AX開発（AOT）](MS_DynamicsAXAOT)

> **補足（元ページは概要が空のため、位置づけを補う）**: Dynamics AX は\
> Microsoft の **ERP（企業資源計画）製品**で、大企業・多国籍企業を主な対象とする\
> （中堅・中小向けは Dynamics NAV。→ [Dynamics](MS_Dynamics)）。
>
> - 旧称は **Axapta**（デンマークの Damgaard 社が開発、2002 年に Microsoft が取得）。
> - 会計・販売・購買・在庫・生産・プロジェクト・人事を一体で扱う。
> - **X++** という独自言語と **AOT（Application Object Tree）** による\
>   カスタマイズを前提とした構造を持つ\
>   （→ [Dynamics AX開発（AOT）](MS_DynamicsAXAOT)）。
>
> 現在は **Dynamics 365 Finance** と\
> **Dynamics 365 Supply Chain Management** に分割・改称され、\
> クラウド（SaaS）提供が前提になっている。\
> 開発面でも、AOT ベースの旧モデルから\
> **Visual Studio 上での開発**へ移行している。

> **補足（[Dynamics CRM](MS_DynamicsCRM) との性格の違い）**: 同じ Dynamics でも、\
> ERP と CRM では設計思想が対照的である。
>
> | | ERP（Dynamics AX） | CRM（Dynamics CRM） |
> | --- | --- | --- |
> | 第一の関心 | 伝票の**整合性** | 活動の**記録** |
> | トランザクション | 厳密 | ゆるい |
> | プロセス | 規定される | 規定しない（フレームワーク） |
> | 入力途中のデータ | 許容しない | 許容する |
>
> [Dynamics CRM](MS_DynamicsCRM) の「ゆるさ」をそのまま ERP に持ち込むと\
> 会計的な不整合になるため、両者を連携させる際は\
> **どちらを正とするか**を明確にしておく必要がある。

## 参考

- Microsoft Dynamics AX - Wikipedia\
  http://ja.wikipedia.org/wiki/Microsoft_Dynamics_AX

### 本 Wiki 内

- [Dynamics](MS_Dynamics)
- [Dynamics CRM](MS_DynamicsCRM)
- [ビジネス・アプリケーション](MS_BusinessApplications)

> **移行メモ**: 元ページには `Tags:` 行が無かったため、\
> 元 Wiki のタグ語彙にある `ビジネス・アプリケーション` を付与した。

---

Tags: ビジネス・アプリケーション
