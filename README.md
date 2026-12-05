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

## 認証情報（新しい環境で要るもの）

| 名前 | 置き場所 | 用意のしかた | 使うとき |
|---|---|---|---|
| GitHub のログイン | キーチェーン（gh が保存する） | `gh auth login` | `main` へ push する（push すると GitHub Actions が Pages にデプロイする） |

- デプロイの Actions はリポジトリに付く `GITHUB_TOKEN` を使うので、手元で用意する鍵は無い。各ゲームにも API キーは要らない（2026-12-05 に確かめた）。
