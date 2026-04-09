# CI/CD・デプロイの仕組み

## 概要

`main` ブランチにpushするだけで自動デプロイされる。**変更されたゲームフォルダのみ**ビルドする差分ビルド方式。

## GitHub Actions ワークフロー（`deploy.yml`）の処理フロー

```
1. pushされたファイルのパスから games/xxxx/ を抽出
2. 対象ゲームフォルダで npm ci && npm run build を実行
   環境変数: GAME_NAME=xxxx, VITE_BASE=/weekly-game-dev/games/xxxx/
3. gh-pages ブランチをチェックアウト
4. ビルド結果（dist/）を games/<ゲーム名>/ に配置
5. 他のゲームのディレクトリは上書きしない
6. GitHub Pages から配信
```

## 差分デプロイの実装

- `peaceiris/actions-gh-pages` を使用
- `gh-pages` ブランチを事前チェックアウトし、差分のみ更新
- 他のゲームのディレクトリは保持される

## リポジトリ名の設定

`weekly-game-dev` プレースホルダーを実際のリポジトリ名に置換する箇所：

- `.github/workflows/deploy.yml` 内の `VITE_BASE`
- `_template/vite.config.ts` の `base` 設定

## GitHub Pages の有効化

リポジトリ設定 → Pages → Source: `gh-pages` ブランチを選択。
