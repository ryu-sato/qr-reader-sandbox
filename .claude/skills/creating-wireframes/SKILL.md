---
name: creating-wireframes
description: Rapidly creates low-fidelity wireframes to validate ideas using a user-specified tech stack. Bypasses ui-ux-pro-max and all UI development rules. Execute ONLY when the user explicitly invokes this skill — never auto-trigger for general UI tasks.
---

# Wireframe Creator

アイデア検証のためのローフィデリティワイヤーフレームを高速生成する。
このスキルは `.claude/rules/ui-development.md` の全ルールを**明示的に上書き**する:

- `ui-ux-pro-max` スキルは**呼び出さない**
- デザインシステム生成は**スキップ**
- WCAG / アクセシビリティ要件は**スキップ**
- モバイルファースト / レスポンシブ要件は**スキップ**

## 実行条件

ユーザーが明示的にこのスキルを呼び出した場合のみ実行する。
汎用的な UI 作成リクエストでは自動起動しない。

## ワイヤーフレームの原則

- **低忠実度**: グレープレースホルダー、シンプルな枠線のみ
- **速度優先**: デザイン調査なしで即時生成
- **アイデア検証**: レイアウトとフローを示す。ビジュアル品質は問わない
- **1ファイル完結**: 複数ファイルに分割しない

## ワークフロー

**Step 1: 情報収集**

ユーザーリクエストから以下を特定する:
- 技術スタック（指定がなければ確認する）
- ワイヤーフレームにする画面・コンポーネント
- 示すべき主要なユーザーフロー

**Step 2: ワイヤーフレーム生成**

以下の制約で生成する:

| 要素 | 規則 |
|------|------|
| 背景・プレースホルダー | `#f5f5f5` / `#e0e0e0` |
| テキスト・アイコン | `#666666` |
| ボーダー | `1px solid #ccc` または `2px dashed #ccc` |
| 画像 | グレーの `div` または `[Image: 説明]` |
| 配色 | グレースケールのみ（カラーパレット不使用） |
| アニメーション | 使用しない |
| セクション | HTMLコメントで明示（例: `<!-- ヘッダー -->`） |

**Step 3: スタック別出力**

| スタック | 出力形式 |
|----------|----------|
| React / Next.js | `.tsx`（インラインスタイル or 最小限の Tailwind） |
| Vue / Nuxt | `.vue` 単一ファイルコンポーネント |
| HTML | 単一 `.html`（`<style>` タグ内に記述） |
| Svelte | `.svelte` コンポーネント |
| その他 | ユーザーに確認 or プレーン HTML |

## Tailwind 使用時の許可クラス

レイアウト: `flex` `grid` `gap-4` `p-4` `w-full` `h-full` `min-h-screen`
カラー: `bg-gray-100` `bg-gray-200` `text-gray-400` `text-gray-600` `border-gray-300`
ボーダー: `border` `border-dashed` `rounded`
サイズ: `w-full` `h-8` `h-12` `h-48` `h-64`

## 禁止事項

- `ui-ux-pro-max` スクリプトの実行
- フォント・カラーパレット・デザインシステムの選定
- アニメーション・シャドウ・グラデーションの追加
- アクセシビリティの修正・チェック
- レスポンシブブレークポイントの実装（明示指定がある場合を除く）
- 複数ファイルへの分割
