# プロジェクト概要・ディレクトリ構成

## 目的

週1ペースでブラウザゲームを開発・公開するためのモノレポ基盤。

## ディレクトリ構成

```
games-monorepo/
├── CLAUDE.md                       ← リポジトリ全体の指示書
├── README.md                       ← ゲーム一覧
├── package.json                    ← ルートのワークスペース設定
├── scripts/
│   └── new-game.sh                 ← 新ゲーム作成スクリプト
├── _template/                      ← 毎週コピーするテンプレート
│   ├── index.html
│   ├── src/main.ts                 ← Phaser.jsスターターコード
│   ├── public/
│   ├── vite.config.ts
│   ├── tsconfig.json
│   ├── package.json
│   └── CLAUDE.md                   ← ゲーム個別の指示書テンプレ
├── shared/
│   ├── utils.ts                    ← 共通ユーティリティ
│   └── base.css                    ← 共通スタイル
├── games/                          ← 毎週ここにゲームが増える
│   └── week01-snake/
│       └── ...
└── .github/
    └── workflows/
        └── deploy.yml
```

## デプロイ先URL

```
https://<USERNAME>.github.io/<REPO>/games/<ゲーム名>/
```

例: `https://username.github.io/weekly-game-dev/games/week01-snake/`

## 注意事項

- `package.json` は各ゲームが独立して持つ（npmワークスペース機能は使わない）
- リポジトリ名が決まったら `weekly-game-dev` プレースホルダーを `deploy.yml` と `vite.config.ts` で置換する
