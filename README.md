# 週1ゲーム開発

週1ペースでブラウザゲームを開発・公開するモノレポ。

## ゲーム一覧

| ゲーム | URL |
|--------|-----|
| （まだありません） | — |

## 新しいゲームを始める

```bash
bash scripts/new-game.sh week01-snake
cd games/week01-snake
npm install
npm run dev
```

## デプロイ

`main` ブランチに push するだけで GitHub Pages に自動デプロイされます。

```
https://<USERNAME>.github.io/weekly-game-dev/games/<ゲーム名>/
```

> **セットアップ時の注意**: `weekly-game-dev` を実際のリポジトリ名に置換してください。
> - `.github/workflows/deploy.yml`
> - `_template/vite.config.ts`
