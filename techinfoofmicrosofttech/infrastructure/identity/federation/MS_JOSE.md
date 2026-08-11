# JOSE

- 戻る（[JSON](MS_JSON)、[トークン](MS_Token)、[クレームベース認証](MS_ClaimsBasedAuthentication)）
  - JOSE
  - [JWT](MS_JWT)
  - [JWS](MS_JWS)
  - [JWE](MS_JWE)
  - [JWK](MS_JWK)

## 概要

- JOSE : Javascript Object Signing and Encryption は、\
  [JSON](MS_JSON) オブジェクトの**署名**と**暗号化**に関する仕様（群）。
- JOSE のサブセット仕様に [JWT](MS_JWT)（[JWS](MS_JWS) / [JWE](MS_JWE)）がある。
- 読み方が不明。ジョース？

> **補足**: 発音は「ジョーズ」（ホセではない）で通っている。\
> IETF の WG 名がそのまま仕様群の呼称になったもので、\
> 「JOSE」という単一の RFC は存在しない。

### 仕様群の全体像

| 仕様 | RFC | 役割 |
| --- | --- | --- |
| [JWS](MS_JWS) | RFC 7515 | **署名 / MAC** を付ける（`ヘッダ.ペイロード.署名`） |
| [JWE](MS_JWE) | RFC 7516 | **暗号化**する（5 パート構成） |
| [JWK](MS_JWK) | RFC 7517 | **鍵**を [JSON](MS_JSON) で表現する |
| JWA（`MS_JWA.md`） | RFC 7518 | 上記で使う**アルゴリズム識別子**を定義する |
| [JWT](MS_JWT) | RFC 7519 | JWS / JWE を使って**クレームセットを運ぶ** |

- 上記に加え、以下がよく参照される。

| 仕様 | RFC | 役割 |
| --- | --- | --- |
| JWK Thumbprint | RFC 7638 | [JWK](MS_JWK) から `kid` を決定的に導出する |
| JWS Unencoded Payload | RFC 7797 | ペイロードを Base64URL しない JWS |

> **補足（関係の整理）**: JOSE は「素材」、JWT は「用途」と考えると分かりやすい。
>
> - **JWS / JWE** は「任意のバイト列」を保護する汎用の入れ物である。
> - **JWT** は、その中身を「[JSON](MS_JSON) のクレームセット」に限定した使い方の名前である。
>
> したがって「JWT は JWS の一種」というより、\
> 「**JWT は JWS（または JWE）というシリアライズ形式に乗った、クレームの表現**」が正確。

## 批判

- 以下の様な話もあるが、提案されている Fernet は（今の所）メジャーではない。
  - JOSE は、絶対に避けるべき悪い標準規格である | POSTD\
    https://postd.cc/jwt-json-web-tokens-is-bad-standard-that-everyone-should-avoid/

> **補足（この批判の論点）**: 批判の中心は\
> 「**アルゴリズムをメッセージ側（ヘッダの `alg`）が指定できる**」という設計にある。
>
> - `alg: none` を受理してしまう実装
> - RS256 を HS256 に読み替えさせ、**公開鍵を HMAC 鍵として使わせる**攻撃
>
> いずれも「受信側が `alg` を鵜呑みにする」ことが原因である。\
> Fernet や NaCl（libsodium）のような\
> 「**アルゴリズムを仕様側で 1 つに固定する**」設計であれば、\
> この種の混乱は原理的に起こらない。
>
> ただし JOSE は [OpenID Connect](MS_OpenIDOAuth) や FIDO2（[FIDO2](MS_FIDO2)）など\
> 主要仕様の土台になっており、実務上は避けられない。\
> **受け入れる `alg` をサーバ側で固定する**ことで運用上は塞げる\
> （詳細は [JWT](MS_JWT) を参照）。

## 参考

- Javascript Object Signing and Encryption (jose)\
  https://datatracker.ietf.org/wg/jose/charter/

### RFC

#### 7165

- RFC 7165 - Use Cases and Requirements for JSON Object Signing and Encryption (JOSE)\
  https://tools.ietf.org/html/rfc7165

- Use Cases and Requirements for JSON Object Signing and Encryption (JOSE)\
  http://openid-foundation-japan.github.io/draft-ietf-jose-use-cases-03.ja.html

#### 7520

- RFC 7520 - Examples of Protecting Content Using JSON Object Signing and Encryption (JOSE)\
  https://tools.ietf.org/html/rfc7520

---

Tags: 移行, IT国際標準, プログラミング, 通信技術, 認証基盤, クレームベース認証, 暗号化
