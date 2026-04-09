# コーディング規約

## TypeScript

- `strict: true` を必ず有効にする（`any` は原則禁止）
- 型推論できる場合は明示的な型注釈を省略してよい
- `interface` より `type` を優先（ただし拡張が必要なときは `interface`）

## ゲームエンジン選択

- 2Dゲーム → **Phaser.js** を優先使用
- 3Dゲーム → **Three.js** を使用
- エンジンを使わないバニラ実装は原則しない

## ファイル・ディレクトリ命名

- ゲームディレクトリ名: `weekXX-<ゲーム名>` 形式（例: `week01-snake`）
- ソースファイル: camelCase（例: `gameScene.ts`）
- コンポーネント/クラス: PascalCase

## スタイル

- `shared/base.css` を各ゲームの `index.html` から読み込む
- ゲーム固有のスタイルは各ゲームの `src/` に置く

## コメント

- ゲームロジックの意図が自明でない箇所にのみコメントを書く
- JSDoc は書かない（型情報で十分）
