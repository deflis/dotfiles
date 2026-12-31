---
name: orca-routing
description: >-
  Orca orchestration でタスク種別ごとに適切なエージェント（Codex / Grok Build / Antigravity）へ委譲するためのルーティング方針（Codex リミット時のフォールバックを含む）。
disable-model-invocation: true
---

# Orca Routing

タスクの実行は必ず `orchestration` スキル（Orca orchestration）を使ってワーカーへ委譲する。非 Orca のサブエージェントで代替しない。

実行前に `orchestration` スキルの手順に従い、このセッションの Orca CLI を解決したうえで `ORCA skills get orchestration` を確認し、その運用ルールに従って進行する。

## エージェント割り当て

| タスク種別 | エージェント | 指定オプション | 主な対象 |
| --- | --- | --- | --- |
| 実装・コードレビュー | Codex（※リミット時は Grok Build へフォールバック） | `--agent codex` | コードの実装、修正、リファクタリング、テスト実装、コードレビュー |
| 動作確認など実装を伴わないタスク | Grok Build (Auto) | `--agent grok --model default` | 動作確認、コマンド実行・検証、調査・確認などコード実装を伴わないタスク |
| 文章の変更・レビュー | Antigravity | `--agent antigravity` | ドキュメント、README、仕様書、コメント、プロンプトなど自然言語文章の変更・レビュー |

## Codex リミット時のフォールバック

実装・コードレビュー（通常は `--agent codex`）で Codex の利用上限・レートリミットに到達した場合は、**Grok Build (`--agent grok`) の GPT 系または Claude 系モデル**へフォールバックする。

- 指定形式: `--agent grok --model <GPTまたはClaudeのモデルID>`
- 動作確認タスク用の `--model default`（Auto）とは区別し、フォールバック時は `--model default` を使わず明示的に GPT 系または Claude 系のモデルを指定する。
- 利用可能な最新モデル ID は環境や時期によって変わるためハードコードせず、事前に `ORCA agent models` を実行して `grok` 配下の GPT / Claude 系モデル ID（例: `gpt-*`、`claude-*`）を確認したうえで指定する。

## ルーティング手順

1. 依頼内容を分析し、必要な作業を上記の種別に分類する。
2. 複数の役割を含む複合タスク（例: 実装 → 動作確認 → ドキュメント更新・レビュー）は、役割ごとにワーカーを分割して委譲する。
   - 互いに独立した作業は並列に起動する。
   - 前段の成果物に依存する作業（実装後のレビューや動作確認など）は、前段の完了を確認してから順次起動する。
3. 上記 3 分類の境界にあるタスクは、主たる作業内容から最も近い担当エージェントへ割り当てる。判断が分かれる場合のみユーザーに確認する。
4. Codex の利用上限・レートリミットにより実行できない場合は、上記のフォールバック方針に従い `ORCA agent models` でモデル ID を確認したうえで `--agent grok --model <GPTまたはClaudeのモデルID>` へ切り替える。
5. ユーザーが特定のエージェントやモデルを明示的に指定した場合は、その指定を優先する。
6. 各ワーカーには自己完結したタスク仕様（対象、目的、編集可否、完了条件・証跡）を渡し、全ワーカーの完了後に結果を統合してユーザーへ報告する。
