import { describe, it, expect } from "vitest";
import { LEADERBOARD_MODELS } from "../src/data/leaderboardData";

describe("AI Frontier Benchmark Leaderboard Data & Hierarchy", () => {
  it("has populated benchmark models with unique IDs", () => {
    expect(LEADERBOARD_MODELS.length).toBeGreaterThan(50);
    expect(new Set(LEADERBOARD_MODELS.map(model => model.id)).size).toBe(LEADERBOARD_MODELS.length);
  });

  it.each([
    { slug: "claude-fable-5-2", suffix: /^Max/, minimum: 5 },
    { slug: "gemini-4-carbon", suffix: /^High$/, minimum: 3 },
  ])("includes benchmark metrics for $slug variants", ({ slug, suffix, minimum }) => {
    const variants = LEADERBOARD_MODELS.filter(model => model.releaseSlug === slug);
    expect(variants.length).toBeGreaterThanOrEqual(minimum);
    const variant = variants.find(model => suffix.test(model.suffix ?? ""));
    expect(variant).toBeDefined();
    expect(variant?.intelligenceIndex).toBeGreaterThan(0);
    expect(variant?.costPerTask).toBeGreaterThan(0);
    expect(variant?.timeToFirstAnswerToken).toBeGreaterThan(0);
    expect(variant?.timePerTaskSeconds).toBeGreaterThan(0);
    expect(variant?.timePerTaskMinutes).toBeCloseTo(variant!.timePerTaskSeconds! / 60, 1);
  });

  it("ranks scored variants highest first and puts unscored models last", () => {
    const scores = LEADERBOARD_MODELS.map(model => model.intelligenceIndex ?? -Infinity);
    expect(scores).toEqual([...scores].sort((a, b) => b - a));
    const ranked = LEADERBOARD_MODELS.filter(model => model.intelligenceIndex !== null);
    expect(new Set(ranked.map(model => model.releaseSlug)).size).toBeGreaterThanOrEqual(5);
  });
});
