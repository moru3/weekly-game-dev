import { defineConfig } from "vite";

// ビルド時に環境変数で制御する
// 例: GAME_NAME=week01-snake npm run build
const gameName = process.env.GAME_NAME ?? "_template";
const repoName = process.env.REPO_NAME ?? "weekly-game-dev";

export default defineConfig({
  base: process.env.VITE_BASE ?? `/${repoName}/games/${gameName}/`,
  build: {
    outDir: "dist",
  },
});
