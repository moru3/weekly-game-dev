# よくある作業パターン

## 「新しいゲームを作って」と言われたとき

1. `bash scripts/new-game.sh week0X-<名前>` を実行
2. `games/week0X-<名前>/` に移動
3. `npm install` を実行
4. `games/week0X-<名前>/CLAUDE.md` にゲーム固有のルールを記載してもらう
5. `npm run dev` で開発サーバーを起動し、実装を開始

## 「デプロイして」と言われたとき

pushするだけで自動デプロイされる。

```bash
git add games/week0X-<名前>/
git commit -m "feat: add week0X-<名前>"
git push origin main
```

GitHub Actions が自動で差分ビルド＆デプロイを実行する。

## 「共通処理を追加したい」と言われたとき

- `shared/utils.ts` に関数を追加
- 各ゲームからは相対パスでインポート

## 「テンプレートを更新したい」と言われたとき

- `_template/` 以下を直接編集する
- 既存ゲームには影響しない（コピー済みのため）

## 開発サーバーの起動

```bash
cd games/week0X-<名前>
npm run dev
```

ローカルで確認してからpushする。

## ビルド確認（ローカル）

```bash
cd games/week0X-<名前>
GAME_NAME=week0X-<名前> npm run build
npm run preview
```
