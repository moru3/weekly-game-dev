# 週1ゲーム開発基盤 — Claude Code 指示書

週1ペースでブラウザゲームを開発・公開するモノレポ。毎週 `_template/` をコピーして新ゲームを作り、pushするだけでGitHub Pagesにデプロイされる。

## 開発の進めかた

- 必ず仕様書(本資料及び、documents)を最新に維持して、それを参考に開発を行うこと
- 作業やコードないコメントは日本語で行う。
- プッシュはいきなりせず、コミットまで進め、指示者の確認を待ってからプッシュを行いましょう。

## ドキュメント

- [プロジェクト概要・ディレクトリ構成](documents/overview.md)
- [新ゲームの作り方](documents/new-game.md)
- [技術スタック](documents/tech-stack.md)
- [CI/CD・デプロイの仕組み](documents/deploy.md)
- [コーディング規約](documents/coding-conventions.md)
- [よくある作業パターン](documents/workflow-patterns.md)
- [引き継ぎ設計書（初期構築時のアーカイブ）](documents/引き継ぎ設計書.md)

## 環境

- Mac Mini M4 Pro、Fish shell
- Node.js 20+、パッケージマネージャーは `npm`
- Claude Code Remote（iOSから操作）
