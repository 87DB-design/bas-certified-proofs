-- Bean Applied Sciences R&D -- "The Leader" wrapped card, checked
-- pump.fun Wrapped 2026, @harrypauldavies: PnL -$407K,
-- 16,877 unique tailers, $2.02M volume, 8,358 trades,
-- 348 callouts, 15% win rate. Platform card, figures rounded,
-- not independently verified onchain. Derived bounds:
theorem loss_per_trade :
    8358 * 48 < 407000 ∧ 407000 < 8358 * 49 := by decide
theorem volume_per_trade :
    8358 * 241 < 2020000 ∧ 2020000 < 8358 * 242 := by decide
theorem loss_over_volume :
    407000 * 5 > 2020000 ∧ 407000 * 100 < 2020000 * 21 := by decide
theorem win_rate_rounded : 8358 * 15 = 125370 := by decide
