-- Bean Applied Sciences R&D -- p-adic Lv.4: ramification / irregular prime data (concrete)
-- 37 is irregular: 37 divides numerator of Bernoulli B_32 = -7709321041217/510
theorem irregular_37 : 7709321041217 % 37 = 0 := by decide
theorem ramified_7 : 7 % 7 = 0 ∧ 7 % 49 ≠ 0 ∧ (7^2 - 7) / 7 = 6 := by decide
