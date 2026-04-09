# 新ゲームの作り方

## 手順

```bash
bash scripts/new-game.sh week03-breakout
```

これだけで `games/week03-breakout/` が作成される。

## スクリプトの動作

1. 引数のバリデーション（`weekXX-name` 形式チェック）
2. `_template/` を `games/<引数>/` にコピー
3. コピー先の `package.json` の `name` を `game-<引数>` に書き換え
4. コピー先の `CLAUDE.md` のプレースホルダー `{{GAME_NAME}}` をゲーム名で置換
5. 完了メッセージと次のステップを表示

## 作成後の流れ

```bash
cd games/week03-breakout
npm install
npm run dev
```

## ゲーム固有のCLAUDE.md

各ゲームディレクトリに `CLAUDE.md` が生成される。ゲーム固有のルール（操作方法・ゲームロジックの方針など）はそこに記載すること。
