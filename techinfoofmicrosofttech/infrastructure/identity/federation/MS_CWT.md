# CWT

- 戻る（[COSE](MS_COSE)、[クレームベース認証](MS_ClaimsBasedAuthentication)）
  - CWT
  - [JWT](MS_JWT) / [CBOR](MS_CBOR)

## 概要

- CWT : [COSE](MS_COSE) Web Token は、cot（コット）と発音する。
- [COSE](MS_COSE) : CBOR Object Signing and Encryption のサブセット仕様。
  - [JWT](MS_JWT)と同等の機能を持つ
  - [JSON](MS_JSON)よりも軽量な [CBOR](MS_CBOR)
  - IoT 時代に注目されている。

> **移行メモ（正誤）**: 元ページは COSE を\
> 「**COSE** Object Signing and Encryption」と記しているが、\
> 正しくは **CBOR Object Signing and Encryption** である。
>
> また、CWT は COSE の「サブセット仕様」というより、\
> **COSE を利用してクレーム セットを表現する仕様**（RFC 8392）である。\
> [JWT](MS_JWT)が [JOSE](MS_JOSE)を利用するのと同じ関係にある。
>
> | | [JSON](MS_JSON)系 | **[CBOR](MS_CBOR)系** |
> | --- | --- | --- |
> | メッセージ構造 | [JOSE](MS_JOSE) | **[COSE](MS_COSE)** |
> | クレーム セット | **[JWT](MS_JWT)** | **CWT** |

## 詳細

### クレームの表現

CWT の要点は、**クレーム名が整数キーになる**ことである。

| [JWT](MS_JWT)（文字列キー） | **CWT**（整数キー） | 意味 |
| --- | --- | --- |
| `iss` | **1** | 発行者 |
| `sub` | **2** | 主体 |
| `aud` | **3** | 対象者 |
| `exp` | **4** | 有効期限 |
| `nbf` | **5** | 開始日時 |
| `iat` | **6** | 発行日時 |
| `cti`（`jti` 相当） | **7** | トークン識別子 |

> **補足（どれだけ小さくなるか）**: [JWT](MS_JWT)は\
> **JSON をテキストで書き、さらに Base64url する**ため、\
> 二重に膨らむ。
>
> ```text
> JWT : {"iss":"coap://as.example.com","sub":"erikw","exp":1444064944}
>       → Base64url で 1.33 倍
> CWT : バイナリ。キーは整数 1 バイト、日時は数値のまま
> ```
>
> 実測では **JWT の 1/2〜1/3 程度**になることが多い。\
> LPWA（LoRaWAN / NB-IoT）のように\
> **1 パケット数十バイト**という制約下では、この差が決定的になる。

### その他

| 呼称 | 内容 |
| --- | --- |
| **CWS** | CWS という仕様は無いが、[JWS](MS_JWS)のような COSE の使用方法（Signed CWT）もある模様。 |
| **CWE** | CWE という仕様は無いが、[JWE](MS_JWE)のような COSE の使用方法（Encrypted CWT）もある模様。 |
| **CWK** | CWK という仕様は無いが、[JWK](MS_JWK)のような COSE の使用方法もある模様。<br>[WebAuthn](MS_WebAuthenticationAPI)のコンテキストで、`COSE_Key` というモノが登場する。 |

> **補足（名前が無いのは構造が違うため）**: [JOSE](MS_JOSE)側は\
> JWS / JWE / JWK と**別々の仕様書**に分かれているが、\
> COSE 側は **RFC 9052 / 9053 の 2 本にまとまっている**。\
> このため「CWS」「CWE」という個別の呼称が存在しない。
>
> 対応関係は次のとおり（[COSE](MS_COSE)も参照）。
>
> | [JOSE](MS_JOSE) | COSE の構造体 |
> | --- | --- |
> | [JWS](MS_JWS) | `COSE_Sign1` / `COSE_Sign` |
> | [JWE](MS_JWE) | `COSE_Encrypt0` / `COSE_Encrypt` |
> | [JWK](MS_JWK) | **`COSE_Key`** |

### 主な採用例

> **補足（実際に広く使われている）**: CWT は\
> 「IoT 向けのニッチな仕様」に見えるが、次の場面で使われている。
>
> | 用途 | 内容 |
> | --- | --- |
> | **EU デジタル COVID 証明書** | QR コードの中身が **CWT（`COSE_Sign1`）** |
> | **ACE-OAuth**（RFC 9200） | 制約環境向けの [OAuth](MS_OAuth) 2.0。アクセス トークンが CWT |
> | **CoAP / OSCORE** | IoT 向けの HTTP 代替プロトコル |
>
> 特に 1 番目は、**QR コードに収める**という要件から\
> [JWT](MS_JWT)ではサイズが足りず CWT が選ばれた実例で、\
> CWT の存在意義を端的に示している。

## 参考

- RFC 8392 - CBOR Web Token (CWT)\
  https://datatracker.ietf.org/doc/html/rfc8392

- RFC 9200 - Authentication and Authorization for Constrained Environments (ACE-OAuth)\
  https://datatracker.ietf.org/doc/html/rfc9200

### ritou（[CWT入門そのn] - Qiita）

- (1) CBORによるオブジェクトのバイナリ表現\
  https://qiita.com/ritou/items/f3eafedab038d17e3066
- (2) CBOR Object Signing and Encryption (COSE)\
  https://qiita.com/ritou/items/bd2d429dae63bf0ad325
- (3) クレームもコンパクトに表現された CBOR Web Token (RFC8392)\
  https://qiita.com/ritou/items/d6a6c635ce72b14982f6

---

Tags: 移行, IT国際標準, プログラミング, 通信技術, 認証基盤, クレームベース認証, 暗号化
