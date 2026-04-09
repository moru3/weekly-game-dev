#!/bin/bash
# 新ゲーム作成スクリプト
# 使い方: bash scripts/new-game.sh week03-breakout

set -e

GAME_NAME="$1"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
TEMPLATE_DIR="$ROOT_DIR/_template"
DEST_DIR="$ROOT_DIR/games/$GAME_NAME"

# --- バリデーション ---
if [ -z "$GAME_NAME" ]; then
  echo "エラー: ゲーム名を指定してください。"
  echo "使い方: bash scripts/new-game.sh week03-breakout"
  exit 1
fi

if ! echo "$GAME_NAME" | grep -qE '^week[0-9]+-[a-z0-9-]+$'; then
  echo "エラー: ゲーム名は 'weekXX-name' 形式にしてください。"
  echo "例: week01-snake, week03-breakout"
  exit 1
fi

if [ -d "$DEST_DIR" ]; then
  echo "エラー: '$DEST_DIR' はすでに存在します。"
  exit 1
fi

# --- テンプレートのコピー（node_modules と dist は除外）---
echo "テンプレートをコピー中: $TEMPLATE_DIR -> $DEST_DIR"
rsync -a --exclude='node_modules' --exclude='dist' "$TEMPLATE_DIR/" "$DEST_DIR/"

# --- package.json の name を書き換え ---
sed -i '' "s/\"name\": \"game-template\"/\"name\": \"game-$GAME_NAME\"/" "$DEST_DIR/package.json"

# --- CLAUDE.md のプレースホルダーを置換 ---
sed -i '' "s/{{GAME_NAME}}/$GAME_NAME/g" "$DEST_DIR/CLAUDE.md"

# --- index.html のプレースホルダーを置換 ---
sed -i '' "s/{{GAME_NAME}}/$GAME_NAME/g" "$DEST_DIR/index.html"

# --- src/main.ts のプレースホルダーを置換 ---
sed -i '' "s/{{GAME_NAME}}/$GAME_NAME/g" "$DEST_DIR/src/main.ts"

echo ""
echo "✓ games/$GAME_NAME を作成しました。"
echo ""
echo "次のステップ:"
echo "  cd games/$GAME_NAME"
echo "  npm install"
echo "  npm run dev"
