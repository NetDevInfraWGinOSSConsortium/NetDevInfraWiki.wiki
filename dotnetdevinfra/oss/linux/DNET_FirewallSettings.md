# ファイアウォールの設定方法

- [戻る](DNET_LinuxProcedures)

## 概要

Linux環境でファイアウォールを設定する方法。

## 詳細

Linuxカーネルのnetfilterフレームワークを使用。

### Ubuntu

Uncomplicated Firewall（UFW）

- netfilterのフロントエンド
- 8.04 LTSから採用された。

#### 無効化（Ubuntu）

- 無効化

  ```
  sudo ufw disable
  ```

- 有効化

  ```
  sudo ufw enable
  ```

#### 個別設定（Ubuntu）

ufwコマンドで設定する。

- ufwコマンドの使い方 - Qiita\
  https://qiita.com/hana_shin/items/a630871dce209cff04f3

### CentOS

Firewalld

- netfilterのフロントエンド
- CentOS 7から採用された。

#### 無効化（CentOS）

- 無効化

  ```
  sudo systemctl stop firewalld && sudo systemctl disable firewalld
  ```

- 有効化

  ```
  sudo systemctl enable firewalld && sudo systemctl start firewalld
  ```

#### 個別設定（CentOS）

firewall-cmdコマンドで設定する。

- firewall-cmdコマンドの使い方 - Qiita\
  https://qiita.com/hana_shin/items/bd9ba363ba06882e1fab

## 参考

未記載（元 Wiki も見出しのみ）。

> **移行メモ**
>
> - 同名の見出し（「無効化」「個別設定」）が Ubuntu / CentOS の節に
>   重複するため、括弧で文脈を補って一意にした。
> - 元 Wiki の行頭空白によるプレフォーマット・ブロックは、
>   フェンス付きコードブロックにした。
> - 本文の無い見出し（「参考」）は、その旨を明示した。

---

Tags: 移行, ファイアウォール, netfilter, UFW, firewalld, Ubuntu, CentOS, Linux
