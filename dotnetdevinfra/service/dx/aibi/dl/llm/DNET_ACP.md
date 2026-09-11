# ACP（Agent Communication Protocol）

- 戻る（[LLMエージェント](DNET_LLMAgent)の該当節、[コーディング・エージェント](DNET_LLMCodingAgent)（の該当節））
  - [MCP（Model Context Protocol）](DNET_MCP)
  - ACP（Agent Communication Protocol）（本ページ）
  - [A2A（Agent2Agent Protocol）](DNET_A2A)
  - [Agent Skills](DNET_AgentSkills)
  - [Agent Plugins](DNET_AgentPlugins)

## 概要

マルチエージェント（[LLMエージェント](DNET_LLMAgent)の該当節を参照）で、エージェント同士（またはエージェント⇔人間⇔ツール）の通信インタフェースや意味論を標準化するプロトコル。

- RESTベースの通信：シンプルで明確なRESTエンドポイントを使用し、標準的なHTTPパターンに沿った通信を実現。
- 非同期通信の優先：長時間のタスク処理に適した非同期通信を主にサポートし、同期通信も可能。
- セキュリティ：能力ベースのセキュリティモデルを採用、リソース、操作、期限をエンコードしたトークンを使用。

## 詳細

未記載（元 Wiki も見出しのみ）。

## 参考

未記載（元 Wiki も見出しのみ）。

> **移行メモ**
>
> - 「戻る」の並びにある「ACP（Agent Communication Protocol）」は自ページのため、
>   その旨を補った。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 本文の無い見出しは、その旨を明示した。
> - リンク先が未移行のページは、移行先のファイル名を
>   `` `DNET_○○.md` `` の形で示し TODO.md に登録した。

---

Tags: 移行, ACP, Agent Communication Protocol, マルチエージェント, LLMエージェント, REST, 非同期通信
