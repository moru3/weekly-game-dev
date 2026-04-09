import Phaser from "phaser";

// ゲームのメインシーン
class GameScene extends Phaser.Scene {
  constructor() {
    super({ key: "GameScene" });
  }

  preload(): void {
    // アセットの読み込みをここに書く
  }

  create(): void {
    // ゲームオブジェクトの初期化をここに書く
    this.add
      .text(400, 300, "{{GAME_NAME}}", {
        fontSize: "32px",
        color: "#ffffff",
      })
      .setOrigin(0.5);
  }

  update(): void {
    // 毎フレームの更新処理をここに書く
  }
}

// Phaser ゲームの設定
const config: Phaser.Types.Core.GameConfig = {
  type: Phaser.AUTO,
  width: 800,
  height: 600,
  backgroundColor: "#1a1a2e",
  scene: GameScene,
  parent: document.body,
};

new Phaser.Game(config);
