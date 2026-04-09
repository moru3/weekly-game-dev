# 技術スタック

## 基本構成

| 項目 | 採用技術 |
|------|---------|
| バンドラー | Vite |
| 言語 | TypeScript（strict mode） |
| 2Dゲーム | Phaser.js |
| 3Dゲーム | Three.js |
| Node.js | 20以上 |

## 各ゲームの依存パッケージ

```json
{
  "dependencies": {
    "phaser": "latest"
  },
  "devDependencies": {
    "vite": "latest",
    "typescript": "latest",
    "@types/node": "latest"
  }
}
```

## vite.config.ts の設計

- `base` はビルド時に環境変数 `VITE_BASE` で指定
- `outDir` は `dist`

```ts
// ビルド時に渡す環境変数
// GAME_NAME=week01-snake
// VITE_BASE=/weekly-game-dev/games/week01-snake/
```

## tsconfig.json

- `strict: true` を必ず有効にする
- `target: ES2020` 以上

## テンプレートのエントリーポイント（`_template/src/main.ts`）

- 800×600 キャンバス
- `GameScene extends Phaser.Scene` クラス
- `preload` / `create` / `update` の空実装
- Hello World テキスト表示
