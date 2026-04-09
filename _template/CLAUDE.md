# {{GAME_NAME}} — 開発指示書

## 基本情報

- **ゲーム名**: {{GAME_NAME}}
- **ディレクトリ**: `games/{{GAME_NAME}}/`

## ゲーム固有のルール

（ここに記載する — 操作方法・ゲームロジックの方針など）

## 開発サーバーの起動

```bash
cd games/{{GAME_NAME}}
npm install   # 初回のみ
npm run dev
```

## デプロイ

コミットして main ブランチに push するだけで GitHub Pages に自動デプロイされる。

```bash
git add games/{{GAME_NAME}}/
git commit -m "feat: {{GAME_NAME}} の実装"
# push は指示者の確認後に行う
```
