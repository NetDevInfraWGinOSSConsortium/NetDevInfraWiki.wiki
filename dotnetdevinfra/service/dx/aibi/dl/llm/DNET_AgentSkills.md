# Agent Skills

- 戻る（[LLMエージェント](DNET_LLMAgent)の該当節、[コーディング・エージェント](DNET_LLMCodingAgent)（の該当節））
  - [MCP（Model Context Protocol）](DNET_MCP)
  - [ACP（Agent Communication Protocol）](DNET_ACP)
  - [A2A（Agent2Agent Protocol）](DNET_A2A)
  - Agent Skills（本ページ）
  - [Agent Plugins](DNET_AgentPlugins)

## 概要

ご参考（[コーディング・エージェント](DNET_LLMCodingAgent)（の該当節））

- LLMエージェントとプロンプトやスクリプトの使用を標準化しようとしている
  - Skillsは「[MCP（Model Context Protocol）](DNET_MCP)」の後に登場した新しいイノベーション。
  - 当初は「フォルダ構造とファイル名だけ決まったプラグイン規約」 のような状態だった
  - 2025年12月にAnthropicはオープンスタンダード仕様をリリースし、OpenAIとGoogleも採用。

- 以下のような仕組みで動作する。
  - LLMエージェントに対しMarkdownファイルを使って指示を与える仕組みであり「AGENTS.md」「CLAUDE.md」と同様の名前付きMD（SKILL.md）を複数持てるようにしたようなもの。
  - システム・プロンプトにSkillsの存在と利用方法が記述されており、エージェントが実行時に SKILL.md を読み込む（view ツールで参照する）ことで動作。
  - スクリプトは必須ではない。その場合、使用されるプロンプトが与えられる。SKILL.md 内にbashコマンドやPythonスクリプトの呼び出し方が記述されるケースが主

## 詳細

未記載（元 Wiki も見出しのみ）。

## 参考

- 【2026年版】Agent Skills 入門：SKILL.md の基本から実践まで | SIOS Tech Lab\
  https://tech-lab.sios.jp/archives/51156
- Agent Skills って何？ Anthropic の公式サンプル 16 個をすべて試してみた | DevelopersIO\
  https://dev.classmethod.jp/articles/try-agent-skills-anthropic-samples/
- Agent Skills オープン標準仕様を読み解く — agentskills.ioが目指すエージェント間スキル共有の世界 #AI - Qiita\
  https://qiita.com/nogataka/items/6c4627ffc5ee207f3c47

> **移行メモ**
>
> - 「戻る」の並びにある「Agent Skills」は自ページのため、その旨を補った。
> - PukiWiki のページ内アンカ（`#xxxxxxxx`）は GitHub Wiki では再現できないため、
>   他ページのアンカを指すリンクは「〜（`ページ名` の該当節を参照）」の形に置き換えた。
> - 本文の無い見出しは、その旨を明示した。
> - リンク先が未移行のページは、移行先のファイル名を
>   `` `DNET_○○.md` `` の形で示し TODO.md に登録した。

---

Tags: 移行, Agent Skills, SKILL.md, LLMエージェント, MCP, Anthropic, AGENTS.md, CLAUDE.md
