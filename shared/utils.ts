// 共通ユーティリティ
// 各ゲームから import して使う
// 例: import { clamp } from "../../shared/utils";

/** 値を min〜max の範囲に収める */
export function clamp(value: number, min: number, max: number): number {
  return Math.min(Math.max(value, min), max);
}

/** ランダムな整数を返す（min〜max 両端含む） */
export function randomInt(min: number, max: number): number {
  return Math.floor(Math.random() * (max - min + 1)) + min;
}
