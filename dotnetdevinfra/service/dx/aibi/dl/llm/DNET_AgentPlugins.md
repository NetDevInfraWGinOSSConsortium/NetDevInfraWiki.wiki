# Agent Plugins

- 戻る（[LLMエージェント](DNET_LLMAgent)の該当節、[コーディング・エージェント](DNET_LLMCodingAgent)（の該当節））
  - [MCP（Model Context Protocol）](DNET_MCP)
  - [ACP（Agent Communication Protocol）](DNET_ACP)
  - [A2A（Agent2Agent Protocol）](DNET_A2A)
  - [Agent Skills](DNET_AgentSkills)
  - Agent Plugins（本ページ）

## 概要

- 独立したプロトコルや仕様として確立された固有名詞ではなく、概念的な総称や各プラットフォーム固有の実装を指す言葉
  - エージェントの機能を拡張するための「追加モジュール」の総称。
  - 歴史的にはOpenAIのChatGPT Plugins（2023年）が先駆けだったが、2024年には廃止され、Custom GPTs・MCPコネクタ等に置き換えられた。
  - 現在は統一された業界標準仕様はなく、各ツール（Claude・Cursor・VS Code等）がAgent SkillsやMCPサーバーをプラグイン的に扱う形が主流。

- 選択肢（MCP/Skills/Plugins）の中からでは「先ずはPluginsから探すこと」が推奨されている。
  - Skills + MCPサーバー + Hooks + Subagents などをまとめたインストール可能なバンドル。
  - マーケットプレイスや拡張機能として配布・共有しやすい。

## 詳細

未記載（元 Wiki も見出しのみ）。

## 参考

未記載（元 Wiki も見出しのみ）。

> **移行メモ**
>
> - 「戻る」の並びにある「Agent Plugins」は自ページのため、その旨を補った。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 本文の無い見出しは、その旨を明示した。
> - リンク先が未移行のページは、移行先のファイル名を
>   `` `DNET_○○.md` `` の形で示し TODO.md に登録した。

---

Tags: 移行, Agent Plugins, LLMエージェント, MCP, Agent Skills, ChatGPT Plugins, Custom GPTs
